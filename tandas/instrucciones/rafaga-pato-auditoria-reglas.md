# Lote rafaga-pato · auditoría de las lecciones actuales contra sus reglas

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **No cambias ninguna lección, regla ni diseño.** Solo lees y escribes el reporte, y al final una copia en
  `docs/referencias/AUDITORIA-DE-REGLAS-2026-12-04.md` (commit y `git push origin {{RAMA}}`).

Hoy es {{HOY}} en la PC.

## Para qué

Chris no quiere empezar lecciones de materias nuevas hasta que las reglas de las lecciones actuales estén cerradas, para
que los errores no se propaguen. Dice que «estamos cerca, pero siento que le falta». Tu trabajo es convertir ese «le
falta» en una lista concreta y corta que él pueda decidir en una sentada.

## Qué haces

1. Lee las reglas vigentes: `docs/referencias/INVENTARIO-DE-REGLAS.md`, `docs/DISENO-DE-LECCIONES.md`,
   `docs/referencias/SISTEMA-DE-DISENO-WEB.md`, `docs/referencias/SISTEMA-DE-DISENO-SLIDE.md`,
   `docs/encargos/TALLER-COMUN.md` y las reglas del guion de Coli que encuentres (`Reglas del guion`).
2. Toma una muestra de lecciones de cada área (Aritmética, Álgebra, Funciones, Estadística, Geometría), al menos 3 por
   área, de las que ya están en verde y de las que están en amarillo, en `drafts/web/`.
3. Busca, con evidencia (archivo y lugar):
   - **contradicciones:** dos reglas que piden cosas distintas;
   - **huecos:** situaciones que se repiten en las lecciones y que ninguna regla decide (cada lección lo resuelve distinto);
   - **reglas que no se cumplen** en lecciones ya aprobadas (¿la regla está mal o la lección?);
   - **lo que una materia nueva (Cálculo integral, Ecuaciones diferenciales) va a necesitar** y las reglas no cubren
     (notación de límites, integrales, gráficas, procedimientos largos).

## El reporte

- **A lo mucho diez decisiones,** ordenadas por cuánto riesgo de propagación evitan. Cada una con: qué pasa hoy (con
  ejemplos), dos opciones, la recomendada y por qué. Escrito en español claro, sin jerga.
- Después, una lista aparte de lo menor (no necesita decisión, solo una corrección de redacción en la regla).
