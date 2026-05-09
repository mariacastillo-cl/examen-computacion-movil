import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/widgets/confirm_dialog.dart';
import '../core/widgets/state_chip.dart';
import 'category_form_screen.dart';
import 'category_model.dart';
import 'category_service.dart';

class CategoryDetailScreen extends StatefulWidget {
  final CategoryModel category;
  const CategoryDetailScreen({super.key, required this.category});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  final CategoryService _service = CategoryService();
  late CategoryModel _category;
  bool _deleting = false;
  bool _changed = false;

  @override
  void initState() {
    super.initState();
    _category = widget.category;
  }

  Future<void> _edit() async {
    final updated = await Navigator.of(context).push<CategoryModel>(
      MaterialPageRoute(
        builder: (_) => CategoryFormScreen(
          category: _category,
          returnUpdated: true,
        ),
      ),
    );
    if (updated != null) {
      setState(() {
        _category = updated;
        _changed = true;
      });
    }
  }

  Future<void> _delete() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Eliminar categoría',
      message: '¿Seguro que deseas eliminar "${_category.name}"?',
      confirmLabel: 'Eliminar',
      destructive: true,
    );
    if (!ok) return;
    setState(() => _deleting = true);
    try {
      await _service.delete(_category.id);
      if (!mounted) return;
      Navigator.of(context).pop(true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Categoría eliminada'),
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
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categoría'),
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
              child: Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.category_outlined,
                  size: 56,
                  color: AppColors.accent,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                _category.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Center(child: StateChip(state: _category.state)),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const Icon(Icons.tag, color: AppColors.primary),
                title: const Text(
                  'ID',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                subtitle: Text(
                  _category.id.toString(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.label_outline,
                    color: AppColors.primary),
                title: const Text(
                  'Nombre',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
                subtitle: Text(
                  _category.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            if (_deleting)
              const Padding(
                padding: EdgeInsets.only(top: 24),
                child: Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }
}
