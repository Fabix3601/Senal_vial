# 00 · Contexto — Señal Vial

## Problema
Una empresa que fabrica e instala señaléticas viales necesita que sus técnicos consulten activos, los identifiquen en terreno y registren inspecciones con evidencia fotográfica. Hoy esa información queda dispersa en formularios, fotografías y registros manuales.

## Objetivo
Centralizar señaléticas e inspecciones en una app Android (Flutter) con persistencia en Firebase, de modo que cada inspección quede asociada a una señalética identificable por QR.

## Usuarios
- **Técnico de terreno (único actor):** inicia sesión, consulta señaléticas, escanea QR, inspecciona y fotografía.

## Alcance MVP (RF seleccionados)
RF-28, RF-29, RF-30, RF-31/32, RF-33/43, RF-34, RF-35, RF-37, RF-45 (ver `01-requirements.md`).

## Exclusiones (según guía)
RF-38 operación sin conexión, RF-39 sincronización, RF-40 estado de sincronización, RF-41/42 generar/descargar QR, RF-46 reemplazo/desactivación de QR.
Consecuencia de diseño: la app **no** usa caché offline (`persistenceEnabled: false`) y avisa cuando no hay red.

## Restricciones
- Solo Android; cámara real (no imágenes simuladas) para foto y QR.
- El QR solo contiene el código de la señalética; **nunca datos personales**.
- Credenciales, keystore y claves de firma fuera del repositorio.
- Trabajo individual con Spec-Driven Development y commits pequeños.

## Supuestos
- Cada técnico tiene cuenta de correo/contraseña en Firebase Auth.
- Todas las señaléticas activas son visibles para todo técnico autenticado (son activos de la empresa).
- Los QR se generan externamente (`docs/qr_prueba/` trae QR de prueba).

## Riesgos
| Riesgo | Mitigación |
|---|---|
| Falla de red al guardar | Subida de foto antes que el registro, timeouts y mensaje claro; sin éxito falso (TC-11) |
| Permiso de cámara denegado | Diálogo explicativo + reintento; el resto del formulario sigue usable (TC-07) |
| Código duplicado | ID de documento = código + reglas de seguridad |
| Compatibilidad de paquetes | Versiones fijadas en `pubspec.yaml`; justificadas en README |
