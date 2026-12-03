import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/auth_gate.dart';
import 'app/marca.dart';
import 'data/auth_repository.dart';
import 'data/inspeccion_repository.dart';
import 'data/senal_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // El modo sin conexión está fuera de alcance: sin caché local no hay datos
  // "fantasma" ni éxitos falsos cuando no hay red.
  FirebaseFirestore.instance.settings = const Settings(persistenceEnabled: false);
  runApp(const SenalVialApp());
}

class SenalVialApp extends StatelessWidget {
  const SenalVialApp({super.key});

  @override
  Widget build(BuildContext context) => MultiProvider(
        providers: [
          Provider<AuthRepository>(create: (_) => AuthRepository()),
          Provider<SenalRepository>(create: (_) => SenalRepository()),
          Provider<InspeccionRepository>(create: (_) => InspeccionRepository()),
        ],
        child: MaterialApp(
          title: 'Señal Vial',
          debugShowCheckedModeBanner: false,
          theme: construirTema(),
          home: const AuthGate(),
        ),
      );
}
