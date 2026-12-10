# Lote ux-moodle-4 · juntar la revisión completa en una sola lista

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-4` (Línea A,
Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **No haces commit ni push,** no entras al sitio con ninguna cuenta y no tocas el servidor. Solo lees y escribes.

## Para qué

Chris pidió una revisión completa de todo Moodle, de una sola vez, después de las dos tandas del 9 y el 10 dic. Diez
recorridos la hicieron en paralelo: {{DEPS_REPORTES}}. Cada uno dejó su reporte, con sus fotos en
`{{REGISTRO}}/<trabajo>/fotos/`. Después de ti, cuatro trabajos van a arreglar lo que encontraron, uno por complemento,
y uno más va a verificar todo. Tu trabajo es que esos arreglos partan de **una sola lista,** sin repetidos ni
contradicciones, y que Chris reciba **un solo reporte** con lo que tiene que decidir.

Para saber qué ya se había visto y decidido: la lista de la tanda 1 (`{{REG1}}/LISTA.md`), las diez decisiones de Chris
(`{{REG1}}/REPORTE-PARA-CHRIS.md`, ya aprobadas: no se vuelven a preguntar) y la verificación final de la tanda 2
(`{{REG3}}/v-final.md`). Conserva los códigos de antes cuando un punto viene de ahí.

## Qué haces

1. Lee los diez reportes completos y mira las fotos de lo que sea alta prioridad.
2. **Junta los repetidos:** si dos recorridos vieron lo mismo desde pantallas distintas, es un solo punto con las dos
   evidencias.
3. **Lo que cruza pantallas** (esto ningún recorrido lo pudo ver solo): nombres distintos para lo mismo, cifras que no
   cuadran entre el alumno y el maestro o entre dos pantallas, «siguiente paso» que cambia según la pantalla,
   encabezados, botones y estados que no se ven igual, y lo que hace el alumno que no le llega al maestro. Agrégalo como
   puntos nuevos (`C4-01`, `C4-02`…), con la evidencia de los reportes.
4. **Revisa el tipo de cada punto** con esta vara:
   - `arreglo`: está mal y ya hay una regla de `moodle/migracion/REGLAS.md`, un patrón que el sitio ya usa en otra
     pantalla, el prototipo (`prototipo/p28-*`, `prototipo/kit/`, `prototipo/maestro-16/`) o una decisión de Chris que
     dice cómo debe quedar. Se corrige sin preguntar.
   - `decisión`: hay que escoger cómo se ve, qué dice o qué hace (o va contra lo que Chris ya decidió en REGLAS §1 y §3).
     Es de Chris. **Chris no va a contestar mientras corre el lote:** si hay una opción segura y reversible que sigue el
     patrón del sitio, conviértelo en `arreglo` con esa opción y dilo en el reporte para Chris; si no, déjalo para él.
   - `fuera`: es del contenido de las lecciones, del banco, de la voz, del diseño de la landing, del núcleo de Moodle o
     del servidor (nginx, PHP, correo, DigitalOcean). No se toca en este lote: va al reporte como «Para después».
5. **Asigna cada `arreglo` a un solo trabajo de arreglo,** por el complemento donde vive el cambio:
   - `g-tema`: `moodle/theme_metodocantu/` (aspecto, layouts, plantillas del tema, barra, menú, pie, páginas de Moodle
     vestidas con el tema, la portada del quiz y su revisión) y las cadenas del núcleo en
     `moodle/migracion/servidor/idioma/`;
   - `g-alumno`: `moodle/metodocantu_dashboard/`, lo del alumno (Inicio, Resumen, Temario, Simuladores, Historial, Tu
     desempeño, meta, diagnóstico, el coach y sus datos), y lo que haga más ligeras sus páginas;
   - `g-maestro`: `moodle/metodocantu_dashboard/`, lo del maestro (panel, grupo, ficha, quizzes, reportes, exportar), y
     lo que haga más ligeras sus páginas. Corre después de `g-alumno`, sobre su rama;
   - `g-tutor`: el repo `metodo-cantu-tutor` (la pantalla de Coli: el botón, el panel, el chat, sus tamaños), sin
     tocar el guion, la voz ni lo que Coli hace dentro de la lección.
   Si un arreglo necesita dos complementos, pártelo en dos puntos y di en cada uno de qué depende.
6. **Ordena** cada lista de lo más grave a lo menos, y estima si cabe en una corrida (unas 3 horas por trabajo; `g-maestro`
   unas 2). Si no cabe, marca qué queda para la vuelta de remate o para después.

## Qué entregas

1. **`{{REGISTRO}}/LISTA-4.md`, para los trabajos de arreglo** (técnico, preciso): una sección por trabajo (`g-tema`,
   `g-alumno`, `g-maestro`, `g-tutor`), y en cada punto su código, qué pasa, dónde (página, ancho, cuenta), la evidencia
   (ruta de la foto o medida), el archivo y renglón que lo causa, el arreglo y cómo se comprueba. Al final, «Decisiones
   de Chris» y «Fuera de este lote», con sus códigos.
2. **`{{REGISTRO}}/REPORTE-PARA-CHRIS-4.md`, para Chris, que no es técnico:** español claro, frases cortas, subtítulos
   pequeños, una idea por viñeta, sin jerga, sin contraseñas, correos, teléfonos ni nombres de personas.
   - **En corto:** cinco viñetas como máximo.
   - **Cuánto se revisó:** cuántas páginas, cuentas y tamaños, y qué no se pudo ver.
   - **Lo de antes:** cuántos puntos de las tandas 1 y 2 siguen bien, cuántos siguen abiertos y si alguno regresó.
   - **Lo que se va a arreglar solo:** cuántos puntos por pantalla, en una frase cada grupo.
   - **Lo que necesita tu decisión:** a lo mucho diez, de lo más importante a lo menos. Cada uno con qué pasa hoy (y la
     foto que lo enseña, con su ruta), dos o tres opciones, la que recomiendas y por qué.
   - **Para después:** lo que está fuera de este lote, en una línea cada uno.
3. Tu reporte (`{{REPORTE}}`) dice qué hiciste, cuántos puntos quedaron por trabajo y lo que no pudiste resolver.

Al terminar, cambia el primer renglón a `RESULTADO: LISTO`.
