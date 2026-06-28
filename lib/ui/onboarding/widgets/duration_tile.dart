import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class DurationTile extends StatelessWidget {
  const DurationTile({
    super.key,
    required this.durationMonths,
    this.onPressedAdd,
    this.onPressedRemove,
  });

  final int durationMonths;
  final VoidCallback? onPressedAdd;
  final VoidCallback? onPressedRemove;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(context.l10n.serviceDurationLabel),
      tileColor: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.border),
      ),
      titleTextStyle: context.textTheme.titleLarge?.copyWith(fontWeight: .w600),
      subtitle: Text(context.l10n.serviceDurationMonth(durationMonths)),
      subtitleTextStyle: context.textTheme.headlineSmall?.copyWith(
        fontWeight: .w700,
        color: context.colors.secondary,
      ),
      trailing: IntrinsicWidth(
        child: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            IconButton(
              onPressed: onPressedRemove,
              icon: Icon(Icons.remove_rounded),
            ),
            IconButton(onPressed: onPressedAdd, icon: Icon(Icons.add_rounded)),
          ],
        ),
      ),
    );
  }
}
