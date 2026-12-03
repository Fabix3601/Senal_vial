import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/inspeccion_repository.dart';
import '../../data/modelos.dart';
import '../../shared/errores.dart';

enum ResultadoFoto { capturada, cancelada, permisoDenegado, error }

/// Estado y lógica del formulario de inspección. La vista solo dibuja.
class InspeccionController extends ChangeNotifier {
  InspeccionController(this._repo, {required this.senaleticaId})
      : _referencia = _repo.nuevaReferencia();

  final InspeccionRepository _repo;
  final String senaleticaId;
  final DocumentReference<Map<String, dynamic>> _referencia;
  final ImagePicker _picker = ImagePicker();

  EstadoConservacion estado = EstadoConservacion.bueno;
  XFile? foto;
  bool guardando = false;
  String? error;
  bool _liberado = false;

  void _avisar() {
    if (!_liberado) notifyListeners();
  }

  void cambiarEstado(EstadoConservacion nuevo) {
    estado = nuevo;
    _avisar();
  }

  /// Abre la cámara real del dispositivo (no la galería).
  Future<ResultadoFoto> capturarFoto() async {
    try {
      final imagen = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 1600,
      );
      if (imagen == null) return ResultadoFoto.cancelada;
      foto = imagen;
      error = null;
      _avisar();
      return ResultadoFoto.capturada;
    } on PlatformException catch (e) {
      return e.code == 'camera_access_denied'
          ? ResultadoFoto.permisoDenegado
          : ResultadoFoto.error;
    } catch (_) {
      return ResultadoFoto.error;
    }
  }

  /// Devuelve true solo si todo quedó guardado de verdad.
  Future<bool> guardar({required String observacion, required String recomendacion}) async {
    if (guardando) return false; // evita envíos duplicados por pulsaciones repetidas
    if (foto == null) {
      error = 'Debes capturar una fotografía antes de guardar.';
      _avisar();
      return false;
    }
    guardando = true;
    error = null;
    _avisar();
    try {
      await _repo.guardar(
        senaleticaId: senaleticaId,
        referencia: _referencia,
        foto: File(foto!.path),
        estado: estado,
        observacion: observacion,
        recomendacion: recomendacion,
      );
      return true;
    } catch (e) {
      error = mensajeDeError(e, accion: 'guardar la inspección');
      return false;
    } finally {
      guardando = false;
      _avisar();
    }
  }

  @override
  void dispose() {
    _liberado = true;
    super.dispose();
  }
}
