import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_cafe_frontend/src/core/network/api_client.dart';
import 'package:smart_cafe_frontend/src/core/network/socket_service.dart';
import 'package:smart_cafe_frontend/src/core/storage/local_store.dart';

class ServiceRegistry {
  ServiceRegistry._();

  static late final ApiClient apiClient;
  static late final SocketService socketService;
  static late final LocalStore localStore;

  static Future<void> bootstrap() async {
    apiClient = ApiClient();
    socketService = SocketService();
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    localStore = LocalStore(prefs);
  }
}
