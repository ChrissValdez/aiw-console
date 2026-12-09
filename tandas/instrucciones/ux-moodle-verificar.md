# Lote ux-moodle · la verificación final

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle` (Línea A,
Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias ajustes ni código. Lo que encuentres lo arregla un hilo después.

## Para qué

El lote recorrió Moodle por áreas (`{{REGISTRO}}/a-*.md`), lo juntó en `{{REGISTRO}}/LISTA.md` y cuatro trabajos lo
arreglaron e instalaron: {{DEPS_REPORTES}}. Tú compruebas, con ojos frescos, que lo que dicen que arreglaron de verdad se
ve y funciona en el sitio, y que no rompieron nada.

## Qué haces

1. Lee `LISTA.md`, el reporte de cada arreglo y `moodle/migracion/REGLAS.md` (secciones 4 y 7).
2. **Las versiones:** lee por ssh las versiones instaladas del tema, el dashboard y el tutor, y compáralas con las que
   dicen los reportes.
3. **Punto por punto:** cada punto de `LISTA.md` que un arreglo dice «arreglado»: ve al sitio, con la cuenta y el ancho
   de la lista, y di **Bien**, **A medias** o **No quedó**, con la foto o la medida.
4. **Lo que pudo romperse:** el recorrido completo con `moodle/revision-ux/recorrido-ux.mjs` (sus 10 anchos y `--axe`) como
   `alumno.prueba2` y `maestro.piloto`, y `moodle/pruebas/pruebas.mjs`. Compara con el recorrido del 8 dic
   (`{{PREVIAS}}/recorrido-ux-2/RESUMEN.md`): axe, lo que mide en cada pantalla, lo que se toca y no responde, ligas
   rotas, errores de consola y textos sin traducir. Todo lo que suba es una regresión: búscale el porqué.
5. **Un vistazo de usuario** a 390, 768 táctil y 1366: Inicio, Resumen, Temario, una lección (solo el marco), un quiz,
   Simuladores, Historial, Tu desempeño, Coli abierto, y en el maestro su panel, el grupo y una ficha. ¿Se ve como un
   solo producto, sin tropiezos?

**Tus cuentas, y solo esas:** `alumno.prueba2`, `maestro.piloto`. Contraseñas por ssh en el momento, sin imprimirlas;
`cuenta-intacta.php antes` y `despues` con cada una; nunca `admin`. Coli no gasta (nada de OpenAI ni de voz).

## Qué entregas

**`{{REGISTRO}}/REPORTE-FINAL.md` y tu reporte (`{{REPORTE}}`, el mismo texto),** para Chris, que no es técnico:
español claro, frases cortas, subtítulos pequeños, una idea por viñeta, sin contraseñas, correos, teléfonos ni nombres
de personas.

1. **En corto:** cinco viñetas como máximo (cuántos puntos quedaron bien, cuántos no, si algo se rompió).
2. **Antes y ahora:** una tabla corta por pantalla con lo que cambió para el alumno y el maestro.
3. **Lo que no quedó o se rompió,** con su foto y de qué trabajo es.
4. **Lo que sigue esperando una decisión de Chris** (de `REPORTE-PARA-CHRIS.md` y de los arreglos), sin repetirlo: solo
   la lista con su código.
5. **Las versiones instaladas** y la hora.

Las fotos en `{{TRABAJO}}/fotos/`, a lo más 30, con el contacto del pie tapado. Al terminar, `cuenta-intacta.php
despues`, detén Chrome y todo lo que arrancaste, y cambia el primer renglón a `RESULTADO: LISTO`.
