import 'package:flutter/material.dart';
import '../models/direction.dart';
import '../theme/app_colors.dart';
import 'direction_button.dart';

/// D-pad widget that emits [onDirectionPressed] / [onDirectionReleased]
/// events. The callbacks receive the [Direction] so the caller can map
/// them to BLE commands without knowing anything about the button layout.
class DirectionalPad extends StatelessWidget {
  final void Function(Direction) onDirectionPressed;
  final void Function(Direction) onDirectionReleased;

  const DirectionalPad({
    super.key,
    required this.onDirectionPressed,
    required this.onDirectionReleased,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SectionLabel(icon: Icons.gamepad_outlined, label: 'MOVEMENT'),
          const SizedBox(height: 16),
          _button(Direction.up, Icons.arrow_upward_rounded),
          const SizedBox(height: 8),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _button(Direction.left, Icons.arrow_back_rounded),
              const SizedBox(width: 8),
              const _DPadCenter(),
              const SizedBox(width: 8),
              _button(Direction.right, Icons.arrow_forward_rounded),
            ],
          ),
          const SizedBox(height: 8),
          _button(Direction.down, Icons.arrow_downward_rounded),
        ],
      ),
    );
  }

  DirectionButton _button(Direction direction, IconData icon) {
    return DirectionButton(
      icon: icon,
      onPressed: () => onDirectionPressed(direction),
      onReleased: () => onDirectionReleased(direction),
    );
  }
}

/// The inert center piece of the D-pad cross.
class _DPadCenter extends StatelessWidget {
  const _DPadCenter();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.background,
        border: Border.all(color: AppColors.border, width: 1.5),
      ),
      child: const Icon(
        Icons.radio_button_unchecked_rounded,
        color: AppColors.borderBright,
        size: 22,
      ),
    );
  }
}

/// Reusable small label with an icon, used as a section title.
class _SectionLabel extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SectionLabel({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.textMuted),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11,
            letterSpacing: 2,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
