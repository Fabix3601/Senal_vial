import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class CodigoDuplicadoException implements Exception {
  const CodigoDuplicadoException();
}

class SesionExpiradaException implements Exception {
  const SesionExpiradaException();
}

const String _sinConexion =
    'Sin conexión o conexión muy lenta. Revisa tu internet e inténtalo de nuevo.';

String mensajeAuth(FirebaseAuthException e) {
  switch (e.code) {
    case 'email-already-in-use':
      return 'Este correo ya está registrado.';
    case 'weak-password':
      return 'La contraseña es demasiado débil.';
    case 'invalid-email':
      return 'El correo no es válido.';
    case 'invalid-credential':
    case 'wrong-password':
    case 'user-not-found':
      return 'Correo o contraseña incorrectos.';
    case 'user-disabled':
      return 'Esta cuenta está deshabilitada.';
    case 'too-many-requests':
      return 'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';
    case 'network-request-failed':
      return _sinConexion;
    default:
      return 'No se pudo autenticar. Inténtalo nuevamente.';
  }
}

/// Traduce cualquier error técnico a un mensaje comprensible para el técnico.
String mensajeDeError(Object error, {String accion = 'completar la operación'}) {
  if (error is CodigoDuplicadoException) {
    return 'Ya existe una señalética con ese código.';
  }
  if (error is SesionExpiradaException) {
    return 'Tu sesión expiró. Vuelve a iniciar sesión.';
  }
  if (error is TimeoutException || error is SocketException) return _sinConexion;
  if (error is FirebaseAuthException) return mensajeAuth(error);
  if (error is FirebaseException) {
    switch (error.code) {
      case 'unavailable':
      case 'network-request-failed':
      case 'retry-limit-exceeded':
      case 'deadline-exceeded':
        return _sinConexion;
      case 'permission-denied':
      case 'unauthorized':
        return 'No tienes permisos para realizar esta operación.';
      case 'unauthenticated':
        return 'Tu sesión expiró. Vuelve a iniciar sesión.';
      case 'canceled':
        return 'La operación fue cancelada.';
      case 'object-not-found':
      case 'not-found':
        return 'No se encontró el recurso solicitado.';
      case 'quota-exceeded':
        return 'Se superó la cuota de almacenamiento del proyecto.';
    }
  }
  return 'No se pudo $accion. Inténtalo nuevamente.';
}
