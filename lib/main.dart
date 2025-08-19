import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:io' show Platform;
import 'package:web_admin/views/main_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/categories_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/product_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/upload_banner_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/vendors_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/buyers_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/orders_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/setting_screen.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb || Platform.isAndroid ?
        FirebaseOptions(
          apiKey: "AIzaSyBei8IhMhOBRF56Sx-ZdjDTVdX-t3H6W2U",
          authDomain: "smart-shopping-app-eba3e.firebaseapp.com",
          projectId: "smart-shopping-app-eba3e",
          storageBucket: "smart-shopping-app-eba3e.firebasestorage.app",
          messagingSenderId: "429840388744",
          appId: "1:429840388744:web:01c8835dc997c8e8e9453d"
        ) : null,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        VendorsScreen.routeName: (context) => const VendorsScreen(),
        CategoryScreen.routeName: (context) => const CategoryScreen(),
        OrdersScreen.routeName: (context) => const OrdersScreen(),
        BuyersScreen.routeName: (context) => const BuyersScreen(),
        SettingScreen.routeName: (context) => const SettingScreen(),
        UploadBannerScreen.routeName: (context) => const UploadBannerScreen(),
        ProductScreen.routeName: (context) => const ProductScreen(),

      },
    );
  }
}

