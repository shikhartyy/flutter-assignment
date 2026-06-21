// Unit tests for pure domain/data logic. These avoid network and plugins so
// they run fast and deterministically.

import 'package:flutter_assignment/features/products/data/models/product_model.dart';
import 'package:flutter_assignment/features/products/data/models/products_page_model.dart';
import 'package:flutter_assignment/features/products/presentation/state/product_filter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProductModel.fromJson', () {
    test('parses fields and computes discounted price', () {
      final json = {
        'id': 1,
        'title': 'Essence Mascara',
        'description': 'A mascara',
        'price': 100.0,
        'discountPercentage': 10.0,
        'rating': 4.5,
        'stock': 5,
        'brand': 'Essence',
        'category': 'beauty',
        'thumbnail': 'thumb.webp',
        'images': ['a.webp', 'b.webp'],
      };

      final model = ProductModel.fromJson(json);

      expect(model.id, 1);
      expect(model.title, 'Essence Mascara');
      expect(model.images.length, 2);
      expect(model.discountedPrice, closeTo(90.0, 0.001));
    });

    test('survives missing/null fields with safe defaults', () {
      final model = ProductModel.fromJson({'id': 2});
      expect(model.title, '');
      expect(model.brand, 'Unknown');
      expect(model.images, isEmpty);
      expect(model.price, 0.0);
    });
  });

  group('ProductsPageModel.fromJson', () {
    test('reads the products array and total', () {
      final page = ProductsPageModel.fromJson({
        'products': [
          {'id': 1, 'title': 'A'},
          {'id': 2, 'title': 'B'},
        ],
        'total': 100,
      });
      expect(page.products.length, 2);
      expect(page.total, 100);
    });
  });

  group('ProductFilter', () {
    test('requiresRefetch is true when search or category changes', () {
      const base = ProductFilter(searchQuery: 'phone', category: 'smartphones');
      expect(base.requiresRefetch(const ProductFilter(searchQuery: 'laptop')),
          isTrue);
      // Only price differs -> no refetch needed.
      const samePriceOnly = ProductFilter(
        searchQuery: 'phone',
        category: 'smartphones',
        minPrice: 10,
      );
      expect(base.requiresRefetch(samePriceOnly), isFalse);
    });

    test('copyWith can clear category via explicit null', () {
      const base = ProductFilter(category: 'beauty');
      final cleared = base.copyWith(category: null);
      expect(cleared.category, isNull);
    });

    test('isActive reflects any applied filter', () {
      expect(const ProductFilter().isActive, isFalse);
      expect(const ProductFilter(minPrice: 5).isActive, isTrue);
    });
  });
}
