// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AddressImpl _$$AddressImplFromJson(Map<String, dynamic> json) =>
    _$AddressImpl(
      id: json['id'] as String,
      countryId: json['countryId'] as String,
      departmentId: json['departmentId'] as String,
      municipalityId: json['municipalityId'] as String,
      line1: json['line1'] as String,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$AddressImplToJson(_$AddressImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'countryId': instance.countryId,
      'departmentId': instance.departmentId,
      'municipalityId': instance.municipalityId,
      'line1': instance.line1,
      'notes': instance.notes,
    };
