
import 'package:flutter/material.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/add_expense/quick_add_screen.dart';
import '../screens/history/history_screen.dart';
import '../screens/settings/settings_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  int index=0;

  final screens=[
    const DashboardScreen(),
    const QuickAddScreen(),
    const HistoryScreen(),
    const SettingsScreen()
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body:screens[index],
      bottomNavigationBar:BottomNavigationBar(
        currentIndex:index,
        onTap:(i){setState((){index=i;});},
        items:const[
          BottomNavigationBarItem(icon:Icon(Icons.dashboard),label:"Dashboard"),
          BottomNavigationBarItem(icon:Icon(Icons.add),label:"Add"),
          BottomNavigationBarItem(icon:Icon(Icons.list),label:"History"),
          BottomNavigationBarItem(icon:Icon(Icons.settings),label:"Settings"),
        ],
      ),
    );
  }
}
