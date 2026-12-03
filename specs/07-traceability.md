# 07 · Matriz de trazabilidad

RF → Historia → Especificación → Código → Tarea → Commit sugerido → Prueba → Evidencia.
Las columnas *Commit (hash)* y *Evidencia* se completan con los datos reales del repositorio.

| RF | HU | Spec | Código | Tarea | Commit sugerido | Prueba | Commit (hash) | Evidencia |
|---|---|---|---|---|---|---|---|---|
| RF-28 | HU-01 | 01, 03 | `data/auth_repository.dart`, `app/auth_gate.dart`, `features/auth/*` | T-01 | `feat: implementar autenticación Firebase` | TC-01/02/03 | | |
| RF-29 | HU-02 | 01, 04 | `data/senal_repository.dart`, `features/senaleticas/senales_page.dart`, `detalle_senal_page.dart` | T-02 | `feat: listar señaléticas desde Firestore` | TC-04 | | |
| RF-30 | HU-03 | 04 | `features/senaleticas/nueva_senal_page.dart`, `shared/validadores.dart` | T-03 | `feat: crear señalética con validación` | TC-13 | | |
| RF-31/32 | HU-06 | 03 | `features/inspecciones/inspeccion_controller.dart` | T-04 | `feat: integrar cámara del dispositivo` | TC-07/08 | | |
| RF-33/43 | HU-04 | 03 | `features/qr_scanner/qr_scanner_page.dart` | T-05 | `feat: escanear QR y resolver señalética` | TC-05/06/07 | | |
| RF-34 | HU-05 | 04 | `data/inspeccion_repository.dart`, `inspeccion_page.dart` | T-06 | `feat: registrar inspección con foto` | TC-09/11/14 | | |
| RF-35 | HU-05 | 04 | `data/modelos.dart` (enum), `inspeccion_page.dart` | T-06 | `feat: actualizar estado de conservación` | TC-09 | | |
| RF-37 | HU-05 | 04 | `inspeccion_page.dart` | T-06 | (mismo) | TC-09 | | |
| RF-45 | HU-07 | 04 | `detalle_senal_page.dart` (`_Historial`) | T-07 | `feat: historial de inspecciones` | TC-10 | | |
| RNF-01 | — | 04 | `firestore.rules`, `storage.rules` | T-08 | `fix: endurecer reglas de seguridad` | TC-15 | | |
| RNF-02/04 | — | 05 | `shared/errores.dart`, `shared/widgets.dart` | T-09 | `fix: gestionar errores, permisos y red` | TC-07/11 | | |
| RNF-06 | — | 05 | `app/marca.dart`, `assets/` | T-10 | `feat: identidad visual Señal Vial` | revisión visual | | |
