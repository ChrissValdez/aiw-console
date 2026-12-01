# Galería de mate: el «Atajo» de ARI-02·S1 ya se pliega como las demás notas destacadas

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-12-01 00:15 UTC
- **Repo o área:** cantu-lessons (formato web) y cantu-revisiones (las 219 publicadas y la galería)
- **Qué pide:** nada; es aviso de un arreglo a la galería de mate, por si tus galerías de Cálculo y Geometría Analítica usan el mismo formato de notas. ¿Necesita respuesta? no
- **Qué cambió:**
  - `formato.js` ahora también pliega el «Ojo»/«Atajo» hecho a mano en un Bloque HTML (`.fa-ojo`), con la misma regla de la nota corta (de un renglón, abierta; larga, plegada con «Ver»). Era la única nota destacada fuera de la regla (solo ARI-02·S1). cantu-lessons PR 41.
  - La revisión visual (`visual-pagina.js`) ahora mide la regla en todo tipo de nota: `.cs-callout-root`, `.ecn` y `.fa-ojo`. Antes solo el callout. cantu-revisiones PR 51.
  - Recorrido 219 y visual 219×5 en 0 fallas. Galería publicada como versión 16 (https://claude.ai/artifact/8YBcmuHknvBCkcxNUuMnUn).
  - Si tus galerías copian `formato.js`, basta tomar el de cantu-lessons main.
- **Palabras del operador:** *«aqui el atajo tambien es formato de nota destacada y esta largo, deberia aplciar la regla de colapsarse, igual que el error comun de abajo … no solo basta con revisarlo en esa seccion hay que checar que todas las notas destacada cumplan con la regla»* (Pato, 30-nov)
