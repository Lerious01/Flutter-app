import 'package:flutter/material.dart';

class ProductScreen extends StatefulWidget {

  static const String routeName = '/product-screen';

  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Products Management Screen',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }
}