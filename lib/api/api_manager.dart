import '../core/network/dio_client.dart';

/// Add backend-specific endpoint methods and response parsing here.
class ApiManager {
  ApiManager(this.client);

  final DioClient client;
}
