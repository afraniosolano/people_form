import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  late Map<String, dynamic> _userData;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final extra = GoRouterState.of(context).extra;
    _userData = (extra is Map<String, dynamic>) ? extra : {};
    _userData['addresses'] ??= <Map<String, String>>[];
  }

  void _agregarDireccionModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: _AddressForm(
          onSave: (addr) {
            setState(() {
              final list =
                  (_userData['addresses'] as List).cast<Map<String, String>>();
              list.add(addr);
            });
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  void _continuar() {
    context.go('/summary', extra: _userData);
  }

  @override
  Widget build(BuildContext context) {
    final addresses =
        (_userData['addresses'] as List).cast<Map<String, String>>();
    return Scaffold(
      appBar: AppBar(title: const Text('Direcciones del Usuario')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: addresses.isEmpty
                  ? const Center(child: Text('Aún no hay direcciones'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: addresses.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (_, i) {
                        final a = addresses[i];
                        return Card(
                          child: ListTile(
                            title: Text(a['line1'] ?? ''),
                            subtitle: Text(
                              '${a['country'] ?? ''} / ${a['department'] ?? ''} / ${a['municipality'] ?? ''}',
                            ),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () {
                                setState(() => addresses.removeAt(i));
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _agregarDireccionModal,
                      icon: const Icon(Icons.add_location_alt_outlined),
                      label: const Text('Agregar dirección'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _continuar,
                      child: const Text('Continuar'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddressForm extends StatefulWidget {
  const _AddressForm({required this.onSave});
  final void Function(Map<String, String>) onSave;

  @override
  State<_AddressForm> createState() => _AddressFormState();
}

class _AddressFormState extends State<_AddressForm> {
  final _formKey = GlobalKey<FormState>();
  final _line1Ctrl = TextEditingController();
  final _notesCtrl = TextEditingController();

  String? _country;
  String? _department;
  String? _municipality;

  // Catálogos demo (luego los cargamos desde assets JSON)
  static const countries = ['Colombia'];
  static const departments = {
    'Colombia': ['Atlántico', 'Cundinamarca'],
  };
  static const municipalities = {
    'Atlántico': ['Barranquilla', 'Soledad'],
    'Cundinamarca': ['Bogotá D.C.'],
  };

  @override
  void dispose() {
    _line1Ctrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      widget.onSave({
        'country': _country!,
        'department': _department!,
        'municipality': _municipality!,
        'line1': _line1Ctrl.text.trim(),
        'notes': _notesCtrl.text.trim(),
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final availableDepts =
        _country == null ? <String>[] : departments[_country] ?? [];
    final availableMunis =
        _department == null ? <String>[] : municipalities[_department] ?? [];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Form(
        key: _formKey,
        child: ListView(
          shrinkWrap: true,
          children: [
            const Text('Nueva dirección',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _country,
              decoration: const InputDecoration(
                labelText: 'País',
                border: OutlineInputBorder(),
              ),
              items: countries
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() {
                _country = v;
                _department = null;
                _municipality = null;
              }),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Selecciona un país' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _department,
              decoration: const InputDecoration(
                labelText: 'Departamento',
                border: OutlineInputBorder(),
              ),
              items: availableDepts
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) => setState(() {
                _department = v;
                _municipality = null;
              }),
              validator: (v) => (v == null || v.isEmpty)
                  ? 'Selecciona un departamento'
                  : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _municipality,
              decoration: const InputDecoration(
                labelText: 'Municipio',
                border: OutlineInputBorder(),
              ),
              items: availableMunis
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
              onChanged: (v) => setState(() => _municipality = v),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'Selecciona un municipio' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _line1Ctrl,
              decoration: const InputDecoration(
                labelText: 'Dirección (línea 1)',
                border: OutlineInputBorder(),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Campo requerido' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesCtrl,
              decoration: const InputDecoration(
                labelText: 'Notas (opcional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: const Text('Guardar dirección'),
            ),
          ],
        ),
      ),
    );
  }
}
