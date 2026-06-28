import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/domain/extensions/user_extension.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/extensions/jalali_extensions.dart';
import 'package:soldier_assistant_application/ui/home/view_models/home_state.dart';
import 'package:soldier_assistant_application/ui/home/view_models/home_view_model.dart';
import 'package:soldier_assistant_application/ui/home/widgets/countdown.dart';
import 'package:soldier_assistant_application/ui/home/widgets/header.dart';
import 'package:soldier_assistant_application/ui/home/widgets/service_progress_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final HomeState state = ref.watch(homeViewModelProvider);
    final HomeViewModel viewModel = ref.read(homeViewModelProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 16,
              children: [
                if (state.status == .loading) ...{
                  const CircularProgressIndicator(),
                },
                if (state.status == .error || state.user == null) ...{
                  const SizedBox(),
                },
                if (state.status == .loaded) ...{
                  Header(fullName: state.user!.fullName),
                  ServiceProgressCard(
                    spentServiceRatio: state.user!.spentServiceRatio(.now()),
                    spentServicePercentage: state.user!.spentServicePercentage(
                      .now(),
                    ),
                    remainingDays: state.user!.remainingServiceDays(.now()),
                    spentDays: state.user!.spentServiceDays(.now()),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: context.colors.surface,
                      borderRadius: .circular(20),
                      border: .all(color: context.colors.border),
                    ),
                    margin: .zero,
                    padding: .all(24),
                    alignment: .topStart,
                    child: Row(
                      mainAxisAlignment: .spaceBetween,
                      children: [
                        Column(
                          spacing: 16,
                          children: [
                            RichText(
                              textAlign: .start,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'تاریخ اعزام:\n',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  TextSpan(
                                    text: Jalali.fromDateTime(
                                      state.user!.enlistmentDate,
                                    ).formatYMDDate(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: context.colors.textSecondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            RichText(
                              textAlign: .start,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'تاریخ ترخیص:\n',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  TextSpan(
                                    text: Jalali.fromDateTime(
                                      state.user!.dischargeDate,
                                    ).formatYMDDate(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: context.colors.textSecondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        Column(
                          spacing: 16,
                          children: [
                            RichText(
                              textAlign: .start,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'اضافه خدمت:\n',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  TextSpan(
                                    text: state.user!.extraServiceDays
                                        .toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: context.colors.textSecondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            RichText(
                              textAlign: .start,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'کسری خدمت:\n',
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  TextSpan(
                                    text: state.user!.reductionDays.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: context.colors.textSecondary,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Countdown(remainingTime: state.remainingTime),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}
