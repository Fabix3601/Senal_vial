# 04 · Modelo de datos

Se ajusta el modelo sugerido por la guía (permitido si se justifica): la colección se llama `senales_viales` y el campo `codigoQR` se llama `codigo`; el ID del documento es el propio código.

## Colección `senales_viales/{codigo}`
| Campo | Tipo | Descripción |
|---|---|---|
| codigo | string | Identificador único (SIG-0001). Es el contenido del QR. = ID del documento |
| tipo | string | Preventiva / Reglamentaria / Informativa |
| descripcion | string | |
| ubicacion | string | Texto libre |
| estadoConservacion | string | Bueno / Regular / Malo |
| creadoPor | string | UID del técnico que la creó |
| fechaCreacion | timestamp | Servidor |
| activa | bool | Una señalética inactiva no se resuelve por QR |

## Colección `inspecciones/{idInspeccion}`
| Campo | Tipo | Descripción |
|---|---|---|
| id | string | = ID del documento |
| senaleticaId | string | Relación → `senales_viales/{id}` |
| tecnicoUid / tecnicoEmail | string | Técnico autenticado |
| fechaHora | timestamp | Servidor (`serverTimestamp`) |
| estadoConservacion | string | Bueno / Regular / Malo |
| observacion / recomendacion | string | Texto del técnico |
| fotoPath / fotoUrl | string | Ruta y URL en Storage |

## Storage
`inspecciones/{idInspeccion}.jpg` con metadatos `senaleticaId`, `inspeccionId`, `tecnicoUid`.

## Relaciones
`inspecciones.senaleticaId → senales_viales.id` (1:N). Una inspección pertenece a una única señalética.

## Índices
Ninguno compuesto: la consulta del historial filtra por igualdad y se ordena en el cliente.

## Reglas de seguridad
Ver `firestore.rules` y `storage.rules`:
- Lectura: solo usuarios autenticados.
- Crear señalética: `creadoPor == uid`, `codigo == id`, estado válido. Actualizar: **solo** `estadoConservacion`. Borrar: prohibido.
- Inspecciones: se crean con `tecnicoUid == uid`; no se editan ni borran (registro histórico).
- Storage: solo imágenes < 5 MB; modificar/borrar solo quien subió el archivo.
Las contraseñas las administra Firebase Auth; no se guardan en Firestore.
