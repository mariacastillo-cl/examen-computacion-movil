import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../core/widgets/app_text_field.dart';
import '../core/widgets/primary_button.dart';
import 'product_model.dart';
import 'product_service.dart';

class ProductFormScreen extends StatefulWidget {
  final ProductModel? product;
  final bool returnUpdated;

  const ProductFormScreen({
    super.key,
    this.product,
    this.returnUpdated = false,
  });

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final ProductService _service = ProductService();

  late TextEditingController _nameCtrl;
  late TextEditingController _priceCtrl;
  late TextEditingController _imageCtrl;
  late String _state;
  bool _saving = false;

  bool get _isEdit => widget.product != null;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.product?.name ?? '');
    _priceCtrl = TextEditingController(
      text: widget.product == null
          ? ''
          : widget.product!.price.toStringAsFixed(0),
    );
    _imageCtrl = TextEditingController(text: widget.product?.image ?? '');
    _state = widget.product?.state ?? 'Activo';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _priceCtrl.dispose();
    _imageCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final model = ProductModel(
      id: widget.product?.id ?? 0,
      name: _nameCtrl.text.trim(),
      price: double.tryParse(_priceCtrl.text.trim()) ?? 0,
      image: _imageCtrl.text.trim(),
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
          content: Text(_isEdit ? 'Producto actualizado' : 'Producto creado'),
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
        title: Text(_isEdit ? 'Editar producto' : 'Nuevo producto'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              AppTextField(
                controller: _nameCtrl,
                label: 'Nombre del producto',
                icon: Icons.shopping_bag_outlined,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Ingrese nombre' : null,
              ),
              AppTextField(
                controller: _priceCtrl,
                label: 'Precio',
                icon: Icons.attach_money,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Ingrese precio';
                  final n = double.tryParse(v.trim());
                  if (n == null || n < 0) return 'Precio inválido';
                  return null;
                },
              ),
              AppTextField(
                controller: _imageCtrl,
                label: 'URL de imagen',
                icon: Icons.image_outlined,
                keyboardType: TextInputType.url,
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Ingrese URL' : null,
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
                    ButtonSegment(value: 'Activo', label: Text('Activo')),
                    ButtonSegment(value: 'Inactivo', label: Text('Inactivo')),
                  ],
                  selected: {_state},
                  onSelectionChanged: (s) =>
                      setState(() => _state = s.first),
                ),
              ],
              const SizedBox(height: 32),
              PrimaryButton(
                label: _isEdit ? 'Guardar cambios' : 'Crear producto',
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
