import 'package:aura_player/Layout/dashboard_layout.dart';
import'package:flutter/material.dart';

Map<String, Widget Function(BuildContext)> routes = {
  //'/': (context) => const HomeScreen(),
  '/dashboard': (context) => DashboardPage(),
  //'/settings': (context) => const SettingsScreen(),
};