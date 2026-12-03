# 01 · Requerimientos

## Funcionales
| ID | Requerimiento | Prioridad | Criterio de aceptación verificable |
|---|---|---|---|
| RF-28 | Autenticar técnicos | Alta | Login y logout con Firebase Auth (correo/contraseña). Sin sesión solo se ve el login. |
| RF-29 | Consultar señaléticas | Alta | El listado muestra documentos reales de Firestore y cada ítem abre su ficha. |
| RF-30 | Crear señalética | Alta | Formulario con validación; se guarda en Firestore con código único. |
| RF-31/32 | Capturar y asociar fotografía | Alta | Se abre la cámara real, se muestra vista previa y la foto queda asociada a la inspección (URL y ruta de Storage). |
| RF-33/43 | Escanear QR | Alta | La cámara lee un QR y resuelve el código a una señalética existente; QR inexistente informa el error. |
| RF-34 | Registrar inspecciones | Alta | Se guarda id, señalética, fecha/hora (servidor), UID y correo del técnico, estado y observación. |
| RF-35 | Actualizar conservación | Alta | Estado elegido entre Bueno/Regular/Malo (opciones controladas) y reflejado en la señalética. |
| RF-37 | Registrar observaciones | Media | Observación y recomendación obligatorias y persistidas. |
| RF-45 | Consultar historial | Media | La ficha lista las inspecciones de esa señalética de más reciente a más antigua. |

## No funcionales
| ID | Requerimiento | Criterio |
|---|---|---|
| RNF-01 | Seguridad | Reglas Firestore/Storage restringen acceso a usuarios autenticados y validan datos; sin secretos en el repo. |
| RNF-02 | Usabilidad | Estados de carga, vacío, error (con Reintentar) y éxito en toda operación remota. |
| RNF-03 | Accesibilidad | Contraste ≥ 4.5:1, áreas táctiles ≥ 48 dp, etiquetas semánticas (ver `docs/checklist_ux_accesibilidad.md`). |
| RNF-04 | Robustez | Sin envíos duplicados por pulsaciones repetidas; sin éxito falso ante fallas de red. |
| RNF-05 | Mantenibilidad | Separación UI / estado (Provider) / datos (repositorios); lógica pura probada con `flutter test`. |
| RNF-06 | Identidad visual | Sistema de marca Señal Vial aplicado en la app y en el material de Google Play. |
