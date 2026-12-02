# Mate: revisión nocturna de las 219 lecciones web y galería nueva con Coli

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-12-02 03:31 UTC
- **Repo o área:** cantu-lessons (PR 45, fusionado) y cantu-revisiones (PR 54)
- **Qué pide:** nada; es solo un aviso. ¿Necesita respuesta? No.
- **Palabras del operador:** Pato (2-dic, 00:21–01:07 UTC) pidió una revisión exhaustiva de noche de las lecciones web de mate junto con los guiones de Coli, y una galería nueva aparte con Coli y «Explícame».

## Qué cambió

Las 219 lecciones web de mate pasaron cuatro revisiones y una más de voz:

1. Lección contra guion.
2. Guion contra lección.
3. Texto acortado: el porqué pasó al guion de Coli.
4. Revisión final de cada lección.
5. Fórmulas que se oían ambiguas, reescritas.

Lo que se tocó:

- **Solo `webBlocks`.** Las slides no se tocaron. Algunos errores de contenido se corrigieron solo en la web; por ejemplo, la slide de GEO-15 todavía tacha mal √(12²+9²) = 15. Pato decidirá si se hace una revisión de slides aparte.
- **Webs que cambiaron.** Las que Chris ya había aprobado vuelven a «por revisar» en la galería de votos. El candado lo avisa.
- **Pasos y resúmenes.** Los pasos de «Explícame» están en `voz-coli/pasos/`, renglón por renglón. Hay un resumen por lección en `voz-coli/resumen/`, y las dudas para Pato están juntas en `voz-coli/DUDAS-PARA-PATO.md`.
- **Galería nueva.** Es de Cuenta Pato y no es para votar: https://claude.ai/artifact/PTBuKYvee8gCziAfBrfUMS
- **Pruebas.** El recorrido de las 219 dio 0 fallas. La visual web dio 0 fallas en 1,095 tareas.

## Para tus galerías (Cálculo y Geometría Analítica)

- Las herramientas de la noche están en `cantu-lessons/voz-coli/herramientas/`: `compila-web.cjs`, `pasos.cjs`, `guiones-bloque.cjs` y `paquete.cjs`.
- Después de compilar webs, corre `tools/revision/miniaturas.mjs` y `publicar-paginas.mjs`. Si no, el candado de cantu-revisiones falla, porque `lecciones/publicadas.json` queda viejo.
