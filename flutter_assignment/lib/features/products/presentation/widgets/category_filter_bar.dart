import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/product_filter.dart';
import '../state/product_providers.dart';

/// Horizontally scrolling category chips bound to [productFilterProvider].
/// The leading "All" chip clears the category filter.
class CategoryFilterBar extends ConsumerWidget {
  const CategoryFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesProvider);
    final selected = ref.watch(
      productFilterProvider.select((f) => f.category),
    );

    return categoriesAsync.when(
      loading: () => const SizedBox(
        height: 48,
        child: Center(
          child: SizedBox(
            height: 18,
            width: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      ),
      error: (_, _) => const SizedBox.shrink(),
      data: (categories) => SizedBox(
        height: 48,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: const Text('All'),
                selected: selected == null,
                onSelected: (_) =>
                    ref.read(productFilterProvider.notifier).setCategory(null),
              ),
            ),
            for (final category in categories)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(category.name),
                  selected: selected == category.slug,
                  onSelected: (_) => ref
                      .read(productFilterProvider.notifier)
                      .setCategory(category.slug),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
