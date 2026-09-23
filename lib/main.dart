import 'package:flutter/material.dart';

import 'app.dart';
import 'session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  installJaleGlobalErrorHandlers();
  try {
    await AuthService.instance.initialize();
  } catch (error, stack) {
    // El modo manual/offline y la pantalla de recuperación deben poder abrir
    // aunque el almacenamiento seguro o un deep link fallen al arrancar.
    reportJaleFatalError(error, stack);
  }
  runApp(const JaleRoot());
}
