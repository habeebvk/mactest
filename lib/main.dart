import 'package:flutter/material.dart';
import 'package:mactest/screens/login.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

void main() async{
  runApp(const MyApp());
  printDatabasePath();
}

void printDatabasePath() async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, 'products.db');
  print("📂 Database path: $path");
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen()
    );
  }
}



