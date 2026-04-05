import 'package:flutter/material.dart';
import '../models/direction.dart';
import '../widgets/directional_pad.dart';
import '../widgets/message_panel.dart';
import '../widgets/robot_header.dart';

/// The main (and only) screen of the app.
///
/// All BT logic will live here later — this screen receives direction events
/// from [DirectionalPad] and message events from [MessagePanel] and will
/// translate them into BLE commands.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // TODO: Replace with actual BLE calls when Bluetooth is wired up.
  void _onDirectionPressed(Direction direction) {
    debugPrint('[BLE] → press: ${direction.name}');
  }

  void _onDirectionReleased(Direction direction) {
    debugPrint('[BLE] → release: ${direction.name}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const RobotHeader(),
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
  }
}
