import 'package:soldier_assistant_application/domain/models/user.dart';

enum HomeStatus { initial, loading, loaded, error }

class HomeState {
  final HomeStatus status;
  final User? user;
  final Duration remainingTime;
  final String? errorMessage;

  const HomeState({
    required this.status,
    this.user,
    this.remainingTime = Duration.zero,
    this.errorMessage,
  });

  HomeState copyWith({
    HomeStatus? status,
    User? user,
    Duration? remainingTime,
    String? errorMessage,
  }) => HomeState(
    status: status ?? this.status,
    user: user ?? this.user,
    remainingTime: remainingTime ?? this.remainingTime,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
