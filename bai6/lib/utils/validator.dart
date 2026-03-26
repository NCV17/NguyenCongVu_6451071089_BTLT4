class Validator {
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Hơi yếu, hãy thêm ký tự đặc biệt';
    }
    return null;
  }

  static String? validateConfirmPassword(String? password, String? confirmPassword) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return null;
    }
    if (password != confirmPassword) {
      return 'Mật khẩu xác nhận chưa khớp';
    }
    return null;
  }
}
