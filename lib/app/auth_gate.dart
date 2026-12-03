import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/auth_repository.dart';
import '../features/auth/login_page.dart';
import '../features/senaleticas/senales_page.dart';
import '../shared/widgets.dart';

/// Puerta de acceso: sin sesión solo se ve el login (RF-28).
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) => StreamBuilder<User?>(
        stream: context.read<AuthRepository>().sesion,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(body: CargandoVista(mensaje: 'Verificando sesión...'));
          }
          if (snapshot.hasError) {
            return const Scaffold(
                body: ErrorVista(mensaje: 'No se pudo verificar la sesión. Reinicia la app.'));
          }
          return snapshot.data != null ? const SenalesPage() : const LoginPage();
        },
      );
}
