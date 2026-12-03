import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/marca.dart';
import '../../data/auth_repository.dart';
import '../../shared/errores.dart';
import '../../shared/validadores.dart';
import '../../shared/widgets.dart';
import 'registro_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _cargando = false;
  bool _ocultar = true;

  @override
  void dispose() {
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  Future<void> _ingresar() async {
    if (_cargando || !_form.currentState!.validate()) return;
    setState(() => _cargando = true);
    try {
      await context.read<AuthRepository>().ingresar(_correo.text, _clave.text);
    } catch (e) {
      if (mounted) mostrarMensaje(context, mensajeDeError(e, accion: 'iniciar sesión'), error: true);
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: Form(
                  key: _form,
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    const Center(child: MarcaSenal(tamano: 96)),
                    const SizedBox(height: 12),
                    Text('Señal Vial',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800, color: Marca.asfalto)),
                    const SizedBox(height: 4),
                    const Text('Acceso de técnico', textAlign: TextAlign.center),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: _correo,
                      decoration: const InputDecoration(labelText: 'Correo'),
                      keyboardType: TextInputType.emailAddress,
                      autofillHints: const [AutofillHints.email],
                      textInputAction: TextInputAction.next,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: validarCorreo,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _clave,
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        suffixIcon: IconButton(
                          tooltip: _ocultar ? 'Mostrar contraseña' : 'Ocultar contraseña',
                          icon: Icon(_ocultar ? Icons.visibility : Icons.visibility_off),
                          onPressed: () => setState(() => _ocultar = !_ocultar),
                        ),
                      ),
                      obscureText: _ocultar,
                      autofillHints: const [AutofillHints.password],
                      onFieldSubmitted: (_) => _ingresar(),
                      validator: (v) => obligatorio(v, 'Ingresa tu contraseña'),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _cargando ? null : _ingresar,
                      icon: const Icon(Icons.login),
                      label: Text(_cargando ? 'Ingresando...' : 'Ingresar'),
                    ),
                    TextButton(
                      onPressed: _cargando
                          ? null
                          : () => Navigator.push(context,
                              MaterialPageRoute(builder: (_) => const RegistroPage())),
                      child: const Text('Crear cuenta'),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        ),
      );
}
