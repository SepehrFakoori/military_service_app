import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class SwitchTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final ValueChanged<bool>? onChanged;
  final bool value;

  const SwitchTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.onChanged,
    this.value = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () => onChanged,
      tileColor: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.border),
      ),
      title: Text(title),
      titleTextStyle: context.textTheme.titleLarge?.copyWith(fontWeight: .w600),
      subtitle: Text(subtitle),
      subtitleTextStyle: context.textTheme.labelLarge?.copyWith(
        color: context.colors.textSecondary,
      ),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}
