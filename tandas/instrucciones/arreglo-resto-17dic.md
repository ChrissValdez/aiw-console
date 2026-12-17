# Lote arreglo-resto-17dic · grupo {{ID}}: errores de contenido y ortografía de las lecciones de mate

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `arreglo-resto-17dic`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`, que sale de
`origin/main`. Hoy es {{HOY}} en la PC (hora de Monterrey). Los grupos corren uno tras otro, nunca dos a la vez.

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al terminar cada lección. Primer renglón
  `RESULTADO: EN CURSO`, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde
  donde se quedó (revisa qué lecciones ya tienen commit en tu rama).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.

## Para qué

Una revisión con Opus (17-dic) miró las fotos de cada lámina, la web y el guion de Coli de las 219 lecciones. Esta ola
arregla solo los errores de verdad: **contenido** (cuentas, datos, pasos que faltan, slide que no cuadra con la web, Coli
que dice algo que no se ve) y **ortografía**, en la web, la slide y lo que dice Coli. Las reglas de forma se atacan
después en la forma común, no aquí. Tus lecciones y sus hallazgos: `{{ANEXOS}}/{{ID}}.json` (campos `id`, `pieza`,
`donde`, `que`, `debe`, `regla`, `tipo`, `alcance`, `seguridad`).

## La carpeta de páginas

Los compiladores publican en `../cantu-revisiones/lecciones` (junto a tu carpeta). Si `../cantu-revisiones` no existe,
eres el primer grupo: ármala una vez.

```bash
git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones
cd ../cantu-revisiones && git checkout -b tanda/arreglo-resto-17dic/paginas origin/main && cd -
```

Si ya existe, úsala como está, en su rama `tanda/arreglo-resto-17dic/paginas` (la dejó el grupo anterior).

## Lo que lees

- `CLAUDE.md` y `CONTRATO-HILO-LECCIONES.md` de tu carpeta. Las reglas: `{{ANEXOS}}/../arreglo-tanda1-17dic/reglas-breves.md`
  (resumen; la fuente es `{{REGLAS_CASA}}`, búscala por regla) y, para Coli, `voz-coli/REGLAS-DEL-GUION.md`.
- Por lección: `node voz-coli/herramientas/paquete.cjs LEC` deja `voz-coli/.paquetes/LEC.md`. El borrador está en
  `lecciones/codigos.json` (`borrador`): la web sale de `webBlocks`; la slide, de `slideBlocks` y, para la nota de cada
  paso del ejemplo y los bloques HTML de la slide, de `<base>.slide.variantes.json`. Coli: `voz-coli/pasos/LEC.json`
  (`dice` con etiquetas de voz y `t` igual sin ellas).

## Cómo trabajas cada hallazgo

1. **Compruébalo primero** (el revisor pudo equivocarse): busca el texto y haz la cuenta tú. Si no está mal, «no procede»
   con la razón en una frase.
2. **Si está mal, el cambio más chico** que deja la lección correcta. `debe` es una guía. La slide sale de la web: mismas
   cuentas, renglones y palabras (E10). Si arreglas la pantalla y Coli queda diciendo algo que ya no se ve, ajusta esa
   frase. Coli: todo en palabras, sin símbolos ni cifras; nada que no esté en la pantalla.
3. Algo grande (rehacer una lámina, un ejemplo nuevo, cambiar la estructura) o una decisión de contenido que no es
   obvia: no lo hagas; va a «Dudas para Chris».

No se hace: variantes nuevas, `<style>` en borradores, cambios a `tools/`, `candado/` o `voz-coli/herramientas/`, subir
`candado/linea-base.json`, `voz-coli/indice.json` (lo rehace el cierre), grabar audio, ni tocar lecciones de otro grupo.
Sin subagentes para arreglar: tú arreglas; los Sonnet, solo para lo mecánico.

## Comandos, por lección

```bash
node voz-coli/herramientas/paquete.cjs LEC
# ... editas ...
node voz-coli/herramientas/compila-web.cjs LEC      # ✓ (los amarillos que ya estaban se quedan)
node voz-coli/herramientas/compila-slide.cjs LEC    # ✓
node voz-coli/herramientas/pasos.cjs LEC            # 0 errores
node voz-coli/herramientas/guiones-bloque.cjs LEC   # solo si cambió el texto de un bloque; luego con --escribe
node candado/candado.cjs LEC --sin-trampas          # verde
```

Commit por lección en tu rama, con `git add` por nombre de fichero (nunca `-A` ni `.`), y `git push -u origin {{RAMA}}`.
Si una lección no queda en verde, regrésala a como estaba (`git restore` de sus ficheros), anótala en «Dudas» y sigue.

## Al terminar tu grupo

```bash
node candado/candado.cjs <tus lecciones>                     # con trampas: verde
node tools/revision/miniaturas.mjs <tus lecciones>
node tools/revision/publicar-paginas.mjs <tus lecciones>     # copia y pone al día lecciones/publicadas.json
```

En `../cantu-revisiones`: `git add -- lecciones/publicadas.json` y las carpetas de tus lecciones, commit, y
`git push -u origin tanda/arreglo-resto-17dic/paginas`.

## Tu reporte

Corto, en español claro (lo lee Chris). Por lección: arreglados, no procede (id y razón) y dudas. Al final: el candado y
las dos ramas con su último commit. `RESULTADO: LISTO` solo si todas tus lecciones quedaron en verde o en «Dudas».
