import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../data/senal_repository.dart';
import '../../shared/errores.dart';
import '../../shared/validadores.dart';
import '../../shared/widgets.dart';
import '../senaleticas/detalle_senal_page.dart';

/// Escáner QR (RF-33 / RF-43). El QR solo contiene el código de la señalética.
class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});
  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  final MobileScannerController _controlador =
      MobileScannerController(formats: const [BarcodeFormat.qrCode]);

  bool _procesando = false;
  String? _ultimoCodigo;
  DateTime _ultimaLectura = DateTime.fromMillisecondsSinceEpoch(0);
  String? _aviso;

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _alDetectar(BarcodeCapture captura) async {
    if (_procesando || captura.barcodes.isEmpty) return;
    final crudo = captura.barcodes.first.rawValue;
    if (crudo == null || crudo.isEmpty) return;

    // Control de lecturas repetidas: el mismo código se ignora durante 3 s.
    final ahora = DateTime.now();
    if (crudo == _ultimoCodigo && ahora.difference(_ultimaLectura).inSeconds < 3) return;
    _ultimoCodigo = crudo;
    _ultimaLectura = ahora;

    if (!esCodigoQrPlausible(crudo)) {
      setState(() => _aviso = 'QR no reconocido: no corresponde a una señalética de Señal Vial.');
      return;
    }

    setState(() {
      _procesando = true;
      _aviso = null;
    });
    try {
      final senal = await context.read<SenalRepository>().buscarPorCodigo(crudo);
      if (!mounted) return;
      if (senal == null) {
        setState(() {
          _procesando = false;
          _aviso = 'QR desconocido: no existe una señalética con el código '
              '"${normalizarCodigo(crudo)}".';
        });
        return;
      }
      if (!senal.activa) {
        setState(() {
          _procesando = false;
          _aviso = 'La señalética ${senal.codigo} no está activa.';
        });
        return;
      }
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => DetalleSenalPage(inicial: senal)));
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _procesando = false;
        _aviso = mensajeDeError(e, accion: 'consultar el QR');
      });
    }
  }

  Widget _errorCamara(BuildContext context, MobileScannerException error) {
    final denegado = error.errorCode == MobileScannerErrorCode.permissionDenied;
    return Container(
      color: Colors.white,
      child: ErrorVista(
        mensaje: denegado
            ? 'Necesitamos acceso a la cámara para leer el QR.\n\n'
                'Acéptalo cuando se solicite o actívalo en Ajustes > Aplicaciones > '
                'Señal Vial > Permisos.'
            : 'No se pudo iniciar la cámara. Cierra otras apps que la usen e inténtalo de nuevo.',
        onReintentar: () => _controlador.start(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Escanear QR')),
        body: Stack(children: [
          MobileScanner(
            controller: _controlador,
            onDetect: _alDetectar,
            errorBuilder: _errorCamara,
          ),
          Center(
            child: IgnorePointer(
              child: Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 3),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          if (_procesando)
            const Center(
                child: Card(
                    child: Padding(
                        padding: EdgeInsets.all(16), child: CircularProgressIndicator()))),
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: SafeArea(
              child: Semantics(
                liveRegion: true,
                child: Card(
                  color: _aviso == null ? Colors.white : const Color(0xFFFFF3CD),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(children: [
                      Icon(_aviso == null ? Icons.qr_code_2 : Icons.info_outline),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(_aviso ?? 'Apunta la cámara al código QR de la señalética.')),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ]),
      );
}
