import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/domain/extensions/user_extension.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/extensions/jalali_extensions.dart';
import 'package:soldier_assistant_application/ui/home/view_models/home_state.dart';
import 'package:soldier_assistant_application/ui/home/view_models/home_view_model.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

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
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    mainAxisSize: .max,
                    children: [
                      Column(
                        mainAxisAlignment: .center,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            'خوش آمدی،',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(color: Color(0xff6b756b)),
                          ),
                          Text(
                            state.user!.fullName,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(color: Color(0xffe8ede8)),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        backgroundColor: Color(0xff2d4a2d),
                        foregroundColor: Color(0xff8a6e2e),
                        radius: 24,
                        child: Text(
                          'س',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(color: Color(0xff8a6e2e)),
                        ),
                      ),
                    ],
                  ),
                  AspectRatio(
                    aspectRatio: 1 / 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Color(0xff272d27),
                        borderRadius: .circular(20),
                        border: .all(color: Color(0xff3d443d)),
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
                                    backgroundColor: Color(0xff2d4a2d),
                                    color: Color(0xffb8963e),
                                    strokeWidth: 16,
                                    strokeCap: .round,
                                    value: state.user!.spentServiceRatio(
                                      DateTime.now(),
                                    ),
                                  ),
                                ),
                                Container(
                                  margin: .all(16),
                                  decoration: BoxDecoration(
                                    color: Color(0xff212621),
                                    shape: .circle,
                                  ),
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment: .center,
                                      crossAxisAlignment: .center,
                                      children: [
                                        Text(
                                          '${state.user!.spentServicePercentage(DateTime.now())}%',
                                          style: context.textTheme.headlineLarge
                                              ?.copyWith(fontWeight: .w700),
                                        ),
                                        Text(
                                          'پیشرفت خدمت',
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelLarge
                                              ?.copyWith(
                                                color: Color(0xff6b756b),
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          RichText(
                            textAlign: .center,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text:
                                      '${state.user!.remainingServiceDays(DateTime.now())}\n',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(
                                        color: Color(0xffe8ede8),
                                        fontWeight: .w700,
                                      ),
                                ),
                                TextSpan(
                                  text: 'روز باقی\u200Cمانده',
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(color: Color(0xff6b756b)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xff272d27),
                      borderRadius: .circular(20),
                      border: .all(color: Color(0xff8a6e2e)),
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
                  Row(
                    spacing: 16,
                    children: [
                      _CountdownTile(
                        value: state.remainingTime.inSeconds % 60,
                        label: 'ثانیه',
                      ),
                      _CountdownTile(
                        value: state.remainingTime.inMinutes % 60,
                        label: 'دقیقه',
                      ),
                      _CountdownTile(
                        value: state.remainingTime.inHours % 24,
                        label: 'ساعت',
                      ),
                      _CountdownTile(
                        value: state.remainingTime.inDays,
                        label: 'روز',
                      ),
                    ],
                  ),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CountdownTile extends StatelessWidget {
  const _CountdownTile({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xff272d27),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Color(0xff3d443d)),
        ),
        padding: EdgeInsets.all(16),
        child: RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: '$value\n',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Color(0xffe8ede8),
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextSpan(
                text: label,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: Color(0xff6b756b)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
