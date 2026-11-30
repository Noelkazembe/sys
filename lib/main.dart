import 'package:flutter/material.dart';
import 'package:student_manager/shared/login_page.dart';
import 'db_init_io.dart' if (dart.library.js_interop) 'db_init_web.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initDb();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}