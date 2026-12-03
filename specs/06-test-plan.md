# 06 · Plan de pruebas

Datos de prueba: cuenta `tecnico@prueba.cl` (crear en Firebase Auth), señaléticas SIG-0001/0002/0003 (ver `docs/datos_prueba.md`) y QR de `docs/qr_prueba/` (SIG-9999 no existe a propósito).
Dispositivo: **completar** (modelo físico o emulador con cámara).

| ID | Escenario | Pasos / datos | Resultado esperado | Estado | Evidencia |
|---|---|---|---|---|---|
| TC-01 | Login válido | Correo y clave correctos | Acceso al listado, sesión activa | Pendiente | _captura/video_ |
| TC-02 | Contraseña incorrecta | Clave errónea | Mensaje de error; sin sesión | Pendiente | |
| TC-03 | Pantalla privada sin sesión | Cerrar sesión / reabrir app | Solo se ve el login | Pendiente | |
| TC-04 | Consultar señaléticas | Abrir listado | Documentos reales de Firestore | Pendiente | |
| TC-05 | QR registrado | Escanear `SIG-0001.png` | Abre la ficha de SIG-0001 | Pendiente | |
| TC-06 | QR desconocido | Escanear `SIG-9999.png` | "QR desconocido…"; sigue escaneando | Pendiente | |
| TC-07 | Denegar cámara | Negar permiso en QR y en foto | Explica y permite reintentar sin bloquearse | Pendiente | |
| TC-08 | Capturar fotografía | Capturar en inspección | Imagen real + vista previa | Pendiente | |
| TC-09 | Guardar inspección y foto | Formulario completo | Documento en `inspecciones` + archivo en Storage + estado actualizado | Pendiente | |
| TC-10 | Historial | Abrir ficha con inspecciones | Lista de esa señalética, más reciente primero | Pendiente | |
| TC-11 | Fallo de red al guardar | Modo avión al pulsar Guardar | Error visible; sin éxito falso; sin registro | Pendiente | |
| TC-12 | APK release | Instalar `app-release.apk` | Instala, inicia y completa el flujo principal | Pendiente | |
| TC-13 | Código duplicado | Crear señalética con código existente | "Ya existe una señalética…" | Pendiente | |
| TC-14 | Doble pulsación | Tocar Guardar repetidamente | Una sola inspección creada | Pendiente | |
| TC-15 | Reglas de seguridad | Rules Playground: leer sin auth; editar otro campo de una señalética | Ambas denegadas | Pendiente | |

Pruebas automáticas: `flutter test` (validadores y modelos). Registrar aquí el resultado real y adjuntar evidencia; no marcar "Aprobado" sin ejecutarla.
