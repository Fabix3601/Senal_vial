import 'package:cloud_firestore/cloud_firestore.dart';

/// Opciones controladas del estado de conservación (RF-35).
enum EstadoConservacion {
  bueno('Bueno'),
  regular('Regular'),
  malo('Malo');

  const EstadoConservacion(this.etiqueta);
  final String etiqueta;

  static EstadoConservacion? desdeTexto(Object? texto) {
    for (final e in values) {
      if (e.etiqueta == texto) return e;
    }
    return null;
  }
}

String _texto(Object? v) => v is String ? v : '';
DateTime? _fecha(Object? v) => v is Timestamp ? v.toDate() : null;

class Senal {
  const Senal({
    required this.id,
    required this.codigo,
    required this.tipo,
    required this.descripcion,
    required this.ubicacion,
    required this.estado,
    required this.creadoPor,
    required this.activa,
    this.fechaCreacion,
  });

  final String id;
  final String codigo;
  final String tipo;
  final String descripcion;
  final String ubicacion;
  final EstadoConservacion? estado;
  final String creadoPor;
  final bool activa;
  final DateTime? fechaCreacion;

  /// Tolerante a campos ausentes o con tipo inesperado: nunca lanza.
  factory Senal.desdeMapa(String id, Map<String, dynamic> d) => Senal(
        id: id,
        codigo: _texto(d['codigo']).isEmpty ? id : _texto(d['codigo']),
        tipo: _texto(d['tipo']),
        descripcion: _texto(d['descripcion']),
        ubicacion: _texto(d['ubicacion']),
        estado: EstadoConservacion.desdeTexto(d['estadoConservacion']),
        creadoPor: _texto(d['creadoPor']),
        activa: d['activa'] != false,
        fechaCreacion: _fecha(d['fechaCreacion']),
      );
}

class Inspeccion {
  const Inspeccion({
    required this.id,
    required this.senaleticaId,
    required this.tecnicoUid,
    required this.tecnicoEmail,
    required this.fechaHora,
    required this.estado,
    required this.observacion,
    required this.recomendacion,
    required this.fotoPath,
    required this.fotoUrl,
  });

  final String id;
  final String senaleticaId;
  final String tecnicoUid;
  final String tecnicoEmail;
  final DateTime? fechaHora;
  final EstadoConservacion? estado;
  final String observacion;
  final String recomendacion;
  final String fotoPath;
  final String fotoUrl;

  factory Inspeccion.desdeMapa(String id, Map<String, dynamic> d) => Inspeccion(
        id: id,
        senaleticaId: _texto(d['senaleticaId']),
        tecnicoUid: _texto(d['tecnicoUid']),
        tecnicoEmail: _texto(d['tecnicoEmail']),
        fechaHora: _fecha(d['fechaHora']),
        estado: EstadoConservacion.desdeTexto(d['estadoConservacion']),
        observacion: _texto(d['observacion']),
        recomendacion: _texto(d['recomendacion']),
        fotoPath: _texto(d['fotoPath']),
        fotoUrl: _texto(d['fotoUrl']),
      );
}
