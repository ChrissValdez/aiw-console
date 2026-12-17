# ¿Vale la pena revisar con un modelo más caro? · Experimento del 17-dic-2026

**Línea B, Lecciones mate.** Corrió en la Cuenta Chris.

### Qué se midió

- **20 láminas reales** de las lecciones publicadas, cada una revisada por Haiku, Sonnet, Opus y Fable con la misma instrucción y la misma lista de qué buscar.
- **13 láminas tenían un error sembrado** a propósito, y las otras 7 se dejaron limpias (una errata que quise sembrar no se aplicó, por eso son 13 y no 14).
- **De los 13 errores, 6 son de los que el candado ya mide**: título gris, fórmula en código, algo que se sale, texto de más, color dentro de la cuenta y poco contraste.
- **Los otros 7 son de contenido o de gusto**, que ningún programa mide: una cuenta mal hecha (x = 30° donde da 20°), «7 y 9» como consecutivos, «Se suma 4 al triple» junto a 3x − 4, un dato distinto entre el texto y la tabla ($5 y $6), una barra con 2 de 4 partes para 3/4, dos tarjetas encimadas y dos tarjetas desalineadas.
- **Un guion de Coli real (ARI-10, 49 renglones)** con 6 frases poco naturales sembradas («Procedemos a efectuar el producto…», «como podemos observar en la presente diapositiva», «de la misma manera de forma igual», etc.).

### Resultado

| | Errores sembrados en láminas (13) | Láminas limpias marcadas por error (de 7) | Defecto real que nadie sembró (ARI-01 D4) | Frases de Coli sembradas (6) | Errores reales extra en el guion | Costo de la vuelta |
|---|---|---|---|---|---|---|
| **El candado (programa)** | 6 de 13 (todos los medibles) | 0 | No lo ve | No aplica | No aplica | 0 USD |
| **Haiku** | 12 de 13 (se le fue «Se suma 4 al triple») | 1 | No lo vio | 6 de 6 | 1 (el «treinta» que no se explica) | equivale a 0.01 USD |
| **Sonnet** | 13 de 13 | 0 | Sí | 6 de 6 | 0 | equivale a 0.23 USD |
| **Opus** | 13 de 13 | 1 discutible (alineación de tarjetas en FUN-02) | Sí | 6 de 6 | 3 («treinta» sin explicar, «quinientos noventa» playeras, orden del renglón 19) | equivale a 0.54 USD |
| **Fable** | 13 de 13 | 0 | Sí | 6 de 6 | 1 («quinientos noventa» playeras) | equivale a 0.97 USD |

Costo con precios de la API: Haiku 0.10/0.50, Sonnet 2/10, Opus 4/20 y Fable 8/40 USD por millón de tokens de entrada/salida; cada vuelta leyó unos 100 mil tokens, casi todo imágenes. El experimento completo equivale a unos 1.75 USD y 0.06 % (Cuenta Chris; el porcentaje es aproximado, con la misma escala que reportan los otros hilos).

### Lo que encontraron y no estaba sembrado (errores reales de hoy)

- **ARI-01, slide D4:** las etiquetas «Par: 2(3) = 6» e «Impar: 2(3) + 1 = 7» salen en una letra de respaldo (serif negrita), distinta del resto. Lo vieron Sonnet, Opus y Fable.
- **ARI-10, guion renglón 20:** Coli dice «cincuenta más treinta» sin haber dicho que hay una segunda llave de treinta litros. Lo vieron Haiku y Opus.
- **ARI-10, guion renglón 45:** «quinientos noventa» hablando de playeras (debe ser «quinientas noventa»). Lo vieron Fable y Opus.
- **GEO-05, slide D4:** las marcas de ángulos son círculos completos en lugar de arcos, así que no se distingue qué ángulo lleva un arco y cuál dos. Lo vieron Sonnet y Opus.

### Qué recomiendo

1. **El candado para todo lo que se puede medir**: es gratis, corre en cada compilación y no se cansa. Ya está fusionado.
2. **Sonnet como revisor visual de cada lección nueva o cambiada**: atrapó los 13 errores, no marcó ninguna lámina limpia y vio el defecto real; cuesta una cuarta parte de Fable. Una lección completa (unas 35 imágenes) equivale a unos 0.40 USD.
3. **Opus para el guion de Coli**: es texto, así que sale barato, y fue el que encontró más errores reales finos (números sin explicar, concordancia).
4. **Haiku no**: se le fue un error de contenido y marcó una lámina limpia.
5. **Fable no aporta sobre Sonnet en láminas** con esta muestra; cuesta 4 veces más.

Límite honesto: es una sola vuelta por modelo y 13 errores; sirve para decidir el reparto, no para prometer que nunca se escapa nada. Lo que la IA encuentre y Chris confirme entra al candado como regla o como trampa, para que deje de depender de la IA.
