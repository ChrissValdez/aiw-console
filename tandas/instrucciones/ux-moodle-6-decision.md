# Lote ux-moodle-6 · las decisiones de Chris de la segunda revisión: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-6` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: ya trae todo
lo que las tandas anteriores instalaron en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC;
mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.

## Para qué

El 10 dic, la segunda revisión de Moodle (`ux-moodle-5`) siguió a siete personas a lo largo del curso y dejó nueve
decisiones para Chris (`{{REG5}}/REPORTE-PARA-CHRIS-5.md`, «Lo que necesita tu decisión»). **Chris aprobó la opción a)
de las nueve el 10 dic a las 21:18 UTC («tus recomendaciones»).** Ya no son preguntas: son lo que el producto hace desde
hoy. Su detalle técnico (qué pasa hoy, en qué archivo y renglón, la evidencia y la opción a) está en la sección
«Decisiones de Chris» de `{{REG5}}/LISTA-5.md`. Las fotos están en `{{REG5}}/<mirada>/fotos/`.

**Lo que te toca:** {{DECISIONES}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-6/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte, con la misma prioridad que lo de arriba.

Otros trabajos de este lote hacen las demás, en este orden: `d-ruta` (dashboard: la recta final, el que se atora y el
diagnóstico repetido) → `d-alumno` (dashboard: «Dominado» con 80, la franja del que regresa y las chicas del alumno) →
`d-tutor` (Coli) y `d-grupos` (dashboard: los grupos grandes) → `d-maestro` (dashboard: las alertas de la maestra y los
mensajes) → `v-final` (verifica todo). Lee los reportes de los que ya terminaron (`{{REGISTRO}}/d-*.md`): lo que te
dejaron en «Para el siguiente» es parte de tu trabajo.

## Dónde está el código de hoy

- **Tu complemento:** tu rama ya lo trae. `{{REG5}}/REPORTE-FINAL-5.md` dice qué quedó instalado de la segunda revisión
  y qué sigue abierto (y en «Las ramas que hay que fusionar», de qué rama salió cada complemento).
- **Los otros complementos:** léelos con `git show <rama>:<ruta>` o `git grep <texto> <rama>`, sin cambiar de rama ninguna
  carpeta. El tema está en la rama `tanda/ux-moodle-5/m-tema` del dashboard; el tutor, en
  `tanda/ux-moodle-6/d-tutor` (si ya existe) o `tanda/ux-moodle-5/m-tutor` de `{{MC}}/metodo-cantu-tutor`; el dashboard
  más nuevo, en la rama del trabajo `d-*` que terminó antes que tú. El prototipo está en `prototipo/` del dashboard.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle` o `{{MC}}/moodle-503`).
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Sin «PAA» frente al alumno:** el sitio nunca le dice «PAA» al alumno (para él es «el examen»). Antes de instalar,
  `node moodle/pruebas/sin-paa.mjs` tiene que pasar (en el tutor, desde el dashboard con `--tutor=<tu carpeta>`).
- **Solo tu complemento:** {{SOLO}}. Si una parte de tu decisión vive en otro complemento: si es de Coli y `d-tutor`
  corre después de ti, deja listo el dato que necesita (en qué función, campo o `window.MC_DATOS` lo encuentra) y
  descríbelo en «Para el siguiente»; si no, va a «Para después» con el porqué.
- **Lo que Chris aprobó es regla,** aunque `REGLAS.md` de tu rama todavía no lo diga: la opción a) de las nueve
  decisiones de `REPORTE-PARA-CHRIS-5.md`, y antes las diez de `{{REG4}}/REPORTE-FINAL-4.md` y las diez de
  `{{REG1}}/REPORTE-PARA-CHRIS.md`. Los detalles que la opción no dice (un texto, un color, un número) los escoges tú
  con el prototipo, los patrones del sitio y REGLAS, y los anotas en «Lo que escogí yo». No te detengas por eso.
- **Cambios en el sitio que no son código** (ajustes, permisos de un rol, la calificación para aprobar de los quizzes):
  con un script que anota el valor anterior de cada cosa y el comando para regresarla, corrido con el candado
  (`flock -w 1800 /root/migracion/.instalando …`) y con `respaldar.sh` antes. Escríbelos en «Respaldos». El curso no se
  rehace.
- **Tablas nuevas:** en `db/install.xml` y su paso en `db/upgrade.php` con la versión nueva que pongas en `version.php`,
  como el último paso del archivo.
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento: tiene que ser {{BASE_VERSION}} o
  una tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (dos o tres en todo el trabajo), cada una con su versión nueva (`$plugin->version` y
  `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-ux6-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh {{INSTALA}} /root/migracion/paquetes/<archivo>.tgz ux6-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas en ningún archivo. `cuenta-intacta.php antes` al empezar y `despues` al terminar con
  cada una. Nunca `admin` (la cuenta de Chris). Coli no gasta: nada de OpenAI ni de voz (REGLAS §4); sus respuestas se
  contestan en el navegador, como en las herramientas.
- **Las personas, en memoria:** para ver a Beto atorado, a Carla que regresa, a Ana a 12 días de su examen o un grupo de
  300, usa los scripts de las miradas de la segunda revisión (`{{REG5}}/<mirada>/` y en el servidor
  `/root/migracion/ux5-<mirada>/`) y de `{{REG3}}/v-final/`: el servidor arma la página dentro de una transacción de la
  base que se deshace. Nunca guardes datos simulados ni crees usuarios, cursos o grupos de verdad. Tus scripts del
  servidor van en `/root/migracion/ux6-{{ID}}/`.
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli dentro de la lección, el banco, la
  landing, el núcleo de Moodle y Boost, nginx y PHP.
- **Si no cabe todo en tu corrida** (unas 3 a 4 horas): hazlo en el orden de tu lista, deja funcionando y probado lo que
  hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Cómo trabajas

1. Lee `REGLAS.md`, tu parte de «Decisiones de Chris» en `LISTA-5.md` (con sus fotos), el reporte de cada mirada de
   donde viene, `REPORTE-FINAL-5.md` y los reportes `d-*` que ya terminaron.
2. **Mide «antes»** cada decisión en el sitio, con la persona y el ancho de su evidencia (390 y 1366).
3. **Hazlo** en el orden de tu lista. Cada regla nueva (cuándo alguien está atorado, cuándo empieza la recta final,
   cuándo regresó, a quién le sale una alerta) va en una función con su prueba automática junto a las que ya tiene el
   complemento, con casos en el borde (el día exacto, el intento exacto).
4. **Instala** (pocas veces, con el candado) y **mide «después»**: foto antes y después lado a lado, que no brinque
   (CLS) y que no suba ningún aviso de axe; si tocas algo que pesa, su tiempo en celular con red lenta.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas y las pruebas que dejaron
   las tandas anteriores para tu complemento. Si algo se rompió por tu cambio, arréglalo o regresa esa instalación.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 16 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora).
   - **Lo que hice:** cada decisión, qué cambia para el alumno o la maestra, y la evidencia (foto de antes y después).
   - **Lo que escogí yo;** **Lo que no alcancé,** con el porqué; **Para el siguiente** (lo que dejas listo para otro
     trabajo de este lote); **Respaldos** (las carpetas de `/root/respaldos/` y los comandos para regresar cada ajuste);
     **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
