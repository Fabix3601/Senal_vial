# 03 · Arquitectura

## Capas
```
┌────────────────────────────── Flutter (Android) ──────────────────────────────┐
│ features/ (UI)         auth · senaleticas · qr_scanner · inspecciones          │
│        │  context.read / watch (Provider)                                      │
│ Estado: InspeccionController (ChangeNotifier) – foto, estado, guardando, error │
│        │                                                                       │
│ data/ (repositorios)   AuthRepository · SenalRepository · InspeccionRepository │
│ shared/ validadores · errores · widgets   |  app/ tema+marca · AuthGate        │
└──────────┬──────────────────────┬──────────────────────┬───────────────────────┘
           │                      │                      │
   Firebase Auth          Cloud Firestore         Firebase Storage
 (correo/contraseña)   senales_viales, inspecciones   inspecciones/{id}.jpg
```

## Navegación
`AuthGate` (escucha `authStateChanges`)
- sin sesión → `LoginPage` ⇄ `RegistroPage`
- con sesión → `SenalesPage` (inicio + listado) → `DetalleSenalPage` → `InspeccionPage`
- `SenalesPage` → `QrScannerPage` → (reemplaza por) `DetalleSenalPage`
- `SenalesPage` → `NuevaSenalPage`

## Decisiones técnicas
| Decisión | Motivo |
|---|---|
| **Provider** para inyectar repositorios y manejar el estado del formulario | Saca la lógica de las vistas; sencillo y defendible |
| **ID de documento = código** de la señalética | Unicidad garantizada por Firestore y por las reglas |
| Foto se sube **antes** que el registro | Sin red falla temprano; sin registros sin foto |
| Inspección + estado de señalética en **WriteBatch** | Atomicidad: o se guardan ambos o ninguno |
| ID de inspección generado **una vez** por formulario | Reintentar no duplica registros |
| `persistenceEnabled: false` | Offline está excluido; evita éxitos falsos |
| Historial ordenado **en el cliente** | No exige desplegar un índice compuesto |
| `image_picker` (cámara) y `mobile_scanner` (QR) | Paquetes mantenidos, usan la cámara real |
| Firebase: Auth, Firestore, Storage | Requeridos por la guía |
