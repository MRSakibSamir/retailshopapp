import 'package:dhaka_mart/admin_dashboard.dart';
import 'package:dhaka_mart/home_page.dart';
import 'package:dhaka_mart/inventory_page.dart';
import 'package:dhaka_mart/product_list_page.dart';
import 'package:dhaka_mart/store_manager_dashboard.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const RetailApp());
}

class RetailApp extends StatelessWidget {
  const RetailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Retail Shop Management',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue.shade700,
          primary: Colors.blue.shade700,
          secondary: Colors.orange.shade600,
          background: Colors.grey.shade100,
          surface: Colors.white,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onBackground: Colors.black87,
          onSurface: Colors.black87,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 5,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/products': (context) => const ProductListPage(),
        '/inventory': (context) => const InventoryPage(),
        '/admin': (context) => const AdminDashboard(),
        '/manager': (context) => const StoreManagerDashboard(),
      },
    );
  }
}
