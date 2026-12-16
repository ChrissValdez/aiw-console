# Lote decisiones-16dic · las 30 decisiones de Chris sobre la tanda 1 de español

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `decisiones-16dic` (Línea C,
Lecciones español; la administra la Cuenta Chris y la corre la Cuenta Pato). Tu carpeta es un worktree propio de
`{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; mide la hora con
`date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas, scripts sueltos), fuera de git.

## Para qué

Anoche (15 dic) la revisión a fondo de la tanda 1 (ESP-02, ESP-04, ESP-06, ESP-10 y ESP-12) corrigió 163 hallazgos y dejó
**30 puntos para que decidiera Chris**, cada uno con su recomendación. Están en `revision/tanda1-a-fondo-15dic.md`, sección
«Lo que decide Chris» (ya en `main`). **Chris aprobó todas las recomendaciones tal como están** (16 dic, 01:32 UTC:
«vamos a tus recomendaciones»). Tu trabajo es aplicarlas, una por una, y dejarle a la Cuenta Chris el texto de las reglas
que cambian.

## Lo que lees primero

- **El reporte de anoche:** `revision/tanda1-a-fondo-15dic.md`, completo. Ahí está cada punto, qué se ve y lo que se
  recomendó. Lo que recomendó es lo que haces.
- **Las reglas:** `{{REGLAS}}` (copia de `aiw-console/context/metodo-cantu/REGLAS.md` v3.25). Las de español son la
  **sección 9** (ESP-L1 a ESP-L46); también valen la 1, la 10 y la 12.
- **El repo:** `README.md`, `coli/LEEME.md`, `estado.json`, `herramientas/` y `tools/slides_desde_web.py`.

## Qué haces con cada punto

Los números son los del reporte de anoche.

### Cambian la lección

1. **ESP-02 · S3:** la prueba usa otra palabra con «pero» que la S2 no use, con sus opciones. Busca primero una pregunta
   real con «pero» en el banco (`{{MC}}/cantu-quizzes-latex`, solo lectura; ignora `PAA/archivo/`). Si no hay una que no
   esté ya en la lección, escribe un ejemplo propio siguiendo el modelo de las del banco y dilo en el reporte.
3. **ESP-02 · sección nueva** (ESP-L8 permite hasta tres): otra acepción de una palabra conocida o su sentido figurado,
   y la trampa «causa por efecto». Con su ejemplo, su Coli y su slide, como las demás secciones de la lección.
4. **ESP-04 · S1:** la pregunta dice «¿cómo se sentía Tomás?».
10. **ESP-10 · nombre de la trampa:** «quedarse con una pieza y tomarla por el todo».
11. **ESP-12:** una nota en la forma 1 (cómo elegir «la principal diferencia» cuando hay varias ciertas, y la forma «¿Qué
    puede hacer A que B no?») y una sexta trampa en la S3: «tomar por exclusivo lo que el texto presenta como una etapa o
    como lo principal».
12. **ESP-12 · nombre de la trampa:** «contestar con lo que ya sabías».

**Los nombres nuevos de 10 y 12 valen en toda lección que use esa trampa** (por ejemplo, «contestar con lo que uno ya
sabía» también aparece en ESP-01, ESP-04, ESP-11 y ESP-19): cámbialos en la web, la slide y el guion de Coli de cada una,
y en `docs/TEMARIO.md`. Es solo el nombre de la trampa; no toques nada más de esas lecciones.

**El quiz:** Chris aprobó el nombre nuevo «en el quiz y en la lección a la vez», pero el quiz es de otra línea (Línea E,
Quizzes) y no se toca aquí. Busca (solo lectura) dónde vive el texto que ve el alumno en la retroalimentación del quiz
con esos dos nombres: el banco activo de `{{MC}}/cantu-quizzes-latex` (fuera de `PAA/archivo/`), el XML o lo que se sube a
Moodle, y el repo del dashboard si aplica. Entrega la lista exacta (archivo y cuántas veces) en el reporte, en «Para el
quiz», para que la Cuenta Chris encargue ese cambio aparte.

### No cambian nada (se quedan como están)

2, 5, 6, 7, 8, 9 y 16 se quedan como están. El 2 dice «vigilarlo en el banco»: anótalo en «Para el quiz».

### Las 19 lecciones (estilos comunes)

13. **El azul:** los rótulos «Por ejemplo» y «Para contestarla», y la acción de la franja, en tinta café sobre papel.
14. **Negritas y ámbar en la web:** quita la primera frase en negritas y el ámbar de lo citado entre «» en las lecciones
    por secciones (lo pone `capitulos.js`).

### Reglas que se escriben (no cambias la lección)

15 (ESP-L2: el diseño «S2 · Mate en papel», con Roboto Slab e Inter en la slide), 17 (ESP-L30: la acción de la franja va en
el mismo renglón que su porqué en la compu), 18 (ESP-L21: en vocabulario la trampa va en cada opción), 19 (ESP-L36: «un
paso por lectura cuando hay dos») y 20 (Coli no lee el índice «Aquí veremos»; dice cada título al llegar a su sección).

- **No edites REGLAS:** es de la Cuenta Chris. Escribe en el reporte, sección «Texto para REGLAS», el texto exacto de cada
  clave como debe quedar (el renglón completo, con su «↳ Vale en»), listo para pegar.
- Si una revisión automática de `herramientas/` exige lo contrario de lo aprobado, ajústala en el mismo cambio y dilo.

### El generador de la slide (21 a 30, una sola vez para las 19)

Arregla `tools/slides_desde_web.py` como recomendó cada punto: 21 (la portada con su frase y «Aquí veremos», sin escenas
casi vacías ni rótulos de tamaños distintos), 22 (que reconozca «segmento» como pasaje), 23 (con dos lecturas, la pregunta
debajo), 24 (no partir una frase anotada de cuatro filas), 25 (la respuesta repite el pasaje a la izquierda), 26 (el renglón
que va después de las notas avanza con ellas), 27 (ícono de trampa solo donde la pieza dice «Rojo la trampa»), 28 («Cuidado
con las trampas» abre su propia pantalla), 29 (ocultar la barra de arriba al proyectar) y 30 (aviso de «gira el teléfono» en
el celular). Luego **vuelve a generar la slide de las 19** y revisa con fotos que ninguna empeoró.

## Las reglas del trabajo

- **Solo cambias** lo de arriba. Las preguntas del banco, sus opciones y sus respuestas no cambian, salvo lo que dice el
  punto 1.
- **Si cambió un renglón, su guion de Coli se vuelve a escribir** en esa parte (Coli lee el renglón tal cual).
- **Nunca «PAA» frente al alumno; sin grabar voz** (Coli suena con la voz del navegador); nada de Moodle; nada en
  `cantu-quizzes-latex` ni en otro repo que no sea el tuyo.
- **El navegador:** las revisiones usan `playwright-core`. Instálalo solo en tu carpeta de trabajo
  (`npm i --no-save playwright-core`, con `NODE_PATH` a ese `node_modules`) y usa el Chrome de la PC (la ventana trae
  `CHROME_PATH`). Nunca bajes navegadores.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Modelos:** tú decides y escribes; lo mecánico (contar, comparar, leer informes, tomar fotos) va a subagentes con
  Sonnet.
- **Antes de subir:** `node herramientas/revisar-todo.mjs` completo (con navegador) sobre las 19 lecciones: sin rojos, y
  ningún aviso nuevo en las cinco de la tanda 1. Los «pendiente» de las otras catorce pueden seguir.
- **Si no cabe todo:** termina cada grupo completo antes de empezar el siguiente (primero «Cambian la lección», luego los
  estilos, luego el generador) y lo que falte, en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el reporte copiado a `{{COPIA_REPORTE}}`.
2. **`{{REG}}/decisiones-espanol-16dic.pdf`:** una foto de antes y una de después por cada punto que cambió algo visible
   (web o slide), con su número y una frase.
3. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo).
   - **Punto por punto:** qué se hizo en cada uno de los 30, en una línea.
   - **Texto para REGLAS;** **Para el quiz;** **Lo que escogí yo;** **Lo que no alcancé;** **Para después.**

## Al terminar

- Detén todo lo que arrancaste (Chrome, servidores locales, tareas de fondo). Si algo queda vivo, el lanzador se queda
  esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
