# Lote arreglo-tanda1-17dic · 1 de 2: la pantalla (web y slide) de las 10 lecciones de la tanda 1

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `arreglo-tanda1-17dic`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`, que sale de
`origin/main`. Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al terminar cada lección. Su primer renglón
  es `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes qué lecciones ya están hechas y el estado de las dos ramas).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (notas, scripts sueltos), fuera de git.

## Para qué

Chris (17-dic): «pulimos con la tanda 1… así podemos verificar si el método de revisión jaló realmente antes de terminar
los arreglos del resto de las lecciones». Una revisión con Opus miró las fotos de cada lámina, de la web y el guion de
Coli de las 219 lecciones y anotó 4,991 hallazgos. Tu parte: **dejar la web y la slide de las 10 lecciones de la tanda 1
con todos sus hallazgos aplicados**, el candado en verde y las páginas publicadas, para que Chris las revise. Después de
ti, el trabajo `coli` (Fable) corrige el guion de Coli de las mismas lecciones.

Las lecciones: {{LECCIONES}}. Los hallazgos, por lección: `{{ANEXOS}}/hallazgos.json` (campos `id`, `pieza`, `donde`,
`que`, `debe`, `regla`, `tipo`, `alcance`, `seguridad`). **Tuyos son los de `pieza` web y slide** (unos 165, de contenido,
ortografía, reglas y «se ve mal»); los de `pieza` guion son del trabajo `coli`, no los toques.

## Antes de empezar: la carpeta de páginas

Los compiladores publican en `../cantu-revisiones/lecciones` (junto a tu carpeta). Ármala una vez, desde tu carpeta:

```bash
git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones
cd ../cantu-revisiones && git checkout -b tanda/arreglo-tanda1-17dic/paginas origin/main && cd -
```

Si `../cantu-revisiones` ya existe (una sesión anterior se cortó), no la vuelvas a clonar: sigue en su rama.

## Lo que lees

- `CLAUDE.md` y `CONTRATO-HILO-LECCIONES.md` de tu carpeta (el candado, las tres clases de corrección, sin variantes).
- `{{ANEXOS}}/reglas-breves.md`: las reglas de la pantalla, resumidas (con su letra: C, E, S, K, V…). La fuente completa es
  `{{REGLAS_CASA}}` (larga: búscala por regla, no la leas entera).
- Por lección: `node voz-coli/herramientas/paquete.cjs LEC` deja `voz-coli/.paquetes/LEC.md` (lo que se ve y lo que dice
  Coli, renglón por renglón). El borrador está en `lecciones/codigos.json` (`borrador`): la web sale de `webBlocks`; la
  slide, de `slideBlocks` y, para la nota de cada paso del ejemplo y los bloques HTML de la slide, del fichero
  `<base>.slide.variantes.json` junto al borrador. Corrige el texto donde de verdad vive.
- Referencia, no la sigas a ciegas: la rama `origin/claude/project-thread-a1jzzx` tiene arreglos a medias de esta mañana
  (sin compilar ni verificar). `git diff origin/main origin/claude/project-thread-a1jzzx -- <fichero>` te enseña qué
  intentaron en una lección. Nunca la fusiones.

## Cómo trabajas cada hallazgo

1. **Compruébalo primero.** El revisor pudo equivocarse. Busca el texto en el borrador y en la página publicada, y haz la
   cuenta tú. Si no está mal, no lo toques: anótalo como «no procede», con la razón en una frase.
2. **Si está mal, arréglalo con el cambio más chico** que deja la lección correcta. `debe` es una guía, no una orden. La
   slide sale de la web: mismas cuentas, mismos renglones, mismas palabras (E10).
3. **Las tres clases de corrección de `CLAUDE.md`:** un error de esa lección se arregla en la lección. Un hallazgo con
   `alcance: general` es de la forma común: arréglalo en su lugar (la hoja de la casa en
   `tools/revision/lib/hoja-de-la-casa/`, con su prueba) solo si es un cambio chico y claro; si no, anótalo en «Para la
   forma común» de tu reporte con lo que propones. Nunca una excepción de una sola lección ni un `<style>` nuevo dentro
   de un borrador.
4. **Si arreglar la pantalla deja a Coli diciendo algo que ya no se ve** (un número, una palabra, un renglón que cambió),
   ajusta solo esas frases en `voz-coli/pasos/LEC.json` (`dice` con sus etiquetas y `t` igual sin ellas; todo en
   palabras) y anota su id en «Pasos que cambié»: estas lecciones ya están grabadas y cada paso cambiado se regraba.
5. Algo grande (rehacer una lámina entera, un ejemplo nuevo, cambiar la estructura) o una decisión de contenido que no es
   obvia: no lo hagas; va a «Dudas para Chris».

## Lo que NO se hace

- Sin variantes nuevas (Chris, 17-dic), ni alternativas nuevas en el fichero de variantes.
- No subas `candado/linea-base.json` (solo `--apretar`, que la baja). No toques las otras 209 lecciones.
- No grabes audio: el regrabado lo hace un hilo en la nube con tu lista y la del trabajo `coli`.
- Sin subagentes para arreglar: tú arreglas, lección por lección. Los subagentes Sonnet solo para lo mecánico.

## Comandos, por lección

```bash
node voz-coli/herramientas/paquete.cjs LEC
# ... editas ...
node voz-coli/herramientas/compila-web.cjs LEC      # ✓ (los avisos amarillos que ya estaban se quedan)
node voz-coli/herramientas/compila-slide.cjs LEC    # ✓
node voz-coli/herramientas/pasos.cjs LEC            # 0 errores
node voz-coli/herramientas/guiones-bloque.cjs LEC   # solo si cambió el texto de un bloque; luego con --escribe
node candado/candado.cjs LEC --sin-trampas          # verde antes de pasar a la siguiente lección
```

Commit por lección en tu rama, con `git add` por nombre de fichero (nunca `-A` ni `.`), y `git push -u origin {{RAMA}}`.

## Al terminar las 10

```bash
node voz-coli/herramientas/indice.cjs
node tools/revision/hoja-de-la-casa.mjs ../cantu-revisiones/lecciones    # pone al día publicadas.json
node candado/candado.cjs {{LECCIONES}}                                    # con trampas: verde
```

Si tocaste la hoja de la casa o algo común, corre además el candado completo (`node candado/candado.cjs`, unos 10 min) y
`node candado/candado.cjs --apretar` si bajó algo. En `../cantu-revisiones`: commit de las páginas de las 10 lecciones y
de `lecciones/publicadas.json` (por nombre; si cambiaste algo común, de todas las páginas que cambiaron) y
`git push -u origin tanda/arreglo-tanda1-17dic/paginas`.

## Tu reporte

Corto y en español claro (lo lee Chris). Por lección: cuántos hallazgos arreglaste, cuáles no procedían (id y razón) y
cuáles quedaron en dudas. Luego: «Pasos que cambié» (lección, id y el texto nuevo de `dice`), «Para la forma común», el
resultado del candado y las dos ramas con su último commit. Primer renglón `RESULTADO: LISTO` solo si las 10 quedaron
con el candado en verde.
