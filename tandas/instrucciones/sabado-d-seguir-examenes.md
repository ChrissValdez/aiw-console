# Lote sabado-d · seguir los exámenes de práctica UANL de {{MATERIA}}

**Sigues un trabajo que se cortó.** Tu rama sale de `tanda/sabado-5dic/gan-uanl`, que ya trae el sistema y el Parcial 1
(versiones A, B y C) en `examenes-uanl/`. Revísalos con `git log` y la carpeta, no los rehagas, y sigue con los parciales
que falten, con la misma forma. Al terminar, el reporte cubre todo lo que hay en `examenes-uanl/`.

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Al terminar cada examen,** commit con `git add` por nombre de archivo (nunca `-A`) y `git push origin {{RAMA}}`.
  No fusionas nada a `main`.

Hoy es {{HOY}} en la PC. Chris está fuera todo el día: trabaja hasta acabar o hasta tu tope.

## Para qué
Chris da asesorías para los exámenes de {{MATERIA}} de la UANL y quiere material para prepararlos: exámenes de práctica
que se parezcan a los reales (temas, peso y dificultad), con la solución completa para el maestro y una versión sin
soluciones para el alumno.

## Qué haces
1. Lee el programa de la UANL en `referencias/programa-uanl/` (temas, competencias, evaluación por fase), el temario
   `{{TEMARIO}}` y el banco de problemas resueltos `{{PROBLEMAS}}`.
2. Arma en `examenes-uanl/` (carpeta nueva, en la raíz del repo): **por cada fase o parcial del programa, 3 exámenes de
   práctica** (A, B y C) de unos 8 a 12 reactivos, con el peso de cada tema que dé el programa, mezclando opción
   múltiple y desarrollo como suelen ser los exámenes de la UANL. Al menos la mitad de los reactivos deben ser nuevos
   (no copias del banco); los demás pueden adaptarse del banco.
3. Cada examen en LaTeX con la clase de los quizzes del repo (`quizzes/components/`), dos salidas: alumno (sin
   soluciones) y maestro (solución paso a paso con la forma de la retro v1.6 y la clave). Compila con XeLaTeX.
4. **Cada reactivo se resuelve dos veces** (al escribirlo y a ciegas) y se comprueba con sympy en
   `examenes-uanl/comprobar/`. Si no cierra, se rehace.
5. Un `examenes-uanl/LEEME.md` corto: qué hay, cómo se compila y qué tema cubre cada reactivo.
6. No toques lecciones, quizzes ni problemas existentes.

## El reporte
Qué exámenes quedaron, con su ruta, y qué partes del programa no pudiste cubrir y por qué.
