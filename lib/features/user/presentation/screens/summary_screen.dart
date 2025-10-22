import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final extra = GoRouterState.of(context).extra;
    final data = (extra is Map<String, dynamic>) ? extra : <String, dynamic>{};

    final firstName = (data['firstName'] ?? '') as String;
    final lastName = (data['lastName'] ?? '') as String;
    final birthIso = (data['birthDate'] ?? '') as String;
    final birthDate = birthIso.isNotEmpty ? DateTime.tryParse(birthIso) : null;
    final addresses =
        (data['addresses'] as List?)?.cast<Map<String, String>>() ?? const [];

    String fechaTxt = '—';
    if (birthDate != null) {
      fechaTxt = '${birthDate.day}/${birthDate.month}/${birthDate.year}';
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Resumen del Usuario')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: ListTile(
                title: Text('$firstName $lastName'),
                subtitle: Text('Fecha de nacimiento: $fechaTxt'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => context.go('/'),
                  tooltip: 'Editar datos',
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Direcciones',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            if (addresses.isEmpty)
              const Text('No hay direcciones registradas.'),
            ...addresses.map((a) => Card(
                  child: ListTile(
                    title: Text(a['line1'] ?? ''),
                    subtitle: Text(
                      '${a['country'] ?? ''} / ${a['department'] ?? ''} / ${a['municipality'] ?? ''}\n${a['notes']?.isNotEmpty == true ? a['notes'] : ''}',
                    ),
                  ),
                )),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.go('/addresses', extra: data),
              icon: const Icon(Icons.add_location_alt),
              label: const Text('Agregar/editar direcciones'),
            ),
          ],
        ),
      ),
    );
  }
}
