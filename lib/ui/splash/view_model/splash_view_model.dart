import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';
import 'package:soldier_assistant_application/domain/repositories/user_repository.dart';
import 'package:soldier_assistant_application/providers/providers.dart';
import 'package:soldier_assistant_application/ui/splash/view_model/splash_state.dart';

part 'splash_view_model.g.dart';

@riverpod
class SplashViewModel extends _$SplashViewModel {
  @override
  SplashState build() {
    Future.microtask(() => _loadUser());
    return const SplashState();
  }

  Future<void> _loadUser() async {
    try {
      final UserRepository repo = ref.read(userRepositoryProvider);
      final User? user = await repo.getUser();

      state = state.copyWith(hasData: user != null);
    } catch (e) {
      state = state.copyWith(hasData: false);
    }
  }
}
