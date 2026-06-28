import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/extensions/jalali_extensions.dart';
import 'package:soldier_assistant_application/ui/core/ui/app_text_form_field.dart';
import 'package:soldier_assistant_application/ui/onboarding/view_models/on_boarding_state.dart';
import 'package:soldier_assistant_application/ui/onboarding/view_models/on_boarding_view_model.dart';
import 'package:soldier_assistant_application/ui/onboarding/widgets/date_picker_sheet.dart';
import 'package:soldier_assistant_application/ui/onboarding/widgets/duration_tile.dart';
import 'package:soldier_assistant_application/ui/onboarding/widgets/expansion_switch_tile.dart';
import 'package:soldier_assistant_application/ui/onboarding/widgets/header.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final OnBoardingState state = ref.watch(onBoardingViewModelProvider);
    final OnBoardingViewModel viewModel = ref.read(
      onBoardingViewModelProvider.notifier,
    );

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 16,
              children: [
                Header(),
                Text(
                  context.l10n.onBoardingPersonalInfoLabel,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                AppTextFormField(
                  labelText: context.l10n.fullNameLabel,
                  hintText: context.l10n.fullNameHint,
                  textInputAction: .next,
                  textInputType: .text,
                  onChanged: viewModel.updateFullName,
                ),
                Divider(height: 1),
                Text(
                  context.l10n.onBoardingServiceInfoLabel,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                AppTextFormField.optional(
                  labelText: context.l10n.serviceDispatchDateLabel,
                  controller: TextEditingController(
                    text: Jalali.fromDateTime(
                      state.enlistmentDate,
                    ).formatYMDDate(),
                  ),
                  onTap: () async {
                    Jalali? date = await showModalBottomSheet<Jalali>(
                      context: context,
                      useSafeArea: true,
                      isScrollControlled: true,
                      builder: (context) {
                        return DatePickerSheet(
                          jDateTime: Jalali.fromDateTime(state.enlistmentDate),
                        );
                      },
                    );
                    viewModel.updateEnlistmentDate(
                      date?.toDateTime().toString(),
                    );
                  },
                ),
                DurationTile(
                  durationMonths: state.durationMonths,
                  onPressedAdd: () =>
                      viewModel.updateDurationMonths(state.durationMonths + 1),
                  onPressedRemove: () =>
                      viewModel.updateDurationMonths(state.durationMonths - 1),
                ),
                Divider(height: 1),
                Text(
                  context.l10n.onBoardingExtraAndReductionInfoLabel,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                ExpansionSwitchTile(
                  title: context.l10n.serviceIncrementTitle,
                  subtitle: context.l10n.serviceIncrementDescription,
                  value: state.hasExtraServiceDays,
                  onExpansionChanged: viewModel.toggleHasExtraServiceDays,
                  onChanged: viewModel.updateExtraServiceDays,
                ),
                ExpansionSwitchTile(
                  title: context.l10n.serviceDecrementTitle,
                  subtitle: context.l10n.serviceDecrementDescription,
                  value: state.hasReductionDays,
                  onExpansionChanged: viewModel.toggleHasReductionDays,
                  onChanged: viewModel.updateReductionDays,
                ),
                SizedBox(
                  width: .infinity,
                  child: FilledButton(
                    onPressed: state.fullName != ''
                        ? () {
                            viewModel.saveServiceRecord();
                            context.pushReplacementNamed(Routes.home.name);
                          }
                        : null,
                    child: Text(context.l10n.saveButton),
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
