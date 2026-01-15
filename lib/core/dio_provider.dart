import 'package:dio/dio.dart';
import 'config.dart';

Dio buildDio() {
  return Dio(
    BaseOptions(
      baseUrl: '${AppConfig.supabaseUrl}/rest/v1',
      headers: {
        'apikey': AppConfig.supabaseAnonKey,
        'Authorization': 'Bearer ${AppConfig.supabaseAnonKey}',
        'Content-Type': 'application/json',
      },
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );
}
