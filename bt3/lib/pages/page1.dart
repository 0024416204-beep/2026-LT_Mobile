import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../controllers/container_dimension_controller.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final _formKey = GlobalKey<FormState>();
  final _radiusController = TextEditingController(text: '50');

  @override
  void dispose() {
    _radiusController.dispose();
    super.dispose();
  }

  String? _validateRadius(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập bán kính (10 - 200)';
    }
    final parsed = double.tryParse(value.trim());
    if (parsed == null || parsed < 10 || parsed > 200) {
      return 'Bán kính phải nằm trong khoảng 10 đến 200 pixel';
    }
    return null;
  }

  void _onUpdate() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final newRadius = double.parse(_radiusController.text.trim());
    context.read<ContainerDimensionController>().updateRadius(newRadius);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Page 1 - Provider & Routes')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Consumer<ContainerDimensionController>(
              builder: (context, controller, _) {
                final diameter = controller.radius * 2;
                return Column(
                  children: [
                    Container(
                      width: diameter,
                      height: diameter,
                      decoration: const BoxDecoration(
                        color: Colors.teal,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _radiusController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(
                      labelText: 'Bán kính mới (10 - 200)',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validateRadius,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _onUpdate,
                    child: const Text('Cập nhật'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, '/second'),
              child: const Text('Sang Page 2 (pushNamed)'),
            ),
          ],
        ),
      ),
    );
  }
}