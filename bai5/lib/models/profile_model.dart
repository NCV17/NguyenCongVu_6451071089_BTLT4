import 'dart:io';

class ProfileModel {
  String name;
  String email;
  File? cvFile;
  String? cvFileName;
  bool isConfirmed;

  ProfileModel({
    this.name = '',
    this.email = '',
    this.cvFile,
    this.cvFileName,
    this.isConfirmed = false,
  });
}
