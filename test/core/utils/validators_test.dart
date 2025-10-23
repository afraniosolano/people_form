import 'package:flutter_test/flutter_test.dart';
import 'package:people_form/core/utils/validators.dart';

void main() {
  group('Validators.validateName', () {
    test('debe rechazar nombres con menos de 2 caracteres', () {
      expect(Validators.validateName('A'), isNotNull);
      expect(Validators.validateName(''), isNotNull);
      expect(Validators.validateName(' '), isNotNull);
    });

    test('debe rechazar nombres con números o símbolos', () {
      expect(Validators.validateName('Juan1'), isNotNull);
      expect(Validators.validateName('Ana!'), isNotNull);
      expect(Validators.validateName('123'), isNotNull);
    });

    test('debe aceptar nombres válidos con tildes y espacios', () {
      expect(Validators.validateName('Ana'), isNull);
      expect(Validators.validateName('José María'), isNull);
      expect(Validators.validateName('Álvaro'), isNull);
    });
  });

  group('Validators.validateBirthDate', () {
    test('debe rechazar fecha futura', () {
      final futureDate = DateTime.now().add(const Duration(days: 1));
      expect(Validators.validateBirthDate(futureDate), isNotNull);
    });

    test('debe aceptar fecha actual o pasada', () {
      final today = DateTime.now();
      final pastDate = DateTime(1990, 5, 20);

      expect(Validators.validateBirthDate(today), isNull);
      expect(Validators.validateBirthDate(pastDate), isNull);
    });
  });
}
