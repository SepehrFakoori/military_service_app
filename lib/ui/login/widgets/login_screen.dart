import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/core/extensions/build_context_extensions.dart';
import 'package:soldier_assistant_application/ui/core/ui/app_icon.dart';
import 'package:soldier_assistant_application/ui/core/ui/app_text_form_field.dart';
import 'package:soldier_assistant_application/ui/login/widgets/switch_tile.dart';
import 'package:soldier_assistant_application/utils/app_icons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late PageController pageController;

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0, keepPage: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: context.colors.background,
        title: SmoothPageIndicator(
          controller: pageController,
          count: 4,
          axisDirection: .horizontal,
          effect: ExpandingDotsEffect(
            activeDotColor: context.colors.secondary,
            dotColor: context.colors.secondary.withValues(alpha: 0.2),
            dotHeight: 12,
            dotWidth: 12,
            paintStyle: .fill,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: PageView(
          controller: pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            UserInfoPage(pageController: pageController),
            ServiceAssignmentPage(pageController: pageController),
            ServiceDeductionsPage(pageController: pageController),
            ReviewInputsPage(pageController: pageController),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class ReviewInputsPage extends StatelessWidget {
  const ReviewInputsPage({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 24,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'تأیید اطلاعات',
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
              Text(
                'قبل از شروع، اطلاعاتت رو یه بار مرور کن',
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          ServiceDetailCard(),
          Card(
            clipBehavior: .antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(12),
              side: BorderSide(color: context.colors.border),
            ),
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ListTile(
                  minTileHeight: 48,
                  tileColor: Color(0xff1e231e),
                  title: Text(context.l10n.loginPersonalInfoTitle),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: .w600,
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text(context.l10n.fullNameLabel),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('علی محمدی'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text(context.l10n.educationLevelLabel),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text(context.l10n.educationLevelMaster),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text(context.l10n.provinceResidenceLabel),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('قزوین'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
              ],
            ),
          ),
          Card(
            clipBehavior: .antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(12),
              side: BorderSide(color: context.colors.border),
            ),
            child: ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                ListTile(
                  minTileHeight: 48,
                  tileColor: Color(0xff1e231e),
                  title: Text('اطلاعات خدمت'),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: .w600,
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text('تاریخ اعزام'),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('۱ تیر ۱۴۰۲'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text('مدت پایه'),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('۵۳۵ روز (۲۱ ماه)'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text('یگان'),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('یکان ۱۱۰ — تهران'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
                Divider(height: 1),
                ListTile(
                  minTileHeight: 48,
                  tileColor: context.colors.surface,
                  title: Text('دوره آموزشی'),
                  titleTextStyle: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                  trailing: Text('3 ماه'),
                  leadingAndTrailingTextStyle: context.textTheme.bodyMedium
                      ?.copyWith(
                        color: context.colors.textPrimary,
                        fontWeight: .w600,
                      ),
                ),
              ],
            ),
          ),
          Column(
            spacing: 8,
            children: [
              SizedBox(
                width: .infinity,
                child: FilledButton(
                  onPressed: () {
                    context.pushReplacementNamed(Routes.home.name);
                  },
                  child: Text('شروع'),
                ),
              ),
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    pageController.previousPage(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(context.l10n.previousStepButton),
                ),
              ),
            ],
          ),
          const SizedBox(height: kToolbarHeight),
        ],
      ),
    );
  }
}

class ServiceDeductionsPage extends StatelessWidget {
  const ServiceDeductionsPage({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 24,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'کسری\u200Cهای خدمت',
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
              Text(
                'کدوم موارد کسری شامل حالت می‌شه؟',
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          ListTile(
            tileColor: context.colors.success.withValues(alpha: 0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
              side: BorderSide(color: context.colors.success),
            ),
            leading: AppIcon(
              icon: AppIcons.message,
              color: context.colors.success,
            ),
            title: Text(context.l10n.serviceCompletionHint),
            titleTextStyle: context.textTheme.labelLarge?.copyWith(
              color: context.colors.success,
            ),
            titleAlignment: .center,
          ),
          Text('کسری\u200Cهای خانوادگی و اجتماعی'),
          Column(
            spacing: 8,
            children: [
              SwitchTile(
                title: 'فرزند اول',
                subtitle: 'کسری 10 روزه برای اولین فرزند',
              ),
              SwitchTile(
                title: 'فرزند دوم به بالا',
                subtitle: 'کسری ۱۵ روزه از فرزند دوم',
                value: true,
              ),
              SwitchTile(title: 'سرپرست خانوار', subtitle: 'کسری ۲۰ روزه'),
            ],
          ),
          Text('کسری\u200Cهای جغرافیایی'),
          Column(
            spacing: 8,
            children: [
              SwitchTile(
                title: 'مناطق محروم',
                subtitle: 'کسری ۱۵ روزه — خدمت در مناطق کمتر توسعه‌یافته',
                value: true,
              ),
              SwitchTile(title: 'مناطق مرزی', subtitle: 'کسری ۳۰ روزه'),
            ],
          ),
          Text('سایر'),
          SwitchTile(
            title: 'جانباز یا فرزند شهید',
            subtitle: 'کسری ویژه — وارد کردن مستندات لازم است',
            value: true,
          ),
          ListTile(
            tileColor: context.colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(12),
              side: BorderSide(color: context.colors.border),
            ),
            title: Text('جمع کسری محاسبه‌شده:'),
            titleTextStyle: context.textTheme.titleLarge?.copyWith(
              fontWeight: .w600,
            ),
            trailing: Text('−۲۵ روز'),
            leadingAndTrailingTextStyle: context.textTheme.titleLarge?.copyWith(
              color: context.colors.success,
              fontWeight: .w600,
            ),
          ),
          Column(
            spacing: 8,
            children: [
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    pageController.nextPage(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(context.l10n.nextStepButton),
                ),
              ),
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    pageController.previousPage(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(context.l10n.previousStepButton),
                ),
              ),
            ],
          ),
          const SizedBox(height: kToolbarHeight),
        ],
      ),
    );
  }
}

class ServiceAssignmentPage extends StatelessWidget {
  const ServiceAssignmentPage({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: .start,
        spacing: 24,
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                context.l10n.serviceInfoTitle,
                style: context.textTheme.headlineSmall?.copyWith(
                  color: context.colors.textPrimary,
                ),
              ),
              Text(
                context.l10n.serviceInfoSubtitle,
                style: context.textTheme.labelLarge?.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
          AppTextFormField.optional(
            labelText: context.l10n.serviceDispatchDateLabel,
            initialValue: '17 تیر 1405',
            onTap: () {
              showModalBottomSheet<String>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                builder: (context) {
                  return PersianCalendarDatePicker(
                    initialDate: Jalali.now(),
                    firstDate: Jalali.now().addYears(-1),
                    lastDate: Jalali.now().addYears(1),
                    onDateChanged: (value) {},
                    holidayConfig: PersianHolidayConfig(
                      weekendDays: {6},
                      holidayColor: context.colors.textSecondary,
                    ),
                    currentDate: Jalali.now(),
                    initialCalendarMode: .day,
                  );
                },
              );
            },
          ),
          AppTextFormField(
            labelText: context.l10n.unitLabel,
            hintText: 'علی محمدی',
            textInputAction: .next,
            textInputType: .text,
          ),
          AppTextFormField.optional(
            labelText: context.l10n.provinceDutyLabel,
            initialValue: 'تهران',
            onTap: () {
              showModalBottomSheet<String>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                builder: (context) {
                  final List<String> provinces = [
                    'آذربایجان شرقی',
                    'آذربایجان غربی',
                    'اردبیل',
                    'اصفهان',
                    'البرز',
                    'ایلام',
                    'بوشهر',
                    'تهران',
                    'چهارمحال و بختیاری',
                    'خراسان جنوبی',
                    'خراسان رضوی',
                    'خراسان شمالی',
                    'خوزستان',
                    'زنجان',
                    'سمنان',
                    'سیستان و بلوچستان',
                    'فارس',
                    'قزوین',
                    'قم',
                    'کردستان',
                    'کرمان',
                    'کرمانشاه',
                    'کهگیلویه و بویراحمد',
                    'گلستان',
                    'گیلان',
                    'لرستان',
                    'مازندران',
                    'مرکزی',
                    'هرمزگان',
                    'همدان',
                    'یزد',
                  ];

                  return ListView.separated(
                    itemCount: provinces.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          provinces[index],
                          textAlign: TextAlign.center,
                        ),
                        onTap: () {
                          Navigator.pop(context, provinces[index]);
                        },
                      );
                    },
                    separatorBuilder: (_, _) => const Divider(height: 1),
                  );
                },
              );
            },
          ),
          Column(
            spacing: 8,
            children: [
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    pageController.nextPage(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(context.l10n.nextStepButton),
                ),
              ),
              SizedBox(
                width: .infinity,
                child: OutlinedButton(
                  onPressed: () {
                    pageController.previousPage(
                      duration: Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Text(context.l10n.previousStepButton),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class UserInfoPage extends StatelessWidget {
  const UserInfoPage({super.key, required this.pageController});

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
          ),
          AppTextFormField(
            labelText: context.l10n.nationalIdLabel,
            hintText: '0123456789',
            textInputAction: .next,
            textInputType: .numberWithOptions(decimal: false, signed: false),
          ),
          AppTextFormField(
            labelText: context.l10n.emergencyPhoneLabel,
            hintText: '09121234567',
            textInputAction: .done,
            textInputType: .phone,
          ),
          AppTextFormField.optional(
            labelText: context.l10n.educationLevelLabel,
            initialValue: context.l10n.educationLevelMaster,
            onTap: () {
              showModalBottomSheet(
                context: context,
                isDismissible: true,
                isScrollControlled: false,
                useSafeArea: true,
                builder: (context) {
                  final List<String> degrees = [
                    context.l10n.educationLevelBelowDiploma,
                    context.l10n.educationLevelDiploma,
                    context.l10n.educationLevelAssociate,
                    context.l10n.educationLevelBachelor,
                    context.l10n.educationLevelMaster,
                    context.l10n.educationLevelDoctorate,
                    context.l10n.educationLevelSeminary,
                  ];

                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => ListTile(
                      onTap: () {
                        Navigator.pop(context, degrees[index]);
                      },
                      title: Text(degrees[index], textAlign: .center),
                      titleTextStyle: context.textTheme.titleMedium,
                    ),
                    separatorBuilder: (context, index) => Divider(height: 1),
                    itemCount: degrees.length,
                  );
                },
              );
            },
          ),
          AppTextFormField.optional(
            labelText: context.l10n.provinceResidenceLabel,
            initialValue: 'تهران',
            onTap: () {
              showModalBottomSheet<String>(
                context: context,
                useSafeArea: true,
                isScrollControlled: true,
                builder: (context) {
                  final List<String> provinces = [
                    'آذربایجان شرقی',
                    'آذربایجان غربی',
                    'اردبیل',
                    'اصفهان',
                    'البرز',
                    'ایلام',
                    'بوشهر',
                    'تهران',
                    'چهارمحال و بختیاری',
                    'خراسان جنوبی',
                    'خراسان رضوی',
                    'خراسان شمالی',
                    'خوزستان',
                    'زنجان',
                    'سمنان',
                    'سیستان و بلوچستان',
                    'فارس',
                    'قزوین',
                    'قم',
                    'کردستان',
                    'کرمان',
                    'کرمانشاه',
                    'کهگیلویه و بویراحمد',
                    'گلستان',
                    'گیلان',
                    'لرستان',
                    'مازندران',
                    'مرکزی',
                    'هرمزگان',
                    'همدان',
                    'یزد',
                  ];

                  return ListView.separated(
                    itemCount: provinces.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(
                          provinces[index],
                          textAlign: TextAlign.center,
                        ),
                        onTap: () {
                          Navigator.pop(context, provinces[index]);
                        },
                      );
                    },
                    separatorBuilder: (_, _) => const Divider(height: 1),
                  );
                },
              );
            },
          ),
          ListTile(
            tileColor: context.colors.warning.withValues(alpha: 0.2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(12),
              side: BorderSide(color: context.colors.warning),
            ),
            leading: AppIcon(
              icon: AppIcons.message,
              color: context.colors.warning,
            ),
            title: Text(context.l10n.loginPrivacyNote),
            titleTextStyle: context.textTheme.labelLarge?.copyWith(
              color: context.colors.warning,
            ),
            titleAlignment: .center,
          ),
          SizedBox(
            width: .infinity,
            child: OutlinedButton(
              onPressed: () {
                pageController.nextPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              },
              child: Text(context.l10n.nextStepButton),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceDetailCard extends StatelessWidget {
  const ServiceDetailCard({super.key});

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
                '15 فروردین 1404',
                style: context.textTheme.headlineMedium?.copyWith(
                  color: context.colors.secondary,
                ),
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: context.l10n.serviceRemainingDays(210)),
                    WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(text: context.l10n.serviceDecrementDays(0)),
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
