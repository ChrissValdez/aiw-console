# Lote claridad-17dic · revisión de claridad completa de {{LEC}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `claridad-17dic`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la
PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al terminar cada ronda. Su primer renglón
  es `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (material, respuestas de los alumnos, bitácoras), fuera de git.
- **Gasto:** el lote tiene un tope total que el lanzador revisa antes de arrancar cada lección, para que ninguna quede
  a la mitad. Tu sesión solo tiene un freno de emergencia de {{TOPE}} USD (dos o tres veces lo normal). Trabaja con
  economía (abajo, «Gasto»).

## Para qué

Chris (17-dic): «Prefiero hacer una revisión cara que funcione que 10 revisiones baratas que no funcionan». Se quejó del
paso a paso de ALG-65: la fórmula del discriminante no se presentaba, el 0 del paso 1 no se usaba, «reconocer el
cuadrado» salía de la nada y había pasos brincados; pidió escribir la fórmula, sustituir y calcular. La claridad se mide
aparte para quien solo lee la web y para quien solo oye a Coli con las láminas.

El método, calibrado esa noche en ALG-65 (los alumnos marcaron a la primera justo lo que Chris había visto): dos alumnos
(Opus nuevos, que no ven el borrador) siguen la lección; tú (Fable) la reescribes; otra ronda de alumnos lo comprueba; tú
corriges los graves. Chris eligió la revisión **completa**: todos los procedimientos de la lección (la teoría, sus casos
y problemas, y el «Ejemplo paso a paso»), no solo el ejemplo.

**Tu alcance:** {{ALCANCE}}

## Antes de empezar (una vez)

Desde la raíz de tu carpeta:

```bash
node {{ANEXOS}}/hermanos.cjs "{{MC}}"
```

Enlaza junto a tu carpeta `cantu-studio`, `metodo-cantu-dashboard` y `aiw-console` (solo se leen) y los `node_modules`
que los compiladores necesitan. Los compiladores publican en `../cantu-revisiones/lecciones`. Si `../cantu-revisiones`
no existe, clónala (si existe, otra lección del lote ya la clonó: úsala tal cual):

```bash
git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones
```

Ahí no hagas commit ni push: solo sirve para compilar. La carpeta de la lección está en `lecciones/codigos.json`
(campo `carpeta`); el borrador, en el campo `borrador`.

**La base.** Compila la lección como está y corre su candado; guarda la salida en `{{TRABAJO}}/base.log`:

```bash
node voz-coli/herramientas/compila-web.cjs {{LEC}}
node voz-coli/herramientas/pasos.cjs {{LEC}}
node voz-coli/herramientas/compila-slide.cjs {{LEC}}
node candado/candado.cjs {{LEC}} --sin-trampas
```

Si el candado ya sale en rojo antes de tus cambios, arréglalo primero dentro de tu lección (el 17-dic, al recompilar,
FUN-08 salía en rojo en la cadena de D17 y ARI-16 en la letra chica de D8 y D9). Si no se puede sin salir de tu lección,
termina en `DETENIDO` con la razón.

## Ronda 1: los alumnos leen la lección como está

1. El material:
   `node {{ANEXOS}}/material.cjs ../cantu-revisiones/lecciones/<carpeta>/web.html ../cantu-revisiones/lecciones/<carpeta>/slide-mazo.html voz-coli/pasos/{{LEC}}.json {{TRABAJO}}/v0`
   Deja `web.md` y `coli.md`. Ábrelos un momento para ver que traen la lección completa.
2. Lanza **los dos alumnos a la vez**, cada uno como subagente con `model: opus`, con el texto de
   `{{ANEXOS}}/alumno.md` (desde la línea `---8<---`) tal cual, cambiando solo `{{QUIEN}}`, `{{ARCHIVO}}` y `{{SALIDA}}`
   como dice ese fichero. Salidas: `{{TRABAJO}}/alumno-web-v0.md` y `{{TRABAJO}}/alumno-oyente-v0.md`. No les agregues
   pistas ni les digas qué buscar: son alumnos que ven el tema por primera vez.

## Tu reescritura

Lee las dos respuestas completas. Después reescribe la lección para que un alumno que ve el tema por primera vez pueda
seguir cada renglón de cada procedimiento y luego resolver uno parecido solo:

- **Cada paso hace un solo cambio,** con su cuenta escrita (nada de cabeza) y su para qué. Lo calculado en un paso se usa
  en el siguiente y cada paso arranca de lo que dejó el anterior. Ninguna fórmula, nombre o dato aparece sin
  presentarse. El título de cada paso va con el renglón que muestra lo que ese paso hizo.
- **La web se entiende sin audio y Coli se entiende sin la web** (solo con la lámina). Web y slide dicen lo mismo: mismas
  cuentas, mismos renglones, mismas palabras (E10).
- **Lo que se enseña no cambia:** la misma teoría, los mismos casos, problemas y ejemplo, salvo un dato que esté mal.
  Cambias cómo está escrito, explicado y acomodado.
- **Sin gris fijo en trozos de la cuenta (B2, Chris 17-dic):** si un renglón trae una parte en gris (`#AEB6C3`) y otra
  en negro, todo va en negro; atenuar un trozo lo hace Coli al señalar. El gris fijo solo vale para la cuenta de antes
  completa, arriba del paso. Revísalo en todos los procedimientos de la lección, web y slide.
- **Los alumnos pueden equivocarse.** Si un hallazgo no procede, no lo hagas. Si pide algo contrario a REGLAS, gana la
  regla, o va a «Para Chris».
- **Ejemplos de esta misma revisión:** el «Ejemplo paso a paso» de ALG-65, ALG-12 y ARI-01 ya pasó por el método.
  `git diff origin/main origin/claude/claridad-tanda1-17dic -- <fichero>` te enseña cómo quedó (borradores y
  `voz-coli/pasos/`). En ARI-01, el procedimiento hecho a mano en un `htmlBlock` se pasó al bloque nativo `timeline`.

**Qué ficheros tocas:** solo los de {{LEC}}: su borrador (`webBlocks` y `slideBlocks`), su `.slide.variantes.json`, su
`.partes.json` si existe y `voz-coli/pasos/{{LEC}}.json`. Si cambias el texto de un bloque que tiene guion de bloque,
corre `node voz-coli/herramientas/guiones-bloque.cjs {{LEC}}` y luego con `--escribe`. Nada más: ni `tools/`, ni
`candado/`, ni la hoja de la casa, ni otras lecciones, ni la línea base (ni `--apretar` ni `--nueva-linea-base`).
Ningún `<style>` nuevo dentro del borrador. Sin variantes nuevas.

**Bloques hechos a mano:** si un procedimiento vive en un `htmlBlock` y un bloque nativo (como `timeline`) lo hace igual,
puedes pasarlo al nativo, lo que quita un `<style>`. Si no, edítalo sin agregar estilo.

**Coli:** cambia solo lo que haga falta en `voz-coli/pasos/{{LEC}}.json`: `dice` con sus etiquetas y `t` igual sin ellas,
todo en palabras. Conserva el `id` de los pasos que sigan diciendo lo mismo; cada paso señala el renglón que explica (mira
cómo lo hacen los demás con `r`, `rv` y `ver`); respeta los topes de letras que marca `pasos.cjs`. La lección ya está
grabada: cada paso cuyo texto cambie se regraba, así que no cambies lo que ya está bien.

Reglas: `{{REGLAS_CASA}}` (larga: búscala por regla, no la leas entera), `voz-coli/REGLAS-DEL-GUION.md`, y `CLAUDE.md`
y `CONTRATO-HILO-LECCIONES.md` de tu carpeta.

Compila con los cuatro comandos de la base hasta que el candado salga en verde. Haz commit (abajo) antes de la ronda 2.

## Ronda 2: los alumnos leen tu versión

Material nuevo en `{{TRABAJO}}/v1` y otra vez los dos alumnos a la vez, con salidas `alumno-web-v1.md` y
`alumno-oyente-v1.md`. Corrige los graves que encuentren (y los leves que se arreglen con poco), compila, candado en
verde y commit. No hay tercera ronda: lo grave que quede va a tu reporte.

## Git

Commit en tu rama con `git add` por nombre de fichero (nunca `-A` ni `.`), y `git push -u origin {{RAMA}}`. Nunca a main
y nunca en `../cantu-revisiones`. Nada se fusiona: Chris revisa primero.

## Gasto

- Lee `{{REGLAS_CASA}}` por regla, no completa. Para leer bitácoras largas de compilación o del candado, usa un subagente
  con `model: sonnet` que te devuelva solo lo que salió en rojo o amarillo nuevo.
- No repitas una compilación si no cambió nada.
- Haz commit al cerrar la ronda 1 (con el candado en verde): si algo corta la sesión, lo hecho no se pierde.

## Tu reporte

Corto y en español claro (lo lee Chris).

1. Por sección (AP, S1…, EG): qué cambiaste, en una o dos frases.
2. Los alumnos: graves y leves de la ronda 1 y de la ronda 2 (web y oyente), y los graves que quedaron, con su razón.
3. Coli: los `id` de los pasos que cambian o son nuevos contra `origin/main` (para regrabar) y las letras de cada parte
   antes y después.
4. La última línea del candado y los avisos amarillos nuevos.
5. «Para Chris»: lo que él tendría que decidir.
6. Tu rama y su último commit.

Primer renglón `RESULTADO: LISTO` solo si terminaste las dos rondas con el candado en verde y el push hecho.
