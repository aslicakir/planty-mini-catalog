import 'dart:convert';

import 'package:flutter/services.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.latinName,
    required this.category,
    required this.price,
    required this.description,
    required this.light,
    required this.water,
    required this.height,
    required this.image,
  });

  final int id, price;
  final String name,
      latinName,
      category,
      description,
      light,
      water,
      height,
      image;

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as int,
    name: json['name'] as String,
    latinName: json['latinName'] as String,
    category: json['category'] as String,
    price: json['price'] as int,
    description: json['description'] as String,
    light: json['light'] as String,
    water: json['water'] as String,
    height: json['height'] as String,
    image: json['image'] as String,
  );

  static Future<List<Product>> load() async {
    final data =
        jsonDecode(await rootBundle.loadString('assets/products.json')) as List;
    return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}

String money(int amount) => '$amount TL';
String fold(String text) =>
    text.replaceAll('İ', 'i').replaceAll('I', 'ı').toLowerCase();

List<Product> filterProducts(
  List<Product> products,
  String query,
  String category,
) {
  final search = fold(query.trim());
  return products
      .where(
        (p) =>
            (category == 'Tümü' || p.category == category) &&
            fold('${p.name} ${p.latinName}').contains(search),
      )
      .toList();
}
