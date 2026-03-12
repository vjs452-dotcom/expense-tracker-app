
import 'package:flutter/material.dart';
import 'navigation/bottom_navigation.dart';

void main() {
  runApp(const ExpenseAIApp());
}

class ExpenseAIApp extends StatelessWidget {
  const ExpenseAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:false,
      title:'AI Expense Tracker',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MainNavigation(),
    );
  }
}
