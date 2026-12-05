# Lote sabado-b · juntar y compilar los quizzes de {{MATERIA}} a 30 por lección (Línea {{LINEA}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- Commit con `git add` por nombre de archivo (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas nada a `main`.

Hoy es {{HOY}} en la PC. Reportes de los trabajos anteriores: {{DEPS_REPORTES}}.

## Qué haces
1. `git fetch` y une a tu rama, una por una, las ramas {{RAMAS}}. Cada una editó un archivo de datos distinto; si hay
   conflictos, resuélvelos conservando las preguntas de todas.
2. Busca códigos de pregunta repetidos entre fases y preguntas casi iguales dentro de una lección (mismos pasos, otros
   números); quita las sobrantes y anótalas.
3. Regenera con el generador del repo, compila con XeLaTeX la raíz (PDF y XML de Moodle) y corre el revisor: debe decir
   «sin problemas». Corre todas las comprobaciones de sympy y arregla o quita lo que falle.
4. Actualiza `quizzes/LEEME.md` (cuántas preguntas hay y la tabla de temas).

## El reporte
Cuántas preguntas hay por lección y por nivel, qué quitaste y por qué, y cómo quedó la compilación.
