// features/user/presentation/controllers/user_controller.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:people_form/features/user/domain/entities/user.dart';
import 'package:people_form/features/user/domain/entities/address.dart';
import 'package:people_form/features/user/domain/repositories/user_repo.dart';

final userProvider =
    NotifierProvider<UserController, AppUser>(() => UserController());

class UserController extends Notifier<AppUser> {
  late final UserRepository _repo;
  @override
  AppUser build() {
    _repo = ref.read(userRepositoryProvider);
    final cached = _repo.getCurrentUser();
    return cached ?? AppUser.empty();
  }

  void setFirstName(String v) => state = state.copyWith(firstName: v.trim());
  void setLastName(String v) => state = state.copyWith(lastName: v.trim());
  void setBirthDate(DateTime d) => state = state.copyWith(birthDate: d);

  Future<void> addAddress(Address a) async {
    final updated = state.copyWith(addresses: [...state.addresses, a]);
    state = updated;
    await _repo.save(updated);
  }

  Future<void> removeAddress(String addressId) async {
    final updated = state.copyWith(
        addresses: state.addresses.where((x) => x.id != addressId).toList());
    state = updated;
    await _repo.save(updated);
  }
}
