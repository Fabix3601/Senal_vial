import 'dart:async';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../shared/errores.dart';
import 'modelos.dart';
import 'senal_repository.dart';

class InspeccionRepository {
  InspeccionRepository({
    FirebaseFirestore? db,
    FirebaseStorage? storage,
    FirebaseAuth? auth,
  })  : _db = db ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance,
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseFirestore _db;
  final FirebaseStorage _storage;
  final FirebaseAuth _auth;

  static const String coleccion = 'inspecciones';

  /// Historial de una señalética, de la más reciente a la más antigua.
  /// Se ordena en el cliente para no depender de un índice compuesto.
  Stream<List<Inspeccion>> historial(String senaleticaId) => _db
          .collection(coleccion)
          .where('senaleticaId', isEqualTo: senaleticaId)
          .snapshots()
          .map((s) {
        final lista =
            s.docs.map((d) => Inspeccion.desdeMapa(d.id, d.data())).toList();
        // fechaHora nula = escritura pendiente de confirmar: va primero.
        lista.sort((a, b) => (b.fechaHora ?? DateTime.now())
            .compareTo(a.fechaHora ?? DateTime.now()));
        return lista;
      });

  /// El ID se crea una sola vez por formulario: si el técnico reintenta tras un
  /// fallo, se sobrescribe el mismo registro y no se duplican inspecciones.
  DocumentReference<Map<String, dynamic>> nuevaReferencia() =>
      _db.collection(coleccion).doc();

  Future<void> guardar({
    required String senaleticaId,
    required DocumentReference<Map<String, dynamic>> referencia,
    required File foto,
    required EstadoConservacion estado,
    required String observacion,
    required String recomendacion,
  }) async {
    final user = _auth.currentUser;
    if (user == null) throw const SesionExpiradaException();

    // 1) Foto primero: sin red falla aquí y nunca se muestra un éxito falso.
    final archivo = _storage.ref().child('inspecciones/${referencia.id}.jpg');
    await archivo
        .putFile(
          foto,
          SettableMetadata(contentType: 'image/jpeg', customMetadata: {
            'senaleticaId': senaleticaId,
            'inspeccionId': referencia.id,
            'tecnicoUid': user.uid,
          }),
        )
        .timeout(const Duration(seconds: 60));
    final url = await archivo.getDownloadURL().timeout(const Duration(seconds: 20));

    // 2) Inspección + estado de la señalética en un solo lote atómico.
    final lote = _db.batch();
    lote.set(referencia, {
      'id': referencia.id,
      'senaleticaId': senaleticaId,
      'tecnicoUid': user.uid,
      'tecnicoEmail': user.email ?? '',
      'fechaHora': FieldValue.serverTimestamp(),
      'estadoConservacion': estado.etiqueta,
      'observacion': observacion.trim(),
      'recomendacion': recomendacion.trim(),
      'fotoPath': archivo.fullPath,
      'fotoUrl': url,
    });
    lote.update(_db.collection(SenalRepository.coleccion).doc(senaleticaId),
        {'estadoConservacion': estado.etiqueta});

    try {
      await lote.commit().timeout(const Duration(seconds: 20));
    } on TimeoutException {
      rethrow; // puede confirmarse más tarde: no borramos la foto
    } catch (_) {
      try {
        await archivo.delete(); // evita fotos huérfanas
      } catch (_) {}
      rethrow;
    }
  }
}
