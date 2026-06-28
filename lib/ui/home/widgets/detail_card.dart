import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class DetailCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const DetailCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: .center,
      text: TextSpan(
        children: [
          TextSpan(
            text: '$title\n',
            style: context.textTheme.displayMedium?.copyWith(fontWeight: .w700),
          ),
          TextSpan(
            text: subtitle,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
      maxLines: 2,
      overflow: .ellipsis,
    );
  }
}
