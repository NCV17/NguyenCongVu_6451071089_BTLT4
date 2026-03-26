import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../utils/validators.dart';
import '../widget/income_slider.dart';

class FormView extends StatefulWidget {
  const FormView({super.key});

  @override
  State<FormView> createState() => _FormViewState();
}

class _FormViewState extends State<FormView> {
  final _formKey = GlobalKey<FormState>();
  final _userProfile = UserProfile();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.arrow_back),
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              
              const Center(
                child: Text(
                  'MSSV: 6451071089',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF145353),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              const Text('Họ và tên', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextFormField(
                decoration: const InputDecoration(
                  hintText: 'Nhập tên của bạn',
                ),
                onSaved: (value) => _userProfile.name = value ?? '',
              ),
              const SizedBox(height: 16),
              
              const Text('Tuổi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextFormField(
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: 'Nhập tuổi của bạn',
                ),
                validator: Validators.validateAge,
                onSaved: (value) => _userProfile.age = int.tryParse(value ?? '0') ?? 0,
              ),
              const SizedBox(height: 16),
              
              const Text('Giới tính', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _userProfile.gender,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
                items: ['Nam', 'Nữ'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _userProfile.gender = newValue!;
                  });
                },
              ),
              const SizedBox(height: 20),
              
              const Text('Tình trạng hôn nhân', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              RadioListTile<String>(
                title: const Text('Độc thân'),
                value: 'Độc thân',
                groupValue: _userProfile.maritalStatus,
                activeColor: const Color(0xFF145353),
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                onChanged: (value) {
                  setState(() {
                    _userProfile.maritalStatus = value!;
                  });
                },
              ),
              RadioListTile<String>(
                title: const Text('Kết hôn'),
                value: 'Kết hôn',
                groupValue: _userProfile.maritalStatus,
                activeColor: const Color(0xFF145353),
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                onChanged: (value) {
                  setState(() {
                    _userProfile.maritalStatus = value!;
                  });
                },
              ),
              RadioListTile<String>(
                title: const Text('Ly hôn'),
                value: 'Ly hôn',
                groupValue: _userProfile.maritalStatus,
                activeColor: const Color(0xFF145353),
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                onChanged: (value) {
                  setState(() {
                    _userProfile.maritalStatus = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              
              IncomeSlider(
                value: _userProfile.income,
                onChanged: (newValue) {
                  setState(() {
                    _userProfile.income = newValue;
                  });
                },
              ),
              const SizedBox(height: 80), // Space for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Lưu thông tin thành công!')),
            );
          }
        },
        backgroundColor: const Color(0xFF145353),
        foregroundColor: Colors.white,
        child: const Icon(Icons.save),
      ),
    );
  }
}
