import 'package:soldier_assistant_application/domain/models/military_service.dart';

class User {
  final String fullName;
  final String nationalId;
  final String emergencyPhoneNumber;
  final String educationLevel;
  final String province;

  final MilitaryService? militaryService;

  const User({
    required this.fullName,
    required this.nationalId,
    required this.emergencyPhoneNumber,
    required this.educationLevel,
    required this.province,
    this.militaryService,
  });
}
