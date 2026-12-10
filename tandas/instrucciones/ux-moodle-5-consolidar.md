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

**Además, Chris aprobó el 10 dic a las 18:03 UTC («sí a todas») las diez decisiones de `{{REG4}}/REPORTE-FINAL-4.md`
(«Lo que necesita tu decisión»), cada una con la opción que recomendaba el reporte.** Ya no son decisiones: entran a
`LISTA-5.md` como `arreglo`, con un código propio (`D4-01`, `D4-02`…), en el trabajo que se dice aquí, de lo más
importante a lo menos y antes que los detalles chicos de las miradas:

1. **Los respaldos fuera del servidor:** no es de este lote. Chris ya tiene los respaldos automáticos de DigitalOcean y
   se cierra aparte (respaldos diarios y los archivos de Moodle cada noche), sin llave. Va a «Fuera de este lote» en una
   línea y no se le vuelve a preguntar.
2. **Quitarle al maestro «Reiniciar curso», respaldar, restaurar y cambiar permisos** (TMA-01 y TMA-06 a de `LISTA-4.md`):
   `k-maestro`, al rol «profesor con edición» de todo el sitio, con un script que anota el valor anterior de cada permiso
   y el comando para regresarlo; al administrador no se le quita nada.
3. **«Te contestaron un reporte»:** un punto en «Errores que reporté» y un aviso en el Resumen. `k-alumno`.
4. **«Reportar un error» en cada pregunta de la revisión de un quiz** (no dentro del examen): `k-alumno`, y lo que pida
   el marcado de la revisión, `k-tema`.
5. **La palomita verde de la lección leída** también en el Temario y en «Lo que sigue». `k-alumno`.
6. **El «Progreso» del maestro** cuenta lecciones leídas y quizzes, y sale también en el celular. `k-maestro`.
7. **El Temario dice «Dominado»** cuando Tu desempeño lo dice, y el Fundamental queda como opcional. `k-alumno`.
8. **Una lección cuenta «a medias»** solo si el alumno pasó del 10 % o estuvo más de 30 segundos. `k-alumno`.
9. **El coach sin avance en la semana** dice «a 1 tema por semana, la terminas por el …». `k-alumno`.
10. **Las siete chicas:** el aviso «Te quedan 5 minutos» en el simulador (`k-tema`); una liga discreta al informe de
    Moodle en el detalle de cada quiz del panel (`k-maestro`); el ícono de WhatsApp del pie como dibujo propio de 1 KB
    (`k-tema`; Chris permite esa excepción a «solo Font Awesome»); quitar la liga «Ponerse en contacto con soporte»
    (`k-tema`); «Pedir mis datos» se queda como está (nada que hacer); la línea de REGLAS del examen sin pie ya está
    en `migracion` (nada que hacer); y la frase de Coli cuando el servidor no contesta, «No pude contestarte ahorita. Tu
    pregunta sigue en la caja: intenta en un minuto.», en Coli (`k-tutor`) y en el coach (`k-alumno`).

**Y lo que `REPORTE-FINAL-4.md` dejó abierto** («Se rompió» y «A medias») entra también como `arreglo` de `k-tema`: el
reloj del examen con el celular acostado (alta), la lección que no carga en el primer segundo y medio, y «Entrar» en
un celular acostado muy bajito. Lo de «Quedó así» se queda así (Chris aprobó las recomendaciones).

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
