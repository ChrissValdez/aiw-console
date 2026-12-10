# Lote ux-moodle-2 · la verificación final de todo el recorrido

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-2` (Línea A,
Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey;
mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias ajustes ni código. Lo que encuentres lo arregla un hilo después.

## Para qué

En dos tandas se recorrió Moodle como alumno y como maestro y se arregló lo encontrado:

- **Tanda 1 (`ux-moodle`):** recorridos en `{{REG1}}/a-*.md`, la lista en `{{REG1}}/LISTA.md`, los arreglos en
  `{{REG1}}/f-*.md` y su verificación en `{{REG1}}/verificar.md`.
- **Tanda 2 (`ux-moodle-2`):** las diez decisiones que Chris aprobó (`{{REG1}}/REPORTE-PARA-CHRIS.md`), hechas por
  {{DEPS_REPORTES}}.

Tú compruebas, con ojos frescos, que todo lo que dicen que quedó se ve y funciona en el sitio, y que nada se rompió.
Tu reporte es el que Chris va a leer para cerrar el recorrido.

## Qué haces

1. Lee los reportes de arriba y `moodle/migracion/REGLAS.md` (secciones 4 y 7).
2. **Las versiones:** lee por ssh las versiones instaladas del tema, el dashboard y el tutor, y compáralas con las que
   dicen los últimos reportes.
3. **Las diez decisiones:** cada una en el sitio, con la cuenta y el ancho de su foto: **Bien**, **A medias** o **No
   quedó**, con foto o medida.
4. **Lo de la tanda 1:** lo que su verificación marcó «A medias» o «No quedó», y una muestra de diez puntos que dio por
   buenos.
5. **Lo que pudo romperse:** el recorrido completo con `moodle/revision-ux/recorrido-ux.mjs` (sus 10 anchos y `--axe`)
   como `alumno.prueba2` y `maestro.piloto`, y `moodle/pruebas/pruebas.mjs`. Compara con el recorrido del 8 dic
   (`{{REG1}}/previas/recorrido-ux-2/RESUMEN.md`) y con el de la verificación de la tanda 1: axe, lo que mide en cada
   pantalla, lo que se toca y no responde, ligas rotas, errores de consola y textos sin traducir.
6. **Un vistazo de usuario** a 390, 768 táctil y 1366: Inicio, Resumen, Temario, una lección (solo el marco), un quiz,
   Simuladores, Historial, Tu desempeño, Coli abierto, y en el maestro su panel, el grupo y una ficha.

**Tus cuentas:** `alumno.prueba2`, `alumno.prueba1` y `maestro.piloto` (ya no corre nadie más). Contraseñas por ssh en
el momento, sin imprimirlas; `cuenta-intacta.php antes` y `despues` con cada una; nunca `admin`. Coli no gasta.

## Qué entregas

**`{{REGISTRO}}/REPORTE-FINAL.md` y tu reporte (`{{REPORTE}}`, el mismo texto),** para Chris, que no es técnico:
español claro, frases cortas, subtítulos pequeños, una idea por viñeta, sin contraseñas, correos, teléfonos ni nombres
de personas.

1. **En corto:** cinco viñetas como máximo (cuánto quedó bien, qué no, si algo se rompió).
2. **Tus diez decisiones:** una tabla con cada una y cómo quedó.
3. **Antes y ahora:** una tabla corta por pantalla con lo que cambió para el alumno y el maestro en las dos tandas.
4. **Lo que no quedó o se rompió,** con su foto y de qué complemento es.
5. **Para después:** lo que sigue abierto, en una línea cada uno (sin repetir lo que ya dice `LISTA.md` en «Fuera de
   este lote»: solo cuántos son).
6. **Las versiones instaladas** y la hora.

Las fotos en `{{TRABAJO}}/fotos/`, a lo más 30, con el contacto del pie tapado. Al terminar, `cuenta-intacta.php
despues`, detén Chrome y todo lo que arrancaste, y cambia el primer renglón a `RESULTADO: LISTO`.
