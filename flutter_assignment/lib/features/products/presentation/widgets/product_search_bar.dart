import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/debounce.dart';
import '../state/product_filter.dart';

/// Debounced search field bound to [productFilterProvider]. Keystrokes are
/// throttled by [Debouncer] so the API is only hit after the user pauses.
class ProductSearchBar extends ConsumerStatefulWidget {
  const ProductSearchBar({super.key});

  @override
  ConsumerState<ProductSearchBar> createState() => _ProductSearchBarState();
}

class _ProductSearchBarState extends ConsumerState<ProductSearchBar> {
  final _controller = TextEditingController();
  final _debouncer = Debouncer();

  @override
  void initState() {
    super.initState();
    // Rebuild so the clear (x) button appears/disappears with the text.
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _debouncer.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debouncer.run(() {
      ref.read(productFilterProvider.notifier).setSearch(value);
    });
  }

  void _clear() {
    _controller.clear();
    _debouncer.dispose();
    ref.read(productFilterProvider.notifier).setSearch('');
  }

  @override
  Widget build(BuildContext context) {
    final hasText = _controller.text.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        onChanged: _onChanged,
        decoration: InputDecoration(
          hintText: 'Search products by title',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: hasText
              ? IconButton(icon: const Icon(Icons.close), onPressed: _clear)
              : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          isDense: true,
        ),
      ),
    );
  }
}
