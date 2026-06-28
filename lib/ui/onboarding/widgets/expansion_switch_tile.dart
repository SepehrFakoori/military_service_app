import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/ui/app_text_form_field.dart';

class ExpansionSwitchTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onExpansionChanged;
  final ValueChanged<String>? onChanged;

  const ExpansionSwitchTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.value,
    this.onExpansionChanged,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        title,
        style: context.textTheme.titleLarge?.copyWith(fontWeight: .w600),
      ),
      subtitle: Text(
        subtitle,
        style: context.textTheme.labelLarge?.copyWith(
          color: context.colors.textSecondary,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.border),
      ),
      collapsedShape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.border),
      ),
      backgroundColor: context.colors.surface,
      collapsedBackgroundColor: context.colors.surface,
      trailing: Switch(value: value, onChanged: null),
      clipBehavior: .antiAlias,
      expansionAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 500),
        reverseCurve: Curves.easeInOut,
        reverseDuration: Duration(milliseconds: 500),
      ),
      onExpansionChanged: onExpansionChanged,
      initiallyExpanded: false,
      childrenPadding: .only(top: 16),
      children: [
        AppTextFormField(
          labelText: context.l10n.serviceDaysCountLabel,
          initialValue: '0',
          onChanged: onChanged,
        ),
      ],
    );
  }
}
