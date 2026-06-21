// ignore_for_file: avoid_print
//
// Part 3 - Q3: Dart function to debounce user input (search optimization).
//
// A debouncer delays running an action until a quiet period has elapsed since
// the last call. Typing quickly therefore triggers the action only once - after
// the user stops - instead of once per keystroke. This is exactly how the app's
// search field (see lib/core/utils/debounce.dart) avoids spamming the API.
//
// Run: dart solutions/dart/debounce.dart

import 'dart:async';

/// Returns a function that, when called repeatedly, only invokes [action]
/// after [duration] has passed without another call.
void Function(T) debounce<T>(
  void Function(T) action, {
  Duration duration = const Duration(milliseconds: 400),
}) {
  Timer? timer;
  return (T value) {
    timer?.cancel();
    timer = Timer(duration, () => action(value));
  };
}

Future<void> main() async {
  final search = debounce<String>(
    (query) => print('Searching API for: "$query"'),
    duration: const Duration(milliseconds: 300),
  );

  // Simulate fast typing: only the final value should trigger a search.
  for (final keystroke in ['f', 'fl', 'flu', 'flut', 'flutt', 'flutter']) {
    search(keystroke);
    await Future<void>.delayed(const Duration(milliseconds: 100));
  }

  // Wait past the debounce window so the queued action fires.
  await Future<void>.delayed(const Duration(milliseconds: 400));
  // Expected output: Searching API for: "flutter"
}
