import 'package:flutter/material.dart';

class SettingScreen extends StatelessWidget {
  static const String routeName = '/settings';
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Settings Management Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}