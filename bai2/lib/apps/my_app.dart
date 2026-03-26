import 'package:flutter/material.dart';
import '../views/form_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thông Tin Cá Nhân',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF145353), 
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Color(0x05000000), 
          border: UnderlineInputBorder(),
        ),
      ),
      home: const FormView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
