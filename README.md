# Señal Vial

App Android (Flutter) para técnicos de una empresa de señalización vial: iniciar sesión, consultar señaléticas, identificarlas con **QR**, registrar **inspecciones** con estado de conservación, observaciones y **fotografía** tomada con la cámara, y revisar el **historial**. Datos en Firebase.

## Alcance
**Implementado:** RF-28 login/logout · RF-29 listado y ficha · RF-30 crear señalética · RF-31/32 cámara y foto asociada · RF-33/43 escáner QR · RF-34 inspecciones · RF-35 estado Bueno/Regular/Malo · RF-37 observaciones y recomendación · RF-45 historial.
**No implementado (excluido por la guía):** operación sin conexión, sincronización, estado de sincronización, generar/descargar QR, reemplazo/desactivación de QR. La app requiere internet.

## Tecnologías y dependencias (justificación)
| Paquete | Uso |
|---|---|
| Flutter / Dart ≥ 3.5 | Interfaz y lógica Android |
| `firebase_core`, `firebase_auth` | Autenticación correo/contraseña |
| `cloud_firestore` | Señaléticas e inspecciones |
| `firebase_storage` | Fotografías |
| `image_picker` | Captura con la cámara real del dispositivo |
| `mobile_scanner` | Lectura de QR con la cámara |
| `provider` | Inyección de repositorios y estado del formulario |
| `flutter_launcher_icons` (dev) | Ícono de lanzador con la marca |

Verifica compatibilidad con tu Flutter/Android con `flutter pub get` y `flutter doctor`. Android: `minSdk` ≥ 23.

## Estructura
```
lib/app/        tema, marca (logo) y AuthGate        lib/data/     modelos y repositorios Firebase
lib/features/   auth · senaleticas · qr_scanner · inspecciones     lib/shared/  validadores, errores, widgets
specs/          especificaciones SDD (00–08)         docs/         pruebas, QR de prueba, firma, ficha Play
assets/         branding y store_listing             test/         pruebas unitarias
```

## Puesta en marcha
1. Clona el repositorio y entra a la carpeta.
2. Si no existe `android/`: `flutter create --platforms=android --project-name senal_vial --org cl.ceduc .` (detalle en `docs/android_firma.md`).
3. Crea un proyecto Firebase, habilita **Authentication → Email/Password**, **Firestore** y **Storage**.
4. `dart pub global activate flutterfire_cli && flutterfire configure` (regenera `lib/firebase_options.dart` y `google-services.json` para **tu** proyecto).
5. Publica `firestore.rules` y `storage.rules` (consola o `firebase deploy --only firestore:rules,storage`).
6. Agrega los permisos del manifest (`CAMERA`, `INTERNET`) según `docs/android_firma.md`.
7. `flutter pub get && flutter test && flutter run` en un dispositivo/emulador **con cámara**.

## Firebase
**Firestore:** `senales_viales/{codigo}` e `inspecciones/{id}` — campos en `specs/04-data-model.md`.
**Storage:** `inspecciones/{idInspeccion}.jpg`.
**Reglas:** lectura solo autenticados; señalética: crear con `creadoPor == uid` y solo actualizar `estadoConservacion`; inspecciones inmutables; Storage solo imágenes < 5 MB.
**Permisos Android:** cámara (QR y foto) e internet.

## Pruebas
`flutter test` (validadores y modelos) y matriz manual en `specs/06-test-plan.md`. Datos y QR de prueba: `docs/datos_prueba.md`, `docs/qr_prueba/`.

## Compilación (sin exponer secretos)
```bash
flutter build apk --release        # build/app/outputs/flutter-apk/app-release.apk
flutter build appbundle --release  # build/app/outputs/bundle/release/app-release.aab (firmado)
```
Firma, keystore y ejemplo de `key.properties` con valores ficticios: `docs/android_firma.md`. **Nunca** subas keystore, contraseñas ni `google-services.json` (están en `.gitignore`).

## Release
- GitHub Release `v1.0.0` con el APK adjunto: _completar enlace_
- Notas de versión: `CHANGELOG.md`

## Capturas y material de tienda
Ícono, feature graphic y textos en `assets/store_listing/` y `docs/ficha_google_play.md`. Capturas reales: _agregar tras probar la app_.

## Declaración de recursos externos y uso de IA
Ver `docs/uso_ia_y_bitacora.md` (revisar y completar antes de entregar).
