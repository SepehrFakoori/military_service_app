import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_fa.dart' deferred as app_localizations_fa;

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('fa')];

  /// No description provided for @appName.
  ///
  /// In fa, this message translates to:
  /// **'سربازنامه'**
  String get appName;

  /// No description provided for @loginPersonalInfoTitle.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات شخصی'**
  String get loginPersonalInfoTitle;

  /// No description provided for @loginPersonalInfoSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'نام و مشخصات پایه‌ات رو وارد کن'**
  String get loginPersonalInfoSubtitle;

  /// No description provided for @fullNameLabel.
  ///
  /// In fa, this message translates to:
  /// **'نام و نام‌خانوادگی'**
  String get fullNameLabel;

  /// No description provided for @fullNameHint.
  ///
  /// In fa, this message translates to:
  /// **'علی محمدی'**
  String get fullNameHint;

  /// No description provided for @nationalIdLabel.
  ///
  /// In fa, this message translates to:
  /// **'کد ملی'**
  String get nationalIdLabel;

  /// No description provided for @emergencyPhoneLabel.
  ///
  /// In fa, this message translates to:
  /// **'شماره تماس اضطراری'**
  String get emergencyPhoneLabel;

  /// No description provided for @educationLevelLabel.
  ///
  /// In fa, this message translates to:
  /// **'آخرین مدرک تحصیلی'**
  String get educationLevelLabel;

  /// No description provided for @educationLevelBelowDiploma.
  ///
  /// In fa, this message translates to:
  /// **'زیر دیپلم'**
  String get educationLevelBelowDiploma;

  /// No description provided for @educationLevelDiploma.
  ///
  /// In fa, this message translates to:
  /// **'دیپلم'**
  String get educationLevelDiploma;

  /// No description provided for @educationLevelAssociate.
  ///
  /// In fa, this message translates to:
  /// **'کاردانی'**
  String get educationLevelAssociate;

  /// No description provided for @educationLevelBachelor.
  ///
  /// In fa, this message translates to:
  /// **'کارشناسی'**
  String get educationLevelBachelor;

  /// No description provided for @educationLevelMaster.
  ///
  /// In fa, this message translates to:
  /// **'کارشناسی ارشد'**
  String get educationLevelMaster;

  /// No description provided for @educationLevelDoctorate.
  ///
  /// In fa, this message translates to:
  /// **'دکتری'**
  String get educationLevelDoctorate;

  /// No description provided for @educationLevelSeminary.
  ///
  /// In fa, this message translates to:
  /// **'حوزوی'**
  String get educationLevelSeminary;

  /// No description provided for @provinceResidenceLabel.
  ///
  /// In fa, this message translates to:
  /// **'استان محل سکونت'**
  String get provinceResidenceLabel;

  /// No description provided for @loginPrivacyNote.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات شخصی شما فقط برای شخصی‌سازی اپ استفاده می‌شه و هیچ‌جا ارسال نمی‌شه.'**
  String get loginPrivacyNote;

  /// No description provided for @serviceInfoTitle.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ اعزام و یکان'**
  String get serviceInfoTitle;

  /// No description provided for @serviceInfoSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ شروع خدمتت و محل استقرارت رو وارد کن'**
  String get serviceInfoSubtitle;

  /// No description provided for @serviceDispatchDateLabel.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ اعزام'**
  String get serviceDispatchDateLabel;

  /// No description provided for @unitLabel.
  ///
  /// In fa, this message translates to:
  /// **'یگان / پادگان'**
  String get unitLabel;

  /// No description provided for @provinceDutyLabel.
  ///
  /// In fa, this message translates to:
  /// **'استان محل خدمت'**
  String get provinceDutyLabel;

  /// No description provided for @serviceCompletionHint.
  ///
  /// In fa, this message translates to:
  /// **'با انتخاب موارد مشمول، تاریخ دقیق پایان خدمتت محاسبه می‌شه.'**
  String get serviceCompletionHint;

  /// No description provided for @serviceEndDateLabel.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ پایان خدمت'**
  String get serviceEndDateLabel;

  /// Remaining service days
  ///
  /// In fa, this message translates to:
  /// **'{count, plural, =0{اتمام خدمت} other{{count} روز خدمت}}'**
  String serviceRemainingDays(num count);

  /// Service deduction days
  ///
  /// In fa, this message translates to:
  /// **'{count, plural, =0{بدون کسری} other{{count} روز کسری}}'**
  String serviceDecrementDays(num count);

  /// No description provided for @nextStepButton.
  ///
  /// In fa, this message translates to:
  /// **'مرحله بعدی'**
  String get nextStepButton;

  /// No description provided for @previousStepButton.
  ///
  /// In fa, this message translates to:
  /// **'بازگشت'**
  String get previousStepButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return lookupAppLocalizations(locale);
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['fa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

Future<AppLocalizations> lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'fa':
      return app_localizations_fa.loadLibrary().then(
        (dynamic _) => app_localizations_fa.AppLocalizationsFa(),
      );
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
