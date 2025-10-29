// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'contact-provider.dart';
import 'home-page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContactProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contact Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}
