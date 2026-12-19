# Lote {{LOTE}} · corregir {{AREA_TXT}} con lo que encontraron los alumnos

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `{{LOTE}}` (Línea B,
Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`, que sale de `origin/main` con
el temario nuevo ya fusionado. Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al cerrar cada lección. Su primer renglón
  es `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó: no rehagas una lección que ya tiene su commit.
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Freno de gasto de tu sesión:** {{TOPE}} USD, y es dinero de verdad (créditos de API). **Guarda todo en cuanto
  avanza:** cada lección termina con su commit y su push antes de empezar la siguiente, y si una lección es larga, haz
  commit y push también a la mitad (por ejemplo, la web lista antes de Coli) siempre que el candado de esa lección no
  salga peor que antes. Así, si el freno corta, no se pierde nada de lo hecho.

## Lo que lees antes de tocar nada

1. `{{ANEXOS}}/DECISIONES.md`: qué se aplica. Solo eso.
2. `{{ANEXOS_ALG}}/DECISIONES.md` y `{{ANEXOS_ALG}}/HALLAZGOS-ARITMETICA.md`: las decisiones de Álgebra que aquí también
   valen, y la regla de la trazabilidad con su ejemplo.
3. `{{ALUMNOS}}/ANALISIS.md` (en tu carpeta): el análisis de tu materia. Lee los problemas de fondo, la trazabilidad, la
   tabla por lección, las diez que más cuestan y los errores de dato.
4. `{{ALUMNOS}}/respuestas/`: lo que dijo cada alumno de cada lección (web y oyente). No hay que volver a lanzarlos.

Reglas: `{{REGLAS_CASA}}` (búscala por regla, no la leas entera), `voz-coli/REGLAS-DEL-GUION.md`, `CLAUDE.md` y
`CONTRATO-HILO-LECCIONES.md`. Si un alumno pide algo contrario a una regla, gana la regla o va a «Para Chris». Los
alumnos pueden equivocarse por cómo se sacó el texto: si un hallazgo no se ve en la página, no se corrige.

## Antes de empezar (una vez)

`node {{CLARIDAD}}/hermanos.cjs "{{MC}}"`. Si `../cantu-revisiones` no existe, clónala:
`git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones`
(si existe, úsala tal cual). Ahí no hagas commit ni push: solo sirve para compilar.

## Tus lecciones y su orden

Las lecciones `{{PREFIJO}}-` que siguen en `lecciones/codigos.json`. Primero las de «Las diez lecciones que más cuestan»
del análisis, en ese orden; después las demás con graves, de más a menos graves. Las que no tienen graves ni errores de
dato no se tocan.

## Por cada lección

1. **La base:** compila como está y corre su candado; guarda la salida en `{{TRABAJO}}/<código>/base.log`:
   ```bash
   node voz-coli/herramientas/compila-web.cjs <código>
   node voz-coli/herramientas/pasos.cjs <código>
   node voz-coli/herramientas/compila-slide.cjs <código>
   node candado/candado.cjs <código> --sin-trampas
   ```
2. **La lista:** en `{{TRABAJO}}/<código>/lista.md`, cada grave de los dos alumnos y los errores de dato, con lo que vas a
   hacer o por qué no procede.
3. **La corrección:** los errores de dato y los graves que cubren las decisiones; los leves solo si se arreglan con poco.
   Lo que se enseña no cambia; cambias cómo está escrito, explicado y acomodado. Web y slide dicen lo mismo (E10).
4. **Compila** con los cuatro comandos hasta que el candado salga en verde (no peor que la línea base).
5. **Commit y push** de esa lección antes de pasar a la siguiente.

**Qué ficheros tocas:** solo los de tus lecciones (borrador, `.slide.variantes.json`, `.partes.json`,
`voz-coli/pasos/<código>.json`; y `guiones-bloque.cjs <código>` con `--escribe` si cambias el texto de un bloque con guion).
Ni `tools/`, ni `candado/`, ni la hoja de la casa, ni otras lecciones, ni la línea base. Ningún `<style>` nuevo. Sin
variantes. Lo que sea común a todas las lecciones va a «Para Chris».

**Coli:** `dice` con sus etiquetas y `t` igual sin ellas, todo en palabras. Conserva el `id` de los pasos que sigan
diciendo lo mismo. La lección ya está grabada: no cambies lo que ya está bien. No grabes audio.

## Git

`git add` por nombre (nunca `-A` ni `.`), un commit por lección (o más, si guardas a la mitad), y
`git push -u origin {{RAMA}}`. Nunca a main y nunca en `../cantu-revisiones`.

## Gasto

Lee las reglas por regla. Bitácoras largas: un subagente con `model: sonnet` que te devuelva solo lo rojo o amarillo
nuevo. No repitas compilaciones.

## Tu reporte

Corto y en español claro (lo lee Chris): por lección, qué cambiaste y los graves que quedaron con su razón; los errores
de dato corregidos; los `id` de Coli que cambian o son nuevos (para regrabar); la última línea del candado de cada
lección; las lecciones que no alcanzaste; «Para Chris»; tu rama y su último commit. `RESULTADO: LISTO` solo si todas tus
lecciones con graves quedaron con commit, candado en verde y push hecho.
