# Lote ux-moodle-7 · el remate de las decisiones de Chris en Moodle: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-7` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: ya trae todo
lo que las tandas anteriores instalaron en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC;
mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.

## Para qué

El 10 y 11 dic, el lote `ux-moodle-6` hizo en el sitio las nueve decisiones que Chris tomó al cerrar la segunda revisión
de Moodle. Su reporte final, `{{REG6}}/REPORTE-FINAL-6.md`, dice que cinco quedaron bien y cuatro a medias, y deja tres
decisiones y unos detalles en «Lo que sigue abierto». Después se instalaron los candados de las cuentas y de Coli
(`{{REGC}}/candados.md`). **Chris contestó esas tres decisiones el 11 dic;** tú rematas lo que quedó a medias con sus
respuestas, que ya no son preguntas:

**Lo que te toca:** {{DECISIONES}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-7/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte, con la misma prioridad que lo de arriba.

Los trabajos de este lote, en este orden: `r-alumno` (dashboard: lo del alumno) → `r-maestro` (dashboard: lo de la
maestra) → `v-remate` (verifica todo). Lee los reportes de los que ya terminaron (`{{REGISTRO}}/r-*.md`): lo que te
dejaron en «Para el siguiente» es parte de tu trabajo.

## Dónde está el código de hoy

- **Tu complemento:** tu rama ya lo trae, con lo de los lotes 4, 5 y 6 y los candados. `{{REG6}}/REPORTE-FINAL-6.md` y
  `{{REGC}}/candados.md` dicen qué quedó instalado y de qué rama.
- **Los otros complementos:** léelos con `git show <rama>:<ruta>` o `git grep <texto> <rama>`, sin cambiar de rama
  ninguna carpeta. El tema está en la rama `tanda/ux-moodle-6b/d-tema` del dashboard; el tutor, en
  `tanda/candados/candados-tutor` de `{{MC}}/metodo-cantu-tutor`. El prototipo está en `prototipo/` del dashboard.
- **Los candados están prendidos:** una sesión a la vez por cuenta, aparato registrado y avisos de actividad. Lee en
  `{{REGC}}/candados.md` cómo entran las cuentas de prueba (las exentas) y respétalo: nunca apagues un candado, nunca
  apruebes un cambio de aparato y no dejes una cuenta bloqueada.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle` o `{{MC}}/moodle-503`).
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Sin «PAA» frente al alumno:** el sitio nunca le dice «PAA» al alumno (para él es «el examen»). Antes de instalar,
  `node moodle/pruebas/sin-paa.mjs` tiene que pasar.
- **Solo tu complemento:** {{SOLO}}. Si una parte vive en otro complemento, va a «Para después» con el porqué.
- **Lo que Chris aprobó es regla,** aunque `REGLAS.md` de tu rama todavía no lo diga: lo de arriba, las nueve
  decisiones de `{{REG5}}/REPORTE-PARA-CHRIS-5.md` (opción a) y las anteriores. Los detalles que no estén dichos (un
  texto, un color, un número) los escoges tú con el prototipo, los patrones del sitio y REGLAS, y los anotas en «Lo que
  escogí yo». No te detengas por eso.
- **Cambios en el sitio que no son código** (ajustes, permisos, datos del curso): con un script que anota el valor
  anterior de cada cosa y el comando para regresarla, corrido con el candado (`flock -w 1800 /root/migracion/.instalando
  …`) y con `respaldar.sh` antes. Escríbelos en «Respaldos». El curso no se rehace.
- **Tablas nuevas:** en `db/install.xml` y su paso en `db/upgrade.php` con la versión nueva que pongas en `version.php`,
  como el último paso del archivo.
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento: tiene que ser {{BASE_VERSION}} o
  una tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (una o dos), cada una con su versión nueva (`$plugin->version` y `release`, REGLAS §5.4), el
  paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-ux7-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh {{INSTALA}} /root/migracion/paquetes/<archivo>.tgz ux7-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas en ningún archivo. `cuenta-intacta.php antes` al empezar y `despues` al terminar con
  cada una. Nunca `admin` (la cuenta de Chris). Coli no gasta: nada de OpenAI ni de voz (REGLAS §4).
- **Las personas, en memoria:** para ver a Ana al terminar su vuelta, a Carla que regresa o un grupo de 33 o 300, usa
  los scripts que dejaron los lotes 5 y 6 (`{{REG5}}/<mirada>/`, `{{REG6}}/<trabajo>/`, y en el servidor
  `/root/migracion/ux5-*/` y `/root/migracion/ux6-*/`): el servidor arma la página dentro de una transacción de la base
  que se deshace. Nunca guardes datos simulados. Tus scripts del servidor van en `/root/migracion/ux7-{{ID}}/`.
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx y PHP.
- **Si no cabe todo en tu corrida** (unas 2 horas): hazlo en el orden de tu lista, deja funcionando y probado lo que
  hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Cómo trabajas

1. Lee `REGLAS.md`, `{{REG6}}/REPORTE-FINAL-6.md` (sobre todo «Cada decisión», «Lo que sigue abierto» y «Lo que
   necesita tu decisión»), el reporte de `v-final` y los de `d-*` que tocan lo tuyo, y `{{REGC}}/candados.md`.
2. **Mide «antes»** cada punto en el sitio, con la persona y el ancho de su evidencia (390 y 1366).
3. **Hazlo** en el orden de tu lista. Cada regla nueva va en una función con su prueba automática, con casos en el borde
   (el día exacto, la respuesta número 19 y la 20).
4. **Instala** y **mide «después»**: foto antes y después lado a lado, que no brinque (CLS) y que no suba ningún aviso de
   axe.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas y las pruebas que dejaron
   las tandas anteriores para tu complemento. Si algo se rompió por tu cambio, arréglalo o regresa esa instalación.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 12 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora).
   - **Lo que hice:** cada punto, qué cambia para el alumno o la maestra, y la evidencia (foto de antes y después).
   - **Lo que escogí yo;** **Lo que no alcancé,** con el porqué; **Para el siguiente;** **Respaldos;** **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
