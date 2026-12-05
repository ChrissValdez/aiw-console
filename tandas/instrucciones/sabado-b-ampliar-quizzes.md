# Lote sabado-b · quizzes de {{MATERIA}} a 30 por lección, {{TRAMO}} (Línea {{LINEA}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Al terminar cada lección,** commit con `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC. Chris está fuera: trabaja hasta acabar o hasta tu tope.

## Para qué
Cada lección tiene hoy un quiz de 5 preguntas. Chris quiere **30 por lección**: en Moodle cada intento saca 5 al azar
y el alumno puede practicar muchas veces sin ver lo mismo. Calidad antes que cantidad.

## Tu parte
Solo las lecciones de `{{ARCHIVO}}` ({{TRAMO}}). **Solo editas ese archivo de datos** y, si hace falta, archivos nuevos
de comprobación con el prefijo de tus lecciones. Otros trabajos del lote editan las otras fases al mismo tiempo.
**No hagas commit de `quizzes/Temas/`, del PDF, del XML ni de `anchos.json`**: los regenera el trabajo de cierre.
Puedes correr el generador y compilar para probar, pero no subes lo generado.

## Qué haces
1. Lee `quizzes/LEEME.md`, el generador y los datos actuales. **Copia exactamente la misma forma** (retro v1.6, códigos,
   nivel, distractores que salen de un error real).
2. Para cada lección agrega **25 preguntas nuevas** hasta llegar a 30: en total 12 fáciles, 12 medias y 6 difíciles.
3. **Variedad de verdad:** cubre todos los subtemas de la lección según `temario/` y los programas de `referencias/`;
   mezcla tipos (calcular, interpretar una gráfica o un dato, escoger el procedimiento, detectar el error, aplicación
   corta). **No cuenta** la misma pregunta con otros números: si dos preguntas se resuelven con los mismos pasos y solo
   cambian los datos, quita una. Ningún distractor repite el error que mide otro de la misma pregunta.
4. **Cada pregunta se resuelve dos veces** (al escribirla y a ciegas) y se comprueba con sympy, con la carpeta de
   comprobación del repo o, si no hay, una `_test-` que no subes. Si no cierra, se rehace o se quita.
5. Si una lección es tan corta que no da para 30 sin repetir, deja las que sí valen (no menos de 20) y explícalo.
6. Antes de subir cada lección, corre el generador y el revisor del repo en tu worktree: tu parte debe salir «sin problemas».
7. No toques lecciones, problemas ni otras fases.

## El reporte
Por lección: cuántas preguntas hay ahora por nivel, cuántas quitaste o rehiciste, y las lecciones que quedaron por
debajo de 30 con su razón.
