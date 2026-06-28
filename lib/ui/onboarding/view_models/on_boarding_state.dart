class OnBoardingState {
  final String fullName;
  final DateTime enlistmentDate;
  final int durationMonths;
  final bool hasExtraServiceDays;
  final bool hasReductionDays;
  final int extraServiceDays;
  final int reductionDays;

  const OnBoardingState({
    required this.fullName,
    required this.enlistmentDate,
    required this.durationMonths,
    required this.hasExtraServiceDays,
    required this.hasReductionDays,
    required this.extraServiceDays,
    required this.reductionDays,
  });

  OnBoardingState copyWith({
    String? fullName,
    DateTime? enlistmentDate,
    int? durationMonths,
    bool? hasExtraServiceDays,
    bool? hasReductionDays,
    int? extraServiceDays,
    int? reductionDays,
  }) {
    return OnBoardingState(
      fullName: fullName ?? this.fullName,
      enlistmentDate: enlistmentDate ?? this.enlistmentDate,
      durationMonths: durationMonths ?? this.durationMonths,
      hasExtraServiceDays: hasExtraServiceDays ?? this.hasExtraServiceDays,
      hasReductionDays: hasReductionDays ?? this.hasReductionDays,
      extraServiceDays: extraServiceDays ?? this.extraServiceDays,
      reductionDays: reductionDays ?? this.reductionDays,
    );
  }
}
