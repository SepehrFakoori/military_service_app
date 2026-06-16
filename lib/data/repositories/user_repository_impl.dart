import 'package:hive/hive.dart';
import 'package:soldier_assistant_application/data/model/user_model.dart';
import 'package:soldier_assistant_application/domain/models/user.dart';
import 'package:soldier_assistant_application/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  static const _boxName = 'userRecord';
  static const _key = 'current';

  Future<Box<UserModel>> get _box async => Hive.isBoxOpen(_boxName)
      ? Hive.box<UserModel>(_boxName)
      : await Hive.openBox<UserModel>(_boxName);

  @override
  Future<void> removeUser() async {
    final box = await _box;
    await box.delete(_key);
  }

  @override
  Future<User?> getUser() async {
    final box = await _box;
    return box.get(_key)?.toEntity();
  }

  @override
  Future<void> saveUser(User user) async {
    final box = await _box;
    final model = UserModel.fromEntity(user);
    await box.put(_key, model);
  }
}
