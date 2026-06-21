import 'dart:async';
import 'dart:ui';

/// A reusable debouncer that delays running an action until [duration] has
/// elapsed without a new call. Used to throttle the search field so we don't
/// hit the API on every keystroke.
///
/// Each call to [run] cancels any pending action and reschedules it, so only
/// the final call within the quiet window actually fires.
class Debouncer {
  Debouncer({this.duration = const Duration(milliseconds: 450)});

  final Duration duration;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(duration, action);
  }

  /// Cancels any pending action. Call this from `dispose`.
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
