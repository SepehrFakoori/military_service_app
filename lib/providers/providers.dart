import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:soldier_assistant_application/data/repositories/user_repository_impl.dart';
import 'package:soldier_assistant_application/domain/repositories/user_repository.dart';

final Provider<UserRepository> userRepositoryProvider =
    Provider<UserRepository>((ref) => UserRepositoryImpl());
