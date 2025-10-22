// features/user/infra/repositories/user_repo_impl.dart
import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:people_form/features/user/domain/entities/user.dart';
import 'package:people_form/features/user/domain/repositories/user_repo.dart';

final userRepositoryImplProvider = Provider<UserRepository>((ref) {
  return UserRepositoryImpl();
});

class UserRepositoryImpl implements UserRepository {
  static const _k = 'current_user_json';
  AppUser? _cache;

  @override
  AppUser? getCurrentUser() => _cache;

  @override
  Future<void> save(AppUser user) async {
    _cache = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_k, jsonEncode(user.toJson()));
  }

  // Llama esto al inicio (splash/app.dart) para hidratar cache
  Future<void> hydrate() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_k);
    if (raw != null) {
      _cache = AppUser.fromJson(jsonDecode(raw));
    }
  }
}
