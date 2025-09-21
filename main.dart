import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/auth_gate.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VideoEditAI',
      theme: ThemeData(
        primaryColor: Color(0xFF0B6E4F),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Color(0xFFFFB300)),
        scaffoldBackgroundColor: Color(0xFFF5F7FA),
      ),
      home: AuthGate(),
    );
  }
}
