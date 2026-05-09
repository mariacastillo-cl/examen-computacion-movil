import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/widgets/app_text_field.dart';
import '../core/widgets/primary_button.dart';
import 'provider_model.dart';
import 'provider_service.dart';

class ProviderFormScreen extends StatefulWidget {
  final ProviderModel? provider;
  final bool returnUpdated;

  const ProviderFormScreen({
    super.key,
    this.provider,
    this.returnUpdated = false,
  });

  @override
  State<ProviderFormScreen> createState() => _ProviderFormScreenState();
}

class _ProviderFormScreenState extends State<ProviderFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProviderService _service = ProviderService();

  late TextEditingController _nameCtrl;
  late TextEditingController _lastNameCtrl;
  late TextEditingController _mailCtrl;
  late String _state;
  bool _saving = false;

  bool get _isEdit => widget.provider != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.provider?.name ?? '');
    _lastNameCtrl =
        TextEditingController(text: widget.provider?.lastName ?? '');
    _mailCtrl = TextEditingController(text: widget.provider?.mail ?? '');
    _state = widget.provider?.state ?? 'Activo';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _lastNameCtrl.dispose();
    _mailCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final model = ProviderModel(
      id: widget.provider?.id ?? 0,
      name: _nameCtrl.text.trim(),
      lastName: _lastNameCtrl.text.trim(),
      mail: _mailCtrl.text.trim(),
      state: _state,
    );
    try {
      if (_isEdit) {
        await _service.update(model);
      } else {
        await _service.add(model);
      }
      if (!mounted) return;
      if (widget.returnUpdated && _isEdit) {
        Navigator.of(context).pop(model);
      } else {
        Navigator.of(context).pop(true);
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEdit ? 'Proveedor actualizado' : 'Proveedor creado'),
          backgroundColor: AppColors.success,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Editar proveedor' : 'Nuevo proveedor'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              AppTextField(
                controller: _nameCtrl,
                label: 'Nombre',
                icon: Icons.person_outline,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Ingrese nombre' : null,
              ),
              AppTextField(
                controller: _lastNameCtrl,
                label: 'Apellido',
                icon: Icons.badge_outlined,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Ingrese apellido' : null,
              ),
              AppTextField(
                controller: _mailCtrl,
                label: 'Correo electrónico',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Ingrese correo';
                  if (!v.contains('@')) return 'Correo inválido';
                  return null;
                },
              ),
              const Padding(
                padding: EdgeInsets.only(left: 4, bottom: 8),
                child: Text(
                  'Estado',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'Activo', label: Text('Activo')),
                  ButtonSegment(value: 'Inactivo', label: Text('Inactivo')),
                ],
                selected: {_state},
                onSelectionChanged: (s) =>
                    setState(() => _state = s.first),
              ),
              const SizedBox(height: 32),
              PrimaryButton(
                label: _isEdit ? 'Guardar cambios' : 'Crear proveedor',
                isLoading: _saving,
                onPressed: _save,
                icon: _isEdit ? Icons.save_outlined : Icons.add,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
