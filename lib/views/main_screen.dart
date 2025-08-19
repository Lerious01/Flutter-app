import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';
import 'package:web_admin/views/side_bar_screen.dart/vendors_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/categories_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/orders_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/buyers_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/setting_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/upload_banner_screen.dart';
import 'package:web_admin/views/side_bar_screen.dart/product_screen.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  static const String routeName = '/main-screen';

  @override
  State<MainScreen> createState() => _MainScreenState();
}

Widget _selectedScreen = VendorsScreen();

void _onSelected(String route) {
  switch (route) {
    case VendorsScreen.routeName:
      _selectedScreen = VendorsScreen();
      break;
    case CategoryScreen.routeName:
      _selectedScreen = const CategoryScreen();
      break;
    case OrdersScreen.routeName:
      _selectedScreen = const OrdersScreen();
      break;
    case BuyersScreen.routeName:
      _selectedScreen = const BuyersScreen();
      break;
    case SettingScreen.routeName:
      _selectedScreen = const SettingScreen();
      break;
    case UploadBannerScreen.routeName:
      _selectedScreen = const UploadBannerScreen();
      break;
    case ProductScreen.routeName:
      _selectedScreen = const ProductScreen();
      break;
    default:
      _selectedScreen = VendorsScreen();
  }
}


class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      appBar: AppBar(
        title: const Text('Administration Dashboard'),
        backgroundColor: Colors.blue,
      ),
      body: _selectedScreen,
      sideBar: SideBar(
        selectedRoute: VendorsScreen.routeName,
        onSelected: (route) {
          setState(() {
            _onSelected(route.route ?? '');
          });
        },
        items: [
          AdminMenuItem(
            title: 'Vendors Management',
            route: VendorsScreen.routeName,
            icon: Icons.business,
          ),
          AdminMenuItem(
            title: 'Categories Management',
            route: CategoryScreen.routeName,
            icon: Icons.category_rounded,
          ),
          AdminMenuItem(
            title: 'Buyers Management',
            route: BuyersScreen.routeName,
            icon: Icons.people_alt_rounded,
          ),
          AdminMenuItem(
            title: 'Upload Banners',
            route: UploadBannerScreen.routeName,
            icon: Icons.image_rounded,
          ),
          AdminMenuItem(
            title: 'Products Management',
            route: ProductScreen.routeName,
            icon: Icons.shopping_cart_rounded,
          ),
          AdminMenuItem(
            title: 'Orders Management',
            route: OrdersScreen.routeName,
            icon: Icons.receipt_long_rounded,
          ),
          AdminMenuItem(
            title: 'Settings',
            route: SettingScreen.routeName,
            icon: Icons.settings_rounded,
          ),
        ],
      ),
      );
  }
}


