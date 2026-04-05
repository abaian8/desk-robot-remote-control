import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Top header bar showing the app title, connection status, and BT icon.
///
/// Pass [isConnected] = true (and a [deviceName]) once BT is wired up.
class RobotHeader extends StatelessWidget {
  final bool isConnected;
  final String deviceName;

  const RobotHeader({
    super.key,
    this.isConnected = false,
    this.deviceName = 'Not Connected',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
      child: Row(
        children: [
          _TitleColumn(isConnected: isConnected, deviceName: deviceName),
          const Spacer(),
          _BluetoothButton(isConnected: isConnected),
        ],
      ),
    );
  }
}

class _TitleColumn extends StatelessWidget {
  final bool isConnected;
  final String deviceName;

  const _TitleColumn({required this.isConnected, required this.deviceName});

  @override
  Widget build(BuildContext context) {
    final statusColor = isConnected ? const Color(0xFF34D399) : AppColors.textMuted;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'DESK ROBOT',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w800,
            fontSize: 20,
            letterSpacing: 3,
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
                boxShadow: isConnected
                    ? [BoxShadow(color: statusColor.withValues(alpha: 0.6), blurRadius: 6)]
                    : null,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              deviceName,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BluetoothButton extends StatelessWidget {
  final bool isConnected;

  const _BluetoothButton({required this.isConnected});

  @override
  Widget build(BuildContext context) {
    final iconColor = isConnected ? AppColors.primary : AppColors.textMuted;
    final icon = isConnected ? Icons.bluetooth_connected_rounded : Icons.bluetooth_disabled_rounded;

    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.border),
        boxShadow: isConnected
            ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.25), blurRadius: 12)]
            : null,
      ),
      child: Icon(icon, color: iconColor, size: 22),
    );
  }
}
