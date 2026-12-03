/// Validadores puros (sin Flutter ni Firebase) para poder probarlos con test.
String? obligatorio(String? texto, [String mensaje = 'Campo obligatorio']) =>
    texto == null || texto.trim().isEmpty ? mensaje : null;

final RegExp _formatoCorreo = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

String? validarCorreo(String? texto) {
  if (texto == null || texto.trim().isEmpty) return 'Ingresa tu correo';
  return _formatoCorreo.hasMatch(texto.trim()) ? null : 'Correo no válido';
}

String? validarClave(String? texto) {
  if (texto == null || texto.isEmpty) return 'Ingresa tu contraseña';
  if (texto.length < 6) return 'Mínimo 6 caracteres';
  return null;
}

/// El código se guarda en mayúsculas y sin espacios: "sig-0001 " -> "SIG-0001".
String normalizarCodigo(String texto) => texto.trim().toUpperCase();

final RegExp _formatoCodigo = RegExp(r'^[A-Z0-9][A-Z0-9-]{2,19}$');

String? validarCodigoSenal(String? texto) {
  if (texto == null || texto.trim().isEmpty) return 'Campo obligatorio';
  return _formatoCodigo.hasMatch(normalizarCodigo(texto))
      ? null
      : 'Usa 3 a 20 letras, números o guiones (ej: SIG-0001)';
}

/// Un QR válido de este proyecto solo contiene el identificador, nunca datos
/// personales. Descartamos de inmediato lo que no tenga ese formato.
bool esCodigoQrPlausible(String? crudo) =>
    crudo != null && _formatoCodigo.hasMatch(normalizarCodigo(crudo));
