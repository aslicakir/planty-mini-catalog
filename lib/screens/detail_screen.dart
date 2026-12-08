import 'package:flutter/material.dart';

import '../main.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../widgets/cart_button.dart';
import '../widgets/plant_art.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.product, required this.cart});
  final Product product;
  final Cart cart;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Bitki detayı'),
      actions: [CartButton(cart: cart)],
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 280,
              child: Hero(
                tag: 'plant-${product.id}',
                child: PlantArt(product: product),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            product.category.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              letterSpacing: 1.3,
              fontWeight: FontWeight.w600,
              color: muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 30,
              height: 1.2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.latinName,
            style: const TextStyle(
              fontSize: 15,
              fontStyle: FontStyle.italic,
              color: muted,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            product.description,
            style: const TextStyle(fontSize: 16, height: 1.6),
          ),
          const SizedBox(height: 24),
          const Text(
            'Biraz daha yakından',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _Info(
            icon: Icons.wb_sunny_outlined,
            label: 'Işık',
            value: product.light,
          ),
          _Info(
            icon: Icons.water_drop_outlined,
            label: 'Sulama',
            value: product.water,
          ),
          _Info(
            icon: Icons.height,
            label: 'Yaklaşık boy',
            value: product.height,
          ),
          const SizedBox(height: 12),
          const Text(
            'Bitkiler çizimlerle gösterilmiştir. Fiyatlar örnektir.',
            style: TextStyle(fontSize: 13, color: muted),
          ),
        ],
      ),
    ),
    bottomNavigationBar: SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Birim fiyat',
                    style: TextStyle(fontSize: 13, color: muted),
                  ),
                  Text(
                    money(product.price),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Sepete ekle'),
              onPressed: () {
                cart.add(product);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text('${product.name} sepete eklendi.'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
              },
            ),
          ],
        ),
      ),
    ),
  );
}

class _Info extends StatelessWidget {
  const _Info({required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label, value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFE8EEE3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 22, color: ink),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 13, color: muted)),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
