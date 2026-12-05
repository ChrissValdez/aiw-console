# Lote sabado-5dic · quizzes de {{MATERIA}}, {{TEMAS}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Al terminar cada tema,** commit con `git add` por nombre de archivo (nunca `-A`) y `git push origin {{RAMA}}`.
  No fusionas nada a `main`.

Hoy es {{HOY}} en la PC. Chris está fuera todo el día: trabaja hasta acabar tus temas o tu tope, sin detenerte a preguntar.

## Para qué
Los alumnos de la UANL necesitan quizzes de {{MATERIA}} en Moodle. Chris pidió «quizzes sin errores»: una pregunta con
dos respuestas, una clave mal o una retro con un error vale menos que ninguna. **La calidad manda sobre la cantidad.**

## Qué haces
1. Lee la forma: `quizzes/LEEME.md` (Cálculo diferencial, el modelo), `calculo-integral/quizzes/LEEME.md` y sus
   `datos/` y `comprobar/` (lo que ya está hecho para Cálculo integral fase 1). **Copia exactamente esa forma**: la
   estructura `Q(...)`, los códigos, la retro v1.6 (contexto, planteamiento, pasos con verbo en infinitivo, resultado
   enmarcado, comprobación opcional) y distractores que salen de un error frecuente con nombre.
2. Lee el temario `{{CARPETA}}/temario/TEMARIO.md` y los problemas resueltos `{{CARPETA}}/problemas/` de tus temas.
3. Escribe **5 preguntas por tema (2 fáciles, 2 medias, 1 difícil)** para {{TEMAS}}, en `{{CARPETA}}/quizzes/datos/`
   (un fichero por fase, `faseN.py`) y su comprobación con sympy en `{{CARPETA}}/quizzes/comprobar/<COD>.py`.
   {{INFRA}}
4. **Cada pregunta se resuelve dos veces antes de guardarse:** una al escribirla y otra a ciegas (sin ver la clave),
   y la comprobación de sympy debe confirmar la clave y que ningún distractor es equivalente a ella. Si no cierra, se
   rehace o se quita.
5. Escribe con la tabla de escritura de Cálculo que votó Chris (en `cantu-lessons`, rama `main`,
   `docs/referencias/`, la ronda «escritura de Cálculo» del 5-dic; si no la encuentras, sigue la forma de Cálculo
   diferencial): `\operatorname{sen}`, `\ln`, `\,dx`, `+ C`, intervalos como `[a,\,b]`.
6. **No regeneres** la raíz, el PDF ni el XML (`*-Quizzes.tex/.pdf/.xml`): otro trabajo lo hace al final, juntando
   todas las fases. Sí puedes compilar en una carpeta `_test-` para revisar que tus temas compilan con XeLaTeX.
7. No toques temas que no son tuyos, ni lecciones, ni los quizzes de Cálculo diferencial.

## El reporte
Por tema: cuántas preguntas, y las que quitaste o rehiciste y por qué. Al final, lo que necesitaría a Chris (si algo).
