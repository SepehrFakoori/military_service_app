import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';

class Header extends StatelessWidget {
  final String fullName;

  const Header({super.key, required this.fullName});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      mainAxisSize: .max,
      children: [
        Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .start,
          children: [
            Text(
              context.l10n.welcomeLabel,
              style: context.textTheme.titleLarge?.copyWith(
                color: Color(0xff6b756b),
              ),
            ),
            Text(fullName, style: context.textTheme.headlineSmall),
          ],
        ),
        CircleAvatar(
          backgroundColor: context.colors.primary,
          foregroundColor: context.colors.secondary,
          radius: 24,
          child: Text(
            fullName[0],
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colors.secondary,
            ),
          ),
        ),
      ],
    );
  }
}
