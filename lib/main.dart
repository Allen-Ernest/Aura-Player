import 'package:flutter/material.dart';
import 'package:aura_player/Routes/routes.dart/';

void main() {
  runApp(const AuraPlayerApp());
}

class AuraPlayerApp extends StatelessWidget {
  const AuraPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aura Player',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: routes,
    initialRoute: '/dashboard',
    );
  }
}

//TODO: Casting to external displays
//TODO: Smart subtitles using NLP