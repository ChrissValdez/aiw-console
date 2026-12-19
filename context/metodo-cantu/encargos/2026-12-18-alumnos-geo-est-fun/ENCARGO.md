# Tres trabajos para sesiones en la nube con la Cuenta Pato (18-dic)

Cada uno se pega tal cual en una sesión nueva de claude.ai/code, entrando con la Cuenta Pato, con modelo Opus. Solo analizan: no cambian lecciones y no chocan con los tres lotes que corren en la PC. La Cuenta Pato necesita acceso de GitHub a los repos de ChrissValdez; si no lo tiene, la sesión lo dirá al clonar.

## 1. Alumnos leen Geometría

```text
Trabajas en la Línea B (Lecciones mate) de Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de Geometría y digan dónde se pierden, como ya se hizo con Álgebra el 18-dic. Esta vez hay una regla central: **la trazabilidad**. Solo se analiza: no cambies ninguna lección, guion de Coli, regla ni página.

**Repos (clónalos uno junto al otro):** `ChrissValdez/cantu-lessons`, `ChrissValdez/cantu-revisiones` (las páginas publicadas, en `lecciones/<carpeta>/web.html` y `slide-mazo.html`) y `ChrissValdez/aiw-console`.

**Lee primero, en aiw-console:**
- `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md`: la regla de trazabilidad de Chris, con su ejemplo.
- `tandas/instrucciones/algebra-alumnos-18dic-bloque.md`: el método que se usó en Álgebra.
- `tandas/anexos/algebra-alumnos-18dic/` (`preparar.py` y `material.cjs`) y `tandas/anexos/claridad-17dic/alumno.md`: cómo se arma el material y qué recibe cada alumno. `preparar.py` solo toma `ALG-`; adáptalo a `GEO-` en una copia tuya.
- `tandas/anexos/simplificar-219/decisiones.json`: hoy se simplifica el temario. Lee solo las lecciones de Geometría con `"a": "K"` o `"a": "R"`; en las `R`, no cuentes hallazgos de las secciones de su `cut`. Salta las `Q` y las `J`.

**Qué haces:**
1. Arma el material de cada lección (si `material.cjs` pide paquetes de node, instálalos en una carpeta de trabajo fuera de los repos).
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Al texto de cada alumno agrégale solo esto: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» Lánzalos de seis en seis.
3. Escribe `docs/alumnos-geometria-18dic/ANALISIS.md` en cantu-lessons, para Chris, en español claro y sin jerga: subtítulos `###`, una idea por viñeta. Incluye los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; **una sección propia de trazabilidad** (cuántas lecciones, los peores saltos, sobre todo entre fórmulas); la tabla de graves y leves por lección (web y oyente); las diez lecciones que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `docs/alumnos-geometria-18dic/respuestas/`.
4. Haz commit solo de esa carpeta, en la rama `claude/alumnos-geometria-18dic`, súbela y abre un PR en borrador. **No lo fusiones:** Chris lo revisa.
5. Al final di cuántas lecciones leíste, cuántos alumnos fallaron y cuánto tardaste.
```

## 2. Alumnos leen Estadística (Datos y probabilidad)

```text
Trabajas en la Línea B (Lecciones mate) de Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de Estadística (Datos y probabilidad) y digan dónde se pierden, como ya se hizo con Álgebra el 18-dic. Esta vez hay una regla central: **la trazabilidad**. Solo se analiza: no cambies ninguna lección, guion de Coli, regla ni página.

**Repos (clónalos uno junto al otro):** `ChrissValdez/cantu-lessons`, `ChrissValdez/cantu-revisiones` (las páginas publicadas, en `lecciones/<carpeta>/web.html` y `slide-mazo.html`) y `ChrissValdez/aiw-console`.

**Lee primero, en aiw-console:**
- `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md`: la regla de trazabilidad de Chris, con su ejemplo.
- `tandas/instrucciones/algebra-alumnos-18dic-bloque.md`: el método que se usó en Álgebra.
- `tandas/anexos/algebra-alumnos-18dic/` (`preparar.py` y `material.cjs`) y `tandas/anexos/claridad-17dic/alumno.md`: cómo se arma el material y qué recibe cada alumno. `preparar.py` solo toma `ALG-`; adáptalo a `EST-` en una copia tuya.
- `tandas/anexos/simplificar-219/decisiones.json`: hoy se simplifica el temario. Lee solo las lecciones de Estadística (Datos y probabilidad) con `"a": "K"` o `"a": "R"`; en las `R`, no cuentes hallazgos de las secciones de su `cut`. Salta las `Q` y las `J`.

**Qué haces:**
1. Arma el material de cada lección (si `material.cjs` pide paquetes de node, instálalos en una carpeta de trabajo fuera de los repos).
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Al texto de cada alumno agrégale solo esto: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» Lánzalos de seis en seis.
3. Escribe `docs/alumnos-estadistica-18dic/ANALISIS.md` en cantu-lessons, para Chris, en español claro y sin jerga: subtítulos `###`, una idea por viñeta. Incluye los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; **una sección propia de trazabilidad** (cuántas lecciones, los peores saltos, sobre todo entre fórmulas); la tabla de graves y leves por lección (web y oyente); las diez lecciones que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `docs/alumnos-estadistica-18dic/respuestas/`.
4. Haz commit solo de esa carpeta, en la rama `claude/alumnos-estadistica-18dic`, súbela y abre un PR en borrador. **No lo fusiones:** Chris lo revisa.
5. Al final di cuántas lecciones leíste, cuántos alumnos fallaron y cuánto tardaste.
```

## 3. Alumnos leen Funciones

```text
Trabajas en la Línea B (Lecciones mate) de Método Cantú. Chris no está mirando: no hagas preguntas y no fusiones nada.

**Qué quiere Chris:** que dos alumnos que ven el tema por primera vez lean cada lección de Funciones y digan dónde se pierden, como ya se hizo con Álgebra el 18-dic. Esta vez hay una regla central: **la trazabilidad**. Solo se analiza: no cambies ninguna lección, guion de Coli, regla ni página.

**Repos (clónalos uno junto al otro):** `ChrissValdez/cantu-lessons`, `ChrissValdez/cantu-revisiones` (las páginas publicadas, en `lecciones/<carpeta>/web.html` y `slide-mazo.html`) y `ChrissValdez/aiw-console`.

**Lee primero, en aiw-console:**
- `tandas/anexos/algebra-correccion-18dic/HALLAZGOS-ARITMETICA.md`: la regla de trazabilidad de Chris, con su ejemplo.
- `tandas/instrucciones/algebra-alumnos-18dic-bloque.md`: el método que se usó en Álgebra.
- `tandas/anexos/algebra-alumnos-18dic/` (`preparar.py` y `material.cjs`) y `tandas/anexos/claridad-17dic/alumno.md`: cómo se arma el material y qué recibe cada alumno. `preparar.py` solo toma `ALG-`; adáptalo a `FUN-` en una copia tuya.
- `tandas/anexos/simplificar-219/decisiones.json`: hoy se simplifica el temario. Lee solo las lecciones de Funciones con `"a": "K"` o `"a": "R"`; en las `R`, no cuentes hallazgos de las secciones de su `cut`. Salta las `Q` y las `J`.

**Qué haces:**
1. Arma el material de cada lección (si `material.cjs` pide paquetes de node, instálalos en una carpeta de trabajo fuera de los repos).
2. Por cada lección, dos alumnos, cada uno un subagente nuevo con `model: opus`: uno lee la web sin audio y el otro las láminas oyendo a Coli. Al texto de cada alumno agrégale solo esto: «Marca también como grave cada renglón que no se vea de dónde sale: una cuenta aparte en medio de la cadena, un número que aparece sin decir de dónde, un salto de una fórmula a otra sin el renglón que las une, o un renglón con más de dos lados de la igualdad.» Lánzalos de seis en seis.
3. Escribe `docs/alumnos-funciones-18dic/ANALISIS.md` en cantu-lessons, para Chris, en español claro y sin jerga: subtítulos `###`, una idea por viñeta. Incluye los problemas de fondo con cuántas lecciones los tienen y tres ejemplos exactos; **una sección propia de trazabilidad** (cuántas lecciones, los peores saltos, sobre todo entre fórmulas); la tabla de graves y leves por lección (web y oyente); las diez lecciones que más cuestan; y los errores de dato con su lugar. Copia las respuestas de los alumnos a `docs/alumnos-funciones-18dic/respuestas/`.
4. Haz commit solo de esa carpeta, en la rama `claude/alumnos-funciones-18dic`, súbela y abre un PR en borrador. **No lo fusiones:** Chris lo revisa.
5. Al final di cuántas lecciones leíste, cuántos alumnos fallaron y cuánto tardaste.
```

