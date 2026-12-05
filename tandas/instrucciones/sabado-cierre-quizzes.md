# Lote sabado-5dic · juntar y compilar los quizzes nuevos de Cálculo integral y Ecuaciones diferenciales

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- Commit con `git add` por nombre de archivo (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas nada a `main`.

Hoy es {{HOY}} en la PC. Reportes de los trabajos anteriores: {{DEPS_REPORTES}}.

## Qué haces
1. Haz `git fetch` y une a tu rama, una por una, las ramas `origin/tanda/sabado-5dic/int-q2`, `int-q3`, `int-q4` y
   `edo-q2` (esta ya trae a `edo-q1`). Si hay conflictos, resuélvelos conservando las preguntas de todas.
2. Regenera los quizzes de Cálculo integral y de Ecuaciones diferenciales con sus generadores, compila con XeLaTeX la
   raíz de cada uno (PDF y XML de Moodle) y corre el revisor de cada carpeta. Todo debe decir «sin problemas».
3. Corre todas las comprobaciones de sympy (`comprobar/`) y anota cualquiera que falle; arregla la pregunta o quítala.
4. Actualiza la tabla de temas de cada `LEEME.md`.

## El reporte
Cuántas preguntas hay por materia y por fase, qué falló y cómo quedó.
