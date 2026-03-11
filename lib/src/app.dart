import 'package:flutter/material.dart';
import 'package:smart_cafe_frontend/src/features/menu/presentation/menu_page.dart';

class SmartCafeApp extends StatelessWidget {
  const SmartCafeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Cafe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF8A4B2A)),
        useMaterial3: true,
      ),
      home: const MenuPage(),
    );
  }
}
