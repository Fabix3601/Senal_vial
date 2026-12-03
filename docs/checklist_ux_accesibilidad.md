# Lista de verificación UX/UI y accesibilidad

| # | Criterio | Cómo se cumple | Estado |
|---|---|---|---|
| 1 | Contraste texto ≥ 4.5:1 | Amarillo/asfalto 9.12:1 · blanco/verde 5.43:1 · blanco/rojo 5.62:1 · asfalto/blanco 14.76:1 (calculado con la fórmula WCAG) | Cumple en diseño |
| 2 | Áreas táctiles ≥ 48 dp | Botones `minimumSize` 48×52; `MaterialTapTargetSize.padded`; miniatura de foto 64 dp | Verificar en dispositivo |
| 3 | No depender solo del color | `EstadoChip` combina color + ícono + texto | Cumple |
| 4 | Semántica para lectores de pantalla | `Semantics` en logo, chips, foto, avisos (`liveRegion`) y tooltips en iconos | Probar con TalkBack |
| 5 | Etiquetas visibles en formularios | `labelText` en todos los campos | Cumple |
| 6 | Mensajes de error comprensibles | `mensajeDeError` traduce errores técnicos | Cumple |
| 7 | Sin desbordes en distintos tamaños | `SingleChildScrollView`, `ConstrainedBox`, `Expanded`, `SafeArea` | Probar en 2+ resoluciones |
| 8 | Estados de carga/vacío/error con reintento | `CargandoVista`, `VacioVista`, `ErrorVista` | Cumple |
| 9 | Navegación comprensible | AppBar con retroceso, accesos claros en el inicio | Cumple |

Marcar "Verificado" solo después de probarlo en un dispositivo y adjuntar captura.
