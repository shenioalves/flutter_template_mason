/*
 * ARQUIVO: lib/bootstrap.dart
 * RESPONSABILIDADE: Inicialização comum a todos os ambientes (flavors).
 * COMO USAR: Chamado pelos entrypoints lib/main_develop.dart e
 * lib/main_production.dart com o AppConfig do ambiente.
 */
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:material_ui/material_ui.dart';

import 'src/core/config/app_config.dart';
import 'src/core/di/injection_container.dart';
import 'src/my_app.dart';

/// Sobe o app com a configuração do ambiente escolhido pelo entrypoint.
Future<void> bootstrap(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();

  // `appFlavor` vem do `--flavor` (nulo na web e nos testes). Evita rodar,
  // por exemplo, o binário production apontando para a API de develop.
  if (appFlavor != null && appFlavor != config.flavor.name) {
    throw StateError(
      'Entrypoint ${config.flavor.name} rodado com --flavor $appFlavor. '
      'Use -t lib/main_$appFlavor.dart.',
    );
  }

  // TODO(app): remova se o app precisar girar a tela.
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  await dotenv.load(fileName: '.env');

  await InjectionContainer.init(config);

  runApp(const MyApp());
}
