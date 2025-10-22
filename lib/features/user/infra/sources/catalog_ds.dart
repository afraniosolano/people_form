// features/user/infra/sources/catalog_ds.dart
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class CatalogDS {
  late final Map<String, dynamic> _data;
  Future<void> load() async {
    final raw = await rootBundle.loadString('assets/catalogs/co_catalog.json');
    _data = jsonDecode(raw);
  }

  List<Map<String, dynamic>> countries() =>
      List<Map<String, dynamic>>.from(_data['countries']);
  List<Map<String, dynamic>> departmentsOf(String countryId) =>
      List<Map<String, dynamic>>.from(_data['departments'])
          .where((d) => d['countryId'] == countryId)
          .toList();
  List<Map<String, dynamic>> municipalitiesOf(String deptId) =>
      List<Map<String, dynamic>>.from(_data['municipalities'])
          .where((m) => m['departmentId'] == deptId)
          .toList();
}
