import 'package:flutter/material.dart';
import 'screen/item.dart'; // ตรวจสอบการ import ให้ถูกต้อง

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RMUTR Activities',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF673AB7)),
        useMaterial3: true,
        fontFamily: 'Itim',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 101, 63, 150),
          foregroundColor: Colors.white,
        )
      ),
      // ตรวจสอบให้แน่ใจว่าไม่มี const หน้า Item()
      home: Item(),
    );
  }
}

