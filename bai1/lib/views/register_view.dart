import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widgets/custom_text_field.dart';
import '../models/user_registration_model.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();

  final UserRegistrationModel _userModel = UserRegistrationModel();

  bool _obscurePassword = true;

  bool get _isFormValid {
    bool isNameValid = Validators.validateName(_userModel.name) == null;
    bool isEmailValid = Validators.validateEmail(_userModel.email) == null;
    bool isPasswordValid =
        Validators.validatePassword(_userModel.password) == null;
    return isNameValid &&
        isEmailValid &&
        isPasswordValid &&
        _userModel.agreeTerms;
  }

  void _onValidate() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Đăng Ký Tài Khoản',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: const Color(0xFF1E514B),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          children: [
            // Student ID (MSSV) requirement
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 8.0,
                horizontal: 16.0,
              ),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Text(
                'MSSV: 6451071089',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),

            // Icon and login link
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  children: [
                    Icon(
                      Icons.account_circle,
                      size: 60,
                      color: Color(0xFF1E514B),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Account Circle',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Đã có tài khoản?',
                      style: TextStyle(color: Colors.black54),
                    ),
                    InkWell(
                      onTap: () {},
                      child: const Text(
                        'Đăng nhập',
                        style: TextStyle(
                          color: Color(0xFF1E514B),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Form
            Form(
              key: _formKey,
              child: Column(
                children: [
                  CustomTextField(
                    labelText: 'Họ và tên',
                    hintText: 'Nguyen Van A',
                    validator: Validators.validateName,
                    onChanged: (val) {
                      _userModel.name = val;
                      _onValidate();
                    },
                    suffixIcon:
                        Validators.validateName(_userModel.name) == null &&
                            _userModel.name.isNotEmpty
                        ? const Icon(Icons.check, color: Colors.green)
                        : null,
                  ),
                  const SizedBox(height: 8),
                  CustomTextField(
                    labelText: 'Email',
                    hintText: 'example@domain.com',
                    validator: Validators.validateEmail,
                    onChanged: (val) {
                      _userModel.email = val;
                      _onValidate();
                    },
                    suffixIcon:
                        Validators.validateEmail(_userModel.email) == null &&
                            _userModel.email.isNotEmpty
                        ? const Icon(Icons.check, color: Colors.green)
                        : null,
                  ),
                  const SizedBox(height: 8),
                  CustomTextField(
                    labelText: 'Mật khẩu',
                    hintText: '********',
                    obscureText: _obscurePassword,
                    validator: Validators.validatePassword,
                    onChanged: (val) {
                      _userModel.password = val;
                      _onValidate();
                    },
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Target checkbox
                  Row(
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: _userModel.agreeTerms,
                          onChanged: (val) {
                            setState(() {
                              _userModel.agreeTerms = val ?? false;
                            });
                          },
                          activeColor: const Color(0xFF1E514B),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Tôi đồng ý với các Điều khoản &\nChính sách',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Submit button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isFormValid
                          ? () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Đăng ký thành công!'),
                                ),
                              );
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(
                          0xFFF39C6B,
                        ), // Orange from image
                        disabledBackgroundColor: const Color(
                          0xFFF39C6B,
                        ).withOpacity(0.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Đăng Ký',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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
