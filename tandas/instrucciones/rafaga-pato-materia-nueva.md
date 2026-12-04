# Lote rafaga-pato · material base de {{MATERIA}}

Eres una de varias sesiones que corren a la vez esta noche. **Tu trabajo: el material base de {{MATERIA}}**, en la
carpeta `{{CARPETA}}/` del repo `{{REPO}}` (rama `{{RAMA}}`, worktree propio). Trabajas solo y nadie te va a
contestar: no hagas preguntas; lo que no puedas decidir va al reporte como propuesta con dos opciones.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Los tokens de esta cuenta se acaban esta noche:** al terminar cada pieza (el temario, y luego cada tema), haz commit y
  `git push origin {{RAMA}}`.

Hoy es {{HOY}} en la PC.

## Lo que NO haces

**No escribes lecciones.** Chris todavía está cerrando las reglas de las lecciones y no quiere que un error se propague a
materias nuevas. Lo de esta noche es la base que no depende de esas reglas: el temario y los problemas resueltos.

## Lo que haces

1. **Lee primero cómo está hecho Cálculo diferencial en este repo:** `temario/TEMARIO.md`, `temario/temario.json`,
   `referencias/` y `quizzes/LEEME.md`. Copia su forma (nombres, códigos, estructura de carpetas) para que lo nuevo se
   parezca a lo que ya existe.
2. **El temario** (`{{CARPETA}}/temario/TEMARIO.md` y `temario.json`): {{ALCANCE}} Para cada tema: qué debe saber hacer
   el alumno al final, qué temas previos necesita y en qué orden va. Basado en programas universitarios mexicanos
   (UANL, Plan 440, cuando aplique) y en los textos de siempre (Stewart, Larson, Zill, Granville).
3. **El banco de problemas resueltos** (`{{CARPETA}}/problemas/<código-del-tema>.md`), tema por tema en el orden del
   temario: de 8 a 12 problemas por tema, de fácil a difícil, cada uno con su solución completa paso a paso y su
   resultado comprobado (deriva el resultado o sustitúyelo para verificarlo). Matemática en LaTeX entre `\( \)`.
4. **Cada problema se comprueba antes de guardarse.** Si una cuenta no cierra, se corrige o se quita. Un problema mal
   resuelto es peor que uno que falta.

## El reporte

Qué temas quedaron con temario y cuántos problemas tiene cada uno, qué decisiones del temario necesitan a Chris (con dos
opciones y una recomendada) y qué quedó pendiente. No toques `main`.
