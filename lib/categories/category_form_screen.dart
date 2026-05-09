import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/widgets/app_text_field.dart';
import '../core/widgets/primary_button.dart';
import 'category_model.dart';
import 'category_service.dart';

class CategoryFormScreen extends StatefulWidget {
  final CategoryModel? category;
  final bool returnUpdated;

  const CategoryFormScreen({
    super.key,
    this.category,
    this.returnUpdated = false,
  });

  @override
  State<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends State<CategoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final CategoryService _service = CategoryService();

  late TextEditingController _nameCtrl;
  late String _state;
  bool _saving = false;

  bool get _isEdit => widget.category != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.category?.name ?? '');
    _state = widget.category?.state ?? 'Activa';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final model = CategoryModel(
      id: widget.category?.id ?? 0,
      name: _nameCtrl.text.trim(),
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
          content: Text(_isEdit ? 'Categoría actualizada' : 'Categoría creada'),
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
        title: Text(_isEdit ? 'Editar categoría' : 'Nueva categoría'),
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
                icon: Icons.label_outline,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Ingrese nombre' : null,
              ),
              if (_isEdit) ...[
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
                    ButtonSegment(value: 'Activa', label: Text('Activa')),
                    ButtonSegment(value: 'Inactiva', label: Text('Inactiva')),
                  ],
                  selected: {_state},
                  onSelectionChanged: (s) =>
                      setState(() => _state = s.first),
                ),
              ],
              const SizedBox(height: 32),
              PrimaryButton(
                label: _isEdit ? 'Guardar cambios' : 'Crear categoría',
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
