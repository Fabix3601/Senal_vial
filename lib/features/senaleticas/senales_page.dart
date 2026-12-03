import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/marca.dart';
import '../../data/auth_repository.dart';
import '../../data/modelos.dart';
import '../../data/senal_repository.dart';
import '../../shared/errores.dart';
import '../../shared/widgets.dart';
import '../qr_scanner/qr_scanner_page.dart';
import 'detalle_senal_page.dart';
import 'nueva_senal_page.dart';

/// Inicio / menú del técnico + listado de señaléticas.
class SenalesPage extends StatefulWidget {
  const SenalesPage({super.key});
  @override
  State<SenalesPage> createState() => _SenalesPageState();
}

class _SenalesPageState extends State<SenalesPage> {
  Stream<List<Senal>>? _stream;

  void _recargar() =>
      setState(() => _stream = context.read<SenalRepository>().observarActivas());

  @override
  Widget build(BuildContext context) {
    _stream ??= context.read<SenalRepository>().observarActivas();
    final correo = context.read<AuthRepository>().usuario?.email ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Row(children: [
          MarcaSenal(tamano: 32),
          SizedBox(width: 10),
          Text('Señal Vial'),
        ]),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthRepository>().cerrarSesion(),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Sesión: $correo', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const QrScannerPage())),
                  icon: const Icon(Icons.qr_code_scanner),
                  label: const Text('Escanear QR'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const NuevaSenalPage())),
                  icon: const Icon(Icons.add),
                  label: const Text('Nueva'),
                ),
              ),
            ]),
          ]),
        ),
        Expanded(
          child: StreamBuilder<List<Senal>>(
            stream: _stream,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return ErrorVista(
                  mensaje: mensajeDeError(snapshot.error!, accion: 'cargar las señaléticas'),
                  onReintentar: _recargar,
                );
              }
              if (!snapshot.hasData) {
                return const CargandoVista(mensaje: 'Cargando señaléticas...');
              }
              final senales = snapshot.data!;
              if (senales.isEmpty) {
                return const VacioVista(
                  icono: Icons.signpost_outlined,
                  mensaje: 'Aún no hay señaléticas registradas.\nCrea la primera con "Nueva".',
                );
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: senales.length,
                itemBuilder: (_, i) => _TarjetaSenal(senal: senales[i]),
              );
            },
          ),
        ),
      ]),
    );
  }
}

class _TarjetaSenal extends StatelessWidget {
  const _TarjetaSenal({required this.senal});
  final Senal senal;

  @override
  Widget build(BuildContext context) => Card(
        child: ListTile(
          minVerticalPadding: 12,
          leading: const Icon(Icons.signpost, color: Marca.asfalto, size: 32),
          title: Text('${senal.codigo} · ${senal.tipo}',
              style: const TextStyle(fontWeight: FontWeight.w700)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(senal.descripcion, maxLines: 2, overflow: TextOverflow.ellipsis),
              Text(senal.ubicacion, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              EstadoChip(estado: senal.estado),
            ]),
          ),
          isThreeLine: true,
          trailing: const Icon(Icons.chevron_right),
          // Se pasa el objeto completo a la pantalla de detalle (argumentos dinámicos).
          onTap: () => Navigator.push(context,
              MaterialPageRoute(builder: (_) => DetalleSenalPage(inicial: senal))),
        ),
      );
}
