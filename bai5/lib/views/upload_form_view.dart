import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:bai5/models/profile_model.dart';
import 'package:bai5/utils/app_validators.dart';
import 'package:bai5/widgets/custom_text_field.dart';

class UploadFormView extends StatefulWidget {
  const UploadFormView({super.key});

  @override
  State<UploadFormView> createState() => _UploadFormViewState();
}

class _UploadFormViewState extends State<UploadFormView> {
  final _formKey = GlobalKey<FormState>();
  final _profile = ProfileModel();
  String? _fileError;

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      setState(() {
        _profile.cvFile = File(result.files.single.path!);
        _profile.cvFileName = result.files.single.name;
        _fileError = null;
      });
    }
  }

  void _submitForm() {
    setState(() {
      if (_profile.cvFile == null) {
        _fileError = 'Vui lòng upload CV của bạn!';
      } else {
        _fileError = null;
      }
    });

    if (_formKey.currentState!.validate() && _fileError == null) {
      _formKey.currentState!.save();
      if (!_profile.isConfirmed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Vui lòng xác nhận thông tin là chính xác.')),
        );
        return;
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nộp hồ sơ thành công!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 5: Form upload hồ sơ', style: TextStyle(color: Colors.white, fontSize: 18)),
        backgroundColor: Colors.teal[800],
        iconTheme: const IconThemeData(color: Colors.white),
        leading: const Icon(Icons.menu),
      ),
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: Banner(
          message: "MSSV: 6451071089",
          location: BannerLocation.topEnd,
          color: Colors.red,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  const Text('Họ và tên', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  CustomTextField(
                    labelText: 'Full Name',
                    hintText: 'Nguyen Lan Huong',
                    validator: AppValidators.validateName,
                    onSaved: (value) => _profile.name = value ?? '',
                  ),
                  const SizedBox(height: 16),
                  const Text('Email', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  CustomTextField(
                    labelText: 'Hint Email',
                    hintText: 'lanhuong.nguyen@example.com',
                    keyboardType: TextInputType.emailAddress,
                    validator: AppValidators.validateEmail,
                    onSaved: (value) => _profile.email = value ?? '',
                  ),
                  const SizedBox(height: 16),
                  const Text('File Picker', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  const Text('CV (Định dạng: PDF, DOCX)'),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: _fileError != null ? Colors.red : Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        ElevatedButton(
                          onPressed: _pickFile,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[300],
                            foregroundColor: Colors.black,
                            elevation: 0,
                          ),
                          child: const Text('Chọn Tệp CV'),
                        ),
                        const SizedBox(width: 8),
                        if (_profile.cvFileName != null) ...[
                          const Icon(Icons.picture_as_pdf, color: Colors.red),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              _profile.cvFileName!,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ] else
                          const Expanded(child: SizedBox()),
                      ],
                    ),
                  ),
                  if (_fileError != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      _fileError!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(
                        value: _profile.isConfirmed,
                        onChanged: (value) {
                          setState(() {
                            _profile.isConfirmed = value ?? false;
                          });
                        },
                      ),
                      const Expanded(
                        child: Text('Tôi xác nhận thông tin là chính xác.'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[300],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text('Nộp Hồ Sơ', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
