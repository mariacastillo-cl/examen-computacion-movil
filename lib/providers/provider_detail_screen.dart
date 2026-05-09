import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/widgets/confirm_dialog.dart';
import '../core/widgets/state_chip.dart';
import 'provider_form_screen.dart';
import 'provider_model.dart';
import 'provider_service.dart';

class ProviderDetailScreen extends StatefulWidget {
  final ProviderModel provider;
  const ProviderDetailScreen({super.key, required this.provider});

  @override
  State<ProviderDetailScreen> createState() => _ProviderDetailScreenState();
}

class _ProviderDetailScreenState extends State<ProviderDetailScreen> {
  final ProviderService _service = ProviderService();
  late ProviderModel _provider;
  bool _deleting = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _provider = widget.provider;
  }

  Future<void> _edit() async {
    final updated = await Navigator.of(context).push<ProviderModel>(
      MaterialPageRoute(
        builder: (_) => ProviderFormScreen(
          provider: _provider,
          returnUpdated: true,
        ),
      ),
    );
    if (updated != null) {
      setState(() {
        _provider = updated;
        _changed = true;
      });
    }
  }

  Future<void> _delete() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Eliminar proveedor',
      message: '¿Seguro que deseas eliminar a ${_provider.fullName}?',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!ok) return;
    setState(() => _deleting = true);
    try {
      await _service.delete(_provider.id);
      if (!mounted) return;
      Navigator.of(context).pop(true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Proveedor eliminado'),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _deleting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al eliminar: $e'),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop && _changed) {
          // navigator already popped; nothing to do
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Proveedor'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(_changed),
          ),
          actions: [
            IconButton(
              tooltip: 'Editar',
              icon: const Icon(Icons.edit_outlined),
              onPressed: _deleting ? null : _edit,
            ),
            IconButton(
              tooltip: 'Eliminar',
              icon: const Icon(Icons.delete_outline),
              onPressed: _deleting ? null : _delete,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                  child: Text(
                    _provider.name.isNotEmpty
                        ? _provider.name[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: Text(
                  _provider.fullName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(child: StateChip(state: _provider.state)),
              const SizedBox(height: 24),
              _DetailTile(
                icon: Icons.tag,
                label: 'ID',
                value: _provider.id.toString(),
              ),
              _DetailTile(
                icon: Icons.person_outline,
                label: 'Nombre',
                value: _provider.name,
              ),
              _DetailTile(
                icon: Icons.badge_outlined,
                label: 'Apellido',
                value: _provider.lastName,
              ),
              _DetailTile(
                icon: Icons.email_outlined,
                label: 'Correo',
                value: _provider.mail,
              ),
              if (_deleting)
                const Padding(
                  padding: EdgeInsets.only(top: 24),
                  child: Center(child: CircularProgressIndicator()),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        subtitle: Text(
          value.isEmpty ? '—' : value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
