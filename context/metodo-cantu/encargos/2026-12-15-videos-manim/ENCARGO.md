# Encargo · Videos cortos de conceptos clave · Prototipo y tanda 1

Línea B, Lecciones mate (la lleva la Cuenta Chris) · 15 dic 2026 · lo arma la Cuenta Chris, **lo produce la Cuenta Pato**
(orden de Chris: allá se trabajan los videos de redes de la Línea K y ya se analizó cómo hacerlos).

## Qué aprobó Chris

1. **Prototipo:** un solo video, «Despejar: lo que haces de un lado, lo haces del otro» (va en ALG-07). Chris lo revisa.
2. **Tanda 1:** cuando el prototipo quede pulido, los otros 5 videos. Chris los revisa.
3. **Los demás (20):** solo cuando prototipo y tanda 1 estén pulidos, y con un nuevo sí de Chris.

Palabras de Chris (15 dic, 23:09 UTC): *«propongo que hagamos un prototipo luego revise la tanda de 6 vidoes y ya que
queden bien pulido el piloto y la tanda 1 mandamos pedir los demas / Esto va en formato horizontam con manim y la voz de
coli»*, y *«creo que esto vale la pena hacerlo en cuenta Pato, porque alla, esta trabjaando los videos de redes y tiene mucho
mas analizado como hacer los videos … solo mandale un mensaje que hay que configurar el MCP para aprovechar descuento»*.

## Antes de generar voz: el MCP de ElevenLabs

**Configura el MCP (conector) de ElevenLabs en la Cuenta Pato para aprovechar el descuento** antes de generar cualquier
audio, como pidió Chris. Si el conector pide entrar o aceptar algo, eso lo hace Chris o Pato en su pantalla: déjaselo dicho y
sigue con lo que no necesita voz (guion y animación).

## Formato

- Horizontal 1920×1080, 30 fps, de 60 a 120 segundos.
- Manim, sincronizado con la voz (un paso de guion = una escena o un movimiento).
- Voz de Coli «Rápida mexicana» (regla K25 de `context/metodo-cantu/REGLAS.md`): voz `DGqQmo441r9TwJq0migX`, idioma
  `es`, stability 0.65, speed 1.2, `[mexican accent]` al inicio de todo paso y `[fast]` en los pasos de 60 letras o más.
- **Corrección de Chris (15 dic, 23:33 UTC): el modelo es el v4 normal, no el turbo, y la voz se genera por el MCP de
  ElevenLabs** (*«usaremos modelo v4 normal con mcp recuerdas?»*). En el MCP es `model_id: eleven_v4`. Si el MCP no deja
  fijar stability o speed, usa sus etiquetas de voz (`[mexican accent]`, `[fast]`) y anota en tu aviso qué ajuste no se
  pudo poner. Sigue las instrucciones del propio conector sobre cuántas tomas genera y no repitas una llamada para
  reintentar (cada llamada cobra). El programa de antes (`metodo-cantu-dashboard/herramientas/regrabar-pasos.mjs`, con
  `eleven_v4_turbo` por la API) queda solo como referencia de cómo se parte el guion en pasos.
- Guion con las reglas de Coli (sección 7 de REGLAS.md): de tú, sin siglas ni cifras en voz (K18), lo que dice está en
  pantalla (K12), toda transformación dice para qué se hace (K34). Cada paso es su propio audio (K27), para regrabar solo uno.
- Transcripción automática de cada audio contra el texto (K26) antes de animar.
- Colores y tipografías de la marca, como `metodo-cantu-redes/animaciones`.
- Sin anuncios ni logos de terceros. El MP4 se entrega a Chris como archivo adjunto (no solo liga).

## Tanda 1

| # | Video | Va en | También sirve en |
|---|---|---|---|
| Prototipo | Despejar: la balanza; el término que cruza el igual y cambia de operación | ALG-07 | ALG-08, ALG-09, ALG-10 |
| 2 | Simplificar fracciones: dividir arriba y abajo entre lo mismo | ARI-15 | ARI-16, ALG-59, ALG-60 |
| 3 | Los signos y el menos antes del paréntesis | ARI-03 | ALG-03, ALG-08 |
| 4 | El porcentaje como número que multiplica (20 % y otro 20 % no es 40 %) | ARI-19 | ARI-18, ARI-20, ARI-23, ALG-13 |
| 5 | Pitágoras: los cuadrados chicos llenan el grande | GEO-10 | GEO-11, GEO-12, GEO-31 |
| 6 | Tip del examen: probar las opciones (empezar por la de en medio; cuándo no sirve) | ALG-07 | ALG-12, ALG-30 |

Material del tip: `cantu-lessons/temario/06-tecnicas-PAUSADO.md` (T1).

## Dónde va el trabajo

- **El código de los videos** (escenas de Manim, guiones, audios por paso): en un repo de Chris, en su propia carpeta y su
  propio PR. Propuesta: `cantu-lessons/videos-conceptos/`, sin tocar lecciones, borradores ni herramientas de `cantu-lessons`
  (los hilos de la Línea B trabajan ahí a diario). Si te conviene más reutilizar lo de `metodo-cantu-redes/animaciones`,
  copia lo que sirva; no muevas nada de la Línea K.
- **No cambies las lecciones:** el botón para ver el video dentro de la lección es un bloque nuevo y espera su regla (abajo).
- **La Línea B no cambia de cuenta:** sigue en la Cuenta Chris (`LINEAS.md`); esto es un encargo, no un traspaso.

## Gasto estimado (de la Cuenta Chris, para comparar)

Prototipo + tanda 1: unos 110 USD equivalentes. Voz: menos de 1 USD en créditos.

## Pendiente de decidir con Chris (no bloquea el prototipo)

- El botón «Míralo en movimiento» a mitad de la lección es un bloque nuevo: necesita su regla en REGLAS.md.
- Dónde se alojan los videos: propuesta, un servicio de video sin anuncios fuera del servidor de Moodle.

## Contexto (en esta carpeta)

- `Videos-conceptos-clave.pdf`: los 26 videos, cómo se eligieron y las tres tandas.
- `Analisis-videos-Manim.pdf`: el análisis anterior (13 dic).

## Al terminar

Avisa por el buzón (`context/metodo-cantu/mensajes/`, de `cuentapato` a `cuentachris`) con la ruta del MP4 del prototipo, el
PR y lo que gastó (en USD equivalentes y en % de la semana de la Cuenta Pato).
