import 'package:flutter/material.dart';

/// Protege pantallas secundarias y también las que se muestran como estado
/// dentro del inicio. El botón físico debe regresar una ruta si existe; si no,
/// evita que Android cierre la aplicación y deja que la pantalla decida qué
/// hacer en el nivel raíz.
class JaleBackBoundary extends StatelessWidget {
  const JaleBackBoundary({super.key, required this.child, this.onRootBack});

  final Widget child;
  final VoidCallback? onRootBack;

  @override
  Widget build(BuildContext context) => PopScope<void>(
    canPop: false,
    onPopInvokedWithResult: (didPop, _) {
      if (didPop) return;
      final navigator = Navigator.of(context);
      if (navigator.canPop()) {
        navigator.pop();
      } else {
        onRootBack?.call();
      }
    },
    child: child,
  );
}
