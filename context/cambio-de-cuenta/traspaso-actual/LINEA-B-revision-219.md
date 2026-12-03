# Línea B · Revisión de las 219 lecciones de mate (texto y guion, sin voz) · 2026-12-03 01:45 UTC
- **Hilo de origen:** «Revisar las 219 lecciones y guiones con las reglas nuevas» (pedido de Pato del 2-dic: formato 5 Renglón + atenuar; sin voz).
- **En qué punto está:** las 219 lecciones tienen texto, pasos de Explícame, guiones por bloque y resumen nuevos, y están commiteadas y empujadas. **201 tienen los dos revisores**; **18 solo el primero**.
  - Con dos revisores (201): ARI-01…29, ALG-01…73 (ALG-72 es la modelo, sin tocar), GEO-01…46, EST-01…38, FUN-01…07, FUN-11…16, FUN-32, FUN-33.
  - Solo primer revisor (18, falta la segunda revisión): **FUN-08, 09, 10, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31**. Su «Revisión final» en `voz-coli/resumen/<L>.md` está vacía. Las segundas revisiones a medias se descartaron: cada una quedó como la dejó el primer revisor (pasos.cjs y reglas.cjs en 0 errores).
- **Siguiente paso:** segunda revisión de esas 18 (tandas de 3, encargo en `cantu-lessons/voz-coli/ENCARGO-REVISION-219.md`, sección «El segundo revisor»); luego galería nueva y `recorrido.cjs` + `visual.cjs` en 0 fallas en las 219.
- **Fallas ya vistas** (corrida parcial con la galería vieja, a revisar): ARI-26 S1 fórmulas encimadas (lección); botón «Hoy» amarillo en ARI-05 S2 y «no se ve» en preguntas por votar de ARI-03 S2·D, ALG-02 EG·C, ALG-43 S3·E (galería; posible id de bloque corrido por la revisión); ALG-33 slide D24 cortada (slides no se tocaron: probable falla previa o intermitente).
- **Espera a Pato o a Chris:** nada para seguir. Al final, Pato revisa las «Dudas para Pato» de cada resumen; la grabación de voz espera su aprobación (no gastar créditos).
- **Ramas y PR:**
  - cantu-lessons · `claude/project-thread-v4z0ud` · https://github.com/ChrissValdez/cantu-lessons/pull/52 · borrador A MEDIAS
  - cantu-revisiones · `claude/project-thread-v4z0ud` (páginas de las 219) · https://github.com/ChrissValdez/cantu-revisiones/pull/63 · borrador A MEDIAS. Si se recompilan lecciones, volver a publicar con `CANTU_REVISIONES_DIR=<worktree> node tools/revision/publicar-paginas.mjs <L…>` (desde cantu-lessons, después de `tools/revision/miniaturas.mjs`).
- **Artefactos:** galería de mate https://claude.ai/artifact/8YBcmuHknvBCkcxNUuMnUn (aún sin rearmar con las páginas nuevas).
- **Votos congelados:** no aplica (esta línea no votó; la galería no se republicó).
- **Pruebas que deben quedar en 0:** en cantu-lessons, `node voz-coli/herramientas/pasos.cjs L`, `reglas.cjs L` y `validar.cjs`; en cantu-revisiones, `prototipos/galeria-artefacto/galeria/pruebas-e2e/recorrido.cjs` y `visual.cjs` sobre la galería armada.
- **Reglas y relevo:** `cantu-lessons/voz-coli/REGLAS-DEL-GUION.md` (manda), `voz-coli/ENCARGO-REVISION-219.md`, `voz-coli/GUIA-REVISION-NOCHE.md`; `context/handoffs/cantu-lessons.md` y `context/handoffs/cantu-revisiones.md`; memoria `piloto-formato-lecciones.md` y `revision-noche-mate.md`.

## 2026-12-03 03:50 UTC · Cuenta Chris cerró la segunda revisión

- **Las 219 tienen los dos revisores.** La segunda revisión de FUN-08 a 10 y 17 a 31 se hizo en Cuenta Chris (hilo «Reanudar la galería mate»): ninguna cuenta mal; pausas al cerrar cada idea, un paso nuevo para un «Incorrecto» sin voz (FUN-22) y dos pasos que decían otra cosa que lo que señalaban (FUN-17, FUN-22). FUN-09 deja una duda para Pato (la sustitución de la fórmula general no cabe en la ficha a 320 px).
- **PR fusionados:** cantu-lessons #52 y cantu-revisiones #63 (main).
- **«Mate con Coli» v17** publicada en la misma liga con las 219 nuevas; `prueba-explicame.cjs` en 0 y `prueba-navegador.cjs` bien.
- **Sigue pendiente:** `recorrido.cjs` y `visual.cjs` sobre las 219 cuando se rearme la galería de votos (8YBcmuHknvBCkcxNUuMnUn), que no se tocó porque sus votos los congela Pato.
