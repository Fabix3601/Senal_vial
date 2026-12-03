import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  AuthRepository({FirebaseAuth? auth}) : _auth = auth ?? FirebaseAuth.instance;
  final FirebaseAuth _auth;

  Stream<User?> get sesion => _auth.authStateChanges();
  User? get usuario => _auth.currentUser;

  Future<void> ingresar(String correo, String clave) =>
      _auth.signInWithEmailAndPassword(email: correo.trim(), password: clave);

  Future<void> registrar({
    required String nombre,
    required String correo,
    required String clave,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
        email: correo.trim(), password: clave);
    await cred.user?.updateDisplayName(nombre.trim());
  }

  Future<void> cerrarSesion() => _auth.signOut();
}
