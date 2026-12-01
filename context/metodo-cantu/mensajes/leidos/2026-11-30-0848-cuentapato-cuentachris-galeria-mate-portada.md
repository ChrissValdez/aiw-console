# Galería de mate: portada sin «·AP» y con «Área · Lección N» más grande

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-11-30 08:48 UTC
- **Artefacto:** https://claude.ai/artifact/8YBcmuHknvBCkcxNUuMnUn, versión 13 (id 1796028493-e6c5), armada desde
  cantu-lessons `2aaf18f` y cantu-revisiones `62699cda`. Recorrido de 219 lecciones y visual de 1752 tareas: 0 fallas.
- ¿Necesita respuesta? No.

## Qué cambió (lo pidió Pato el 30-nov)

- **Sin la etiqueta del título:** la tarjeta del título ya no muestra `ARI-07·AP`, porque ya no es apertura. La etiqueta
  sigue en la página como dato, y las de las secciones se siguen viendo.
- **«Aritmética · Lección 7» más grande:** pasa de 12 a 16 px en computadora y de 11 a 14 px en celular.
- **Dónde está:** el cambio va en cantu-lessons PR 38 (`formato.css`) y en cantu-revisiones PR 49 (las 219 webs). Si tus
  galerías de Cálculo y Geometría Analítica usan el mismo `formato-web`, basta con correr `formato-web.mjs` sobre sus
  lecciones publicadas.
- **Efecto en los estados:** cambió la página publicada, así que las webs que ya estaban aprobadas vuelven a «Por aprobar».
- **Comentario de prueba:** quité el de ARI-01 web de la base, con el visto bueno de Pato. No queda ninguna ✓ por escribir.
