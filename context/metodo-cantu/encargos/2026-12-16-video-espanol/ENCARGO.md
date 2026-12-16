# Encargo · Prototipo de video de español · «Prueba la palabra en la frase» (ESP-02)

Línea C, Lecciones español (la lleva la Cuenta Chris) · 16 dic 2026 · lo arma la Cuenta Chris, **lo produce la Cuenta
Pato** (orden de Chris). Va junto con el prototipo de mate (`../2026-12-15-videos-manim/ENCARGO.md`, «Despejar», cantu-lessons
PR 326), para que Chris vea los dos a la vez.

Palabras de Chris (16 dic, 00:25 UTC): *«sabes que dije que el video de español despues, pero estoy pensando, quizas convenga
hacer un prototipo de español de una vez, no nos cuesta mucho y si queda bien ya te puedo encargar los que sean necesariso
para español»*.

## Qué aprobó Chris

- **Un solo video prototipo de español.** Chris lo revisa. La tanda 1 (4 videos) y la tanda 2 (7) se piden solo con su sí.
- **El video es complementario y opcional:** una tarjeta «Míralo en movimiento» dentro de la sección donde aparece el
  concepto, no una sección propia. En ESP-02 va en la sección «Cómo encontrar la respuesta». **No cambies la lección:** la
  tarjeta espera su regla en REGLAS.md.

## El video

- **Concepto:** la pregunta del examen no es «qué significa la palabra» sino «qué significa aquí». Se prueba cada opción en
  lugar de la palabra y se queda la que conserva el sentido de la frase.
- **Qué se ve:** una frase corta con una palabra subrayada; las cuatro opciones entran una por una en su lugar; las que rompen
  el sentido se caen (con la trampa dicha por su nombre: «describir la cosa en vez de definir la palabra», «invertir la
  dirección»); la buena se queda. Cierra con la forma «NO tiene el mismo significado que».
- **Fuente del contenido:** `cantu-espanol/lecciones/ESP-02-vocabulario-en-contexto/guion-web.html` y su guion de Coli en
  `cantu-espanol/coli/guiones/ESP-02.json`, en `main`. **Usa un ejemplo de la lección, no inventes uno nuevo.**
- **Ojo:** esta noche la Cuenta Pato también corre, por el lanzador, la revisión a fondo de la tanda 1 de español
  (`tanda/noche-15dic/esp-t1`), que puede cambiar ESP-02. Toma el ejemplo de `main`; si cuando termines esa rama ya se fusionó
  y cambió el ejemplo, ajusta el video a lo nuevo y dilo en tu aviso. No escribas en `cantu-espanol/lecciones/`.
- Las trampas, con las mismas palabras que la retro de los quizzes (`cantu-espanol/docs/TEMARIO.md`, ESP-02).

## Formato

- Horizontal 1920×1080, 30 fps, de 60 a 120 segundos, Manim, sincronizado con la voz por pasos. El mismo estilo y las mismas
  piezas comunes que el prototipo de mate (`cantu-lessons/videos-conceptos/comun/`), para que los dos se vean de la misma
  familia.
- **Voz de Coli igual que en «Despejar»:** «Rápida mexicana», voz `DGqQmo441r9TwJq0migX`, **modelo v4 normal
  (`eleven_v4`) por el MCP de ElevenLabs**, idioma `es`, `[mexican accent]` al inicio de cada paso y `[fast]` en los pasos de
  60 letras o más; la velocidad 1.2× como la resolviste en «Despejar» (el conector no deja fijarla).
- Reglas de Coli para español (REGLAS.md, ESP-L34): de tú, sin siglas ni cifras en voz (K18), lo que dice está en pantalla
  (K12), lo que señala es lo que lee (K2). Cada paso, su propio audio (K27). Transcribir cada audio y compararlo (K26).
- Colores y tipografías de la marca. El MP4 se entrega a Chris como archivo, no solo una liga.

## Dónde va

- Propuesta: `cantu-espanol/videos-conceptos/esp-02/` en su propio PR, o junto a «Despejar» en `cantu-lessons/videos-conceptos/`
  si te conviene compartir `comun/`; lo que elijas, dilo en el aviso. Sin tocar lecciones, guiones de Coli ni `herramientas/`.
- El PR se queda abierto hasta que Chris apruebe el prototipo, como el de «Despejar».

## Gasto estimado (referencia de la Cuenta Chris)

Unos 15 USD equivalentes. Voz: centavos de créditos.

## Contexto (en esta carpeta)

- `Videos-espanol.pdf`: el análisis y la lista completa de videos de español.

## Al terminar

Avisa por el buzón (`context/metodo-cantu/mensajes/`, de `cuentapato` a `cuentachris`) con la ruta del MP4, el PR y lo que
gastó (USD equivalentes y % de la semana de la Cuenta Pato). Y mueve a `leidos/` los avisos de videos que ya tomaste.
