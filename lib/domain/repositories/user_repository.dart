import 'package:soldier_assistant_application/domain/models/user.dart';

abstract interface class UserRepository {
  Future<User?> getUser();

  Future<void> saveUser(User user);

  Future<void> removeUser();
}
