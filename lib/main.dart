import 'package:flutter/material.dart';
import 'app/router.dart'; // asegurate que este import coincide con tu ruta real

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PeopleFormApp());
}

class PeopleFormApp extends StatelessWidget {
  const PeopleFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'People Form',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
    );
  }
}
