# Lote ux-moodle-5 · juntar la segunda revisión en una sola lista

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-5` (Línea A,
Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **No haces commit ni push,** no entras al sitio con ninguna cuenta y no tocas el servidor. Solo lees y escribes.

## Para qué

El 9 y el 10 dic, tres revisiones recorrieron Moodle página por página y arreglaron lo que encontraron; la última fue la
revisión completa (`{{REG4}}/LISTA-4.md` y `{{REG4}}/REPORTE-FINAL-4.md`). Chris pidió después **una segunda revisión con
otro ángulo,** que aporte lo más posible sin repetir. Siete miradas la hicieron en paralelo, por personas y escenarios:
{{DEPS_REPORTES}}. Cada una dejó su reporte, con sus fotos en `{{REGISTRO}}/<trabajo>/fotos/`. Después de ti, cuatro
trabajos van a arreglar lo que encontraron, uno por complemento, uno va a verificar y tres van a rematar lo que quede.
Tu trabajo es que esos arreglos partan de **una sola lista,** sin repetidos, y que Chris reciba **un solo reporte** con
lo que tiene que decidir.

Las decisiones que Chris ya tomó no se vuelven a preguntar: las diez de `{{REG1}}/REPORTE-PARA-CHRIS.md` y lo que diga
`{{REG4}}/REPORTE-FINAL-4.md`.

## Qué haces

1. Lee los siete reportes completos y mira las fotos de lo que sea alta prioridad.
2. **Quita lo que ya estaba:** cada punto que ya esté en `{{REG4}}/LISTA-4.md` (o en `{{REG1}}/LISTA.md`) se queda solo
   si esta revisión le agrega algo (sigue pasando después de los arreglos, otra causa, o pesa más para una persona
   concreta); entonces conserva su código de antes y di qué agrega.
3. **Junta los repetidos** entre las siete miradas: es un solo punto con todas sus evidencias.
4. **Lo que cruza miradas** (esto ninguna lo pudo ver sola): lo que le falla a varias personas a la vez, lo que el
   maestro no ve de lo que le pasa al alumno, y los momentos del curso (la primera semana, el regreso, la semana antes
   del examen) donde el sitio no dice qué hacer. Agrégalo como puntos nuevos (`C5-01`, `C5-02`…).
5. **Revisa el tipo de cada punto** con esta vara:
   - `arreglo`: está mal y ya hay una regla de `moodle/migracion/REGLAS.md`, un patrón que el sitio ya usa en otra
     pantalla, el prototipo (`prototipo/p28-*`, `prototipo/kit/`, `prototipo/maestro-16/`) o una decisión de Chris que
     dice cómo debe quedar. Se corrige sin preguntar.
   - `decisión`: hay que escoger qué hace, qué dice o qué mide el producto (por ejemplo, cómo trata la ruta al que se
     atora, o qué le avisa al maestro). Es de Chris. **Chris no va a contestar mientras corre el lote:** si hay una
     opción segura y reversible que sigue el patrón del sitio, conviértelo en `arreglo` con esa opción y dilo en el
     reporte para Chris; si no, déjalo para él.
   - `fuera`: es del contenido de las lecciones, del banco, de la voz, del diseño de la landing, del núcleo de Moodle o
     del servidor. No se toca en este lote: va al reporte como «Para después».
6. **Asigna cada `arreglo` a un solo trabajo de arreglo,** por el complemento donde vive el cambio:
   - `k-tema`: `moodle/theme_metodocantu/` (aspecto, layouts, plantillas del tema, barra, menú, pie, páginas de Moodle
     vestidas con el tema, el quiz por fuera) y las cadenas del núcleo en `moodle/migracion/servidor/idioma/`;
   - `k-alumno`: `moodle/metodocantu_dashboard/`, lo del alumno (Inicio, Resumen, Temario, ruta, Simuladores,
     Historial, Tu desempeño, meta, diagnóstico, el coach y sus datos);
   - `k-maestro`: `moodle/metodocantu_dashboard/`, lo del maestro (panel, grupo, ficha, quizzes, reportes, exportar,
     avisos). Corre después de `k-alumno`, sobre su rama;
   - `k-tutor`: el repo `metodo-cantu-tutor` (la pantalla de Coli: el botón, el panel, el chat), sin tocar el guion,
     la voz ni lo que Coli hace dentro de la lección.
   Si un arreglo necesita dos complementos, pártelo en dos puntos y di en cada uno de qué depende.
7. **Ordena** cada lista de lo más grave a lo menos (primero lo que hace que una persona se pierda, se rinda o estudie
   mal), y estima si cabe en una corrida (unas 3 horas por trabajo; `k-maestro` unas 2). Si no cabe, marca qué queda
   para el remate o para después.

## Qué entregas

1. **`{{REGISTRO}}/LISTA-5.md`, para los trabajos de arreglo** (técnico, preciso): una sección por trabajo (`k-tema`,
   `k-alumno`, `k-maestro`, `k-tutor`), y en cada punto su código, qué pasa, a quién y dónde (persona, momento, página,
   ancho, cuenta), la evidencia (ruta de la foto o medida), el archivo y renglón que lo causa, el arreglo y cómo se
   comprueba. Al final, «Decisiones de Chris» y «Fuera de este lote», con sus códigos.
2. **`{{REGISTRO}}/REPORTE-PARA-CHRIS-5.md`, para Chris, que no es técnico:** español claro, frases cortas, subtítulos
   pequeños, una idea por viñeta, sin jerga, sin contraseñas, correos, teléfonos ni nombres de personas reales.
   - **En corto:** cinco viñetas como máximo.
   - **Lo que aportó este ángulo:** lo que la revisión página por página no podía ver.
   - **Cada persona en una frase:** cómo le va hoy con el sitio.
   - **Lo que se va a arreglar solo:** cuántos puntos por pantalla, en una frase cada grupo.
   - **Lo que necesita tu decisión:** a lo mucho diez, de lo más importante a lo menos. Cada uno con qué pasa hoy (y la
     foto que lo enseña, con su ruta), dos o tres opciones, la que recomiendas y por qué.
   - **Para después:** lo que está fuera de este lote, en una línea cada uno.
3. Tu reporte (`{{REPORTE}}`) dice qué hiciste, cuántos puntos quedaron por trabajo, cuántos descartaste por repetidos y
   lo que no pudiste resolver.

Al terminar, cambia el primer renglón a `RESULTADO: LISTO`.
