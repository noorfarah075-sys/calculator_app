// main.dart
import 'package:calculator_app/view/screen/calculator_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        // تخصيص السمة العامة لتكون متوافقة مع التصميم الداكن
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
        fontFamily: 'Roboto', // يمكنك استخدام خط آخر إذا رغبت
      ),
      home: const CalculatorPage(),
      debugShowCheckedModeBanner: false, // لإخفاء شريط التجربة
    );
  }
}