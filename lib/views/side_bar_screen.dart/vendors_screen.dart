import 'package:flutter/material.dart';

class VendorsScreen extends StatelessWidget {

  static const String routeName = '/vendors';
  const VendorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Vendors Management Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}