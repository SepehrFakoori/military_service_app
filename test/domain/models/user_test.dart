import 'package:flutter_test/flutter_test.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';

void main() {
  group('User', () {
    test('Should calculate discharge date correctly', () {
      // Arrange
      final user = User(
        fullName: 'Sepehr Fakoori',
        enlistmentDate: DateTime(2024, 1, 1),
        durationMonths: 21,
        extraServiceDays: 0,
        reductionDays: 0,
      );

      // Act
      final result = user.dischargeDate;

      // Assert
      expect(result.year, 2025);
      expect(result.month, 10);
      expect(result.day, 1);
    });

    test('Should calculate total service days', () {
      // Arrange
      final user = User(
        fullName: 'Sepehr Fakoori',
        enlistmentDate: DateTime(2024, 1, 1),
        durationMonths: 21,
        extraServiceDays: 0,
        reductionDays: 0,
      );

      // Act
      final days = user.totalServiceDays;

      final expected = user.dischargeDate
          .difference(user.enlistmentDate)
          .inDays;

      // Assert
      expect(days, isNonZero);
      expect(days, isNonNegative);
    });

    test('should handle year boundary correctly', () {
      // Arrange
      final user = User(
        fullName: 'Ali',
        enlistmentDate: DateTime(2024, 12, 1),
        durationMonths: 2,
        extraServiceDays: 0,
        reductionDays: 0,
      );

      // Act
      final discharge = user.dischargeDate;

      // Assert
      expect(discharge.year, 2025);
      expect(discharge.month, 2);
    });

    test('should throw error for invalid duration', () {
      expect(
        () => User(
          fullName: 'Ali',
          enlistmentDate: DateTime(2024, 1, 1),
          durationMonths: 0,
          extraServiceDays: 0,
          reductionDays: 0,
        ),
        throwsA(isA<AssertionError>()),
      );
    });
  });
}
