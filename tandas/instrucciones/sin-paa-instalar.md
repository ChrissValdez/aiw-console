# Sin «PAA» en Moodle · instalar y cambiar el curso ({{ID}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` (Línea A, Dashboard). Tu carpeta
es un worktree de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de
Monterrey; el servidor va en UTC; mide la hora con `date`). Chris lo aprobó el 10 dic («sí a todas tus
recomendaciones»): subir el cambio en cuanto termine la revisión completa de Moodle (`ux-moodle-4`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tus ramas y el sitio).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.

## Para qué

Chris, 10 dic: «los alumnos no saben qué es el PAA, saben que es el examen de admisión para su universidad, UDEM o Tec
[…] siempre usa frases como "así viene en el examen", no "así viene en el PAA"». La regla está en la sección 10 de
`aiw-console/context/metodo-cantu/REGLAS.md`. El cambio ya está en GitHub y probado; **tú lo llevas al sitio**:

1. **Dashboard y tema** (`metodo-cantu-dashboard`, fusionado en `migracion` con el PR #458): la cadena `nivel_paa` dice
   «Nivel examen»; el contexto de la ruta que recibe Coli (`vueltas.php`) igual; el diagnóstico gratis
   (`theme/diagnostico/index.html`) y la descripción para compartir de la portada ya no dicen «PAA» (la descripción para
   Google sí, a propósito); las guardas `moodle/pruebas/sin-paa.mjs` y la revisión «dice «PAA»» de `pruebas.mjs`.
2. **Tutor** (`metodo-cantu-tutor`, fusionado en `migracion` con el PR #7): las instrucciones de Coli, versión 5, que
   nunca dicen «PAA».
3. **El curso instalado:** `moodle/migracion/servidor/sin-paa.sh` con `curso-paa/sin-paa.php` cambian en su lugar el
   nombre largo («Curso para el examen de admisión UDEM y Tec», sin «(PAA)»), la descripción, la Bienvenida y los
   quizzes («Quiz de … · Nivel PAA» → «… · Nivel examen»). El mapa del curso que corresponde a ese cambio está en el PR
   #459 (rama `claude/project-thread-cz1690-curso`), que **no** fusionas tú.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tus repos son tus carpetas:** este worktree y el del tutor, que ya está listo en `{{TRABAJO}}/tutor`, en la rama
  `{{RAMA}}-tutor`, que sale de `origin/migracion` del tutor (el lanzador no deja usar `git worktree`: no crees otro).
  Nunca edites la carpeta de siempre de un repo ni cambies su rama.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}` y
  `git push -u origin {{RAMA}}-tutor` (el del tutor); nunca a `main` ni a `migracion`, nunca `--force`, `reset --hard`,
  `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md` de la migración, `REGLAS.md`, `reportes/pendientes.md` y
  `correr.ps1` no se editan.
- **Solo esto:** no arreglas nada más, aunque lo veas. Lo demás va a «Para después».
- **Antes de instalar** cada complemento, lee por ssh su versión en el sitio: tiene que ser la que dejó `ux-moodle-4`
  (la dice `{{REG4}}/REPORTE-FINAL-4.md`, en «Las ramas que hay que fusionar») o una tuya de este trabajo. Si es otra,
  alguien más instaló en medio: no instales, escribe `RESULTADO: DETENIDO — el sitio tiene otra versión de
  <complemento>` y termina.
- **Instala una vez cada complemento,** con su versión nueva (`$plugin->version` y `release`, REGLAS §5.4), el paquete
  con `git archive` de un commit a `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-sin-paa.tgz` y
  siempre con el candado: `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh <tema|dashboard|tutor>
  /root/migracion/paquetes/<archivo>.tgz sin-paa-<versión>`. Si una instalación falla o rompe algo, regresa con
  `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento, sin imprimirlas.
  `cuenta-intacta.php antes` al empezar y `despues` al terminar. Nunca `admin`. Coli no gasta (REGLAS §4).
- **Lo que no tocas:** el contenido de las lecciones (su «PAA», si queda, es de las Líneas B y C: solo lo anotas), el
  guion y la voz de Coli, el banco, la landing, el núcleo de Moodle, nginx y PHP.

## Cómo trabajas

1. **Lee** `{{REGLAS}}`, `{{REG4}}/REPORTE-FINAL-4.md` y los PR #458 y #459 del dashboard y #7 del tutor (con
   `git log` / `git show` de `origin/migracion` y de `origin/claude/project-thread-cz1690-curso`).
2. **Qué está instalado:** por ssh, la versión de cada complemento, y de qué rama salió según `REPORTE-FINAL-4.md`
   (la del tema y la del dashboard pueden ser distintas: `h-tema` o `g-tema`, `h-dash` o `g-maestro`; la del tutor,
   `h-tutor` o `g-tutor`; si un remate dijo «nada que rematar», cuenta la rama anterior).
3. **Junta el código** en tu rama (sale de `{{DESDE}}`): `git merge --no-edit` de la rama instalada del tema (si no es la
   misma) y luego `git merge --no-edit origin/migracion`. Si chocan, gana lo de las tandas en todo, salvo los renglones
   del PR #458 (`lang/*/local_metodocantu_dashboard.php` `nivel_paa`, `vueltas.php` «quiz Nivel examen o Reto»,
   `theme_metodocantu/diagnostico/index.html`, el `og:description` de `portada.mustache`, `moodle/pruebas/`), que
   también entran. En `version.php` deja la versión más alta y luego súbela tú. En el tutor, en `{{TRABAJO}}/tutor`:
   `git merge --no-edit` de su rama instalada (con `origin/migracion` ya adentro) y comprueba que `instrucciones/coli.json` diga
   `"version": 5`.
4. **Las guardas, antes de instalar:** `node moodle/pruebas/sin-paa.mjs --tutor={{TRABAJO}}/tutor` tiene que pasar (solo
   avisa del curso: su mapa se cambia en el PR #459). Corre también `php -l` de los PHP que cambiaron en la fusión.
5. **Instala** tema, dashboard y tutor (paso de arriba), y comprueba la versión de cada uno.
6. **El curso:** copia `curso-paa/sin-paa.php` y `moodle/migracion/servidor/sin-paa.sh` a `/root/migracion/` y corre,
   con el candado, primero el ensayo (`bash /root/migracion/sin-paa.sh`). Tiene que cambiar solo: el nombre largo y la
   descripción del curso, la sección 0 (la Bienvenida) y unos 78 quizzes «· Nivel PAA» → «· Nivel examen» (más los que se
   hayan agregado después del mapa, con el mismo cambio). Si propone algo distinto, no sigas: DETENIDO. Si sí, córrelo
   `--de-verdad` y anota la carpeta del respaldo y el comando para regresar que imprime.
7. **Compara con el mapa nuevo:** copia `comprobar.php` de `curso-paa/` y `curso-paa/mapa.json` de
   `origin/claude/project-thread-cz1690-curso` a `/var/tmp/comprobar-sin-paa/` (dueño `www-data`) y corre, como
   `www-data` desde `/`, `php /var/tmp/comprobar-sin-paa/comprobar.php --moodle=/var/www/moodle
   --paquete=/var/tmp/comprobar-sin-paa`. Los nombres, la descripción y la Bienvenida tienen que cuadrar; si falla otra
   cosa que no tiene que ver con «PAA», anótala con su texto (no la arregles).
8. **Lo que ve el alumno:** `moodle/pruebas/pruebas.mjs` con tus cuentas (visitante y alumno). Ninguna página puede fallar
   por «dice «PAA» frente al alumno»; los avisos de «la lección dice «PAA»» van a tu reporte, con la lección. Mira además,
   en 390 y 1366, el Temario, el Historial, la portada de un quiz, Calificaciones y el diagnóstico gratis: que digan
   «Nivel examen» y el curso sin «(PAA)», y que nada se encime. Una foto de antes y una de después de cada uno.
9. **Que nada más cambió:** las pruebas que dejaron las tandas para estos complementos; si algo se rompió por tu cambio,
   regrésalo.

## Qué entregas

1. **Tus ramas** `{{RAMA}}` (dashboard y tema) y `{{RAMA}}-tutor` subidas, con tu reporte copiado a
   `{{COPIA_REPORTE}}` y a lo más 10 fotos de antes y después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; las versiones instaladas y a qué hora).
   - **Lo que cambió para el alumno,** con la evidencia; **Lo que sigue diciendo «PAA»** (lecciones u otro lugar) y de
     qué línea es; **Respaldos** (carpetas de `/root/respaldos/` y el comando para regresar el curso).
   - **Para después:** fusionar el PR #459 del dashboard en `migracion` (el mapa nuevo del curso) y tus dos ramas, y que
     la siguiente tanda salga de tus ramas y no de las de `ux-moodle-4`: si instala desde una rama sin este cambio, el
     sitio vuelve a decir «Nivel PAA».

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo).
- Sube tus dos ramas (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
