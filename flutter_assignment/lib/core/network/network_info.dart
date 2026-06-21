import 'package:connectivity_plus/connectivity_plus.dart';

/// Abstraction over connectivity checks so the repository can decide between
/// hitting the network and falling back to cache.
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  NetworkInfoImpl(this._connectivity);

  final Connectivity _connectivity;

  @override
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    // connectivity_plus returns a list; we're online if any result is not none.
    return results.any((r) => r != ConnectivityResult.none);
  }
}
