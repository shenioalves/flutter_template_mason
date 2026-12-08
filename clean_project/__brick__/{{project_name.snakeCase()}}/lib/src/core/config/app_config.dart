/*
 * ARQUIVO: lib/src/core/config/app_config.dart
 * RESPONSABILIDADE: Configuração de cada ambiente (flavor) do app.
 *
 * O ambiente é escolhido pelo entrypoint (lib/main_develop.dart ou
 * lib/main_production.dart), rodado junto com o `--flavor` de mesmo nome.
 * A URL da API vem do `.env` (API_URL_DEV / API_URL_PROD).
 */

import 'package:flutter_dotenv/flutter_dotenv.dart';

// TODO(flavors): acrescente aqui os valores que mudam por ambiente
// (ex.: opções do Firebase, chaves públicas de analytics).
enum AppFlavor { develop, production }

/// Sobrescreve a URL da API do flavor, para apontar para um back local:
/// `--dart-define=API_URL=http://10.0.2.2:8080`.
const String _apiUrlOverride = String.fromEnvironment('API_URL');

class AppConfig {
  const AppConfig._({required this.flavor, required this.apiUrlEnvKey});

  final AppFlavor flavor;

  /// Chave do `.env` com a URL da API deste flavor.
  final String apiUrlEnvKey;

  /// URL base da API usada pelo Dio. Exige o `.env` já carregado.
  String get apiUrl {
    if (_apiUrlOverride.isNotEmpty) return _apiUrlOverride;
    final url = dotenv.env[apiUrlEnvKey];
    if (url == null || url.isEmpty) {
      throw StateError('$apiUrlEnvKey não definido no .env.');
    }
    return url;
  }

  bool get isProduction => flavor == AppFlavor.production;

  static const AppConfig develop = AppConfig._(
    flavor: AppFlavor.develop,
    apiUrlEnvKey: 'API_URL_DEV',
  );

  static const AppConfig production = AppConfig._(
    flavor: AppFlavor.production,
    apiUrlEnvKey: 'API_URL_PROD',
  );
}
