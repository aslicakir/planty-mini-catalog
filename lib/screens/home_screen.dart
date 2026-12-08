import 'package:flutter/material.dart';

import '../main.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../widgets/cart_button.dart';
import '../widgets/plant_art.dart';
import '../widgets/product_card.dart';
import 'catalog_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.products, required this.cart});
  final List<Product> products;
  final Cart cart;

  void openCatalog(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => CatalogScreen(products: products, cart: cart),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.spa_outlined),
          SizedBox(width: 8),
          Text(
            'planty.',
            style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800),
          ),
        ],
      ),
      actions: [CartButton(cart: cart)],
    ),
    body: SafeArea(
      top: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          const Text(
            'BİRAZ YEŞİL, BİRAZ HUZUR',
            style: TextStyle(
              fontSize: 12,
              letterSpacing: 1.4,
              color: muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Yaşam alanına\nyeşil bir dokunuş.',
            style: TextStyle(
              fontSize: 32,
              height: 1.15,
              fontWeight: FontWeight.w700,
              color: ink,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Küçük bir köşeden başla.\nSana uygun bitkiyi keşfet.',
            style: TextStyle(fontSize: 16, color: muted, height: 1.5),
          ),
          const SizedBox(height: 24),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Color(products.first.color),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 190,
                  width: double.infinity,
                  child: PlantArt(product: products.first),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Doğayı evine taşı',
                              style: TextStyle(
                                fontSize: 21,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              '8 bitki, sana ait bir köşe.',
                              style: TextStyle(fontSize: 14, color: muted),
                            ),
                          ],
                        ),
                      ),
                      FilledButton(
                        onPressed: () => openCatalog(context),
                        child: const Text('Keşfet'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  'Katalogdan seçtiklerimiz',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                ),
              ),
              TextButton(
                onPressed: () => openCatalog(context),
                child: const Text('Tümü'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LayoutBuilder(
            builder: (context, constraints) => GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: constraints.maxWidth > 600 ? 4 : 2,
                mainAxisExtent: 270,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: 4,
              itemBuilder: (context, index) => ProductCard(
                product: products[index],
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) =>
                        DetailScreen(product: products[index], cart: cart),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'PLANTY • MİNİ KATALOG',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, letterSpacing: 1.4, color: muted),
          ),
        ],
      ),
    ),
  );
}
