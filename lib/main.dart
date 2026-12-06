import 'package:flutter/material.dart';
import 'screens/app_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MySpareApp());
}

class MySpareApp extends StatelessWidget {
  const MySpareApp({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF146B50);
    return MaterialApp(
      title: 'My Spare | ماي سبير',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: green, brightness: Brightness.light),
        scaffoldBackgroundColor: const Color(0xFFF7F8F7),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8F7),
          foregroundColor: Color(0xFF17231E),
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        ),
      ),
      home: const Directionality(textDirection: TextDirection.rtl, child: AppShell()),
    );
  }
}
