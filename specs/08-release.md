# 08 · Release

**Versión:** 1.0.0 (+1) · ver `CHANGELOG.md`.

## Compilación (Windows/Linux/macOS)
```bash
flutter pub get
dart run flutter_launcher_icons        # íconos de lanzador
flutter build apk --release            # build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release      # build/app/outputs/bundle/release/app-release.aab
```

## Firma (sin exponer secretos)
Ver `docs/android_firma.md`. El keystore y `key.properties` están en `.gitignore`.
Verificación del AAB: `jarsigner -verify -verbose -certs app-release.aab`.

## GitHub Release
```bash
git tag v1.0.0 && git push origin v1.0.0
```
Crear el Release v1.0.0 en GitHub y adjuntar `app-release.apk` como asset.

- **Enlace al Release:** _completar_
- **Fecha de compilación / dispositivo de prueba APK:** _completar_
- **AAB entregado en:** _completar (plataforma indicada por el docente)_
