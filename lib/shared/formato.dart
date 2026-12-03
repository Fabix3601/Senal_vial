String dosDigitos(int n) => n.toString().padLeft(2, '0');

String formatearFecha(DateTime? f) {
  if (f == null) return 'Fecha pendiente';
  final l = f.toLocal();
  return '${dosDigitos(l.day)}/${dosDigitos(l.month)}/${l.year} '
      '${dosDigitos(l.hour)}:${dosDigitos(l.minute)}';
}
