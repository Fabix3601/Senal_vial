import 'package:flutter/material.dart';

/// Sistema de identidad visual de Señal Vial: asfalto + amarillo de señal,
/// rombo de señal preventiva con check de "inspeccionado".
class Marca {
  static const Color asfalto = Color(0xFF1F2933);
  static const Color amarillo = Color(0xFFFFC20E);
  static const Color naranja = Color(0xFFF26B21);
  static const Color fondo = Color(0xFFF5F6F7);
  static const Color bueno = Color(0xFF17794A);
  static const Color malo = Color(0xFFC62828);
}

ThemeData construirTema() {
  final esquema = ColorScheme.fromSeed(seedColor: Marca.amarillo).copyWith(
    primary: Marca.asfalto,
    onPrimary: Colors.white,
    secondary: Marca.amarillo,
    onSecondary: Marca.asfalto,
    error: Marca.malo,
  );
  const negrita = TextStyle(fontWeight: FontWeight.w700, fontSize: 16);
  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    scaffoldBackgroundColor: Marca.fondo,
    materialTapTargetSize: MaterialTapTargetSize.padded,
    appBarTheme: const AppBarTheme(
      backgroundColor: Marca.asfalto,
      foregroundColor: Marca.amarillo,
      titleTextStyle: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w700, color: Marca.amarillo),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: Marca.amarillo,
        foregroundColor: Marca.asfalto,
        minimumSize: const Size(48, 52),
        textStyle: negrita,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Marca.asfalto,
        side: const BorderSide(color: Marca.asfalto, width: 1.5),
        minimumSize: const Size(48, 52),
        textStyle: negrita,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Marca.asfalto,
        minimumSize: const Size(48, 48),
      ),
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Marca.asfalto, width: 2),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  );
}

/// Logo: rombo de señal con check. Misma geometría que el ícono de Google Play.
class MarcaSenal extends StatelessWidget {
  const MarcaSenal({super.key, this.tamano = 64});
  final double tamano;

  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Logo de Señal Vial',
        image: true,
        child: SizedBox(
            width: tamano, height: tamano, child: CustomPaint(painter: _MarcaPainter())),
      );
}

class _MarcaPainter extends CustomPainter {
  Path _rombo(double w, double margen) => Path()
    ..moveTo(w * 0.5, w * margen)
    ..lineTo(w * (1 - margen), w * 0.5)
    ..lineTo(w * 0.5, w * (1 - margen))
    ..lineTo(w * margen, w * 0.5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    canvas.drawPath(_rombo(w, 0.04), Paint()..color = Marca.asfalto);
    canvas.drawPath(_rombo(w, 0.14), Paint()..color = Marca.amarillo);
    final check = Path()
      ..moveTo(w * 0.32, w * 0.52)
      ..lineTo(w * 0.45, w * 0.65)
      ..lineTo(w * 0.69, w * 0.38);
    canvas.drawPath(
      check,
      Paint()
        ..color = Marca.asfalto
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.07
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
