import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial/shared/validadores.dart';

void main() {
  group('correo', () {
    test('acepta formato válido', () => expect(validarCorreo('tec@empresa.cl'), isNull));
    test('rechaza vacío', () => expect(validarCorreo('  '), isNotNull));
    test('rechaza sin arroba', () => expect(validarCorreo('tecempresa.cl'), isNotNull));
    test('rechaza sin dominio', () => expect(validarCorreo('tec@empresa'), isNotNull));
  });

  group('clave', () {
    test('rechaza corta', () => expect(validarClave('12345'), isNotNull));
    test('acepta 6 o más', () => expect(validarClave('123456'), isNull));
  });

  group('código de señalética', () {
    test('normaliza a mayúsculas', () => expect(normalizarCodigo(' sig-0001 '), 'SIG-0001'));
    test('acepta SIG-0001', () => expect(validarCodigoSenal('SIG-0001'), isNull));
    test('acepta minúsculas (se normaliza)', () => expect(validarCodigoSenal('sig-0002'), isNull));
    test('rechaza vacío', () => expect(validarCodigoSenal(''), isNotNull));
    test('rechaza barras (no válido como ID de documento)',
        () => expect(validarCodigoSenal('SIG/0001'), isNotNull));
    test('rechaza demasiado corto', () => expect(validarCodigoSenal('A1'), isNotNull));
  });

  group('contenido del QR', () {
    test('código plausible', () => expect(esCodigoQrPlausible('SIG-0001'), isTrue));
    test('URL no es plausible', () => expect(esCodigoQrPlausible('https://x.cl/a'), isFalse));
    test('nulo no es plausible', () => expect(esCodigoQrPlausible(null), isFalse));
  });
}
