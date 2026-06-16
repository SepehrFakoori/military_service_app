import 'package:hive_flutter/hive_flutter.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';

class UserModel extends HiveObject {
  @HiveField(0)
  final String fullName;

  @HiveField(1)
  final DateTime enlistmentDate;

  @HiveField(2)
  final int durationMonths;

  @HiveField(3)
  final int extraServiceDays;

  @HiveField(4)
  final int reductionDays;

  UserModel({
    required this.fullName,
    required this.enlistmentDate,
    required this.durationMonths,
    required this.extraServiceDays,
    required this.reductionDays,
  });

  factory UserModel.fromEntity(User user) => UserModel(
    fullName: user.fullName,
    enlistmentDate: user.enlistmentDate,
    durationMonths: user.durationMonths,
    extraServiceDays: user.extraServiceDays,
    reductionDays: user.reductionDays,
  );

  User toEntity() => User(
    fullName: fullName,
    enlistmentDate: enlistmentDate,
    durationMonths: durationMonths,
    extraServiceDays: extraServiceDays,
    reductionDays: reductionDays,
  );
}
