# People Form

Aplicación móvil en Flutter diseñada para la creación estructurada de usuarios con múltiples direcciones.  
Este proyecto sigue una arquitectura escalable y modular, con enfoque profesional orientado a **Clean Architecture + buenas prácticas + mantenibilidad a largo plazo**.

---

## 🎯 Objetivo actual

Implementar una aplicación con el siguiente flujo:

✅ Pantalla inicial: **formulario de creación de usuario** (nombre, apellido, fecha de nacimiento)  
✅ Navegación con **GoRouter**  
✅ Arquitectura preparada para evolucionar hacia **Riverpod**, **modelos inmutables (Freezed)** y **persistencia local**  
✅ Código limpio, separando responsabilidades desde el inicio

---

## 🚀 Tecnologías y decisiones ya implementadas

- **Flutter 3.24+**
- **GoRouter** para navegación declarativa y escalable
- Estructura modular inicial (`features/user/...`)
- Eliminación completa del boilerplate demo de Flutter (`counter_app`)
- App inicial usando `MaterialApp.router` (`main.dart` limpio y profesional)

---

## 📦 Próximos pasos (planeado)

🔜 Integrar **estado global** con `Riverpod`  
🔜 Modelos de dominio con **Freezed** + JSON serialization  
🔜 Persistencia local con `SharedPreferences` o `Hive`  
🔜 Tests unitarios y/o widget tests (selección controlada según tiempo)  
🔜 Mejora visual (Material 3 + theme custom + responsive)

---

## ▶️ Cómo ejecutar

```bash
flutter pub get
flutter run
```

---

## 📁 Estructura actual

```
├── app
│   └── router.dart
├── core
│   ├── errors
│   ├── utils
│   │   └── validators.dart
│   └── widgets
├── features
│   └── user
│       ├── domain
│       │   ├── entities
│       │   │   ├── address.dart
│       │   │   ├── address.freezed.dart
│       │   │   ├── address.g.dart
│       │   │   ├── user.dart
│       │   │   ├── user.freezed.dart
│       │   │   └── user.g.dart
│       │   └── repositories
│       │       └── user_repo.dart
│       ├── infra
│       │   ├── mappers
│       │   ├── repositories
│       │   │   └── user_repo_impl.dart
│       │   └── sources
│       │       └── catalog_ds.dart
│       └── presentation
│           ├── controllers
│           │   └── user_controller.dart
│           ├── screens
│           │   ├── addresses_screen.dart
│           │   ├── summary_screen.dart
│           │   └── user_form_screen.dart
│           └── widgets
└── main.dart
assets/
 └─ catalogs/
     └─ co_catalog.json         // País/Depto/Municipios (muestra)
```

## ▶️ Cómo ejecutar pruebas

```bash
flutter test
00:05 +5: All tests passed!  
```

---

**Autor:** Afranio Luis Solano
