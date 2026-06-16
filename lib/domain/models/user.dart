class User {
  final String fullName;
  final DateTime enlistmentDate;
  final int durationMonths;
  final int extraServiceDays;
  final int reductionDays;

  const User({
    required this.fullName,
    required this.enlistmentDate,
    required this.durationMonths,
    required this.extraServiceDays,
    required this.reductionDays,
  }) : assert(durationMonths > 0, 'Duration should not be negative or zero'),
       assert(extraServiceDays >= 0, 'IncrementDays should not be negative'),
       assert(reductionDays >= 0, 'IncrementDays should not be negative');

  DateTime get dischargeDate {
    final DateTime dateTime = DateTime(
      enlistmentDate.year,
      enlistmentDate.month + durationMonths,
      enlistmentDate.day,
    );
    return dateTime
        .add(Duration(days: extraServiceDays))
        .subtract(Duration(days: reductionDays));
  }

  int get totalServiceDays => dischargeDate.difference(enlistmentDate).inDays;

  User copyWith({
    String? fullName,
    DateTime? enlistmentDate,
    int? durationMonths,
    int? extraServiceDays,
    int? reductionDays,
  }) => User(
    fullName: fullName ?? this.fullName,
    enlistmentDate: enlistmentDate ?? this.enlistmentDate,
    durationMonths: durationMonths ?? this.durationMonths,
    extraServiceDays: extraServiceDays ?? this.extraServiceDays,
    reductionDays: reductionDays ?? this.reductionDays,
  );

  @override
  String toString() =>
      '''
  User {
    fullName: $fullName,
    enlistmentDate: $enlistmentDate,
    durationMonths: $durationMonths,
    extraServiceDays: $extraServiceDays,
    reductionDays: $reductionDays,
    dischargeDate: $dischargeDate,
    totalServiceDays: $totalServiceDays
  }''';
}
