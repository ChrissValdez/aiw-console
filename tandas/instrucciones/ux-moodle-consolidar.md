# Lote ux-moodle · juntar los recorridos en una sola lista

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle` (Línea A,
Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`, al día con `origin/migracion` (el código
instalado en el sitio). Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **No haces commit ni push,** no entras al sitio con ninguna cuenta y no tocas el servidor. Solo lees y escribes.

## Para qué

Siete trabajos recorrieron Moodle por áreas, en paralelo: {{DEPS_REPORTES}}. Cada uno dejó su reporte, con sus fotos en
`{{REGISTRO}}/<trabajo>/fotos/`. Después de ti, cuatro trabajos van a arreglar lo que encontraron, uno por complemento,
y uno más va a verificar todo al final. Tu trabajo es que esos arreglos partan de **una sola lista,** sin repetidos ni
contradicciones, y que Chris reciba **un solo reporte** con lo que tiene que decidir.

## Qué haces

1. Lee los siete reportes completos y mira las fotos de lo que sea alta prioridad.
2. **Junta los repetidos:** si dos trabajos vieron lo mismo desde pantallas distintas, es un solo punto con las dos
   evidencias.
3. **Lo que cruza pantallas** (esto ningún trabajo lo pudo ver solo): nombres distintos para lo mismo, cifras que no
   cuadran entre el alumno y el maestro o entre dos pantallas del alumno, «siguiente paso» que cambia según la pantalla,
   encabezados, botones y estados que no se ven igual. Agrégalo como puntos nuevos (`COH-01`, `COH-02`…), con la
   evidencia de los reportes.
4. **Revisa el tipo de cada punto** con esta vara:
   - `arreglo`: está mal y ya hay una regla de `moodle/migracion/REGLAS.md`, un patrón que el sitio ya usa en otra
     pantalla o el prototipo (`prototipo/p28-*`, `prototipo/kit/`, `prototipo/maestro-16/`) que dice cómo debe quedar.
     Se corrige sin preguntar.
   - `decisión`: hay que escoger cómo se ve, qué dice o qué hace (o va contra lo que Chris ya decidió en REGLAS §1 y §3).
     Es de Chris.
   - `fuera`: es del contenido de las lecciones, del banco, de la voz, del diseño de la landing, del núcleo de Moodle o
     del servidor (nginx, PHP, correo, DigitalOcean). No se toca en este lote: va al reporte como «Para después».
5. **Asigna cada `arreglo` a un solo trabajo de arreglo,** por el complemento donde vive el cambio:
   - `f-tema`: `moodle/theme_metodocantu/` (aspecto, layouts, plantillas del tema, barra, menú, pie, páginas de Moodle
     vestidas con el tema, la portada del quiz y su revisión) y las cadenas del núcleo en
     `moodle/migracion/servidor/idioma/`;
   - `f-alumno`: `moodle/metodocantu_dashboard/`, lo del alumno (Inicio, Resumen, Temario, Simuladores, Historial, Tu
     desempeño, meta, diagnóstico, el coach y sus datos);
   - `f-maestro`: `moodle/metodocantu_dashboard/`, lo del maestro (panel, grupo, ficha, quizzes, reportes, exportar).
     Corre después de `f-alumno`, sobre su rama;
   - `f-tutor`: el repo `metodo-cantu-tutor` (la pantalla de Coli: el botón, el panel, el chat, sus tamaños), sin
     tocar el guion, la voz ni lo que Coli hace dentro de la lección.
   Si un arreglo necesita dos complementos, pártelo en dos puntos y di en cada uno de qué depende.
6. **Ordena** cada lista de lo más grave a lo menos, y estima si cabe en una corrida (unas 3 horas por trabajo). Si no
   cabe, marca qué queda para después.

## Qué entregas

1. **`{{REGISTRO}}/LISTA.md`, para los trabajos de arreglo** (técnico, preciso): una sección por trabajo (`f-tema`,
   `f-alumno`, `f-maestro`, `f-tutor`), y en cada punto su código, qué pasa, dónde (página, ancho, cuenta), la evidencia
   (ruta de la foto o medida), el archivo y renglón que lo causa, el arreglo y cómo se comprueba. Al final, «Decisiones
   de Chris» y «Fuera de este lote», con sus códigos.
2. **`{{REGISTRO}}/REPORTE-PARA-CHRIS.md`, para Chris, que no es técnico:** español claro, frases cortas, subtítulos
   pequeños, una idea por viñeta, sin jerga, sin contraseñas, correos, teléfonos ni nombres de personas.
   - **En corto:** cinco viñetas como máximo.
   - **Lo de antes:** cuántos puntos de las auditorías anteriores quedaron arreglados, cuántos siguen y cuáles importan.
   - **Lo que se va a arreglar solo:** cuántos puntos por pantalla, en una frase cada grupo.
   - **Lo que necesita tu decisión:** a lo mucho diez, de lo más importante a lo menos. Cada uno con qué pasa hoy (y la
     foto que lo enseña, con su ruta), dos o tres opciones, la que recomiendas y por qué.
   - **Para después:** lo que está fuera de este lote, en una línea cada uno.
3. Tu reporte (`{{REPORTE}}`) dice qué hiciste, cuántos puntos quedaron por trabajo y lo que no pudiste resolver.

Al terminar, cambia el primer renglón a `RESULTADO: LISTO`.
