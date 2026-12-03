import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/marca.dart';
import '../../data/inspeccion_repository.dart';
import '../../data/modelos.dart';
import '../../shared/validadores.dart';
import '../../shared/widgets.dart';
import 'inspeccion_controller.dart';

/// Formulario de inspección (RF-34, RF-35, RF-37 y fotografía RF-31/32).
class InspeccionPage extends StatelessWidget {
  const InspeccionPage({super.key, required this.senal});
  final Senal senal;

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (c) =>
            InspeccionController(c.read<InspeccionRepository>(), senaleticaId: senal.id),
        child: _Formulario(senal: senal),
      );
}

class _Formulario extends StatefulWidget {
  const _Formulario({required this.senal});
  final Senal senal;
  @override
  State<_Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<_Formulario> {
  final _form = GlobalKey<FormState>();
  final _observacion = TextEditingController();
  final _recomendacion = TextEditingController();

  @override
  void dispose() {
    _observacion.dispose();
    _recomendacion.dispose();
    super.dispose();
  }

  Future<void> _tomarFoto() async {
    final resultado = await context.read<InspeccionController>().capturarFoto();
    if (!mounted) return;
    switch (resultado) {
      case ResultadoFoto.capturada:
      case ResultadoFoto.cancelada:
        break;
      case ResultadoFoto.permisoDenegado:
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Permiso de cámara denegado'),
            content: const Text(
                'Para adjuntar la fotografía de la inspección necesitamos usar la cámara.\n\n'
                'Puedes volver a intentarlo y aceptar el permiso, o activarlo en '
                'Ajustes > Aplicaciones > Señal Vial > Permisos. '
                'Mientras tanto puedes completar el resto del formulario.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cerrar')),
              FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  _tomarFoto();
                },
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );
      case ResultadoFoto.error:
        mostrarMensaje(context, 'No se pudo abrir la cámara. Inténtalo nuevamente.', error: true);
    }
  }

  Future<void> _guardar() async {
    final c = context.read<InspeccionController>();
    // Se validan los campos antes: si falta la foto, el controlador lo informa.
    if (!_form.currentState!.validate()) return;
    final ok = await c.guardar(
        observacion: _observacion.text, recomendacion: _recomendacion.text);
    if (!mounted) return;
    if (ok) {
      mostrarMensaje(context, 'Inspección guardada correctamente');
      Navigator.pop(context);
    } else if (c.error != null) {
      mostrarMensaje(context, c.error!, error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<InspeccionController>();
    return Scaffold(
      appBar: AppBar(title: Text('Inspección ${widget.senal.codigo}')),
      body: SafeArea(
        child: Form(
          key: _form,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Estado de conservación', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<EstadoConservacion>(
              segments: EstadoConservacion.values
                  .map((e) => ButtonSegment(value: e, label: Text(e.etiqueta)))
                  .toList(),
              selected: {c.estado},
              onSelectionChanged:
                  c.guardando ? null : (s) => c.cambiarEstado(s.first),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _observacion,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Observación técnica'),
              validator: obligatorio,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _recomendacion,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Recomendación'),
              validator: obligatorio,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: c.guardando ? null : _tomarFoto,
              icon: const Icon(Icons.camera_alt),
              label: Text(c.foto == null ? 'Capturar fotografía' : 'Volver a capturar'),
            ),
            const SizedBox(height: 12),
            if (c.foto != null)
              Semantics(
                label: 'Vista previa de la fotografía capturada',
                image: true,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(File(c.foto!.path), height: 240, fit: BoxFit.cover),
                ),
              )
            else
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: Text('Aún no hay fotografía capturada.', textAlign: TextAlign.center),
                ),
              ),
            if (c.error != null) ...[
              const SizedBox(height: 12),
              Semantics(
                liveRegion: true,
                child: Text(c.error!, style: const TextStyle(color: Marca.malo)),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: c.guardando ? null : _guardar,
              icon: c.guardando
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : const Icon(Icons.cloud_upload),
              label: Text(c.guardando ? 'Guardando...' : 'Guardar inspección'),
            ),
          ]),
        ),
      ),
    );
  }
}
