# Lote sabado-5dic · revisar los PDF del PAA como los ve el alumno (Línea E, Quizzes)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- Lee `AGENTS.md` del repo y respétalo (finales de línea por fichero), salvo lo de git: aquí sí haces commit con
  `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC.

## Para qué
Las 6,500 preguntas ya pasaron dos revisiones a ciegas del texto. Falta lo que solo se ve compilado: fórmulas que se
salen del margen, figuras que no cargan o tapan texto, tablas rotas, retros cortadas, opciones desalineadas, signos
que KaTeX o XeLaTeX imprimen distinto (por ejemplo «sin» en vez de «sen»).

## Qué haces
1. Compila con XeLaTeX cada raíz del Banco de Matemáticas, del de Español, del Examen Diagnóstico y del Simulador
   (como diga `PAA/herramientas/` o los LEEME). Anota cada advertencia de «Overfull \hbox» mayor a 10 pt, cada figura
   que falte y cada error.
2. Pasa los PDF a imágenes (por ejemplo `pdftoppm -r 70`) y míralos página por página buscando lo de arriba.
3. Arregla lo que sea claramente un defecto de forma (un salto de línea, un `\dfrac` que se sale, una ruta de figura).
   **No cambies contenido** (enunciado, opciones, clave, razonamiento): eso va al reporte.
4. Vuelve a compilar lo que tocaste y corre `PAA/herramientas/guardas.py` sobre cada fichero tocado: sin fallos nuevos.

## El reporte
Por árbol: cuántas páginas revisaste, qué arreglaste (fichero y código) y qué dejas para Chris con una captura.
