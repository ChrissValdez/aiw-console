# Lote ux-moodle · arreglos de UI/UX en Moodle: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}` (sale de `{{DESDE}}`). Hoy es {{HOY}}
en la PC (hora de Monterrey; el servidor va en UTC).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.
- **Tu parte de la lista:** la sección `{{SECCION}}` de `{{REGISTRO}}/LISTA.md`. El contexto de cada punto está en los
  reportes de los recorridos (`{{REGISTRO}}/a-*.md`) y sus fotos.

## Para qué

Chris pidió un recorrido completo de Moodle como alumno y como maestro, corrigiendo lo que se encuentre. El recorrido ya
se hizo y se juntó en `LISTA.md`. **Tú arreglas, instalas y compruebas en el sitio lo de tu parte: {{QUE}}.** Solo tocas
`{{CARPETA}}`{{EXTRA_CARPETA}}. A la vez corren otros trabajos de arreglo, cada uno en su complemento y su rama.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tu repo es tu carpeta,** no `metodo-cantu-dashboard` de siempre (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle`,
  `{{MC}}/moodle-503`, `{{MC}}/metodo-cantu-tutor`). Las herramientas de `moodle/migracion/herramientas/` y
  `moodle/revision-ux/` del dashboard ya traen las rutas completas.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Solo tu complemento:** {{SOLO}}. Si un punto necesita otro complemento, no lo hagas: anótalo en «Para después» con
  el porqué.
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento. Tiene que ser la de tu punto de
  partida ({{BASE_VERSION}}) o una tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces:** junta varios arreglos por instalación (dos o tres instalaciones en todo el trabajo), cada una
  con su versión nueva (`$plugin->version` y `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-{{ID}}.tgz`, y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh {{INSTALA}} /root/migracion/paquetes/<archivo>.tgz ux-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas. `cuenta-intacta.php antes` al empezar y `despues` al terminar con cada una. Nunca `admin` (la cuenta de
  Chris). Coli no gasta: nada de OpenAI ni de voz (REGLAS §4).
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx, PHP, la base (salvo lo que haga `instalar.sh`) y el curso PAA.

## Cómo trabajas

1. Lee `REGLAS.md`, tu parte de `LISTA.md` y, de cada punto, el reporte del recorrido que lo encontró (con su foto).
2. **Mide «antes»** cada punto en el sitio, con la misma cuenta y el mismo ancho que dice la lista. Si un punto ya no
   pasa, o la lista se equivocó, dilo con la evidencia y no lo toques.
3. **Arregla** en el orden de la lista. Si un punto `arreglo` resulta pedir una decisión de gusto, no la tomes: pásalo a
   «Para Chris» con las opciones. Antes de instalar, prueba lo que puedas sin instalar (la vitrina del tema, o el CSS
   nuevo puesto solo en el navegador de prueba, como hizo la etapa 84).
4. **Instala** (pocas veces, con el candado) y **mide «después»** cada punto: foto antes y después lado a lado, la medida,
   y que no brinque (CLS) ni suba ningún aviso de axe.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas (su LEEME dice cómo; en la
   PC, con `--chrome` y `--puppeteer` de REGLAS §7) y compara con lo de antes. Si algo se rompió por tu cambio,
   arréglalo o regresa esa instalación.
6. Si te sobra tiempo, sigue con los puntos de prioridad baja. Si el tope no alcanza, deja lo que falte bien anotado.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 16 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora).
   - **Lo que arreglé:** cada punto con su código, qué cambió para el alumno o el maestro, y la evidencia (foto o medida
     de antes y después).
   - **Lo que no arreglé:** cada punto con el porqué (ya estaba bien, pide una decisión, es de otro complemento, no
     alcanzó).
   - **Para Chris:** las decisiones que encontraste, cada una con opciones y la que recomiendas.
   - **Respaldos:** las carpetas que dejó `instalar.sh` en `/root/respaldos/`.
   - **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
