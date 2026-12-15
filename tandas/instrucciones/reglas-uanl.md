# Lote reglas-uanl · las reglas nuevas de mate en Cálculo diferencial y Geometría analítica

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `reglas-uanl` (Líneas I,
Cálculo diferencial, y J, Geometría analítica; las administra la Cuenta Chris y las corre la Cuenta Pato). Tu carpeta es
un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de
Monterrey; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas, scripts sueltos), fuera de git.

## Para qué

Las lecciones de **Cálculo diferencial** (`calculo-diferencial/`, CAL-01 a CAL-45) y de **Geometría analítica**
(`geometria-analitica/`, GAN-01 a GAN-35) salen de borradores de este repo y se compilan con la cadena de
`cantu-lessons`. Recibieron las reglas de mate hasta el **11 dic** (commits `d15140e9`, `6ada1ddc`, `09c0740c`,
`961118a4` y `71fa1e14`; lee también `COLI-Y-TANDA-1.md`). Desde entonces, las reglas de mate se reescribieron:
**REGLAS v3 (13 dic) a v3.23 (15 dic)**. Las más visibles: las fórmulas antes del cálculo con su cuadro de fórmulas y
datos (C31), un dato por medida y las fórmulas con su nombre formal, los procedimientos sin notas a la derecha y con
una sola orilla (C32 y la alineación A), el ejemplo paso a paso, la slide que sale de la web (E10), lo que cambia se
dibuja (T13), sin color viejo en la cuenta (C17) y Coli que señala y explica toda figura (K35). **Chris aprobó (15 dic)
llevarlas a estas dos materias.** Tu trabajo: que las 80 lecciones cumplan las reglas de hoy, en web, slide y guion de
Coli, compiladas y revisadas.

## Lo que lees primero

- **Las reglas de hoy:** `{{REG}}/REGLAS-v3.23.md` (copia de `aiw-console/context/metodo-cantu/REGLAS.md`, commit
  `59a042b4`). Es la única fuente: secciones 1 a 7, 10 a 13. La 8 (quizzes) y la 9 (español) no te tocan.
- **Las de antes:** `{{REG}}/REGLAS-10dic.md` (la versión con la que se trabajó el 10 y 11 dic) y
  `{{REG}}/REGLAS-cambios-desde-10dic.txt` (la lista de versiones). La v3 reescribió todo, así que no te bases solo en
  la diferencia: cada regla de las secciones 2 a 7 trae **dónde vale, quién la aplica y su revisión**.
- **Cómo se aplicaron en mate:** el historial de `{{LESSONS}}` (tu copia de `cantu-lessons`, en `origin/main` del 15
  dic): `git log --since=2026-12-11` y los PR 232 a 305. Ahí ves qué cambió en el programa (el render, las hojas de
  estilo, las revisiones como `feedback.cjs`) y qué cambió en el contenido.

## Cómo compilas (ya está preparado)

- **Tu copia de cantu-lessons:** `{{LESSONS}}`, un worktree solo tuyo en `origin/main` (15 dic), con `node_modules` y
  `fuentes` enlazados a los de la carpeta de siempre. **Cantu-studio:** `{{STUDIO}}` (enlace a la carpeta de siempre;
  solo se lee, nunca lo cambies). Las herramientas de este repo los encuentran solas, porque están junto a tu carpeta.
- **Lo local de cantu-lessons:** la compilación necesita cambios que nunca se suben (`'CAL'` y `'GAN'` en `AREAS` de
  `tools/revision/lib/numeracion.mjs`, el registro en `lecciones/codigos.json`, los borradores en `drafts/web/…` y
  `docs/BLOQUES-PROVISIONALES.md`). Hazlos **solo en tu copia** `{{LESSONS}}`; nunca commit ni push ahí, y nunca toques
  la carpeta de siempre de `cantu-lessons`.
- **Python** es `python` (3.12); `python3` en esta PC es un atajo vacío de Windows. Chrome: la ventana ya trae
  `CHROME_PATH`. Si una herramienta trae una ruta de Linux fija, pásale la de Windows sin cambiar su comportamiento en la
  nube.
- **Compila primero una lección de cada materia** (CAL-01 y GAN-01) tal como están hoy, para confirmar que la cadena
  corre y tener el «antes». Si no corre después de arreglar lo que sea de la PC, escribe
  `RESULTADO: DETENIDO — no compila en la PC: <por qué>` y termina.

## Cómo trabajas

1. **La lista:** arma en tu reporte una tabla con cada regla de las secciones 2 a 7 que cambió o es nueva desde el 10 dic
   y que vale en estas lecciones: clave, qué pide, si la aplica el programa (llega sola al compilar con tu copia de
   `cantu-lessons`) o el contenido (hay que cambiar borradores o las herramientas de este repo), y cuántas lecciones
   toca. Las que no valen aquí (por ejemplo, las de un tema que no existe en Cálculo ni en Geometría), con su porqué.
2. **El programa:** si una regla vive en una herramienta de este repo (`calculo-diferencial/herramientas/*.py`,
   `geometria-analitica/herramientas/gan/*.py`, `aire.py`, `coli/pasos.sh`), cámbiala ahí, igual que en mate.
3. **El contenido:** aplica cada regla en los borradores (`drafts/`) de las 80 lecciones, materia por materia: primero
   Cálculo, luego Geometría. Con lo que una regla no diga (un texto, un dato), escoge como en mate y anótalo en «Lo que
   escogí yo».
4. **Coli:** cada lección ya tiene su guion sin voz (`<materia>/voz-coli/pasos/<COD>.json`). Después de compilar,
   ponlo al día con `pasos.sh renglones` y `pasos.sh revisar` (ver `COLI-Y-TANDA-1.md`) y aplica las reglas de la
   sección 7 que cambiaron (por ejemplo K35, explicar la figura desde lo que piden). **Sin grabar voz** (Chris, 11 dic).
5. **Compila las 80, slide y web,** y corre las revisiones de `cantu-lessons` que valgan para estas páginas
   (`feedback.cjs --todo` y las que nombre cada regla). Ninguna lección con ✖. Si una revisión no sabe leer estas
   lecciones, dilo y revisa a mano con fotos.
6. **Las dos preguntas del 10 dic:** el rótulo «Ojo» en 44 notas de las slides de Cálculo y el gris de lo que no cambia
   en el paso a paso web de Geometría. Si las reglas de hoy ya lo deciden, aplícalo y di qué regla. Si no, déjalo como
   está y ponlo en «Lo que necesita a Chris».
7. **El PDF para votar:** `{{REG}}/reglas-15dic-calculo-geometria.pdf`, con **12 a 16 ejemplos reales** de antes y
   después (foto de la slide o de la web), lado a lado, uno por regla que más se nota, de las dos materias. Cada ejemplo
   con la lección, la sección y una frase de qué cambió. Arma las fotos con la cadena de siempre y el PDF con Chrome sin
   ventana.

## Las reglas del trabajo

- **Solo cambias** `calculo-diferencial/` (sus lecciones, borradores, páginas, galería, guiones de Coli y herramientas de
  lecciones) y `geometria-analitica/` (lo mismo), más `COLI-Y-TANDA-1.md` si cambia lo que dice. **Nunca**
  `calculo-integral/`, `ecuaciones-diferenciales/` ni las demás materias (las trabajan otros hilos), los quizzes, los
  exámenes ni el banco de problemas.
- **Nada de Moodle ni de voz:** no subes lecciones al sitio, no grabas audios ni gastas ElevenLabs u OpenAI.
- **Nunca «PAA»** en lo que ve el alumno.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo (Cálculo y Geometría en commits aparte). Solo
  `git push -u origin {{RAMA}}`; nunca a `main`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Modelos:** tú decides y verificas el contenido; lo mecánico (buscar, contar, comparar listas, leer informes de
  compilación) va a subagentes Sonnet.
- **Si no cabe todo en tu corrida:** termina Cálculo completo antes de empezar Geometría, deja compilado y revisado lo que
  hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con las lecciones recompiladas y tu reporte copiado a `{{COPIA_REPORTE}}`.
2. **El PDF** del paso 7.
3. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo: cuántas reglas, cuántas lecciones, cómo
     salieron las revisiones).
   - **Qué cambió:** cada regla en una viñeta, en palabras de Chris, con una lección de ejemplo.
   - **Lo que necesita a Chris** (a lo mucho tres, con tu recomendación); **Lo que escogí yo;** **Lo que no alcancé;**
     **Para después.**

## Al terminar

- Detén todo lo que arrancaste (Chrome, servidores locales, tareas de fondo). Si algo queda vivo, el lanzador se queda
  esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
