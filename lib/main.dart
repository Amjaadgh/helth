import 'package:flutter/material.dart';
import 'input_page.dart';

void main() {
  runApp(const BMICal());
}

class BMICal extends StatelessWidget {
  const BMICal({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF0A0E21),
        primaryColor: Color(0xFF0A0E21),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF9196AD),
          foregroundColor: Color(0xFF001C4F),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0A0E21),
          foregroundColor: Colors.white,
          elevation: 40,
          centerTitle: true,
        ),
        textTheme: TextTheme(bodyMedium: TextStyle(color: Color(0xFFFFFFFF))),
      ),
      home: InputPage(),
    );
  }
}
