# 05 · Especificación de interfaz

## Identidad visual (sistema de marca)
| Elemento | Valor |
|---|---|
| Asfalto (primario, AppBar) | `#1F2933` |
| Amarillo de señal (acento, botones) | `#FFC20E` |
| Estado Bueno / Regular / Malo | `#17794A` / `#FFC20E` / `#C62828` (siempre con ícono + texto) |
| Logo | Rombo de señal preventiva con check de "inspeccionado" (`MarcaSenal`) |
| Motivo gráfico | Franja de precaución (usada en el feature graphic) |
| Tipografía | Roboto del sistema, pesos 400/600/700/800 |

El mismo logo y paleta se usan en login, AppBar, ícono de lanzador, ícono de Play y feature graphic.

## Wireframes
```
Login              Inicio/Listado         Ficha                  Inspección
┌────────────┐     ┌────────────────┐     ┌────────────────┐     ┌────────────────┐
│    ◆ logo  │     │◆ Señal Vial  ⎋ │     │ ← SIG-0001     │     │ ← Inspección   │
│ Señal Vial │     │Sesión: correo  │     │ [Estado chip]  │     │ [Bueno|Reg|Malo]│
│ [correo  ] │     │[Escanear][Nueva]│    │ tipo/desc/ubic │     │ [observación ] │
│ [clave 👁 ]│     │┌──────────────┐│     │ [Registrar     │     │ [recomendación]│
│ [Ingresar] │     ││SIG-0001 ·Prev ││     │  inspección]   │     │ [Capturar foto]│
│ Crear cuenta│    ││chip estado  > ││     │ Historial:     │     │ [vista previa] │
└────────────┘     │└──────────────┘│     │ ▢ foto estado… │     │ [Guardar]      │
                   └────────────────┘     └────────────────┘     └────────────────┘
Escáner QR: cámara a pantalla completa + marco + tarjeta de aviso inferior.
```

## Estados de interfaz
| Pantalla | Carga | Vacío | Error | Éxito |
|---|---|---|---|---|
| Listado | Spinner + texto | "Aún no hay señaléticas" | Mensaje + Reintentar | — |
| Historial | Spinner | "Aún no tiene inspecciones" | Mensaje + Reintentar | — |
| Escáner | Spinner al consultar | — | Tarjeta de aviso / permiso denegado + Reintentar | Abre la ficha |
| Inspección | Botón con spinner y deshabilitado | Sin foto: tarjeta informativa | Mensaje en rojo + SnackBar | SnackBar y vuelta a la ficha |

## Accesibilidad
Ver `docs/checklist_ux_accesibilidad.md`.
