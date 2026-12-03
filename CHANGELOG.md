# Changelog

## 1.0.0
### Agregado
- Login, registro y logout con Firebase Auth; acceso protegido con `AuthGate`.
- Listado y ficha de señaléticas desde Firestore, con estados de carga, vacío y error con reintento.
- Creación de señaléticas con validación y código único (ID = código).
- Escáner QR con control de lecturas repetidas, QR desconocido y manejo de permiso de cámara.
- Inspecciones con estado controlado, observación, recomendación y foto de cámara (Storage + Firestore).
- Historial por señalética, de más reciente a más antigua, con miniatura.
- Identidad visual Señal Vial (tema, logo, ícono, feature graphic) y material de Google Play.
- Especificaciones SDD completas, plan de pruebas, trazabilidad y tests unitarios.

### Corregido respecto al MVP anterior
- Reglas de Firestore: las lecturas usaban `request.resource` (nulo en lecturas) y denegaban el acceso.
- Reglas de Storage: comodín `{id}.jpg` inválido.
- Listado y búsqueda por QR ya no se limitan a las señaléticas creadas por el propio usuario.
- Guardado de inspección atómico (`WriteBatch`) y reintento idempotente; sin éxito falso sin red.
- Mensajes de error comprensibles en lugar de excepciones crudas.
- Reorganización por capas (UI / estado / datos) con Provider.
