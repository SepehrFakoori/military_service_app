class SplashState {
  final bool? hasData;

  const SplashState({this.hasData});

  SplashState copyWith({bool? hasData}) =>
      SplashState(hasData: hasData ?? this.hasData);
}
