import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

/// Nordic UART Service UUIDs
const _nusServiceUuid = '6e400001-b5a3-f393-e0a9-e50e24dcca9e';
const _nusRxCharUuid = '6e400002-b5a3-f393-e0a9-e50e24dcca9e'; // Phone → ESP32

class BleService extends ChangeNotifier {
  BluetoothDevice? _device;
  BluetoothCharacteristic? _rxChar;
  StreamSubscription<BluetoothConnectionState>? _connSub;
  StreamSubscription<List<ScanResult>>? _scanSub;

  bool get isConnected => _device != null && _rxChar != null;
  String get deviceName => _device?.platformName.isNotEmpty == true
      ? _device!.platformName
      : 'ESP32-S3';

  /// Scans for NUS devices and connects to the first one found.
  Future<void> connectToDevice() async {
    if (isConnected) {
      await disconnect();
      return;
    }

    await FlutterBluePlus.startScan(
      withServices: [Guid(_nusServiceUuid)],
      timeout: const Duration(seconds: 10),
    );

    final completer = Completer<BluetoothDevice>();

    _scanSub = FlutterBluePlus.scanResults.listen((results) {
      if (results.isNotEmpty && !completer.isCompleted) {
        completer.complete(results.first.device);
        FlutterBluePlus.stopScan();
      }
    });

    BluetoothDevice device;
    try {
      device = await completer.future.timeout(
        const Duration(seconds: 11),
        onTimeout: () => throw TimeoutException('No ESP32-S3 found nearby'),
      );
    } finally {
      await _scanSub?.cancel();
      _scanSub = null;
    }

    await device.connect(autoConnect: false);
    _connSub = device.connectionState.listen((state) {
      if (state == BluetoothConnectionState.disconnected) {
        _device = null;
        _rxChar = null;
        notifyListeners();
      }
    });

    final services = await device.discoverServices();
    for (final svc in services) {
      if (svc.uuid.str128.toLowerCase() == _nusServiceUuid) {
        for (final char in svc.characteristics) {
          if (char.uuid.str128.toLowerCase() == _nusRxCharUuid) {
            _rxChar = char;
            break;
          }
        }
      }
    }

    _device = device;
    notifyListeners();
  }

  Future<void> disconnect() async {
    await _device?.disconnect();
    _device = null;
    _rxChar = null;
    await _connSub?.cancel();
    _connSub = null;
    notifyListeners();
  }

  /// Sends a UTF-8 string to the ESP32 via the NUS RX characteristic.
  Future<void> send(String message) async {
    if (_rxChar == null) return;
    debugPrint('[BLE] sending: $message');
    try {
      await _rxChar!.write(
        utf8.encode(message),
        withoutResponse: _rxChar!.properties.writeWithoutResponse,
      );
    } catch (e) {
      debugPrint('[BLE] write error: $e');
    }
  }

  @override
  void dispose() {
    _connSub?.cancel();
    _scanSub?.cancel();
    super.dispose();
  }
}
