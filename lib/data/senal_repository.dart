import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../shared/errores.dart';
import '../shared/validadores.dart';
import 'modelos.dart';

class SenalRepository {
  SenalRepository({FirebaseFirestore? db, FirebaseAuth? auth})
      : _db = db ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseAuth _auth;

  static const String coleccion = 'senales_viales';
  CollectionReference<Map<String, dynamic>> get _col => _db.collection(coleccion);

  /// Todas las señaléticas activas de la empresa, ordenadas por código.
  Stream<List<Senal>> observarActivas() => _col
      .orderBy('codigo')
      .snapshots()
      .map((s) => s.docs
          .map((d) => Senal.desdeMapa(d.id, d.data()))
          .where((x) => x.activa)
          .toList());

  Stream<Senal?> observar(String id) => _col.doc(id).snapshots().map((d) {
        final datos = d.data();
        return datos == null ? null : Senal.desdeMapa(d.id, datos);
      });

  /// Resuelve el contenido de un QR (el código) a una señalética existente.
  Future<Senal?> buscarPorCodigo(String codigo, {bool soloServidor = false}) async {
    final r = await _col
        .where('codigo', isEqualTo: normalizarCodigo(codigo))
        .limit(1)
        .get(GetOptions(source: soloServidor ? Source.server : Source.serverAndCache));
    if (r.docs.isEmpty) return null;
    final d = r.docs.first;
    return Senal.desdeMapa(d.id, d.data());
  }

  Future<void> crear({
    required String codigo,
    required String tipo,
    required String descripcion,
    required String ubicacion,
    required EstadoConservacion estado,
  }) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) throw const SesionExpiradaException();
    final id = normalizarCodigo(codigo);

    // Consulta contra el servidor: si no hay red falla aquí, sin falso éxito.
    final existente = await buscarPorCodigo(id, soloServidor: true)
        .timeout(const Duration(seconds: 15));
    if (existente != null) throw const CodigoDuplicadoException();

    await _col.doc(id).set({
      'codigo': id,
      'tipo': tipo,
      'descripcion': descripcion.trim(),
      'ubicacion': ubicacion.trim(),
      'estadoConservacion': estado.etiqueta,
      'creadoPor': uid,
      'fechaCreacion': FieldValue.serverTimestamp(),
      'activa': true,
    }).timeout(const Duration(seconds: 15));
  }
}
