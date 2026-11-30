import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:student_manager/pages/admin/page_controller.dart';
import 'package:student_manager/shared/login_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // sqfliteFfiInit();
  if(kIsWeb){
    databaseFactory = databaseFactoryFfiWebNoWebWorker;
  }
  else{
    databaseFactory = databaseFactoryFfi;
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  
      title: 'Student Manager',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}