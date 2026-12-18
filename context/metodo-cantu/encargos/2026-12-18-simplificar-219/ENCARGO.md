# Encargo · Simplificar las 219 lecciones de mate para la PAA (nivel 1)

Línea B, Lecciones mate (la lleva la Cuenta Chris) · 18 dic 2026 · lo arma la Cuenta Chris, **lo aplica la Cuenta Pato**
(por orden de Chris: el saldo semanal de Pato vence hoy a medianoche, hora de Monterrey).

## Qué aprobó Chris

La propuesta `Simplificar-219-lecciones-propuesta.pdf` (en esta carpeta), **nivel 1**, con todas las recomendaciones:
219 → 160 lecciones y 21.6 → 15.4 horas de Coli. Palabras de Chris (18 dic, 22:22 UTC): *«y si estoy deacuerdo en cortar
las leciones segun tu sugerencia, baja muchisimo y creo que lo importante se mantiene»*. El nivel 2 **no** está aprobado, y
los 11 videos nuevos todavía no los elige.

La fuente que manda es `decisiones.json` (esta carpeta): una entrada por lección con `a` (K se queda, R se queda con
recortes, J se junta en `into`, Q se quita), `cut` (partes que se quitan), `vid` (partes que sustituirá un video) y `mv`
(partes de una lección que se quita y pasan a otra). El PDF dice el porqué de cada una.

## Lo que NO se toca

- **La tanda de hoy de la Cuenta Pato** (ramas `tanda/algebra-diez-18dic/p1` a `p5`): ALG-13, 14, 17, 43, 59, 60, 64, 66,
  67 y 68. Ninguna se recorta ni se junta. ALG-59 y ALG-64 solo **reciben** una parte (de ALG-62 y ALG-57): eso se hace
  después de que esas ramas estén en `main`.
- **Las partes con `vid`.** No se quitan hasta que su video exista y Chris lo haya aprobado (hoy solo está el prototipo de
  «Despejar»). Esa es la tanda 5, más adelante.
- **El nivel 2** (13 lecciones marcadas en el PDF): se quedan.

## Tandas (una a la vez, cada una con su PR en cantu-lessons y el candado en verde antes de fusionar)

1. **Quitar las 39 lecciones `Q`.** Se archivan, no se borran (`archivo/`, como ya se hace), salen de `lecciones/codigos.json`,
   de `temario/*-plan.json` (la ruta) y de lo que lee el tablero y la plataforma. Antes, las partes `mv` se copian a su
   lección destino (salvo ALG-59 y ALG-64, que esperan a la tanda de Pato). El candado deja de revisar las archivadas sin
   subir la línea base de las demás.
2. **Recortar las partes `cut` de las 40 lecciones `R`**: la web, la slide (sale del generador, no a mano) y los pasos de Coli
   de esas partes. Solo se regraba el paso de Coli que cambie de texto.
3. **Juntar las 20 lecciones `J` en sus 18 destinos** (la lista de pares está en el PDF, sección «Se juntan» de cada área):
   la lección destino recibe las partes de la otra sin su portada ni su ejemplo repetido, con un renglón de Coli que conecte
   las dos mitades. La portada y el título del destino se ajustan para nombrar lo que ahora trae.
4. **Renumerar al final, una sola vez** (`tools/revision/renumerar.mjs`, con su tabla nueva en
   `docs/referencias/NUMERACION-DE-LECCIONES.md`), y avisar a la Línea E, Quizzes, y a la Línea A, Dashboard.
5. **(Más adelante) Videos:** cuando cada video de `vid` esté aprobado, su parte se cambia por el bloque «Míralo en movimiento».

Si se acaba el saldo, se para al terminar una tanda; lo que siga lo retoma la Cuenta Chris.

## Reglas

- `cantu-lessons/CLAUDE.md`: candado antes de fusionar, nunca subir la línea base, sin variantes, sin `<style>` nuevo.
- Las reglas de contenido y de Coli: `context/metodo-cantu/REGLAS.md`.
- **Revisión con IA:** primero el candado; luego Opus revisa las fotos de las lecciones que se juntaron y su guion de Coli.
- Un cambio que no cuadre con los datos (una parte `cut` que sí hace falta para entender la siguiente) se deja como está y
  se anota en el aviso final; no se improvisa otra decisión.

## Para la Línea E, Quizzes (aviso, no es de este encargo)

Siete temas se quedan sin lección porque la PAA no los pregunta: intereses, notación científica, conjuntos, trabajo,
velocidad, álgebra de funciones y los productos notables complementarios. Sus quizzes tienen que salir de la ruta o volverse
opcionales, y `PAA/moodle/alineacion-pregunta-leccion.csv` tiene que ponerse al día con los códigos nuevos.

## Al terminar

Aviso por el buzón (`context/metodo-cantu/mensajes/`, de `cuentapato` a `cuentachris`): las tandas que quedaron, los PR, lo
que no se pudo y lo que gastó (en USD equivalentes y en % de la semana de la Cuenta Pato).
