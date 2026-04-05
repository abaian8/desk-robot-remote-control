import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

/// A single pressable direction button with animated press feedback and haptics.
///
/// Fires [onPressed] on finger-down and [onReleased] on finger-up/cancel,
/// making it suitable for both tap and hold-to-move interactions later.
class DirectionButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final VoidCallback? onReleased;

  const DirectionButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.onReleased,
  });

  @override
  State<DirectionButton> createState() => _DirectionButtonState();
}

class _DirectionButtonState extends State<DirectionButton> {
  bool _isPressed = false;

  void _handleDown(TapDownDetails _) {
    HapticFeedback.lightImpact();
    setState(() => _isPressed = true);
    widget.onPressed?.call();
  }

  void _handleUp(TapUpDetails _) {
    setState(() => _isPressed = false);
    widget.onReleased?.call();
  }

  void _handleCancel() {
    setState(() => _isPressed = false);
    widget.onReleased?.call();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _handleDown,
      onTapUp: _handleUp,
      onTapCancel: _handleCancel,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 80),
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: _isPressed
              ? AppColors.primary.withValues(alpha: 0.85)
              : AppColors.surfaceElevated,
          border: Border.all(
            color: _isPressed ? AppColors.primary : AppColors.borderBright,
            width: 1.5,
          ),
          boxShadow: _isPressed
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.45),
                    blurRadius: 22,
                    spreadRadius: 2,
                  ),
                ]
              : const [],
        ),
        child: Icon(
          widget.icon,
          color: _isPressed ? AppColors.textPrimary : AppColors.textSecondary,
          size: 30,
        ),
      ),
    );
  }
}
