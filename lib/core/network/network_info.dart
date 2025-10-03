import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

/// Interface for checking network connectivity.
abstract interface class NetworkInfoRepository {
  /// Returns true if the device is connected to the internet.
  Future<bool> get isConnected;
}

/// Implementation of [NetworkInfoRepository] using connectivity_plus package.
final class NetworkInfoRepositoryImpl implements NetworkInfoRepository {
  /// Creates a new instance of [NetworkInfoRepositoryImpl].
  const NetworkInfoRepositoryImpl(this._connectionChecker);

  final Connectivity _connectionChecker;

  @override
  Future<bool> get isConnected async {
    try {
      /// Check connectivity status
      final result = await _connectionChecker.checkConnectivity();

      /// Check if the device is connected to the internet
      final response = await http.get(Uri.parse('https://www.google.com'));

      /// Return true if the device is connected to the internet
      return response.statusCode == 200 ||
          result.contains(ConnectivityResult.wifi) ||
          result.contains(ConnectivityResult.mobile) ||
          result.contains(ConnectivityResult.ethernet) ||
          result.contains(ConnectivityResult.vpn);
    } catch (_) {
      return false;
    }
  }
}
