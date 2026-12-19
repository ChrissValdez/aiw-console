# Tres lecturas de alumnos más, en la nube con la Cuenta Pato (19-dic)

Cada bloque se pega tal cual en una sesión o hilo nuevo con Opus. Solo analizan y no tocan las lecciones de mate de `cantu-lessons`, que hoy cambia el lote `simplificar-219`.

## 1. Línea C (Lecciones español)

```text
Trabajas para Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada. **Solo se analiza:** no cambies ninguna lección, guion de Coli, regla ni página.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de las 19 lecciones de español (ESP-01 a ESP-19) y digan dónde se pierden, como se hizo con Álgebra el 18-dic. Regla central: **la trazabilidad** (cada renglón se ve de dónde sale; la cuenta aparte va pegada al renglón que la usa; entre fórmulas se escribe el puente; solo dos lados por renglón).

**Lee primero, en `ChrissValdez/aiw-console`:** `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md` (la regla de Chris con su ejemplo), `tandas/instrucciones/algebra-alumnos-18dic-bloque.md` (el método), `tandas/anexos/claridad-17dic/alumno.md` (el texto de cada alumno) y `tandas/anexos/algebra-alumnos-18dic/material.cjs` (cómo se saca el texto de la web y de las láminas; adáptalo en una copia tuya si las páginas cambian de forma).

**Dónde están las lecciones:** `ChrissValdez/cantu-espanol`, en `lecciones/ESP-xx-*/` (la web, la slide y el guion de Coli en `coli/guiones/ESP-xx.json`). Lee su `CLAUDE.md`.

**Qué haces:**
1. Arma el material de cada lección: el texto de la web y el de las láminas con lo que dice Coli.
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Agrégales solo: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» En español no hay cuentas: la trazabilidad es que cada respuesta del ejemplo se vea de qué renglón del texto sale. Lánzalos de seis en seis.
3. Escribe `docs/alumnos-espanol-19dic/ANALISIS.md` en `ChrissValdez/cantu-espanol`, para Chris, en español claro y sin jerga (subtítulos `###`, una idea por viñeta): los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; una sección de trazabilidad; la tabla de graves y leves por lección (web y oyente); las diez que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `docs/alumnos-espanol-19dic/respuestas/`.
4. Commit solo de esa carpeta en la rama `claude/alumnos-espanol-19dic`, súbela y abre un PR en borrador. **No lo fusiones.**
5. Al final di cuántas lecciones leíste y cuántos alumnos fallaron.
```

## 2. Línea I (Cálculo diferencial)

```text
Trabajas para Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada. **Solo se analiza:** no cambies ninguna lección, guion de Coli, regla ni página.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de Cálculo diferencial (CAL-xx) y digan dónde se pierden, como se hizo con Álgebra el 18-dic. Regla central: **la trazabilidad** (cada renglón se ve de dónde sale; la cuenta aparte va pegada al renglón que la usa; entre fórmulas se escribe el puente; solo dos lados por renglón).

**Lee primero, en `ChrissValdez/aiw-console`:** `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md` (la regla de Chris con su ejemplo), `tandas/instrucciones/algebra-alumnos-18dic-bloque.md` (el método), `tandas/anexos/claridad-17dic/alumno.md` (el texto de cada alumno) y `tandas/anexos/algebra-alumnos-18dic/material.cjs` (cómo se saca el texto de la web y de las láminas; adáptalo en una copia tuya si las páginas cambian de forma).

**Dónde están las lecciones:** `ChrissValdez/metodo-cantu-uanl`, en `calculo-diferencial/paginas/CAL-xx-*/` (`web.html` y `slide-mazo.html`) y su guion en `calculo-diferencial/voz-coli/`.

**Qué haces:**
1. Arma el material de cada lección: el texto de la web y el de las láminas con lo que dice Coli.
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Agrégales solo: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» Lánzalos de seis en seis.
3. Escribe `calculo-diferencial/docs/alumnos-19dic/ANALISIS.md` en `ChrissValdez/metodo-cantu-uanl`, para Chris, en español claro y sin jerga (subtítulos `###`, una idea por viñeta): los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; una sección de trazabilidad; la tabla de graves y leves por lección (web y oyente); las diez que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `calculo-diferencial/docs/alumnos-19dic/respuestas/`.
4. Commit solo de esa carpeta en la rama `claude/alumnos-calculo-19dic`, súbela y abre un PR en borrador. **No lo fusiones.**
5. Al final di cuántas lecciones leíste y cuántos alumnos fallaron.
```

## 3. Línea J (Geometría analítica)

```text
Trabajas para Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada. **Solo se analiza:** no cambies ninguna lección, guion de Coli, regla ni página.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de Geometría analítica (GA-xx) y digan dónde se pierden, como se hizo con Álgebra el 18-dic. Regla central: **la trazabilidad** (cada renglón se ve de dónde sale; la cuenta aparte va pegada al renglón que la usa; entre fórmulas se escribe el puente; solo dos lados por renglón).

**Lee primero, en `ChrissValdez/aiw-console`:** `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md` (la regla de Chris con su ejemplo), `tandas/instrucciones/algebra-alumnos-18dic-bloque.md` (el método), `tandas/anexos/claridad-17dic/alumno.md` (el texto de cada alumno) y `tandas/anexos/algebra-alumnos-18dic/material.cjs` (cómo se saca el texto de la web y de las láminas; adáptalo en una copia tuya si las páginas cambian de forma).

**Dónde están las lecciones:** `ChrissValdez/metodo-cantu-uanl`, en `geometria-analitica/paginas/*/` (`web.html` y `slide-mazo.html`) y su guion en `geometria-analitica/voz-coli/`.

**Qué haces:**
1. Arma el material de cada lección: el texto de la web y el de las láminas con lo que dice Coli.
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Agrégales solo: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» Aquí pesan mucho los saltos entre fórmulas (distancia, pendiente, ecuación de la recta y de las cónicas). Lánzalos de seis en seis.
3. Escribe `geometria-analitica/docs/alumnos-19dic/ANALISIS.md` en `ChrissValdez/metodo-cantu-uanl`, para Chris, en español claro y sin jerga (subtítulos `###`, una idea por viñeta): los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; una sección de trazabilidad; la tabla de graves y leves por lección (web y oyente); las diez que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `geometria-analitica/docs/alumnos-19dic/respuestas/`.
4. Commit solo de esa carpeta en la rama `claude/alumnos-geometria-analitica-19dic`, súbela y abre un PR en borrador. **No lo fusiones.**
5. Al final di cuántas lecciones leíste y cuántos alumnos fallaron.
```

