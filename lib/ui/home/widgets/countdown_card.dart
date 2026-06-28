import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class CountdownTile extends StatelessWidget {
  final int value;
  final String label;

  const CountdownTile({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: context.colors.secondary),
        ),
        padding: EdgeInsets.all(16),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: '$value\n',
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colors.secondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextSpan(
                text: label,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          maxLines: 2,
          overflow: .ellipsis,
        ),
      ),
    );
  }
}
