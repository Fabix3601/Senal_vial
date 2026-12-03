import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/inspeccion_repository.dart';
import '../../data/modelos.dart';
import '../../data/senal_repository.dart';
import '../../shared/errores.dart';
import '../../shared/formato.dart';
import '../../shared/widgets.dart';
import '../inspecciones/inspeccion_page.dart';

/// Ficha de la señalética (RF-29) con su historial de inspecciones (RF-45).
class DetalleSenalPage extends StatelessWidget {
  const DetalleSenalPage({super.key, required this.inicial});
  final Senal inicial;

  @override
  Widget build(BuildContext context) => StreamBuilder<Senal?>(
        // Se escucha el documento para ver el estado actualizado tras inspeccionar.
        stream: context.read<SenalRepository>().observar(inicial.id),
        initialData: inicial,
        builder: (context, snapshot) {
          final senal = snapshot.data ?? inicial;
          return Scaffold(
            appBar: AppBar(title: Text(senal.codigo)),
            body: ListView(padding: const EdgeInsets.all(16), children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(senal.codigo, style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    EstadoChip(estado: senal.estado),
                    const SizedBox(height: 12),
                    Text('Tipo: ${senal.tipo}'),
                    Text('Descripción: ${senal.descripcion}'),
                    Text('Ubicación: ${senal.ubicacion}'),
                  ]),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => InspeccionPage(senal: senal)),
                ),
                icon: const Icon(Icons.assignment_add),
                label: const Text('Registrar inspección'),
              ),
              const SizedBox(height: 20),
              Text('Historial de inspecciones',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              _Historial(senalId: senal.id),
            ]),
          );
        },
      );
}

class _Historial extends StatefulWidget {
  const _Historial({required this.senalId});
  final String senalId;
  @override
  State<_Historial> createState() => _HistorialState();
}

class _HistorialState extends State<_Historial> {
  Stream<List<Inspeccion>>? _stream;

  void _recargar() => setState(
      () => _stream = context.read<InspeccionRepository>().historial(widget.senalId));

  @override
  Widget build(BuildContext context) {
    _stream ??= context.read<InspeccionRepository>().historial(widget.senalId);
    return StreamBuilder<List<Inspeccion>>(
      stream: _stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return ErrorVista(
            mensaje: mensajeDeError(snapshot.error!, accion: 'cargar el historial'),
            onReintentar: _recargar,
          );
        }
        if (!snapshot.hasData) {
          return const Padding(
              padding: EdgeInsets.all(24),
              child: CargandoVista(mensaje: 'Cargando historial...'));
        }
        final lista = snapshot.data!;
        if (lista.isEmpty) {
          return const Padding(
              padding: EdgeInsets.all(16),
              child: VacioVista(
                  icono: Icons.fact_check_outlined,
                  mensaje: 'Esta señalética aún no tiene inspecciones.'));
        }
        return Column(children: lista.map((x) => _TarjetaInspeccion(inspeccion: x)).toList());
      },
    );
  }
}

class _TarjetaInspeccion extends StatelessWidget {
  const _TarjetaInspeccion({required this.inspeccion});
  final Inspeccion inspeccion;

  void _verFoto(BuildContext context) => showDialog<void>(
        context: context,
        builder: (_) => Dialog(
          child: InteractiveViewer(
            child: Image.network(
              inspeccion.fotoUrl,
              errorBuilder: (_, __, ___) => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text('No se pudo cargar la fotografía.')),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final x = inspeccion;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (x.fotoUrl.isNotEmpty)
            Semantics(
              button: true,
              label: 'Ver fotografía de la inspección',
              child: InkWell(
                onTap: () => _verFoto(context),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    x.fotoUrl,
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const SizedBox(width: 64, height: 64, child: Icon(Icons.broken_image)),
                    loadingBuilder: (_, hijo, progreso) => progreso == null
                        ? hijo
                        : const SizedBox(
                            width: 64,
                            height: 64,
                            child: Center(child: CircularProgressIndicator(strokeWidth: 2))),
                  ),
                ),
              ),
            ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                EstadoChip(estado: x.estado),
                const SizedBox(width: 8),
                Expanded(
                    child: Text(formatearFecha(x.fechaHora),
                        style: Theme.of(context).textTheme.bodySmall)),
              ]),
              const SizedBox(height: 6),
              Text(x.observacion),
              if (x.recomendacion.isNotEmpty)
                Text('Recomendación: ${x.recomendacion}',
                    style: Theme.of(context).textTheme.bodySmall),
              Text('Técnico: ${x.tecnicoEmail}',
                  style: Theme.of(context).textTheme.bodySmall),
            ]),
          ),
        ]),
      ),
    );
  }
}
