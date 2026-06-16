import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/extensions/jalali_extensions.dart';
import 'package:soldier_assistant_application/ui/core/ui/app_text_form_field.dart';
import 'package:soldier_assistant_application/ui/onboarding/view_models/login_state.dart';
import 'package:soldier_assistant_application/ui/onboarding/view_models/login_view_model.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LoginState state = ref.watch(loginViewModelProvider);
    final LoginViewModel viewModel = ref.read(loginViewModelProvider.notifier);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: .start,
              spacing: 24,
              children: [
                Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      context.l10n.loginPersonalInfoTitle,
                      style: context.textTheme.headlineSmall?.copyWith(
                        color: context.colors.textPrimary,
                      ),
                    ),
                    Text(
                      context.l10n.loginPersonalInfoSubtitle,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: context.colors.textSecondary,
                      ),
                    ),
                  ],
                ),
                AppTextFormField(
                  labelText: context.l10n.fullNameLabel,
                  hintText: context.l10n.fullNameHint,
                  textInputAction: .next,
                  textInputType: .text,
                  onChanged: viewModel.updateFullName,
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
                SwitchExpansionTile(
                  title: context.l10n.serviceIncrementTitle,
                  subtitle: context.l10n.serviceIncrementDescription,
                  value: state.hasExtraServiceDays,
                  onExpansionChanged: viewModel.toggleHasExtraServiceDays,
                  onChanged: viewModel.updateExtraServiceDays,
                ),
                SwitchExpansionTile(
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DurationTile extends StatelessWidget {
  const DurationTile({
    super.key,
    required this.durationMonths,
    this.onPressedAdd,
    this.onPressedRemove,
  });

  final int durationMonths;
  final VoidCallback? onPressedAdd;
  final VoidCallback? onPressedRemove;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(context.l10n.serviceDurationLabel),
      tileColor: context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.border),
      ),
      titleTextStyle: context.textTheme.titleLarge?.copyWith(fontWeight: .w600),
      subtitle: Text(context.l10n.serviceDurationMonth(durationMonths)),
      subtitleTextStyle: context.textTheme.headlineSmall?.copyWith(
        fontWeight: .w700,
        color: context.colors.secondary,
      ),
      trailing: IntrinsicWidth(
        child: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            IconButton(
              onPressed: onPressedRemove,
              icon: Icon(Icons.remove_rounded),
            ),
            IconButton(onPressed: onPressedAdd, icon: Icon(Icons.add_rounded)),
          ],
        ),
      ),
    );
  }
}

class DatePickerSheet extends StatefulWidget {
  final Jalali jDateTime;

  const DatePickerSheet({super.key, required this.jDateTime});

  @override
  State<DatePickerSheet> createState() => _DatePickerSheetState();
}

class _DatePickerSheetState extends State<DatePickerSheet> {
  late Jalali selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.jDateTime;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      mainAxisSize: .min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            selectedDate.formatYMDDate(),
            style: context.textTheme.headlineSmall,
          ),
        ),
        PersianCalendarDatePicker(
          initialDate: widget.jDateTime,
          firstDate: selectedDate.addYears(-5),
          lastDate: selectedDate.addYears(5),
          holidayConfig: PersianHolidayConfig(
            weekendDays: {6},
            holidayColor: context.colors.textSecondary,
          ),
          currentDate: Jalali.now(),
          initialCalendarMode: .day,
          onDateChanged: (Jalali value) {
            setState(() {
              selectedDate = value;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
          child: Row(
            spacing: 16,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.pop(widget.jDateTime),
                  child: Text(context.l10n.cancelButton),
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: () => context.pop(selectedDate),
                  child: Text(context.l10n.saveButton),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class SwitchExpansionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool>? onExpansionChanged;
  final ValueChanged<String>? onChanged;

  const SwitchExpansionTile({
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

class ServiceDetailCard extends StatelessWidget {
  final int totalServiceDays;
  final int decrementDays;
  final Jalali duoDate;

  const ServiceDetailCard({
    super.key,
    required this.totalServiceDays,
    required this.decrementDays,
    required this.duoDate,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: context.colors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(12),
        side: BorderSide(color: context.colors.success),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            spacing: 16,
            children: [
              Text(
                context.l10n.serviceEndDateLabel,
                style: context.textTheme.bodyMedium,
              ),
              Text(
                duoDate.formatShortDate(),
                style: context.textTheme.headlineMedium?.copyWith(
                  color: context.colors.secondary,
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: context.l10n.serviceRemainingDays(totalServiceDays),
                    ),
                    WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(
                      text: context.l10n.serviceDecrementDays(decrementDays),
                    ),
                  ],
                  style: context.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
