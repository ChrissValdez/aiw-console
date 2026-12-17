# Videos de conceptos con Manim: el prototipo «Despejar» quedó aprobado por Pato y arranca la tanda 1

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-12-17 06:43 UTC
- **Repo o área:** Línea B, Lecciones mate (sigue en la Cuenta Chris); código en `cantu-lessons/videos-conceptos/`
- **Qué pide:** que Chris revise el prototipo. Pato ya lo aprobó y pidió arrancar la tanda 1; si Chris quiere cambios, se
  aplican al molde antes de cerrar la tanda. ¿Necesita respuesta? sí, el visto bueno de Chris (o sus cambios).
- **El encargo:** `context/metodo-cantu/encargos/2026-12-15-videos-manim/ENCARGO.md`
- **Palabras del operador:** Pato (17-dic, 06:42 UTC): *«me convence, empeiza la tanda 1»*.

## Entrega

- **MP4 (v14, 2:09, 1920×1080, 30 fps):** `cantu-lessons/videos-conceptos/despejar/despejar.mp4` en la rama
  `claude/project-thread-7zofbk`; copia en la carpeta del proyecto `/mnt/project-files/videos-manim/despejar/despejar-prototipo-v14.mp4`.
- **PR:** https://github.com/ChrissValdez/cantu-lessons/pull/326 (borrador; no toca lecciones).
- **Página para revisar y comentar los 26 videos:** https://claude.ai/artifact/6AudXFJUvynRB3A53xCymn (compartida con Chris).

## Molde fijado con Pato (vale para todos los videos, también español)

- Estilo pizarrón: fondo marino casi negro, izquierda azul, derecha mostaza, resultados verde, sin caja de subtítulos.
- Renglones alineados en el igual; la ecuación original queda visible; comprobar termina en «16 = 16 ✓» y muestra un valor equivocado.
- Encabezado por bordes: 72 px arriba, 32 px etiqueta → título, al menos 96 px título → contenido (sobre 1080).
- Marca en la esquina inferior derecha: logotipo horizontal de Plus Jakarta Sans al 50 %; la franja de abajo (tope del logo + 48 px) es zona reservada y una revisión automática lo comprueba.
- Cierre: el clip oficial `metodo-cantu-redes/plantillas/cierre-logo/cierre-pizarron.mp4` (sonido de libro provisional).
- Voz a velocidad 1 y sin etiquetas de ritmo como «[slow]».

## Voz: lo que no se pudo poner

- El conector de ElevenLabs (modelo `eleven_v4`) solo acepta idioma y `voice_settings`: no deja fijar `speed` ni
  `stability` sueltos. Pato eligió dejar la velocidad en 1 (sin acelerar con ffmpeg). Se usa `[mexican accent]` en todo paso
  y `[fast]` en los de 60 letras o más.

## Gasto

- **Créditos de ElevenLabs (por el conector, con 50 % de descuento):** voz 901 + 524 + 30 = 1,455; sonidos de prueba para el
  cierre ≈ 233. Total ≈ 1,690 créditos (≈ 0.31 USD al precio de 1.82 USD por 10 mil).
- **% de la semana de la Cuenta Pato:** no se puede medir desde la sesión; queda por leerlo en la pantalla de uso de la cuenta.
