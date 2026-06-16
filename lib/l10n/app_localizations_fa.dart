// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'سربازنامه';

  @override
  String get loginPersonalInfoTitle => 'اطلاعات شخصی';

  @override
  String get loginPersonalInfoSubtitle => 'نام و مشخصات پایه‌ات رو وارد کن';

  @override
  String get fullNameLabel => 'نام و نام‌خانوادگی';

  @override
  String get fullNameHint => 'علی محمدی';

  @override
  String get serviceDispatchDateLabel => 'تاریخ اعزام';

  @override
  String get serviceIncrementTitle => 'اضافه خدمت';

  @override
  String get serviceIncrementDescription => 'روزهایی که به خدمت اضافه می‌شود.';

  @override
  String get serviceDecrementTitle => 'کسری خدمت';

  @override
  String get serviceDecrementDescription => 'روزهایی که از خدمت کم می‌شود.';

  @override
  String get serviceDurationLabel => 'مدت خدمت پایه';

  @override
  String serviceDurationMonth(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    return '$countString ماه';
  }

  @override
  String get serviceDaysCountLabel => 'تعداد روز';

  @override
  String get serviceEndDateLabel => 'تاریخ پایان خدمت';

  @override
  String serviceRemainingDays(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString روز خدمت',
      zero: 'اتمام خدمت',
    );
    return '$_temp0';
  }

  @override
  String serviceDecrementDays(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString روز کسری',
      zero: 'بدون کسری',
    );
    return '$_temp0';
  }

  @override
  String get nextStepButton => 'مرحله بعدی';

  @override
  String get previousStepButton => 'بازگشت';

  @override
  String get saveButton => 'ذخیره';

  @override
  String get cancelButton => 'لغو';
}
