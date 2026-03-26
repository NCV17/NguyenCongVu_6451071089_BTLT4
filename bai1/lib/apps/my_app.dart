import 'package:flutter/material.dart';
import '../views/register_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đăng Ký Tài Khoản',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1E514B)),
        useMaterial3: true,
      ),
      home: const RegisterView(),
    );
  }
}
