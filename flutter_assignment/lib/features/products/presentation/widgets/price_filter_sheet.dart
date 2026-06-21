import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/product_filter.dart';

/// Bottom sheet for selecting a price range. Applied client-side to the loaded
/// products via [filteredProductsProvider].
class PriceFilterSheet extends ConsumerStatefulWidget {
  const PriceFilterSheet({super.key});

  /// Lowest and highest selectable price for the slider.
  static const double minBound = 0;
  static const double maxBound = 2000;

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => const PriceFilterSheet(),
    );
  }

  @override
  ConsumerState<PriceFilterSheet> createState() => _PriceFilterSheetState();
}

class _PriceFilterSheetState extends ConsumerState<PriceFilterSheet> {
  late RangeValues _range;

  @override
  void initState() {
    super.initState();
    final filter = ref.read(productFilterProvider);
    _range = RangeValues(
      filter.minPrice ?? PriceFilterSheet.minBound,
      filter.maxPrice ?? PriceFilterSheet.maxBound,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Filter by price', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            '\$${_range.start.toStringAsFixed(0)} '
            '– \$${_range.end.toStringAsFixed(0)}',
            style: theme.textTheme.titleMedium
                ?.copyWith(color: theme.colorScheme.primary),
          ),
          RangeSlider(
            values: _range,
            min: PriceFilterSheet.minBound,
            max: PriceFilterSheet.maxBound,
            divisions: 40,
            labels: RangeLabels(
              '\$${_range.start.toStringAsFixed(0)}',
              '\$${_range.end.toStringAsFixed(0)}',
            ),
            onChanged: (values) => setState(() => _range = values),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ref.read(productFilterProvider.notifier).clearPriceRange();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Clear'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    ref.read(productFilterProvider.notifier).setPriceRange(
                          _range.start,
                          _range.end,
                        );
                    Navigator.of(context).pop();
                  },
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
