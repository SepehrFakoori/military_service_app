import 'package:soldier_assistant_application/domain/models/user.dart';

extension UserExtension on User {
  int spentServiceDays(DateTime now) => now.difference(enlistmentDate).inDays;

  int remainingServiceDays(DateTime now) =>
      totalServiceDays - spentServiceDays(now);

  double spentServiceRatio(DateTime now) =>
      (spentServiceDays(now) / totalServiceDays).toDouble();

  int spentServicePercentage(DateTime now) =>
      ((spentServiceDays(now) / totalServiceDays) * 100).ceil();

  int remainingServicePercentage(DateTime now) =>
      ((remainingServiceDays(now) / totalServiceDays) * 100).ceil().clamp(
        0,
        100,
      );
}
