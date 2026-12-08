import 'package:flutter/material.dart';

import '../models/product.dart';

class PlantPhoto extends StatelessWidget {
  const PlantPhoto({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) => Image.asset(
    product.image,
    width: double.infinity,
    height: double.infinity,
    fit: BoxFit.cover,
    semanticLabel: '${product.name} fotoğrafı',
    errorBuilder: (context, error, stackTrace) => ColoredBox(
      color: const Color(0xFFE6EBE3),
      child: Center(
        child: Text(
          '${product.name}\nFotoğraf yüklenemedi',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
