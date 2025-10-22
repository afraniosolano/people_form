// features/user/domain/entities/user.dart
import 'package:freezed_annotation/freezed_annotation.dart';
import 'address.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class AppUser with _$AppUser {
  const factory AppUser({
    required String id,
    required String firstName,
    required String lastName,
    required DateTime birthDate,
    @Default([]) List<Address> addresses,
  }) = _AppUser;

  factory AppUser.empty() => AppUser(
        id: DateTime.now()
            .millisecondsSinceEpoch
            .toString(), // 👈 reemplazo correcto
        firstName: '',
        lastName: '',
        birthDate: DateTime(2000, 1, 1),
        addresses: const [],
      );

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}
