# Prueba grande de modelos para revisar lecciones (17-dic-2026)

Línea B (Lecciones mate) · Cuenta Chris · la pidió Chris para decidir con más datos qué modelo revisa qué.

## Cómo se hizo

- **Láminas:** 40 láminas reales de 40 lecciones que no salieron en la primera prueba. A 26 les sembré un error y 14 quedaron limpias. Tres siembras no se veían bien en la foto (un desalineado, un encimado y una caja que debía quedar pegada a la orilla), así que las saqué de la cuenta: se califican 23 errores sembrados y 14 limpias.
- **Errores sembrados:** 8 de los que el candado ya mide (título gris, fórmula sin dibujar, caja fuera de lugar, texto de más, color en la cuenta, poco contraste, letra chica) y 15 que solo ve un lector (cuentas y signos equivocados, datos que no cuadran, faltas de ortografía, palabra repetida, cosas encimadas o desalineadas, una tarjeta con otro estilo, otra letra).
- **Guiones:** los guiones de Coli de ALG-02, GEO-02 y EST-08 (143 renglones), con 18 frases poco naturales sembradas (de usted, robóticas, calcos del inglés, muletillas, enredadas, orden raro).
- **Vueltas:** cada modelo revisó todo dos veces (la segunda, en orden inverso), con las mismas instrucciones.
- **Reescritura a ciegas:** Opus y Fable reescribieron las 18 frases; un tercer modelo (Sonnet) eligió sin saber cuál era cuál, y Chris tiene 10 de esas parejas en la hoja a ciegas.

## Resultados: láminas (23 errores sembrados, 14 limpias)

| Modelo | Vuelta 1 | Vuelta 2 | Falsas alarmas en limpias | Lo que se le fue |
|---|---|---|---|---|
| Sonnet 5.5 | 20 | 20 | 0 | la falta de ortografía «semjeantes» (las dos vueltas), el paso desalineado (las dos), la tarjeta con otro estilo (una) |
| Opus 5.5 | 22 | 23 | 0 (1 hallazgo real, ver abajo) | el paso desalineado (una vuelta) |
| Fable 5.2 | 22 | 23 | 0 (1 hallazgo real) | el paso desalineado (una vuelta) |

## Resultados: guiones (18 frases sembradas)

| Modelo | Vuelta 1 | Vuelta 2 | Error real de contenido (EST-08, renglón 34) | Falsas alarmas |
|---|---|---|---|---|
| Sonnet 5.5 | 17 | 17 | 1 de 2 vueltas | 1 |
| Opus 5.5 | 17 | 18 | 2 de 2 | 0 |
| Fable 5.2 | 18 | 18 | 2 de 2 | 0 |

## Reescritura a ciegas (18 frases)

- **Juez a ciegas (Sonnet):** Fable 11, Opus 3, empate 4. Casi siempre ganó Fable por ser más fiel: Opus a veces quitó o agregó un pedacito («complementario y suplementario», «a cuatro espacios del doce»).
- **Las dos suenan naturales;** ninguna metió usted, muletillas ni símbolos.
- **Falta lo más importante:** la elección de Chris en la hoja a ciegas.

## Defectos reales que encontraron (no sembrados)

- **FUN-31, slide, lámina D5:** la recta tapa la etiqueta «y = 2x» (lo vieron las 6 vueltas).
- **ALG-72, slide, lámina D27:** la tarjeta «Volver a radical» muestra x^(5/6) y no el radical (Opus dos veces, Fable una).
- **EST-08, guion de Coli, renglón 34:** dice «Nos piden los defectuosos», pero la pregunta es cuántos salieron sin defecto (5 de 6 vueltas). Cambiarlo implica regrabar ese renglón.

## Costo

| Concepto | Equivale a |
|---|---|
| Sonnet, 2 vueltas | 1.2 USD |
| Opus, 2 vueltas y reescritura | 3.2 USD |
| Fable, 2 vueltas y reescritura | 5.6 USD |
| Juez a ciegas | 0.2 USD |
| **Total** | **unos 10 USD y 0.35 %, Cuenta Chris** |

Por lección completa (unas 25 láminas y su guion), una vuelta cuesta más o menos: Sonnet 0.35 USD, Opus 0.8 USD y Fable 1.4 USD. Son estimaciones con los precios de cada modelo y los tokens que reportó cada revisión.

## Conclusión

- **No hay brinco de Opus a Fable al revisar:** atrapan lo mismo (22 o 23 de 23 en láminas, 17 o 18 de 18 en guiones, el mismo error real) y Fable cuesta el doble.
- **Sí hay brinco de Sonnet a Opus:** a Sonnet se le fue una falta de ortografía obvia en las dos vueltas, y en guiones dio una falsa alarma y se le fue el error real una vez.
- **Al reescribir, Fable salió más fiel** según el juez a ciegas; como son pocas frases, el costo extra es de centavos.
- **Recomendación:** Opus revisa láminas y guiones; Fable reescribe solo las frases que se marquen. Si Chris prefiere las de Opus en la hoja a ciegas, se queda Opus para todo.
