class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'El nombre debe tener al menos 2 caracteres';
    }

    final name = value.trim();

    final regex = RegExp(r"^[A-Za-zÀ-ÿ\u00f1\u00d1 ]+$");
    if (!regex.hasMatch(name)) {
      return 'Solo se permiten letras y espacios (con tildes)';
    }

    return null;
  }

  static String? validateBirthDate(DateTime? date) {
    if (date == null) {
      return 'La fecha es obligatoria';
    }

    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    final normalizedInput = DateTime(date.year, date.month, date.day);

    if (normalizedInput.isAfter(normalizedToday)) {
      return 'La fecha no puede ser futura';
    }

    return null;
  }
}
