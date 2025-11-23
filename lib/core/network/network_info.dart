import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
  Stream<bool> get onConnectivityChanged;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    final result = await connectivity.checkConnectivity();
    return _isConnectedResult(result);
  }

  @override
  Stream<bool> get onConnectivityChanged {
    return connectivity.onConnectivityChanged.map((result) {
      return _isConnectedResult(result);
    });
  }

  bool _isConnectedResult(List<ConnectivityResult> result) {
    // Check if any result indicates connectivity
    return result.any((element) =>
        element == ConnectivityResult.mobile ||
        element == ConnectivityResult.wifi ||
        element == ConnectivityResult.ethernet);
  }
}