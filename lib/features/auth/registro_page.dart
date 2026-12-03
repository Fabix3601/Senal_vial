import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/auth_repository.dart';
import '../../shared/errores.dart';
import '../../shared/validadores.dart';
import '../../shared/widgets.dart';

class RegistroPage extends StatefulWidget {
  const RegistroPage({super.key});
  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  final _confirmar = TextEditingController();
  bool _cargando = false;

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _clave.dispose();
    _confirmar.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    if (_cargando || !_form.currentState!.validate()) return;
    setState(() => _cargando = true);
    try {
      await context.read<AuthRepository>().registrar(
          nombre: _nombre.text, correo: _correo.text, clave: _clave.text);
      // Al crear la cuenta la sesión se abre sola; cerramos esta pantalla.
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) mostrarMensaje(context, mensajeDeError(e, accion: 'crear la cuenta'), error: true);
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Crear cuenta')),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: Form(
                  key: _form,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    TextFormField(
                      controller: _nombre,
                      decoration: const InputDecoration(labelText: 'Nombre completo'),
                      textInputAction: TextInputAction.next,
                      validator: obligatorio,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _correo,
                      decoration: const InputDecoration(labelText: 'Correo'),
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      validator: validarCorreo,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _clave,
                      decoration: const InputDecoration(labelText: 'Contraseña'),
                      obscureText: true,
                      textInputAction: TextInputAction.next,
                      validator: validarClave,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _confirmar,
                      decoration: const InputDecoration(labelText: 'Confirmar contraseña'),
                      obscureText: true,
                      validator: (v) => v != _clave.text ? 'Las contraseñas no coinciden' : null,
                    ),
                    const SizedBox(height: 20),
                    FilledButton(
                      onPressed: _cargando ? null : _registrar,
                      child: Text(_cargando ? 'Registrando...' : 'Registrar'),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}
