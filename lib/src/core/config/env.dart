class AppEnv {
  const AppEnv._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://192.168.1.10:3000/api',
  );

  static const String socketUrl = String.fromEnvironment(
    'SOCKET_URL',
    defaultValue: 'http://192.168.1.10:3000',
  );

  static const String deviceRole = String.fromEnvironment(
    'DEVICE_ROLE',
    defaultValue: 'tablet',
  );
}
