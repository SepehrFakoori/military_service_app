import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/extensions/jalali_extensions.dart';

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
