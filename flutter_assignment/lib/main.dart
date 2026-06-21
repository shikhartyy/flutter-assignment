import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/di/providers.dart';

Future<void> main() async {
  // Ensure plugin services (SharedPreferences) are ready before runApp.
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      // Inject the initialized SharedPreferences so the whole provider graph
      // can stay synchronous.
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const ProductsApp(),
    ),
  );
}
