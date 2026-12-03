import 'package:flutter/material.dart';

import '../app/marca.dart';
import '../data/modelos.dart';

void mostrarMensaje(BuildContext context, String texto, {bool error = false}) {
  final m = ScaffoldMessenger.of(context);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(
    content: Text(texto),
    backgroundColor: error ? Marca.malo : Marca.asfalto,
  ));
}

class CargandoVista extends StatelessWidget {
  const CargandoVista({super.key, this.mensaje = 'Cargando...'});
  final String mensaje;

  @override
  Widget build(BuildContext context) => Center(
        child: Semantics(
          label: mensaje,
          liveRegion: true,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 12),
            Text(mensaje),
          ]),
        ),
      );
}

class ErrorVista extends StatelessWidget {
  const ErrorVista({super.key, required this.mensaje, this.onReintentar});
  final String mensaje;
  final VoidCallback? onReintentar;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.error_outline, size: 48, color: Marca.malo),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
            if (onReintentar != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onReintentar,
                icon: const Icon(Icons.refresh),
                label: const Text('Reintentar'),
              ),
            ],
          ]),
        ),
      );
}

class VacioVista extends StatelessWidget {
  const VacioVista({super.key, required this.mensaje, this.icono = Icons.inbox_outlined});
  final String mensaje;
  final IconData icono;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icono, size: 48, color: Colors.black54),
            const SizedBox(height: 12),
            Text(mensaje, textAlign: TextAlign.center),
          ]),
        ),
      );
}

/// Chip de estado: usa color + ícono + texto (no depende solo del color).
class EstadoChip extends StatelessWidget {
  const EstadoChip({super.key, required this.estado});
  final EstadoConservacion? estado;

  @override
  Widget build(BuildContext context) {
    late final Color fondo;
    late final Color texto;
    late final IconData icono;
    switch (estado) {
      case EstadoConservacion.bueno:
        fondo = Marca.bueno; texto = Colors.white; icono = Icons.check_circle;
      case EstadoConservacion.regular:
        fondo = Marca.amarillo; texto = Marca.asfalto; icono = Icons.warning_amber_rounded;
      case EstadoConservacion.malo:
        fondo = Marca.malo; texto = Colors.white; icono = Icons.cancel;
      case null:
        fondo = Colors.grey.shade300; texto = Marca.asfalto; icono = Icons.help_outline;
    }
    final etiqueta = estado?.etiqueta ?? 'Sin estado';
    return Semantics(
      label: 'Estado de conservación: $etiqueta',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(color: fondo, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icono, size: 16, color: texto),
          const SizedBox(width: 4),
          Text(etiqueta,
              style: TextStyle(color: texto, fontWeight: FontWeight.w600)),
        ]),
      ),
    );
  }
}
