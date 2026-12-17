# Lote arreglo-tanda1-17dic · 2 de 2: lo que dice Coli en las 10 lecciones de la tanda 1

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `arreglo-tanda1-17dic`
(Línea B, Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`, que sale de la
rama del trabajo `pantalla` (ya trae la web y la slide arregladas). Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y ponlo al día al terminar cada lección. Primer renglón
  `RESULTADO: EN CURSO`, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde
  donde se quedó.
- **Lee primero** el reporte del trabajo `pantalla`: {{DEPS_REPORTES}}. Dice qué cambió en la pantalla y qué pasos de Coli
  ya tocó.

## Para qué

Chris aprobó (17-dic): «Opus revisa, Fable reescribe frases de Coli», y corregir las frases con error de las 10 lecciones
ya grabadas, regrabando solo esos pasos. Tu parte: **lo que dice Coli** en {{LECCIONES}}. Los hallazgos están en
`{{ANEXOS}}/hallazgos.json`; **tuyos son los de `pieza` guion** (69; los 24 con `aprobado: true` son los que Chris vio).

## La carpeta de páginas

`../cantu-revisiones` (junto a tu carpeta) ya existe: la armó `pantalla`, en la rama `tanda/arreglo-tanda1-17dic/paginas`.
No la vuelvas a clonar. Si compilas, publicas ahí.

## Cómo trabajas

- **Las reglas de Coli:** `voz-coli/REGLAS-DEL-GUION.md` (mandan) y la parte de Coli de `{{ANEXOS}}/reglas-breves.md`.
  Todo en palabras, sin símbolos ni cifras; una idea por paso; dice lo que se ve en el renglón que señala; nada que no
  esté en la pantalla; sin «[slow]» en el resultado de una cuenta; sin muletillas; sin repetir lo que el paso de al lado
  ya dijo.
- **Cada hallazgo, comprobado primero** contra `voz-coli/.paquetes/LEC.md` (`node voz-coli/herramientas/paquete.cjs LEC
  --junto` pone cada paso bajo el renglón que señala). Si no procede, anótalo con la razón.
- **Cambia lo menos posible: cada paso que cambias se vuelve a grabar.** No reescribas por estilo un paso que no esté en
  un hallazgo. En `voz-coli/pasos/LEC.json` cambia `dice` (con sus etiquetas: [pause], [warm], [happy], [curious]…) y
  `t` (el mismo texto sin etiquetas).
- **Partir un paso o agregar uno:** el paso nuevo va SIN `id`, en su lugar, con su `r` (el renglón del paquete);
  `pasos.cjs` le pone un número nuevo y nunca reusa uno viejo. Al quitar un paso, solo bórralo.
- Si un hallazgo pide cambiar la pantalla (por ejemplo, poner un dato que Coli dice y no se ve), hazlo con el cambio más
  chico y compila la web y la slide de esa lección (`compila-web.cjs`, `compila-slide.cjs`).
- Sin variantes, sin `<style>` en borradores, sin tocar `candado/linea-base.json` ni las otras lecciones, sin grabar audio.

Por lección, al terminar: `node voz-coli/herramientas/pasos.cjs LEC` (0 errores) y
`node candado/candado.cjs LEC --sin-trampas` (verde). Commit por lección con `git add` por nombre de fichero y
`git push -u origin {{RAMA}}`.

## Al terminar las 10

```bash
node voz-coli/herramientas/indice.cjs
node candado/candado.cjs {{LECCIONES}}        # con trampas: verde
git diff --stat origin/main -- voz-coli/pasos/
```

Si compilaste algo, commit de esas páginas y de `lecciones/publicadas.json` en `../cantu-revisiones` (corre antes
`node tools/revision/hoja-de-la-casa.mjs ../cantu-revisiones/lecciones`) y `git push -u origin tanda/arreglo-tanda1-17dic/paginas`.

Escribe la lista para regrabar en `{{REG}}/regrabar.json`, con TODOS los pasos cuyo `dice` cambió en las dos ramas
(los tuyos y los de `pantalla`), comparando `voz-coli/pasos/` contra `origin/main`:
`{ "pasos": [ { "leccion": "ALG-12", "id": "EG-24", "t": "…", "dice": "…" } ] }`.

Copia `{{ANEXOS}}/escapados-tanda1.xlsx` a `{{REG}}/PARA-CHRIS-escapados-tanda1.xlsx`.

## Tu reporte

Corto y en español claro (lo lee Chris). Por lección: frases corregidas, las que no procedían (id y razón) y dudas.
Luego: cuántos pasos hay que regrabar (y su total de letras), el resultado del candado, las ramas con su último commit, y
un párrafo «Para Chris» que diga que la tanda 1 está lista para revisar en cuanto un hilo fusione las ramas y regrabe, y
que anote lo que se escape en `PARA-CHRIS-escapados-tanda1.xlsx`.
