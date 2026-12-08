import 'package:flutter/material.dart';

import 'models/cart.dart';
import 'models/product.dart';
import 'screens/home_screen.dart';

const ink = Color(0xFF233F32);
const muted = Color(0xFF65746B);
const paper = Color(0xFFF7F8F4);

void main() => runApp(const PlantyApp());

class PlantyApp extends StatefulWidget {
  const PlantyApp({super.key});
  @override
  State<PlantyApp> createState() => _PlantyAppState();
}

class _PlantyAppState extends State<PlantyApp> {
  final cart = Cart();
  late Future<List<Product>> products = Product.load();

  @override
  void dispose() {
    cart.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Planty • Mini Katalog',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ink,
        primary: ink,
        surface: paper,
      ),
      scaffoldBackgroundColor: paper,
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: ink,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        bodyLarge: TextStyle(fontSize: 16, height: 1.5, color: ink),
        bodyMedium: TextStyle(fontSize: 15, height: 1.4, color: ink),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFDCE2DA)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFDCE2DA)),
        ),
      ),
    ),
    home: FutureBuilder<List<Product>>(
      future: products,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Katalog yüklenemedi.'),
                  TextButton(
                    onPressed: () => setState(() => products = Product.load()),
                    child: const Text('Yeniden dene'),
                  ),
                ],
              ),
            ),
          );
        }
        if (!snapshot.hasData)
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        return HomeScreen(products: snapshot.data!, cart: cart);
      },
    ),
  );
}
