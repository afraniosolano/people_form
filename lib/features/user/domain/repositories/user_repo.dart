// features/user/domain/repositories/user_repo.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:people_form/features/user/infra/repositories/user_repo_impl.dart';
import 'package:people_form/features/user/domain/entities/user.dart';

abstract class UserRepository {
  AppUser? getCurrentUser();
  Future<void> save(AppUser user);
}

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return ref.watch(userRepositoryImplProvider);
});
