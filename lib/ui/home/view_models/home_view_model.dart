import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:soldier_assistant_application/data/repositories/user_repository_impl.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';
import 'package:soldier_assistant_application/domain/repositories/user_repository.dart';
import 'package:soldier_assistant_application/ui/home/view_models/home_state.dart';

part 'home_view_model.g.dart';

@riverpod
class HomeViewModel extends _$HomeViewModel {
  final UserRepository _repository = UserRepositoryImpl();
  Timer? _timer;

  @override
  HomeState build() {
    ref.onDispose(() => _timer?.cancel());
    Future.microtask(() => _loadUser());
    return const HomeState(status: HomeStatus.loading);
  }

  Future<void> _loadUser() async {
    try {
      final User? user = await _repository.getUser();

      if (user == null) {
        state = state.copyWith(
          status: HomeStatus.error,
          errorMessage: "No user found",
        );
        return;
      }

      state = state.copyWith(
        status: HomeStatus.loaded,
        user: user,
        remainingTime: user.dischargeDate.difference(DateTime.now()),
      );

      _startCountDown();
    } catch (e) {
      state = state.copyWith(
        status: HomeStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void _startCountDown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final user = state.user;
      if (user == null) return;

      final remaining = user.dischargeDate.difference(DateTime.now());

      if (remaining.isNegative) {
        _timer?.cancel();
        state = state.copyWith(remainingTime: Duration.zero);
        return;
      }

      state = state.copyWith(remainingTime: remaining);
    });
  }
}
