import 'package:flutter/material.dart';

class BuyersScreen extends StatelessWidget {
  static const String routeName = '/buyers';
  const BuyersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Buyers Management Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}