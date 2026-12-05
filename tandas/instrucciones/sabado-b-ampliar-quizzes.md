# Lote sabado-b · ampliar los quizzes de {{MATERIA}} (Línea {{LINEA}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Al terminar cada fase,** commit con `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC.

## Para qué
Cada lección tiene hoy un quiz de 5 preguntas. En Moodle, con 5 preguntas el alumno repite el mismo quiz; con 10 por
lección, Moodle puede sacar 5 al azar y cada intento es distinto. Calidad antes que cantidad.

## Qué haces
1. Lee `quizzes/LEEME.md` y el generador y los datos de las preguntas actuales. **Copia exactamente la misma forma**
   (retro v1.6, códigos, distractores con su error).
2. Para cada lección, agrega **5 preguntas nuevas** (2 fáciles, 2 medias, 1 difícil) que no repitan las existentes ni
   en el número ni en el error que mide cada distractor. Puedes partir del banco de problemas resueltos si existe.
3. **Cada pregunta se resuelve dos veces** (al escribirla y a ciegas) y se comprueba con sympy (en una carpeta
   `_test-` si el repo no tiene una de comprobación para quizzes). Si no cierra, se rehace o se quita.
4. Regenera, compila con XeLaTeX (PDF y XML) y corre el revisor del repo: debe decir «sin problemas».
5. No toques lecciones ni problemas.

## El reporte
Por lección: cuántas preguntas hay ahora, y las que quitaste o rehiciste.
