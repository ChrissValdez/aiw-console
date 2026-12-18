# Lote {{LOTE}} · corregir {{LECS_TXT}} con lo que encontraron los alumnos

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `{{LOTE}}`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la
PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al cerrar cada lección. Su primer renglón
  es `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó: no rehagas una lección que ya tiene su commit.
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Freno de gasto de tu sesión:** {{TOPE}} USD. La cuenta puede llegar a su límite antes de que termines: por eso cada
  lección se cierra con su commit y su push antes de empezar la siguiente.

## Para qué

El 18-dic, dos alumnos (Opus que veían el tema por primera vez) leyeron cada una de las 73 lecciones de Álgebra: uno la
web en el celular, sin audio, y otro las láminas oyendo a Coli. Encontraron 501 graves; ninguna cuenta está mal, lo que
falla es el camino. Chris revisó primero Aritmética con el mismo método y decidió qué se corrige. Tú corriges tus
lecciones con eso.

## Lo que lees antes de tocar nada

1. `{{ANEXOS}}/DECISIONES.md`: lo que Chris decidió. **Solo se aplica lo que está decidido ahí.** Si su primer renglón
   dice `ESTADO: SIN LLENAR`, termina en `RESULTADO: DETENIDO — faltan las decisiones de Chris` sin tocar nada.
2. `{{ANEXOS}}/HALLAZGOS-ARITMETICA.md`: lo que Chris encontró al revisar Aritmética y que también vale aquí.
3. `{{ANEXOS}}/ANALISIS.md`: el análisis completo. Lee los problemas 1 a 10, la tabla de tus lecciones, «Las diez
   lecciones que más cuestan» y, sobre todo, «Errores de matemáticas o de dato» de tus lecciones.
4. Lo que leyeron los alumnos, en `{{ALUMNOS}}` (el registro del lote `algebra-alumnos-18dic`): cada lección está en la
   carpeta del bloque que la tuvo (`b1/ALG-01` a `b8/ALG-73`), con `alumno-web.md` y `alumno-oyente.md`, y el resumen de
   ese bloque en `bN/resumen-bloque.md`. Son las respuestas de los alumnos sobre la lección como está hoy: no hay que volver a lanzarlos para la primera ronda.

Reglas: `{{REGLAS_CASA}}` (larga: búscala por regla, no la leas entera), `voz-coli/REGLAS-DEL-GUION.md`, y `CLAUDE.md` y
`CONTRATO-HILO-LECCIONES.md` de tu carpeta. Si un alumno pide algo contrario a una regla, gana la regla o va a «Para
Chris». Los alumnos pueden equivocarse: «Lo que hay que ver en foto antes de corregir» del análisis dice qué hallazgos
salen del programa que sacó el texto y no de la lección; esos no se corrigen.

## Antes de empezar (una vez)

Desde la raíz de tu carpeta:

```bash
node {{CLARIDAD}}/hermanos.cjs "{{MC}}"
```

Enlaza junto a tu carpeta `cantu-studio`, `metodo-cantu-dashboard` y `aiw-console` (solo se leen) y los `node_modules`
que los compiladores necesitan. Los compiladores publican en `../cantu-revisiones/lecciones`. Si `../cantu-revisiones`
no existe, clónala (si existe, otro bloque ya la clonó: úsala tal cual):

```bash
git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones
```

Ahí no hagas commit ni push: solo sirve para compilar. La carpeta de cada lección está en `lecciones/codigos.json`
(campo `carpeta`); el borrador, en el campo `borrador`.

## Tus lecciones y su orden

{{LECS}}, en este orden: primero {{PRIMERO}}, después las demás de menor a mayor. {{FUERA}}

## Por cada lección

1. **La base.** Compila como está y corre su candado; guarda la salida en `{{TRABAJO}}/ALG-xx/base.log`:

   ```bash
   node voz-coli/herramientas/compila-web.cjs ALG-xx
   node voz-coli/herramientas/pasos.cjs ALG-xx
   node voz-coli/herramientas/compila-slide.cjs ALG-xx
   node candado/candado.cjs ALG-xx --sin-trampas
   ```

   Si ya sale en rojo antes de tus cambios, arréglalo dentro de la lección; si no se puede sin salir de ella, anótala en
   el reporte como no corregida y sigue con la siguiente.
2. **La lista.** En `{{TRABAJO}}/ALG-xx/lista.md`: cada grave de los dos alumnos y los errores de dato del análisis, con
   lo que vas a hacer (o por qué no procede), y qué decisión de `DECISIONES.md` o hallazgo de Aritmética lo cubre.
3. **La corrección.** Corrige los errores de dato y los graves que cubren las decisiones; los leves solo si se arreglan
   con poco. Lo que se enseña no cambia (la misma teoría, casos, problemas y ejemplo, salvo un dato que esté mal); cambias
   cómo está escrito, explicado y acomodado. La web se entiende sin audio y Coli se entiende con la lámina sola; web y
   slide dicen lo mismo (E10). Sin gris fijo en trozos de la cuenta (B2). El ejemplo ya rehecho de ALG-65 y ALG-12
   (`git show c1e680e18 -- <fichero>`) es el molde aprobado.
4. **Compila** con los cuatro comandos hasta que el candado salga en verde.
5. **Commit y push** de esa lección (abajo) antes de pasar a la siguiente.

**Qué ficheros tocas:** solo los de tus lecciones: su borrador (`webBlocks` y `slideBlocks`), su `.slide.variantes.json`,
su `.partes.json` si existe y `voz-coli/pasos/ALG-xx.json`. Si cambias el texto de un bloque que tiene guion de bloque,
corre `node voz-coli/herramientas/guiones-bloque.cjs ALG-xx` y luego con `--escribe`. Nada más: ni `tools/`, ni
`candado/`, ni la hoja de la casa, ni otras lecciones, ni la línea base (ni `--apretar` ni `--nueva-linea-base`). Ningún
`<style>` nuevo dentro del borrador. Sin variantes nuevas. Si una corrección pide cambiar algo común a todas las
lecciones (una pieza nueva, una regla del candado), no la hagas: va a «Para Chris».

**Coli:** cambia solo lo que haga falta en `voz-coli/pasos/ALG-xx.json`: `dice` con sus etiquetas y `t` igual sin ellas,
todo en palabras. Conserva el `id` de los pasos que sigan diciendo lo mismo; cada paso señala el renglón que explica
(`r`, `rv`, `ver`); respeta los topes de letras de `pasos.cjs`. La lección ya está grabada: cada paso cuyo texto cambie
se regraba después, así que no cambies lo que ya está bien. No grabes audio.

## Al final: una segunda lectura

Si te queda presupuesto (menos de la mitad del freno gastado), toma las dos lecciones de tu bloque que tenían más graves
y vuelve a darlas a leer: `node {{CLARIDAD}}/material.cjs ../cantu-revisiones/lecciones/<carpeta>/web.html
../cantu-revisiones/lecciones/<carpeta>/slide-mazo.html voz-coli/pasos/ALG-xx.json {{TRABAJO}}/ALG-xx/v1` y dos alumnos a
la vez, cada uno un subagente nuevo con `model: opus` y el texto de `{{CLARIDAD}}/alumno.md` (desde `---8<---`) tal cual.
Corrige los graves que encuentren, candado en verde, commit y push.

## Git

Commit en tu rama con `git add` por nombre de fichero (nunca `-A` ni `.`), un commit por lección, y
`git push -u origin {{RAMA}}`. Nunca a main y nunca en `../cantu-revisiones`. Nada se fusiona: Chris revisa primero.

## Gasto

- Lee las reglas por regla, no completas. Para leer bitácoras largas de compilación o del candado, usa un subagente con
  `model: sonnet` que te devuelva solo lo que salió en rojo o amarillo nuevo.
- No repitas una compilación si no cambió nada.

## Tu reporte

Corto y en español claro (lo lee Chris).

1. Por lección: qué cambiaste (dos o tres frases), los graves que corregiste y los que quedaron, con su razón.
2. Los errores de dato corregidos, con su lugar.
3. Coli: por lección, los `id` de los pasos que cambian o son nuevos contra `origin/main` (para regrabar).
4. La última línea del candado de cada lección.
5. La segunda lectura, si la hubo: graves antes y después.
6. «Para Chris»: lo que él tendría que decidir.
7. Tu rama y su último commit.

Primer renglón `RESULTADO: LISTO` solo si todas tus lecciones quedaron con commit, candado en verde y push hecho.
