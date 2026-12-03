# 02 · Historias de usuario

**HU-01 · Iniciar sesión** (RF-28)
Como técnico, quiero iniciar y cerrar sesión para acceder solo yo a las funciones privadas.
- *Given* credenciales válidas, *When* pulso Ingresar, *Then* veo el listado.
- *Given* contraseña incorrecta, *When* pulso Ingresar, *Then* veo "Correo o contraseña incorrectos" y sigo sin sesión.
- *Given* que no hay sesión, *When* abro la app, *Then* solo accedo al login.

**HU-02 · Consultar señaléticas** (RF-29)
Como técnico, quiero ver el listado y la ficha de cada señalética para conocer su estado.
- *Given* señaléticas en Firestore, *When* abro el listado, *Then* veo código, tipo, descripción, ubicación y estado.
- *Given* que no hay ninguna, *Then* veo un mensaje de estado vacío.
- *Given* que falla la carga, *Then* veo el error y un botón Reintentar.

**HU-03 · Crear señalética** (RF-30)
Como técnico, quiero registrar una señalética en terreno para que exista en el sistema.
- *Given* campos válidos, *When* guardo, *Then* queda en Firestore con `activa = true`.
- *Given* un código ya existente, *When* guardo, *Then* veo "Ya existe una señalética con ese código".
- *Given* campos vacíos, *Then* el formulario marca cada campo obligatorio.

**HU-04 · Escanear QR** (RF-33/43)
Como técnico, quiero escanear el QR de una señalética para abrir su ficha sin buscarla.
- *Given* un QR registrado, *When* lo escaneo, *Then* se abre la ficha correcta.
- *Given* un QR desconocido, *Then* veo "QR desconocido" y puedo seguir escaneando.
- *Given* que niego el permiso de cámara, *Then* la app explica cómo concederlo y ofrece Reintentar.
- *Given* el mismo QR frente a la cámara, *Then* no se procesa repetidamente (ventana de 3 s).

**HU-05 · Registrar inspección** (RF-34/35/37)
Como técnico, quiero registrar el estado, la observación y la recomendación para dejar constancia.
- *Given* formulario completo y foto, *When* guardo, *Then* se crea la inspección vinculada a la señalética, a mi UID y correo, con fecha/hora, y se actualiza el estado de la señalética.
- *Given* que falta la foto u otro dato obligatorio, *Then* no se guarda y se indica qué falta.
- *Given* que no hay red, *Then* veo el error y no se informa éxito.
- *Given* que pulso Guardar varias veces, *Then* solo se registra una inspección.

**HU-06 · Fotografiar** (RF-31/32)
Como técnico, quiero tomar una foto con la cámara para adjuntarla como evidencia.
- *Given* permiso concedido, *When* capturo, *Then* veo la vista previa y puedo repetir la captura.

**HU-07 · Consultar historial** (RF-45)
Como técnico, quiero ver inspecciones anteriores de una señalética para conocer su evolución.
- *Given* varias inspecciones, *Then* se listan de la más reciente a la más antigua, con foto, estado, observación y técnico.
