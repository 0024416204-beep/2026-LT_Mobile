import 'package:flutter/material.dart';

class UserFormView extends StatefulWidget {
  const UserFormView({super.key});

  @override
  State<UserFormView> createState() => _UserFormViewState();
}

class _UserFormViewState extends State<UserFormView> {
  final _formKey = GlobalKey<FormState>();
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _dobController = TextEditingController();

  String _gender = 'Nam';
  double _age = 20;

  @override
  void dispose() {
    _lastNameController.dispose();
    _firstNameController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  String? _validateMinLength(String? value, String fieldName) {
    final text = value?.trim() ?? '';
    if (text.length <= 3) {
      return '$fieldName phải có nhiều hơn 3 ký tự';
    }
    return null;
  }

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 20, now.month, now.day),
      firstDate: DateTime(1920),
      lastDate: now,
    );
    if (picked != null) {
      setState(() {
        _dobController.text =
        '${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}';
      });
    }
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final fullName =
        '${_lastNameController.text.trim()} ${_firstNameController.text.trim()}';
    final dob = _dobController.text.trim();
    final ageValue = _age.round();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Chúc mừng'),
        content: Text(
          'Gửi thông tin thành công!\n'
              'Họ và tên: $fullName\n'
              'Giới tính: $_gender\n'
              'Độ tuổi: $ageValue\n'
              'Ngày sinh: ${dob.isEmpty ? 'Chưa chọn' : dob}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );

    _lastNameController.clear();
    _firstNameController.clear();
    _dobController.clear();
    setState(() {
      _gender = 'Nam';
      _age = 20;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _lastNameController,
                    decoration: const InputDecoration(
                      labelText: 'Họ',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _validateMinLength(v, 'Họ'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _firstNameController,
                    decoration: const InputDecoration(
                      labelText: 'Tên',
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => _validateMinLength(v, 'Tên'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Giới tính'),
            Row(
              children: [
                Expanded(
                  child: RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Nam'),
                    value: 'Nam',
                    groupValue: _gender,
                    onChanged: (v) => setState(() => _gender = v ?? 'Nam'),
                  ),
                ),
                Expanded(
                  child: RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Nữ'),
                    value: 'Nữ',
                    groupValue: _gender,
                    onChanged: (v) => setState(() => _gender = v ?? 'Nữ'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Độ tuổi: ${_age.round()}'),
            Slider(
              min: 0,
              max: 100,
              divisions: 100,
              value: _age,
              label: '${_age.round()}',
              onChanged: (v) => setState(() => _age = v),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _dobController,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Ngày sinh',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.calendar_month),
                  onPressed: _selectDate,
                ),
              ),
              onTap: _selectDate,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('Xác nhận'),
            ),
          ],
        ),
      ),
    );
  }
}