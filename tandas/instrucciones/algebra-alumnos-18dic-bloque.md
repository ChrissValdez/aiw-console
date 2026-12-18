# Lote algebra-alumnos-18dic · los alumnos leen {{LECS_TXT}} (solo analizar)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `algebra-alumnos-18dic`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`. Hoy es {{HOY}}.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón `RESULTADO: EN CURSO` mientras trabajas; al final `RESULTADO: LISTO` o
  `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde donde se quedó (no repitas alumnos que ya guardaron su respuesta).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Freno de gasto de tu sesión:** {{TOPE}} USD. Trabaja con economía.

## Para qué

Chris (18-dic): quiere el análisis completo de Álgebra leído por alumnos, las 73 lecciones tal como están hoy en la web y
con Coli, para decidir mañana qué se corrige. **Solo se analiza y se reporta. No cambies ninguna lección, guion de Coli,
regla ni página; no compiles, no publiques, no hagas commit ni push.**

## Qué haces

1. Una vez, desde la raíz de tu carpeta: `node {{CLARIDAD}}/hermanos.cjs "{{MC}}"`.
2. El material de tus lecciones ({{LECS}}):
   `python {{ANEXOS}}/preparar.py {{TRABAJO}} {{LECS}}` (si `python` no existe, `py` o `python3`).
   Deja en `{{TRABAJO}}/ALG-xx/` los archivos `web.md`, `coli.md`, `pide-web.md` y `pide-coli.md`. Abre un `web.md` un
   momento para ver que trae la lección completa. Si una lección no sale, anótalo y sigue con las demás.
3. Por cada lección, **dos alumnos, cada uno un subagente nuevo con `model: opus`**: uno recibe como encargo, tal cual,
   el texto de `pide-web.md` y el otro el de `pide-coli.md` (pásales solo: «Lee <ruta de pide-…md> con Read y sigue
   exactamente lo que dice»). No les agregues pistas. Lánzalos de seis en seis. Guardan `alumno-web.md` y
   `alumno-oyente.md` en la carpeta de la lección. Si uno falla, reinténtalo una sola vez.
4. Cuando estén todos, lee sus respuestas y escribe `{{TRABAJO}}/resumen-bloque.md`, en español claro:
   - Una tabla: lección, graves y leves del lector de la web, graves y leves del oyente.
   - **Los patrones del bloque** (lo que se repite en varias lecciones), cada uno con dos o tres ejemplos exactos
     (lección, sección, el renglón o la frase), separados en: explicaciones, área gris (formato de los procedimientos,
     dos «=» en un renglón, notas al margen, títulos de paso), comprobación, y Coli (dice algo que la lámina no
     muestra, no va renglón por renglón, no cuadra, frases largas).
   - Por lección, de dos a cuatro renglones: lo más grave que encontraron sus dos alumnos y si su «Mi intento» salió bien.
   - Los errores de matemáticas o de dato, si hay, en una lista aparte con su lugar exacto.
5. Cierra tu reporte con cuántas lecciones leíste, cuántos alumnos fallaron y el gasto de tu sesión.
