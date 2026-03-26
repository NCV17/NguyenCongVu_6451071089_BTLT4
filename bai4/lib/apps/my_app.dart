import 'package:flutter/material.dart';
import '../views/booking_form_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Booking App',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const BookingFormView(),
      debugShowCheckedModeBanner: false,
    );
  }
}
