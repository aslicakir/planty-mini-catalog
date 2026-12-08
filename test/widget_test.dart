import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planty_catalog/models/cart.dart';
import 'package:planty_catalog/models/product.dart';
import 'package:planty_catalog/screens/home_screen.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<Product> products;
  setUpAll(() async => products = await Product.load());

  test('Katalog kaydı ve Türkçe arama doğru çalışır', () {
    expect(products.length, 12);
    expect(products.every((p) => p.price >= 599 && p.price <= 1499), isTrue);
    expect(products.map((p) => p.image).toSet().length, 12);
    expect(products.map((p) => p.id).toSet().length, 12);
    expect(
      filterProducts(products, 'PAŞA KILICI', 'Tümü').single.name,
      'Paşa Kılıcı',
    );
    expect(filterProducts(products, '', 'Sukulent').length, 2);
    expect(filterProducts(products, 'Monstera', 'Sukulent'), isEmpty);
  });

  test('Her ürünün gerçek fotoğraf varlığı yüklenir', () async {
    for (final product in products) {
      final bytes = await rootBundle.load(product.image);
      expect(bytes.lengthInBytes, greaterThan(10000));
      expect(bytes.getUint8(0), 0xFF);
      expect(bytes.getUint8(1), 0xD8);
    }
  });

  test('Sepet miktarı, toplamı ve son ürünün çıkarılması tutarlıdır', () {
    final cart = Cart();
    addTearDown(cart.dispose);
    cart.add(products[0]);
    cart.add(products[0]);
    cart.add(products[1]);
    expect(cart.count, 3);
    expect(cart.total, 3097);
    cart.decrease(products[0]);
    expect(cart.total, 1898);
    cart.remove(products[1]);
    cart.decrease(products[0]);
    cart.decrease(products[0]);
    expect(cart.count, 0);
    expect(cart.total, 0);
  });

  for (final width in [320.0, 390.0]) {
    testWidgets('Ekranlar, arama ve sepet akışı: $width piksel', (
      tester,
    ) async {
      tester.view.physicalSize = Size(width, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final cart = Cart();
      addTearDown(cart.dispose);
      await tester.pumpWidget(
        MaterialApp(
          home: HomeScreen(products: products, cart: cart),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Keşfet'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Bitki kataloğu'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'bulunmayan bitki');
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Aramana uygun bitki bulunamadı.'), findsOneWidget);
      await tester.tap(find.text('Filtreleri temizle'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text('Monstera'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Bitki detayı'), findsOneWidget);
      await tester.tap(find.text('Sepete ekle'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.byTooltip('Sepetim').last);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('1199 TL'), findsWidgets);
      await tester.tap(find.byTooltip('Monstera adedini artır'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(cart.total, 2398);
      await tester.tap(find.byTooltip('Monstera ürününü çıkar'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Sepetin henüz boş.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
