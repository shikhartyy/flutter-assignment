// Part 3 - Q2: Implement pagination in Flutter (infinite scroll / load more).
//
// A self-contained widget that loads products page-by-page from dummyjson and
// appends them as the user scrolls near the bottom. The full app implements the
// same idea with Riverpod (see lib/features/products/presentation/state/
// product_list_notifier.dart); this version keeps everything in one Stateful
// widget for clarity.
//
// To try it standalone, set `home: const PaginationExample()` in a MaterialApp.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class PaginationExample extends StatefulWidget {
  const PaginationExample({super.key});

  @override
  State<PaginationExample> createState() => _PaginationExampleState();
}

class _PaginationExampleState extends State<PaginationExample> {
  static const int _pageSize = 20;

  final Dio _dio = Dio();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _items = [];

  int _skip = 0;
  int _total = 0;
  bool _isLoading = false;
  bool get _hasMore => _items.length < _total || _total == 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadNextPage();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 300) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoading || !_hasMore) return;
    setState(() => _isLoading = true);

    final response = await _dio.get<Map<String, dynamic>>(
      'https://dummyjson.com/products',
      queryParameters: {'limit': _pageSize, 'skip': _skip},
    );
    final data = response.data ?? {};
    final products = (data['products'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();

    setState(() {
      _items.addAll(products);
      _skip += _pageSize;
      _total = (data['total'] as num?)?.toInt() ?? _total;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagination')),
      body: ListView.builder(
        controller: _scrollController,
        itemCount: _items.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= _items.length) {
            return const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          final product = _items[index];
          return ListTile(
            title: Text(product['title'] as String? ?? ''),
            subtitle: Text('\$${product['price']}'),
          );
        },
      ),
    );
  }
}
