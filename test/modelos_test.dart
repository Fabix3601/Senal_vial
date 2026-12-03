import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial/data/modelos.dart';

void main() {
  test('estado de conservación se resuelve desde texto', () {
    expect(EstadoConservacion.desdeTexto('Bueno'), EstadoConservacion.bueno);
    expect(EstadoConservacion.desdeTexto('Regular'), EstadoConservacion.regular);
    expect(EstadoConservacion.desdeTexto('Malo'), EstadoConservacion.malo);
    expect(EstadoConservacion.desdeTexto('otro'), isNull);
    expect(EstadoConservacion.desdeTexto(null), isNull);
  });

  test('Senal.desdeMapa tolera campos ausentes o de tipo incorrecto', () {
    final s = Senal.desdeMapa('SIG-0001', {'tipo': 5, 'activa': null});
    expect(s.codigo, 'SIG-0001'); // cae al ID si falta el código
    expect(s.tipo, '');
    expect(s.estado, isNull);
    expect(s.activa, isTrue);
  });

  test('Senal.desdeMapa lee una señalética completa', () {
    final s = Senal.desdeMapa('SIG-0002', {
      'codigo': 'SIG-0002',
      'tipo': 'Preventiva',
      'descripcion': 'Curva peligrosa',
      'ubicacion': 'Ruta 5 km 12',
      'estadoConservacion': 'Malo',
      'activa': false,
    });
    expect(s.estado, EstadoConservacion.malo);
    expect(s.activa, isFalse);
  });

  test('Inspeccion.desdeMapa no lanza con datos vacíos', () {
    final x = Inspeccion.desdeMapa('abc', {});
    expect(x.id, 'abc');
    expect(x.fechaHora, isNull);
    expect(x.fotoUrl, '');
  });
}
