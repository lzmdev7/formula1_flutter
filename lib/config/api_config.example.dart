// ════════════════════════════════════════════════════════════════════════════
// ⚠️  INSTRUCCIONES PARA DESARROLLADORES
// ⚠️  1. Copia este archivo como api_config.dart
// ⚠️  2. Reemplaza TU_API_TOKEN_AQUI con tu token real de SportMonks
// ⚠️  3. Obtén tu token en: https://www.sportmonks.com/formula-1-api
// ════════════════════════════════════════════════════════════════════════════

class ApiConfig {
  static const String sportMonksApiToken = 'TU_API_TOKEN_AQUI';
  
  static const String baseUrl = 'https://api.sportmonks.com/v3';
  static const int timeoutSeconds = 10;
  
  static Map<String, String> get headers => {
    'Authorization': 'Bearer $sportMonksApiToken',
    'Accept': 'application/json',
  };
}