class UserRegistrationModel {
  String name;
  String email;
  String password;
  bool agreeTerms;

  UserRegistrationModel({
    this.name = '',
    this.email = '',
    this.password = '',
    this.agreeTerms = false,
  });
}
