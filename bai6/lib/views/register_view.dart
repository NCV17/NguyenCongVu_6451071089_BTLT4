import 'package:flutter/material.dart';
import '../utils/validator.dart';
import '../widgets/custom_text_field.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  String _fullName = '';
  String _email = '';
  String _password = '';
  String _confirmPassword = '';
  String? _passwordError;
  String? _confirmPasswordError;

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  late FocusNode _passwordFocusNode;
  late FocusNode _confirmPasswordFocusNode;

  @override
  void initState() {
    super.initState();
    _passwordFocusNode = FocusNode();
    _confirmPasswordFocusNode = FocusNode();
  }

  @override
  void dispose() {
    _passwordFocusNode.dispose();
    _confirmPasswordFocusNode.dispose();
    super.dispose();
  }

  void _onPasswordChanged(String value) {
    setState(() {
      _password = value;
      _passwordError = Validator.validatePassword(_password);
      // Automatically show confirm error if they don't match after confirm password was touched
      if (_confirmPassword.isNotEmpty) {
        _confirmPasswordError = Validator.validateConfirmPassword(_password, _confirmPassword);
      }
    });
  }

  void _onConfirmPasswordChanged(String value) {
    setState(() {
      _confirmPassword = value;
      _confirmPasswordError = Validator.validateConfirmPassword(_password, _confirmPassword);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MSSV: 6451071089', style: TextStyle(fontSize: 16)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              color: Colors.blueGrey[800],
              width: double.infinity,
              alignment: Alignment.center,
              child: const Text(
                'Form Đăng ký Tài khoản Nâng cao',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Text(
                    'Đăng ký Tài khoản',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Họ tên',
                    ),
                    onChanged: (value) => _fullName = value,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Email',
                    ),
                    onChanged: (value) => _email = value,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    labelText: 'Mật khẩu',
                    obscureText: _obscurePassword,
                    onChanged: _onPasswordChanged,
                    errorText: _passwordError,
                    focusNode: _passwordFocusNode,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    labelText: 'Xác nhận mật khẩu',
                    obscureText: _obscureConfirmPassword,
                    onChanged: _onConfirmPasswordChanged,
                    errorText: _confirmPasswordError,
                    focusNode: _confirmPasswordFocusNode,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_fullName.isNotEmpty &&
                            _email.isNotEmpty &&
                            _password.isNotEmpty &&
                            _confirmPassword.isNotEmpty &&
                            _passwordError == null &&
                            _confirmPasswordError == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Đăng ký thành công!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Vui lòng nhập đầy đủ và hợp lệ thông tin!'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal[600],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Đăng ký',
                        style: TextStyle(color: Colors.white, fontSize: 16),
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
