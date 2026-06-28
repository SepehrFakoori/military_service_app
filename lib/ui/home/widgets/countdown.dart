import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/home/widgets/countdown_card.dart';

class Countdown extends StatelessWidget {
  final Duration remainingTime;

  const Countdown({super.key, required this.remainingTime});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 16,
      children: [
        CountdownTile(
          value: remainingTime.inSeconds % 60,
          label: context.l10n.secondsLabel,
        ),
        CountdownTile(
          value: remainingTime.inMinutes % 60,
          label: context.l10n.minutesLabel,
        ),
        CountdownTile(
          value: remainingTime.inHours % 24,
          label: context.l10n.hoursLabel,
        ),
        CountdownTile(
          value: remainingTime.inDays,
          label: context.l10n.daysLabel,
        ),
      ],
    );
  }
}
