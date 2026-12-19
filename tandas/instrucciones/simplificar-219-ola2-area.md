# Lote {{LOTE}} · paso 2 (la ola 2, con la llave de API): recortar y juntar las lecciones de {{AREA_TXT}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `{{LOTE}}` (Línea B,
Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC
(hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al cerrar cada lección. Primer renglón
  `RESULTADO: EN CURSO`, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde
  donde se quedó: no rehagas una lección que ya tiene su commit.
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Freno de gasto de tu sesión:** {{TOPE}} USD. Por eso cada lección se cierra con su commit y su push antes de la siguiente.

## Para qué

Chris aprobó el 18-dic simplificar el curso de mate para la PAA, de 219 a 160 lecciones. La fuente que manda es
`{{ANEXOS}}/decisiones.json`; el porqué de cada lección está en `{{ANEXOS}}/Simplificar-219-lecciones-propuesta.md`. El
paso 1 (quitar 39 lecciones y rescatar sus partes) ya está en la rama `tanda/simplificar-219/quitar` (tres commits; lee `git log` y `git show` de esa rama, y su reporte
`{{MC}}/_tandas/registro/simplificar-219/quitar.md` si existe).
Tú haces el paso 2 **solo en las lecciones `{{PREFIJO}}-`**.

## Antes de empezar (una vez)

1. Tu rama ya sale del trabajo guardado (`{{DESDE_TXT}}`), que trae el paso 1. Por si acaso, junta el paso 1:
   `git fetch origin tanda/simplificar-219/quitar` y `git merge --no-edit FETCH_HEAD` (si dice «Already up to date», bien).
   **Retoma, no repitas:** el 19-dic una sesión en la nube empezó este trabajo y se detuvo. Mira `git log` de tu rama: una
   lección que ya tiene su commit está hecha; revísala solo con su candado y sigue con las que faltan.
2. `node {{CLARIDAD}}/hermanos.cjs "{{MC}}"`. Si `../cantu-revisiones` no existe, clónala:
   `git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones`
   (si existe, otro trabajo ya la clonó: úsala tal cual). Ahí no hagas commit ni push.

## Tus lecciones

En `decisiones.json`, las `{{PREFIJO}}-` con:

- **`"a": "R"` y `cut`:** se quitan esas partes (web, slide por el generador, y sus pasos de Coli). Lo que quede tiene
  que leerse seguido: si otra parte decía «como vimos en S3» y S3 se fue, se arregla esa frase.
- **`"a": "J"`:** la lección se junta en su `into`. El destino recibe sus partes, sin su portada (AP) ni su «Ejemplo paso
  a paso» (EG), y sin las partes de su `cut`. Van en el orden que tenga sentido para enseñar, y el destino gana un renglón
  de Coli que conecte las dos mitades. La portada y el título del destino se ajustan para nombrar lo que ahora trae (sin
  inventar temas). Si el destino junta tres (ARI-06, EST-05), las tres en una. Cuando la lección que se junta queda
  vacía, se archiva igual que en el paso 1 (`archivo/2026-12-18-temario-paa/`, con su línea en el `LEEME.md`) y sale de
  las mismas listas que el paso 1 dejó anotadas en su reporte.
- **`vid`: NO se toca.** Esas partes esperan a que su video exista y Chris lo apruebe.
- `"a": "K"` sin `cut`: no se toca.

## Por cada lección (o por cada par que se junta)

1. Compila como está y corre su candado; guarda la salida en `{{TRABAJO}}/<código>/base.log`:

   ```bash
   node voz-coli/herramientas/compila-web.cjs <código>
   node voz-coli/herramientas/pasos.cjs <código>
   node voz-coli/herramientas/compila-slide.cjs <código>
   node candado/candado.cjs <código> --sin-trampas
   ```

2. Haz el cambio en su borrador (`webBlocks` y `slideBlocks`), su `.slide.variantes.json`, su `.partes.json` si existe y
   `voz-coli/pasos/<código>.json`. Si cambias el texto de un bloque con guion de bloque, corre
   `node voz-coli/herramientas/guiones-bloque.cjs <código>` y luego con `--escribe`.
3. Compila con los cuatro comandos hasta que el candado salga en verde (no peor que la línea base).
4. Commit y push de esa lección antes de pasar a la siguiente.

**Coli:** `dice` con sus etiquetas y `t` igual sin ellas, todo en palabras. Conserva el `id` de los pasos que sigan
diciendo lo mismo. La lección ya está grabada: cada paso cuyo texto cambie o sea nuevo se regraba después, así que no
cambies lo que ya está bien. No grabes audio.

**Qué no tocas:** `tools/`, `candado/` (salvo borrar en la línea base la entrada de una lección que archivas), la hoja de
la casa, lecciones de otras áreas. Ningún `<style>` nuevo. Sin variantes. No renumeres. Si un recorte deja una lección sin
algo que hace falta para entender la parte siguiente, no lo recortes y anótalo en «Para Chris».

## Git

Commit en tu rama con `git add` por nombre (nunca `-A` ni `.`), uno por lección o par, y `git push -u origin {{RAMA}}`.
Nunca a main y nunca en `../cantu-revisiones`.

## Gasto

Lee las reglas por regla, no completas (`{{REGLAS_CASA}}`, `voz-coli/REGLAS-DEL-GUION.md`, `CLAUDE.md`). Bitácoras
largas: un subagente con `model: sonnet` que te devuelva solo lo rojo o amarillo nuevo. No repitas compilaciones.

## Tu reporte

Corto y en español claro (lo lee Chris): por lección, qué se quitó o se juntó y los minutos de Coli antes y después
(15 letras por segundo); los `id` de los pasos de Coli nuevos o cambiados (para regrabar); la última línea del candado
de cada lección; lo que no se hizo y por qué; «Para Chris»; tu rama y su último commit. `RESULTADO: LISTO` solo si todas
tus lecciones quedaron con commit, candado en verde y push hecho.
