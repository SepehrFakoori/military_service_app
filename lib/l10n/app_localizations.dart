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

  /// No description provided for @onBoardingSubtitle.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات خدمت خود را وارد کنید'**
  String get onBoardingSubtitle;

  /// No description provided for @onBoardingPersonalInfoLabel.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات فردی'**
  String get onBoardingPersonalInfoLabel;

  /// No description provided for @onBoardingServiceInfoLabel.
  ///
  /// In fa, this message translates to:
  /// **'اطلاعات خدمت'**
  String get onBoardingServiceInfoLabel;

  /// No description provided for @onBoardingExtraAndReductionInfoLabel.
  ///
  /// In fa, this message translates to:
  /// **'اضافه خدمت و کسری'**
  String get onBoardingExtraAndReductionInfoLabel;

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

  /// No description provided for @serviceDispatchDateLabel.
  ///
  /// In fa, this message translates to:
  /// **'تاریخ اعزام'**
  String get serviceDispatchDateLabel;

  /// No description provided for @serviceIncrementTitle.
  ///
  /// In fa, this message translates to:
  /// **'اضافه خدمت'**
  String get serviceIncrementTitle;

  /// No description provided for @serviceIncrementDescription.
  ///
  /// In fa, this message translates to:
  /// **'روزهایی که به خدمت اضافه می‌شود.'**
  String get serviceIncrementDescription;

  /// No description provided for @serviceDecrementTitle.
  ///
  /// In fa, this message translates to:
  /// **'کسری خدمت'**
  String get serviceDecrementTitle;

  /// No description provided for @serviceDecrementDescription.
  ///
  /// In fa, this message translates to:
  /// **'روزهایی که از خدمت کم می‌شود.'**
  String get serviceDecrementDescription;

  /// No description provided for @serviceDurationLabel.
  ///
  /// In fa, this message translates to:
  /// **'مدت خدمت پایه'**
  String get serviceDurationLabel;

  /// Service duration months
  ///
  /// In fa, this message translates to:
  /// **'{count} ماه'**
  String serviceDurationMonth(num count);

  /// No description provided for @serviceDaysCountLabel.
  ///
  /// In fa, this message translates to:
  /// **'تعداد روز'**
  String get serviceDaysCountLabel;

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

  /// No description provided for @serviceProgressLabel.
  ///
  /// In fa, this message translates to:
  /// **'پیشرفت خدمت'**
  String get serviceProgressLabel;

  /// No description provided for @remainingDaysLabel.
  ///
  /// In fa, this message translates to:
  /// **'روز باقی‌مانده'**
  String get remainingDaysLabel;

  /// No description provided for @spentDaysLabel.
  ///
  /// In fa, this message translates to:
  /// **'روز سپری شده'**
  String get spentDaysLabel;

  /// No description provided for @secondsLabel.
  ///
  /// In fa, this message translates to:
  /// **'ثانیه'**
  String get secondsLabel;

  /// No description provided for @minutesLabel.
  ///
  /// In fa, this message translates to:
  /// **'دقیقه'**
  String get minutesLabel;

  /// No description provided for @hoursLabel.
  ///
  /// In fa, this message translates to:
  /// **'ساعت'**
  String get hoursLabel;

  /// No description provided for @daysLabel.
  ///
  /// In fa, this message translates to:
  /// **'روز'**
  String get daysLabel;

  /// No description provided for @welcomeLabel.
  ///
  /// In fa, this message translates to:
  /// **'خوش آمدید،'**
  String get welcomeLabel;

  /// No description provided for @editButton.
  ///
  /// In fa, this message translates to:
  /// **'ویرایش'**
  String get editButton;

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

  /// No description provided for @saveButton.
  ///
  /// In fa, this message translates to:
  /// **'ذخیره'**
  String get saveButton;

  /// No description provided for @cancelButton.
  ///
  /// In fa, this message translates to:
  /// **'لغو'**
  String get cancelButton;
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
