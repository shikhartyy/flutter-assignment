// Part 3 - Q1: Call an API and display the data in a list (Flutter).
//
// A minimal, self-contained Flutter screen that fetches products from
// dummyjson using Dio and renders them in a ListView. This mirrors - in a
// single file - what the full app does across its clean-architecture layers.
//
// To try it standalone, set `home: const ApiListExample()` in a MaterialApp.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiListExample extends StatefulWidget {
  const ApiListExample({super.key});

  @override
  State<ApiListExample> createState() => _ApiListExampleState();
}

class _ApiListExampleState extends State<ApiListExample> {
  final Dio _dio = Dio();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _fetchProducts();
  }

  Future<List<Map<String, dynamic>>> _fetchProducts() async {
    final response = await _dio.get<Map<String, dynamic>>(
      'https://dummyjson.com/products',
      queryParameters: {'limit': 20},
    );
    final products = response.data?['products'] as List<dynamic>? ?? [];
    return products.cast<Map<String, dynamic>>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final products = snapshot.data ?? [];
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return ListTile(
                leading: Image.network(
                  product['thumbnail'] as String? ?? '',
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
                title: Text(product['title'] as String? ?? ''),
                subtitle: Text('\$${product['price']}'),
              );
            },
          );
        },
      ),
    );
  }
}
