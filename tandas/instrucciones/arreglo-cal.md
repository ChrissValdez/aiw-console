# Lote arreglo-cal · regenerar y compilar Cálculo con dos correcciones

Los datos ya traen las dos correcciones que Chris aprobó (CAL-07 pregunta 3 y CAL-19 pregunta 5);
tú regeneras, compilas y subes. Trabajas solo y nadie te va a contestar: no hagas preguntas.

- Tu carpeta es un worktree del repo `{{REPO}}`, en la rama `{{RAMA}}`.
- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, luego `RESULTADO: LISTO` o
  `RESULTADO: DETENIDO — <por qué>`.

Hoy es {{HOY}} en la PC.

## Pasos

1. Resuelve CAL-07 pregunta 3 y CAL-19 pregunta 5 (en `herramientas/quizzes/datos/fase1.py` y
   `fase2.py`) y comprueba que cada una tiene una sola opción correcta, que las cuatro opciones son
   distintas y que su retro v1.6 lleva a la clave. Si algo está mal, corrígelo solo en la retro; si
   es la clave o una opción, `RESULTADO: DETENIDO` con la cuenta.
2. `python herramientas/quizzes/generar.py` sin errores. Solo deben cambiar `Temas/CAL-07.tex` y
   `Temas/CAL-19.tex` (y `anchos.json` si midió fórmulas nuevas). Si cambian más, revisa por qué; si
   son solo finales de línea, no los subas.
3. Desde `quizzes/`, dos veces: `xelatex -shell-escape -interaction=nonstopmode Calculo-Quizzes.tex`,
   sin errores. Luego `python herramientas/quizzes/revisar.py`: «sin problemas».
4. Commit por nombre (los dos `Temas/`, `anchos.json` si cambió, el PDF y el XML):
   `git commit -m "Quizzes: CAL-07 y CAL-19 regenerados y compilados"`, y `git push -u origin {{RAMA}}`.

**Prohibido:** tocar otras preguntas; `git push` a `main`, `--force`, `reset --hard`, `rebase`;
instalar programas.
