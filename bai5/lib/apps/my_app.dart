import 'package:flutter/material.dart';
import 'package:bai5/views/upload_form_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Upload Hồ Sơ',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const UploadFormView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
