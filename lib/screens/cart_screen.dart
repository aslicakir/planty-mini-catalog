import 'package:flutter/material.dart';

import '../main.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../widgets/plant_photo.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required this.cart});
  final Cart cart;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sepetim')),
    body: SafeArea(
      top: false,
      child: ListenableBuilder(
        listenable: cart,
        builder: (context, child) {
          if (cart.count == 0)
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.shopping_bag_outlined,
                      size: 56,
                      color: muted,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Sepetin henüz boş.',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Katalogdan bir bitkiyle başla.',
                      style: TextStyle(color: muted),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Keşfetmeye devam et'),
                    ),
                  ],
                ),
              ),
            );
          return Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text(
                      '${cart.count} ürün',
                      style: const TextStyle(color: muted),
                    ),
                    const SizedBox(height: 16),
                    ...cart.items.entries.map(
                      (entry) => Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: SizedBox(
                                    width: 84,
                                    height: 100,
                                    child: PlantPhoto(product: entry.key),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.key.name,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        money(entry.key.price),
                                        style: const TextStyle(color: muted),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: '${entry.key.name} ürününü çıkar',
                                  onPressed: () => cart.remove(entry.key),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                IconButton(
                                  tooltip: '${entry.key.name} adedini azalt',
                                  onPressed: () => cart.decrease(entry.key),
                                  icon: const Icon(Icons.remove_circle_outline),
                                ),
                                Text(
                                  '${entry.value}',
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  tooltip: '${entry.key.name} adedini artır',
                                  onPressed: () => cart.add(entry.key),
                                  icon: const Icon(Icons.add_circle_outline),
                                ),
                                Expanded(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerRight,
                                    child: Text(
                                      money(entry.key.price * entry.value),
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20),
                color: Colors.white,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Toplam', style: TextStyle(fontSize: 18)),
                        Flexible(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              money(cart.total),
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Bu bir sepet simülasyonudur. Ödeme veya sipariş oluşturulmaz.',
                      style: TextStyle(fontSize: 14, color: muted),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}
