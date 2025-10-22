// app/router.dart
import 'package:go_router/go_router.dart';
import 'package:people_form/features/user/presentation/screens/user_form_screen.dart';
import 'package:people_form/features/user/presentation/screens/addresses_screen.dart';
import 'package:people_form/features/user/presentation/screens/summary_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (_, __) => const UserFormScreen()),
    GoRoute(path: '/addresses', builder: (_, __) => const AddressesScreen()),
    GoRoute(path: '/summary', builder: (_, __) => const SummaryScreen()),
  ],
);
