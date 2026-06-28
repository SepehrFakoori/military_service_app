import 'package:flutter/material.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/home/widgets/detail_card.dart';

class ServiceProgressCard extends StatelessWidget {
  final double spentServiceRatio;
  final int spentServicePercentage;
  final int remainingDays;
  final int spentDays;

  const ServiceProgressCard({
    super.key,
    required this.spentServiceRatio,
    required this.spentServicePercentage,
    required this.remainingDays,
    required this.spentDays,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1 / 1,
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: .circular(20),
          border: .all(color: context.colors.border),
        ),
        margin: .zero,
        padding: .all(24),
        child: Column(
          spacing: 16,
          children: [
            Expanded(
              child: Stack(
                alignment: .center,
                children: [
                  AspectRatio(
                    aspectRatio: 1 / 1,
                    child: CircularProgressIndicator(
                      backgroundColor: context.colors.primary,
                      color: context.colors.secondary,
                      strokeWidth: 16,
                      strokeCap: .round,
                      value: spentServiceRatio,
                    ),
                  ),
                  Container(
                    margin: .all(16),
                    decoration: BoxDecoration(
                      color: context.colors.surfaceVariant,
                      shape: .circle,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .center,
                        children: [
                          Text(
                            '$spentServicePercentage%',
                            style: context.textTheme.headlineLarge?.copyWith(
                              fontWeight: .w700,
                            ),
                          ),
                          Text(
                            context.l10n.serviceProgressLabel,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: context.colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            IntrinsicHeight(
              child: Row(
                mainAxisAlignment: .center,
                spacing: 16,
                children: [
                  DetailCard(
                    title: remainingDays.toString(),
                    subtitle: context.l10n.remainingDaysLabel,
                  ),
                  VerticalDivider(),
                  DetailCard(
                    title: spentDays.toString(),
                    subtitle: context.l10n.spentDaysLabel,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
