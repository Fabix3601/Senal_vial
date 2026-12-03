# Declaración de uso de IA y apoyo para la bitácora

> Borrador para que lo revises y completes tú. Debes poder explicar y defender todo lo que está en el repositorio.

## Declaración (sección 15 de la guía)
- **Nombre:** Fabián Cerda
- **Herramientas de IA:** Claude (Anthropic) — apoyo para revisar el proyecto anterior, corregir reglas de seguridad, reestructurar el código, redactar especificaciones y generar el material gráfico. _Ajusta esta línea a lo que realmente hayas usado y cómo._
- **Recursos externos y licencias:** Flutter/Dart (BSD-3), paquetes `firebase_*`, `provider`, `image_picker`, `mobile_scanner` (licencias de cada paquete en pub.dev). Fuente Roboto del sistema. Íconos Material. Íconos/logo y feature graphic: creados para este proyecto.

## Historial de prompts clave (indicador crítico de bitácora)
Registra aquí, con fecha, los prompts importantes y qué aprendiste. Ejemplos de lo que conviene anotar:
1. Revisión de reglas de Firestore: por qué `request.resource` es null en lecturas y se usa `resource.data`.
2. Por qué el comodín `{id}.jpg` no es válido en Storage rules.
3. Por qué se sube la foto antes que el registro y se usa `WriteBatch`.
4. Cómo funciona Provider en este proyecto (`InspeccionController`).

## Informe de un bug resuelto con apoyo de IA (indicador crítico)
| Campo | Contenido |
|---|---|
| Síntoma | Listado vacío / error de permisos aunque había datos |
| Causa | Reglas con `request.resource.data` en operaciones de lectura; listado filtrado por `creadoPor` |
| Solución | `allow read: if autenticado()`; listado de todas las activas |
| Cómo verificarlo | Rules Playground (TC-15) y TC-04 en dispositivo |

## Mapa indicador → evidencia en este proyecto
| Indicador crítico | Dónde se evidencia |
|---|---|
| Interfaz multivista con layouts (Stack, Row, Column) y navegación | `qr_scanner_page.dart` (Stack), `senales_page.dart` (Row/Column), `AuthGate` |
| Lista → detalle con argumentos | `senales_page.dart` → `DetalleSenalPage(inicial: senal)` |
| Lista de verificación UX/UI y accesibilidad | `docs/checklist_ux_accesibilidad.md` |
| Estado fuera de las vistas con Provider | `InspeccionController` + `MultiProvider` en `main.dart` |
| Formulario dinámico (texto, selectores) | `nueva_senal_page.dart`, `inspeccion_page.dart` |
| Validación en tiempo real con regex | `shared/validadores.dart` (`autovalidateMode.onUserInteraction`) |
| Estados de red con carga, error y reintento | `shared/widgets.dart`, listado e historial |
| APK/AAB firmado | `docs/android_firma.md`, `specs/08-release.md` |
| MVP integrado | Flujo completo Login → QR → Inspección → Historial |
| Defensa oral | Preparar explicación de cada archivo |

**Indicadores que esta guía NO cubre** (consumo de API REST externa, persistencia local SQLite/Isar/preferencias): la guía de Señal Vial excluye operación offline y no pide API REST; consulta con el docente si debes evidenciarlos aparte.
