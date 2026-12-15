# Lote noche-15dic · la revisión a fondo de la tanda 1 de español

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `noche-15dic` (Línea C,
Lecciones español; la administra la Cuenta Chris y la corre la Cuenta Pato). Tu carpeta es un worktree propio de
`{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; mide la hora con
`date`). Chris se fue a dormir: lo ve en la mañana.

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas, scripts sueltos), fuera de git.

## Para qué

La tanda 1 de español son cinco lecciones, una por área del examen: **ESP-02, ESP-04, ESP-06, ESP-10 y ESP-12**
(`estado.json`). En mate, Chris pidió el 15 dic una **revisión a fondo** de cada lección, porque las revisiones veían los
errores pero los hallazgos no llegaban a corregirse («otra vez se brincó la revisión errores obvios»). **Chris aprobó (15
dic, noche) hacerle a la tanda 1 de español la misma revisión a fondo**: corregir lo claro y dejarle una tabla con lo que
le toca decidir a él.

## Lo que lees primero

- **Las reglas:** `{{REGLAS}}` (copia de `aiw-console/context/metodo-cantu/REGLAS.md` al 15 dic). Las de español son la
  **sección 9** (claves ESP-L1 a ESP-L46); también valen la 1, la 10 y la 12. **La sección 11, «Cómo se revisa una lección a
  fondo», es tu método:** léela completa y síguela, cambiando lo que es de mate por su equivalente de español (abajo).
- **El repo:** `README.md`, `coli/LEEME.md`, `estado.json` y `herramientas/` (las revisiones de español). `docs/` es
  historial: si dice otra cosa que REGLAS, manda REGLAS.

## Cómo revisas cada lección (la sección 11, en español)

Una lección a la vez, en este orden: ESP-02, ESP-04, ESP-06, ESP-10, ESP-12.

1. **Fotos frescas:** la web (`lecciones/<L>/guion-web.html`) y cada pantalla de la slide (`guion-slide.html`), tomadas en
   el momento a 390 y a 1366, con cada pieza que se abre abierta (el paso a paso, las opciones, la respuesta). Nunca desde
   fotos guardadas.
2. **Las revisiones automáticas:** `node herramientas/revisar-todo.mjs` sobre la lección. Todo aviso, también los
   amarillos, entra a la tabla como hallazgo.
3. **Seis revisores en paralelo** (subagentes), cada uno con la lección completa, sus fotos y su grupo de reglas de la
   sección 9: (1) el texto y las bases; (2) la lección y sus secciones; (3) la pregunta, sus opciones y la respuesta;
   (4) el ejemplo paso a paso; (5) Coli (el guion `coli/guiones/<L>.json`, que lee cada renglón tal cual); (6) la web
   contra la slide (lo que falta, sobra o cambia de una a otra). Los revisores leen y reportan; no corrigen.
4. **Una sola tabla** con todos los hallazgos, sin repetidos, y cada uno con su destino: **corrijo**, **decide Chris**
   (choca con una regla, con un diseño aprobado o con el contenido del examen) o **no aplica**, con su razón. Ninguno queda
   en «sigue».
5. **Corrige** todo lo que diga «corrijo»: la causa, no el síntoma. Por cada hallazgo, pregúntate por qué no lo atrapó
   una revisión automática; si se puede, agrega esa revisión en rojo a `herramientas/` y a `revisar-todo.mjs` en el mismo
   cambio.
6. **Si cambió un renglón, su guion de Coli se vuelve a escribir** en esa parte (Coli lee el renglón tal cual).
7. **Verificación nueva:** fotos nuevas y otra pasada de los seis revisores sobre lo que cambió; la lección termina
   cuando la tabla queda sin «corrijo».

## Las reglas del trabajo

- **Solo cambias** las cinco lecciones de la tanda 1 (`lecciones/<L>/`), sus guiones de Coli (`coli/guiones/<L>.json`) y
  las revisiones de `herramientas/`. Si una corrección vale para las otras catorce, no las toques: anótala en «Para
  después», con cuáles y por qué. `lecciones/_estilo/` solo si un hallazgo de la tanda 1 lo pide, y dilo en el reporte.
- **El contenido del examen no se inventa:** las preguntas, sus opciones y su respuesta vienen de las guías (ver
  `estado.json`, «preguntas»). Si una respuesta te parece mal, va a «decide Chris», no la cambies.
- **Nunca «PAA» frente al alumno; sin grabar voz** (Coli suena con la voz del navegador); nada de Moodle.
- **El navegador:** las revisiones de `herramientas/` usan Playwright, que no está en esta PC. Instálalo solo en tu carpeta
  (`npm i --no-save playwright-core`) y usa el Chrome de la PC (la ventana trae `CHROME_PATH`); si hace falta, que las
  revisiones acepten `CHROME_PATH` sin dejar de correr como antes en la nube. Nunca bajes navegadores.
- **Git:** commits chicos, en español, una lección por commit, con `git add` por nombre de archivo. Solo
  `git push -u origin {{RAMA}}`; nunca a `main`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Modelos:** tú decides y corriges; los seis revisores y lo mecánico (contar, comparar, leer informes) van a subagentes.
  Los revisores de contenido, Opus; lo mecánico, Sonnet.
- **Antes de subir:** `node herramientas/revisar-todo.mjs` completo (con navegador) sobre las cinco lecciones, sin rojos
  nuevos.
- **Si no cabe todo en tu corrida:** termina cada lección completa antes de empezar la siguiente, y lo que falte, bien
  descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con las cinco lecciones corregidas y tu reporte copiado a `{{COPIA_REPORTE}}`.
2. **`{{REG}}/tanda1-espanol-a-fondo.pdf`:** para cada lección, la tabla de hallazgos con su destino, y una foto de antes y
   una de después de las correcciones que más se notan (a lo mucho cuatro por lección).
3. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo: cuántos hallazgos, cuántos corregidos, cuántos
     para él).
   - **Por lección:** qué se corrigió, en palabras de Chris.
   - **Lo que decide Chris:** cada punto con la lección, qué se ve, las opciones y tu recomendación.
   - **Revisiones nuevas** que agregaste; **Lo que escogí yo;** **Lo que no alcancé;** **Para después** (lo que vale para
     las otras catorce).

## Al terminar

- Detén todo lo que arrancaste (Chrome, servidores locales, tareas de fondo). Si algo queda vivo, el lanzador se queda
  esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
