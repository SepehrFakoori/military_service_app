import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .center,
      mainAxisSize: .max,
      children: [
        Column(
          crossAxisAlignment: .center,
          spacing: 8,
          children: [
            ClipRRect(
              borderRadius: .circular(12),
              child: Image.asset(
                'assets/images/soldier.png',
                height: 75,
                width: 75,
              ),
            ),
            Text(
              context.l10n.appName,
              style: context.textTheme.headlineSmall?.copyWith(
                color: context.colors.textPrimary,
                fontWeight: .w700,
              ),
            ),
            Text(
              context.l10n.onBoardingSubtitle,
              style: context.textTheme.labelLarge?.copyWith(
                color: context.colors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
