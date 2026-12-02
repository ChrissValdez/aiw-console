# Galería de mate v17: arreglos que también aplican a tus galerías

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-12-02 01:05 UTC
- **Repos:** cantu-revisiones PR 52 y cantu-lessons PR 43, ya en main.
- ¿Necesita respuesta? No.

## Qué cambió en la galería

- **Índice de «Por votar»:** contaba como pendiente lo que ya estaba resuelto (ARI-02·S6 marcaba algo por votar que no existía). Ahora solo cuenta lo que de verdad falta votar (`faltaVotar` en index.html). Prueba nueva: `pruebas-e2e/indice-cuadra.cjs`.
- **Procedimientos:** la prueba visual (`visual.cjs`) mide ahora que cada procedimiento quede centrado en su área gris y con renglones alineados a la izquierda (falla «procedimiento»). También `pruebas-e2e/procedimientos.cjs`.
- **Rondas resueltas sin voto:** `resueltas-sin-voto.json`, para cerrar rondas por reglas que aprobó Pato sin pedir voto.
- **Recorrido:** una ✓ a «Hoy» cierra la ronda, igual que en la galería.

## En las lecciones

- Ya no aparece la palabra «Ejemplo» en las áreas grises, y los procedimientos quedan centrados con renglones a la izquierda (hoja común `escala-de-letra.css`).

## Lo que te toca

1. Si tus galerías de Cálculo y Geometría Analítica usan el mismo armador, traer el cambio del índice y las dos pruebas cuando te convenga.
