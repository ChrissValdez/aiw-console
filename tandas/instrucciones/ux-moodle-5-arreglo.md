# Lote ux-moodle-5 · arreglos de la segunda revisión de Moodle: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-5` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: ya trae lo
de las tandas anteriores que está instalado en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en
UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.
- **Tu parte de la lista:** {{LISTA}} Cada punto trae su evidencia (con la ruta de su foto) y de dónde viene.
- **Dónde está el código de hoy:** las tandas instalan desde sus ramas, que todavía no están en `main`. El tema y el
  dashboard de hoy están en `tanda/ux-moodle-5/sin-paa` (o en `tanda/ux-moodle-5/k-tema` y `tanda/ux-moodle-5/k-maestro`,
  si ya existen) y el tutor en `tanda/ux-moodle-5/sin-paa-tutor` (o `tanda/ux-moodle-5/k-tutor`) de `{{MC}}/metodo-cantu-tutor`. Tu rama ya sale de la de tu complemento; las otras
  léelas con `git show <rama>:<ruta>`, sin cambiar de rama ninguna carpeta.

## Para qué

El 9 y el 10 dic, tres revisiones recorrieron Moodle página por página y arreglaron lo que encontraron. Chris pidió
después una segunda revisión con otro ángulo: siete miradas vieron el sitio desde personas concretas (el alumno que va
bien, el que se atora, el que regresa, el del celular lento, el maestro con su grupo), intentaron romperlo y lo
revisaron con ojos de experta en aprendizaje, y sus hallazgos se juntaron en una lista. **Tú arreglas, instalas y compruebas en el sitio lo de tu parte: {{QUE}}.** A la vez corren otros
arreglos, cada uno en su complemento y su rama.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle` o `{{MC}}/moodle-503`).
  Las herramientas de `moodle/migracion/herramientas/` y `moodle/revision-ux/` del dashboard ya traen las rutas
  completas, y los trabajos de las tandas anteriores dejaron más en sus carpetas de `{{REG1}}`, `{{REG2}}` y `{{REG3}}`.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Sin «PAA» frente al alumno:** desde el 10 dic el sitio nunca le dice «PAA» al alumno (para él es «el examen»;
  `aiw-console/context/metodo-cantu/REGLAS.md` §10). Antes de instalar, `node moodle/pruebas/sin-paa.mjs` tiene que
  pasar, y nunca instales desde una rama que no traiga ese cambio (las de `ux-moodle-4` no lo traen).
- **Solo tu complemento:** {{SOLO}}. Si un punto necesita otro complemento, haz tu parte y anota la otra en «Para
  después» con el porqué.
- **Lo que Chris ya aprobó es regla, aunque `REGLAS.md` de tu rama todavía no lo diga:** las diez decisiones de
  `{{REG4}}/REPORTE-FINAL-4.md` con la opción recomendada («sí a todas», 10 dic, 18:03 UTC; los puntos `D4-*` de la
  lista), el examen sin pie (la pregunta y «Antes de enviar») y el ícono de WhatsApp del pie como dibujo propio. Si tu
  parte cambia permisos de un rol del sitio, hazlo con un script que anote el valor anterior de cada permiso y el comando
  para regresarlo, y escríbelos en «Respaldos».
- **Lo que pide gusto o una decisión nueva no lo tomas:** va a «Para Chris», con dos o tres opciones y la que
  recomiendas. Las diez decisiones que Chris ya aprobó (`{{REG1}}/REPORTE-PARA-CHRIS.md`) no se vuelven a preguntar.
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento: tiene que ser {{BASE_VERSION}} o una
  tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (dos o tres en todo el trabajo), cada una con su versión nueva (`$plugin->version` y
  `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-ux4-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh {{INSTALA}} /root/migracion/paquetes/<archivo>.tgz ux4-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas. `cuenta-intacta.php antes` al empezar y `despues` al terminar con cada una (si enviaste intentos, no
  corras `despues` en esa cuenta: anota qué cambió). Nunca `admin` (la cuenta de Chris). Coli no gasta: nada de OpenAI
  ni de voz (REGLAS §4).
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx, PHP y el curso PAA (no se rehace).

## Cómo trabajas

1. Lee `REGLAS.md`, tu parte de la lista y, de cada punto, el reporte de donde viene (con su foto).
2. **Mide «antes»** cada punto en el sitio, con la cuenta y el ancho que dice la lista. Si ya no pasa, dilo con la
   evidencia y no lo toques.
3. **Arregla** en el orden de la lista y prueba lo que puedas antes de instalar (la vitrina del tema, o el CSS nuevo
   puesto solo en el navegador de prueba, como hizo la etapa 84).
4. **Instala** (pocas veces, con el candado) y **mide «después»**: foto antes y después lado a lado, la medida, que no
   brinque (CLS) y que no suba ningún aviso de axe. Si tu parte hace más ligera una página, mide su peso y su tiempo
   antes y después, en celular con red lenta.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas y las pruebas que dejaron
   las tandas anteriores para tu complemento. Si algo se rompió por tu cambio, arréglalo o regresa esa instalación.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 16 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora).
   - **Lo que arreglé:** cada punto con su código, qué cambió para el alumno o el maestro, y la evidencia.
   - **Lo que no arreglé,** con el porqué; **Para Chris**; **Respaldos** (las carpetas de `/root/respaldos/`);
     **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya (salvo la excepción de arriba).
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
