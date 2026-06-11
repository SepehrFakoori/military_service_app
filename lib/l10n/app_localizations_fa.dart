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
  String get nationalIdLabel => 'کد ملی';

  @override
  String get emergencyPhoneLabel => 'شماره تماس اضطراری';

  @override
  String get educationLevelLabel => 'آخرین مدرک تحصیلی';

  @override
  String get educationLevelBelowDiploma => 'زیر دیپلم';

  @override
  String get educationLevelDiploma => 'دیپلم';

  @override
  String get educationLevelAssociate => 'کاردانی';

  @override
  String get educationLevelBachelor => 'کارشناسی';

  @override
  String get educationLevelMaster => 'کارشناسی ارشد';

  @override
  String get educationLevelDoctorate => 'دکتری';

  @override
  String get educationLevelSeminary => 'حوزوی';

  @override
  String get provinceResidenceLabel => 'استان محل سکونت';

  @override
  String get loginPrivacyNote =>
      'اطلاعات شخصی شما فقط برای شخصی‌سازی اپ استفاده می‌شه و هیچ‌جا ارسال نمی‌شه.';

  @override
  String get serviceInfoTitle => 'تاریخ اعزام و یکان';

  @override
  String get serviceInfoSubtitle =>
      'تاریخ شروع خدمتت و محل استقرارت رو وارد کن';

  @override
  String get serviceDispatchDateLabel => 'تاریخ اعزام';

  @override
  String get unitLabel => 'یگان / پادگان';

  @override
  String get provinceDutyLabel => 'استان محل خدمت';

  @override
  String get serviceCompletionHint =>
      'با انتخاب موارد مشمول، تاریخ دقیق پایان خدمتت محاسبه می‌شه.';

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
}
