import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';
part 'address.g.dart';

@freezed
class Address with _$Address {
  const factory Address({
    required String id,
    required String countryId,
    required String departmentId,
    required String municipalityId,
    required String line1,
    String? notes,
  }) = _Address;

  factory Address.empty() => Address(
        id: DateTime.now()
            .millisecondsSinceEpoch
            .toString(), // ✅ en vez de UniqueKey()
        countryId: '',
        departmentId: '',
        municipalityId: '',
        line1: '',
      );

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}
