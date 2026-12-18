# Lo que Chris encontró al revisar Aritmética y que también vale para Álgebra

ESTADO: LLENO (18-dic-2026, 15:56 hora de Monterrey). Es la regla central de esta tanda: va antes que cualquier otra
corrección y se revisa en todos los procedimientos de la lección (teoría, casos, problemas y ejemplo), web y slide.

## T · La trazabilidad: cada renglón se ve de dónde sale

Chris (18-dic): «uno de los errores que más causan que se pierda claridad es la trazabilidad (…) no es que el problema
esté mal, es que de repente hace saltos difíciles de ver. Eso genera problemas de continuidad y trazabilidad. El nuevo
formato de pasos ayuda con esto, pero no quita que es importante verificar esos detalles.»

Su ejemplo, **así NO**:

```
3x + 7(8y − 3y) = 387
8y − 3y = 5y              ← salta a una cuenta aparte, sin decir de dónde sale
3x + 7(5y) = 387          ← y regresa sin decir a dónde
```

**Así sí:** la cadena principal nunca se interrumpe; la cuenta aparte va pegada al renglón que la usa y dice qué pedazo
reemplaza.

```
3x + 7(8y − 3y) = 387
3x + 7(5y) = 387          nota: dentro del paréntesis, 8y − 3y = 5y
```

(o el título del paso la dice: «Restar dentro del paréntesis: 8y − 3y = 5y», y el renglón de abajo ya trae el 5y).

Las cuatro partes de la regla:

1. **La cadena no se corta.** Cada renglón sale del renglón de arriba con un solo cambio. Ningún renglón suelto con una
   cuenta aparte en medio de la cadena.
2. **La cuenta aparte va pegada y dice qué reemplaza.** Si un pedazo se calcula aparte, va en la nota al margen o en el
   título del paso del renglón que lo usa, nombrando el pedazo («dentro del paréntesis», «el denominador», «b² − 4ac»), y
   el renglón siguiente ya lo trae puesto en su lugar.
3. **Con fórmulas, el puente se escribe.** De los datos a la fórmula: primero la fórmula sola, luego los datos con su
   nombre (a = 2, b = −3…), luego la fórmula con los datos sustituidos, luego el resultado con su nombre (Δ = 25). Para
   pasar ese resultado a otra fórmula, un renglón lo dice: «Con Δ = 25 en la fórmula general:». Nunca aparece un número
   que no se vea de dónde salió.
4. **Solo dos lados por renglón.** Un renglón es `izquierda = derecha`; nada de cadenas `a = b = c` ni de varios «=»
   en un renglón. Así cada despeje se ve: qué pasó de un lado al otro.

Cómo se revisa en cada lección: lee cada procedimiento renglón por renglón y pregúntate, en cada uno, «¿de qué renglón
sale y qué cambió?». Si la respuesta no está escrita en la página (en el renglón de arriba, en la nota o en el título),
es un grave de trazabilidad: corrígelo. Coli dice el puente con las mismas palabras.

Lo que el candado podrá vigilar solo (dos «=» en un renglón, un renglón que no sale del anterior) lo sube otro hilo con
su línea base; tú no tocas el candado.
