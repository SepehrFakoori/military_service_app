import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:soldier_assistant_application/data/repositories/user_repository_impl.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';
import 'package:soldier_assistant_application/domain/repositories/user_repository.dart';
import 'package:soldier_assistant_application/ui/onboarding/view_models/login_state.dart';

part 'login_view_model.g.dart';

@riverpod
class LoginViewModel extends _$LoginViewModel {
  final UserRepository _repository = UserRepositoryImpl();

  @override
  LoginState build() => LoginState(
    fullName: '',
    enlistmentDate: DateTime.now(),
    durationMonths: 21,
    extraServiceDays: 0,
    reductionDays: 0,
    hasExtraServiceDays: false,
    hasReductionDays: false,
  );

  void updateFullName(String value) => state = state.copyWith(fullName: value);

  void updateEnlistmentDate(String? value) => state = state.copyWith(
    enlistmentDate: DateTime.tryParse(value!) ?? DateTime.now(),
  );

  void toggleHasExtraServiceDays(bool value) =>
      state = state.copyWith(hasExtraServiceDays: value, extraServiceDays: 0);

  void updateExtraServiceDays(String value) =>
      state = state.copyWith(extraServiceDays: int.tryParse(value) ?? 0);

  void toggleHasReductionDays(bool value) =>
      state = state.copyWith(hasReductionDays: value, reductionDays: 0);

  void updateReductionDays(String value) =>
      state = state.copyWith(reductionDays: int.tryParse(value) ?? 0);

  void updateDurationMonths(int value) {
    if (value > 0) {
      state = state.copyWith(durationMonths: value);
    }
  }

  void saveServiceRecord() async {
    final User user = User(
      fullName: state.fullName,
      enlistmentDate: state.enlistmentDate,
      durationMonths: state.durationMonths,
      extraServiceDays: state.extraServiceDays,
      reductionDays: state.reductionDays,
    );
    if (kDebugMode) {
      print(user);
    }
    await _repository.saveUser(user);
  }
}
