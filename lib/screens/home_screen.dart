import 'package:flutter/material.dart';
import '../models/direction.dart';
import '../services/ble_service.dart';
import '../widgets/directional_pad.dart';
import '../widgets/message_panel.dart';
import '../widgets/robot_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _ble = BleService();
  bool _isConnecting = false;

  Future<void> _onBluetoothTapped() async {
    if (_isConnecting) return;
    setState(() => _isConnecting = true);
    try {
      await _ble.connectToDevice();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Bluetooth: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isConnecting = false);
    }
  }

  void _onDirectionPressed(Direction direction) {
    final cmd = direction.name.toUpperCase();
    debugPrint('[BLE] → press: $cmd');
    _ble.send(cmd);
  }

  void _onDirectionReleased(Direction direction) {
    debugPrint('[BLE] → release: STOP');
    _ble.send('STOP');
  }

  @override
  void dispose() {
    _ble.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ble,
      builder: (context, _) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RobotHeader(
                  isConnected: _ble.isConnected,
                  deviceName: _ble.isConnected
                      ? _ble.deviceName
                      : (_isConnecting ? 'Connecting…' : 'Not Connected'),
                  onBluetoothTapped: _onBluetoothTapped,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const SizedBox(height: 28),
                        DirectionalPad(
                          onDirectionPressed: _onDirectionPressed,
                          onDirectionReleased: _onDirectionReleased,
                        ),
                        const SizedBox(height: 24),
                        const MessagePanel(),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
