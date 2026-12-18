# Lote {{LOTE}} · paso 1: quitar las 39 lecciones que salen del temario de la PAA

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `{{LOTE}}` (Línea B,
Lecciones mate). Tu carpeta es un worktree propio de `cantu-lessons` en la rama `{{RAMA}}`, que sale de `origin/main`.
Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos. Primer renglón `RESULTADO: EN CURSO` mientras trabajas, y
  al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Freno de gasto de tu sesión:** {{TOPE}} USD.

## Para qué

Chris aprobó el 18-dic simplificar el curso de mate para la PAA: de 219 a 160 lecciones (palabras de Chris: «y si estoy
deacuerdo en cortar las leciones segun tu sugerencia, baja muchisimo y creo que lo importante se mantiene»). La fuente que
manda es `{{ANEXOS}}/decisiones.json`; el porqué de cada lección está en `{{ANEXOS}}/Simplificar-219-lecciones-propuesta.md`.
Tú haces solo el paso 1: **las lecciones con `"a": "Q"`** (39). Otros trabajos, después de ti, recortan y juntan.

## Antes de empezar (una vez)

```bash
node {{CLARIDAD}}/hermanos.cjs "{{MC}}"
```

Enlaza junto a tu carpeta los repos hermanos (solo se leen) y los `node_modules`. Si `../cantu-revisiones` no existe,
clónala: `git clone --reference "{{MC}}/cantu-revisiones" https://github.com/ChrissValdez/cantu-revisiones.git ../cantu-revisiones`.
Ahí no hagas commit ni push.

## Qué haces

1. **Averigua primero quién nombra a una lección.** Busca en el repo (sin `node_modules`) qué ficheros leen o listan los
   códigos de lección: `lecciones/codigos.json`, `lecciones/estados.json`, `lecciones/tablero.json`, `lecciones/salen.json`,
   `lecciones/sin-cambio.json`, `temario/*-plan.json`, `voz-coli/indice.json`, la línea base del candado y lo que leen
   `tools/revision/build.mjs`, `tablero.mjs` y `estado.mjs`. Anota la lista en el reporte antes de tocar nada.
2. **Las partes que se rescatan (`mv`).** Antes de archivar, copia cada parte `mv` a su lección destino como una sección
   más (web, slide por el generador, y sus pasos de Coli en `voz-coli/pasos/<destino>.json`), en el lugar que tenga
   sentido dentro del destino. Son pocas (ver `decisiones.json`). Compila el destino y su candado en verde.
3. **Archiva, no borres.** Mueve con `git mv` la carpeta de cada lección, su borrador, su `.slide.variantes.json` y su
   `.partes.json` si existen, y sus ficheros de `voz-coli/` (guion, pasos) a `archivo/2026-12-18-temario-paa/`, con un
   `LEEME.md` que diga por qué salieron (una línea por lección, del PDF) y que se pueden recuperar para otro curso.
4. **Sácalas de las listas** del punto 1: que el tablero, la portada, la plataforma y el candado ya no las cuenten. En la
   línea base del candado **solo** se borran las entradas de las lecciones archivadas; no se sube ni se baja nada de las
   demás (ni `--apretar` ni `--nueva-linea-base`). Si una herramienta se rompe porque espera los 219, arréglala lo mínimo
   y anótalo.
5. **Comprueba:** `node candado/candado.cjs --sin-trampas` (las 180 que quedan) no empeora contra la línea base, y las
   herramientas de `tools/revision/` que listan lecciones corren sin error.

No toques ni recortes ninguna lección que se queda, salvo para recibir una parte `mv`. No renumeres: los huecos en los
códigos se quedan por ahora.

## Git

Commit con `git add` por nombre (nunca `-A` ni `.`), uno por cada paso (rescates, archivo, listas), y
`git push -u origin {{RAMA}}`. Nunca a main y nunca en `../cantu-revisiones`.

## Gasto

Para leer bitácoras largas del candado o buscar en muchos ficheros, usa un subagente con `model: sonnet` que te devuelva
solo lo que importa. No repitas una compilación si no cambió nada.

## Tu reporte

Corto y en español claro (lo lee Chris): qué ficheros nombraban lecciones y cómo quedaron; las partes rescatadas y dónde
quedaron (con los `id` de los pasos de Coli nuevos, para grabar); las lecciones archivadas; la última línea del candado;
«Para Chris», lo que él tendría que decidir; tu rama y su último commit.
