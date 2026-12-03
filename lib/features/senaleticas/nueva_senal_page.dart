import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/modelos.dart';
import '../../data/senal_repository.dart';
import '../../shared/errores.dart';
import '../../shared/validadores.dart';
import '../../shared/widgets.dart';

class NuevaSenalPage extends StatefulWidget {
  const NuevaSenalPage({super.key});
  @override
  State<NuevaSenalPage> createState() => _NuevaSenalPageState();
}

class _NuevaSenalPageState extends State<NuevaSenalPage> {
  static const _tipos = ['Preventiva', 'Reglamentaria', 'Informativa'];

  final _form = GlobalKey<FormState>();
  final _codigo = TextEditingController();
  final _descripcion = TextEditingController();
  final _ubicacion = TextEditingController();
  String? _tipo;
  EstadoConservacion? _estado;
  bool _guardando = false;

  @override
  void dispose() {
    _codigo.dispose();
    _descripcion.dispose();
    _ubicacion.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (_guardando || !_form.currentState!.validate()) return;
    setState(() => _guardando = true);
    try {
      await context.read<SenalRepository>().crear(
            codigo: _codigo.text,
            tipo: _tipo!,
            descripcion: _descripcion.text,
            ubicacion: _ubicacion.text,
            estado: _estado!,
          );
      if (!mounted) return;
      mostrarMensaje(context, 'Señalética guardada correctamente');
      Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        mostrarMensaje(context, mensajeDeError(e, accion: 'guardar la señalética'), error: true);
      }
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Nueva señalética')),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 500),
                child: Form(
                  key: _form,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    TextFormField(
                      controller: _codigo,
                      decoration: const InputDecoration(
                        labelText: 'Código / contenido del QR',
                        hintText: 'Ej: SIG-0001',
                        helperText: 'Identificador único. El QR solo contiene este código.',
                      ),
                      textCapitalization: TextCapitalization.characters,
                      textInputAction: TextInputAction.next,
                      validator: validarCodigoSenal,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _tipo,
                      decoration: const InputDecoration(labelText: 'Tipo'),
                      items: _tipos
                          .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                          .toList(),
                      onChanged: (v) => setState(() => _tipo = v),
                      validator: (v) => v == null ? 'Selecciona un tipo' : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _descripcion,
                      decoration: const InputDecoration(labelText: 'Descripción'),
                      textInputAction: TextInputAction.next,
                      validator: obligatorio,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _ubicacion,
                      decoration: const InputDecoration(labelText: 'Ubicación'),
                      validator: obligatorio,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<EstadoConservacion>(
                      value: _estado,
                      decoration: const InputDecoration(labelText: 'Estado de conservación'),
                      items: EstadoConservacion.values
                          .map((v) => DropdownMenuItem(value: v, child: Text(v.etiqueta)))
                          .toList(),
                      onChanged: (v) => setState(() => _estado = v),
                      validator: (v) => v == null ? 'Selecciona un estado' : null,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _guardando ? null : _guardar,
                      icon: const Icon(Icons.save),
                      label: Text(_guardando ? 'Guardando...' : 'Guardar señalética'),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}
