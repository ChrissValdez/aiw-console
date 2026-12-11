# Candados de las cuentas y de Coli · instalar y probar ({{ID}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` (Línea A, Dashboard). Tu carpeta
es un worktree de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de
Monterrey; el servidor va en UTC; mide la hora con `date`). Chris lo aprobó el 10 dic: los candados para que un alumno no
preste ni traspase su cuenta, y los de Coli contra el mal uso. Se suben en cuanto terminan la segunda revisión de Moodle
(`ux-moodle-5`) y las nueve decisiones que Chris aprobó al cerrarla (`ux-moodle-6`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tus ramas y el sitio).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **Primero, antes de todo:** si `{{MC}}/_tandas/registro/ux-moodle-6/v-final.md` no existe o su primer renglón no
  empieza con `RESULTADO: LISTO`, todavía no te toca: no toques git ni el servidor, escribe tu reporte con
  `RESULTADO: DETENIDO — espera a ux-moodle-6` y termina.

## Para qué

Chris, 10 dic: «lo que no quiero es que los alumnos presten su cuenta de Método Cantú a sus amigos (que no pagaron) para
estudiar ellos». El cambio ya está en GitHub y probado en un Moodle 5.3 de prueba; **tú lo llevas al sitio y lo pruebas
ahí**:

1. **Dashboard 0.6.1** (`metodo-cantu-dashboard`, fusionado en `migracion` con los PR #464 y #481; el #481 es la
   revisión de experiencia que se hizo en la nube el 10 dic, con sus arreglos):
   - **Una sola sesión a la vez.** Al entrar en otro aparato se cierra la sesión anterior, y ese aparato ve en la
     entrada «Cerramos tu sesión aquí porque entraste con tu cuenta en otro aparato…».
   - **Dos aparatos de confianza.** Los dos primeros quedan solos (una galleta `MCAPARATO`). El tercero solo ve «Tus
     aparatos» (`/local/metodocantu_dashboard/aparatos.php`): puede reemplazar uno, una vez cada 14 días, o «Pedir
     cambio de aparato», que le llega al administrador.
   - **La revisión de cada noche** (`revisar_cuentas`, 6:15) junta señales y avisa al administrador; nada castiga solo.
   - **«Seguridad de las cuentas»** (Administración del sitio → Informes): solicitudes, casos, uso de Coli y la ficha
     de cada alumno. Solo la ve el administrador o quien tenga `local/metodocantu_dashboard:verseguridad`.
   - **Quién queda fuera:** administradores, maestros (de cualquier curso), quien tenga ese permiso y las cuentas de
     `cuentas_exentas` (`alumno.piloto`, `alumno.prueba1` a `3` y `carga.*`, para que las herramientas sigan igual).
   - **La marca con el nombre** del alumno en cada pantalla (`marca_nombre`) viene **prendida**: Chris la aprobó el
     10 dic («vamos con tu recomendación»). Va tenue y en diagonal; no se puede tocar ni seleccionar.
2. **Tutor 0.11.0** (`metodo-cantu-tutor`, fusionado en `migracion` con el PR #8): un solo chat de Coli a la vez, seis
   dudas por minuto, la etiqueta oculta de cada duda y la moderación gratuita de OpenAI, el aviso a las 3 dudas fuera de
   lugar y la pausa hasta la medianoche a las 6. Las cuentas de la vista previa también pasan por estos candados (en
   modo simulado no se llama a la moderación ni al modelo).
3. **Ajustes del servidor** (`moodle/migracion/servidor/ajustes.php`): apaga los servicios web y la app de Moodle (con
   una llave de la app la cuenta entraba sin sesión ni aparato) y pone `cuentas_exentas`. **La cuenta de prueba**
   `alumno.candados` (`moodle/migracion/servidor/cuentas-prueba.php`, contraseña en `.clave-candados`): la única de
   prueba con candados.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tus repos son tus carpetas:** este worktree y el del tutor, que ya está listo en `{{TRABAJO}}/tutor`, en la rama
  `{{RAMA}}-tutor`, que sale de `origin/migracion` del tutor (el lanzador no deja usar `git worktree`: no crees otro).
  Nunca edites la carpeta de siempre de un repo ni cambies su rama.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}` y
  `git push -u origin {{RAMA}}-tutor`; nunca a `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni
  `rebase`. Las hojas `etapa-N.md`, `LEEME.md` de la migración, `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no
  se editan.
- **Solo esto:** no arreglas nada más, aunque lo veas. Lo demás va a «Para después». Si un candado falla en el sitio,
  no lo arreglas tú: lo apagas (paso 9) y lo anotas con su evidencia.
- **Antes de instalar** cada complemento, lee por ssh su versión en el sitio: tiene que ser la que dejó `ux-moodle-6`
  (la dice `{{REG6}}/REPORTE-FINAL-6.md`, en «Las ramas que hay que fusionar»; lo que ese lote no tocó, como lo dejó
  `ux-moodle-5` en `{{REG5}}/REPORTE-FINAL-5.md`) o una tuya de este trabajo. Si es otra,
  alguien más instaló en medio: no instales, escribe `RESULTADO: DETENIDO — el sitio tiene otra versión de
  <complemento>` y termina.
- **Instala una vez el dashboard y una vez el tutor** (el tema no cambia: no lo instales), cada uno con su versión
  nueva (`$plugin->version` y `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-candados.tgz` (como dice REGLAS §5: una carpeta,
  sin `tests/`) y siempre con el candado: `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh
  <dashboard|tutor> /root/migracion/paquetes/<archivo>.tgz candados-<versión>`. Si una instalación falla o rompe algo,
  regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento, sin imprimirlas.
  `cuenta-intacta.php antes` al empezar y `despues` al terminar con `alumno.prueba2` (`alumno.candados` es nueva y es
  tuya: sus aparatos y sesiones cambian a propósito). Nunca `admin`, y nunca apruebes tú un cambio de aparato.
- **Coli no gasta:** nunca le escribas de verdad a Coli ni le pidas voz; pruébala solo con `alumno.prueba2`, que está en
  la vista previa y recibe respuestas simuladas. No prendas el tutor en ninguna categoría (REGLAS §4).
- **Un solo correo sale del sitio, a propósito:** el de una «Pedir cambio de aparato» de `alumno.candados` (paso 7), que
  le llega al administrador para que Chris vea cómo llega. Nada más: ni otros correos, ni mensajes a personas.
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el tema, el núcleo
  de Moodle, nginx, PHP, la base de datos (salvo consultas de solo lectura) y el cron.

## Cómo trabajas

1. **Lee** `{{REGLAS}}`, `{{REG6}}/REPORTE-FINAL-6.md`, `{{REG5}}/REPORTE-FINAL-5.md` y los PR #464 y #481 del dashboard y #8 del tutor (con `git log` /
   `git show` de `origin/migracion` de cada repo). Del dashboard, lee el principio de
   `moodle/metodocantu_dashboard/classes/local/cuentas.php`, `aparatos.php`, `entradas.php` y `sospechas.php`; del
   tutor, `classes/uso.php`.
2. **Qué está instalado:** por ssh, la versión de cada complemento y de qué rama salió según `REPORTE-FINAL-6.md` (la
   del dashboard, `tanda/ux-moodle-6/d-maestro` o la que diga; la del tutor, `tanda/ux-moodle-6/d-tutor` o la que
   diga); si ese lote no tocó un complemento, según `REPORTE-FINAL-5.md` (si un remate dijo «nada que rematar», cuenta
   la rama anterior).
3. **Junta el código.**
   - **Dashboard,** en tu rama: si la rama instalada del dashboard no está ya en tu rama
     (`git merge-base --is-ancestor <rama instalada> HEAD` falla), `git merge --no-edit` de ella; luego
     `git merge --no-edit origin/migracion`.
   - **Tutor,** en `{{TRABAJO}}/tutor`: `git merge --no-edit` de su rama instalada.
   - **Si chocan,** gana lo de las tandas en todo, salvo lo de los candados, que también entra: en `lang/*` quedan las
     cadenas de los dos lados; en `db/install.xml`, las tablas y campos nuevos de los dos lados; en `settings.php`,
     `db/hooks.php`, `db/events.php`, `db/messages.php`, `db/access.php`, `db/tasks.php`, `lib.php`, `motor.php` y
     `ajax.php`, lo de los dos lados.
   - **`version.php`:** deja la versión más alta y luego súbela tú (dashboard y tutor).
   - **`db/upgrade.php` (importante):** el paso de los candados es `if ($oldversion < 2026121020)` en los dos
     complementos. **Si la versión instalada en el sitio ya es 2026121020 o mayor, ese paso nunca correría y las tablas
     no se crearían:** cámbiale el número (en el `if` y en su `upgrade_plugin_savepoint`) por la versión nueva que
     pusiste en `version.php`, y déjalo como el último paso del archivo.
4. **Antes de instalar:** `php -l` de cada PHP que cambió en la fusión; que `lang/en` y `lang/es_mx` del dashboard
   tengan las mismas llaves (un `php -r` que cargue los dos `$string` y compare); y que
   `node moodle/pruebas/sin-paa.mjs --tutor={{TRABAJO}}/tutor` siga pasando (que la fusión no regrese el «PAA»).
   **La copia de Chris (obligatoria):** Chris pidió sacar él una copia manual del servidor justo antes de instalar los
   candados. Antes del paso 5, mira si existe `{{MC}}/_tandas/registro/candados/COPIA-LISTA.txt` (lo escribe la tarea
   de Moodle cuando Chris avisa que ya hizo la copia). **Si no existe, no instales nada:** haz commit y sube tus dos
   ramas con lo que llevas, anota en tu reporte que los pasos 1 a 4 quedaron hechos y en qué commit, y termina con
   `RESULTADO: DETENIDO — espera la copia manual de Chris`. Cuando te vuelvan a lanzar, sigue desde aquí: comprueba que
   tus ramas siguen igual, que el sitio tiene las mismas versiones que en el paso 2 y que ya existe ese archivo.
5. **Instala** el dashboard y luego el tutor (reglas de arriba) y comprueba la versión de cada uno. Luego, como
   `www-data` desde `/`, `php /var/www/moodle/admin/cli/check_database_schema.php`: no puede salir nada de
   `metodocantu` (si sale algo de otro complemento, anótalo y sigue). Comprueba por consulta de solo lectura que
   existan las tablas `metodocantu_dash_aparato`, `metodocantu_dash_entrada`, `metodocantu_dash_cierre`,
   `metodocantu_dash_solicitud`, `metodocantu_dash_caso`, `metodocantu_ai_usodia` y `metodocantu_ai_freno` (con el
   prefijo del sitio), y el campo `uso` de `metodocantu_ai_platica`.
6. **Ajustes y la cuenta:** copia `ajustes.php` y `cuentas-prueba.php` de tu rama a `/root/migracion/` (scp, dueño
   root, como los demás).
   - `php /root/migracion/ajustes.php --seco`: tiene que proponer solo `core/enablewebservices=0`,
     `core/enablemobilewebservice=0` y, si hiciera falta, `cuentas_exentas` y `marca_nombre=1`. Si propone eso,
     córrelo sin `--seco`. Si propone algo más, no lo corras completo: pon solo esos con
     `--poner=core/enablewebservices=0 --poner=core/enablemobilewebservice=0
     --poner=local_metodocantu_dashboard/marca_nombre=1` y anota lo demás en «Para después».
   - `php /root/migracion/cuentas-prueba.php`: crea `alumno.candados` en el curso PAA (las demás quedan como estaban).
   - **La ciudad aproximada:** como `www-data` desde `/`, `php /var/www/moodle/admin/cli/scheduled_task.php
     --execute='\local_metodocantu_dashboard\task\actualizar_ubicaciones'`. Baja la base gratuita de DB-IP (más
     de 100 MB). Si el servidor no puede bajarla, anótalo y sigue: sin ella los candados funcionan, solo sin ciudad.
7. **Pruébalos en el sitio** con Chrome (REGLAS §7), en navegadores con perfiles separados (cada perfil es un
   «aparato»), y con una foto de cada pantalla. Por cada cosa: qué hiciste, qué pasó y qué vio el alumno.
   - **Dos sesiones:** `alumno.candados` entra en el perfil A y luego en el B. En A, la siguiente página lo manda a la
     entrada con el aviso de la sesión cerrada (aparato y hora). Regresa a A: ahora se cierra la de B.
   - **El tercer aparato:** entra en un perfil C. Solo ve «Tus aparatos», con los dos de antes (primero el que menos
     usa). Intenta abrir el Resumen, una lección y Preferencias: todo lo regresa a «Tus aparatos». Reemplaza el de B:
     C entra a su Resumen, la sesión de A se cierra (una sola sesión) y B, si vuelve a entrar, ya es un aparato
     nuevo.
   - **El cambio cada 14 días:** entra en un perfil D. Ahora dice que ya cambió y cuándo podrá otra vez. Pulsa una vez
     «Pedir cambio de aparato» con un motivo corto («Prueba de los candados, no aprobar»). La solicitud queda esperando
     a Chris: **no la apruebes ni la rechaces**.
   - **Coli, con `alumno.prueba2`** (exenta de los candados de la cuenta, no de los de Coli): abre Coli en tres
     pestañas (por ejemplo, tres lecciones) y manda una duda en las tres al mismo tiempo (desde la consola, tres
     `fetch` a la vez con lo que manda la pantalla, o lo más cerca que puedas). Anota cuántas contestaron y qué vieron
     las demás. Luego siete dudas seguidas en menos de un minuto: la séptima tiene que decir que espere. Si en modo
     simulado no logras que choquen, dilo: las pruebas automáticas del PR #8 lo cubren.
   - **La revisión de la noche:** como `www-data` desde `/`, `php /var/www/moodle/admin/cli/scheduled_task.php
     --execute='\local_metodocantu_dashboard\task\revisar_cuentas'`. Puede mandarle al administrador el aviso de la
     mañana; es el mismo que mandaría el cron esa noche. Con consultas de solo lectura, anota qué caso salió para
     `alumno.candados` (nivel y señales) y qué aparatos y solicitudes tiene.
   - **Que los demás siguen igual:** `alumno.piloto` entra en dos perfiles a la vez y ninguno se cierra; `maestro.piloto`
     igual. Corre `moodle/pruebas/pruebas.mjs` con tus cuentas: ninguna página puede fallar por los candados.
8. **La revisión de experiencia en el sitio real** (Chris, 10 dic: «cómo se le avisa al alumno, cómo configura el
   alumno y cómo le llega al admin»). La revisión completa ya se hizo en un Moodle de prueba y se arregló con el PR
   #481; tú compruebas que en el sitio real se vea igual de bien, con una foto en 390 y otra en 1366 de cada cosa:
   - **El alumno se entera:** el aviso de la sesión cerrada en la entrada; «Este aparato es nuevo para tu cuenta» con
     la frase de lo que pasa al cambiar **arriba** de los botones; «Ya cambiaste…» con el formulario (dice qué aparato
     deja su lugar); y «Ya pediste el cambio para <aparato>…» después de pedirlo.
   - **El alumno maneja sus aparatos:** «Tus aparatos» desde el menú de su cuenta, con la regla y cómo cambiar de
     celular.
   - **La marca con el nombre** en el Resumen, una lección, la portada de un quiz y Calificaciones (con
     `alumno.candados`): que se lea tenue, que no tape botones ni texto y que se pueda tocar todo debajo de ella. Si
     estorba en algún lugar, apágala con `--poner=local_metodocantu_dashboard/marca_nombre=0` y anótalo con su foto.
   - **Coli frena** (con `alumno.prueba2`, del paso 7): el mensaje de «muy rápido» y, si lo lograste, el de «otro chat»;
     que se lean completos en la pantalla de Coli, en 390 y 1366.
   - **Lo que le llega al administrador:** tú no entras como administrador, así que compruébalo con una consulta de solo
     lectura a la tabla `notifications` (asunto y texto, sin correos ni nombres en tu reporte): que se haya mandado el
     aviso de la solicitud del paso 7 y, si corriste la revisión de la noche, el aviso de la mañana, los dos en español.
   - Que nada se encime ni se salga de la pantalla, que todo esté en español y de tú, y que los botones midan al menos
     44 px de alto en el celular.
9. **Si algo sale mal en el sitio** (un alumno que no es de prueba queda fuera, una página falla, Coli deja de
   contestar), apágalo sin desinstalar: `php /root/migracion/ajustes.php --poner=local_metodocantu_dashboard/sesion_unica=0
   --poner=local_metodocantu_dashboard/aparatos=0` (y, si es Coli, `--poner=local_metodocantu_ai_chat/un_chat=0`), y
   anótalo con su evidencia. Si ni así se arregla, regresa con `volver.sh` (primero `--seco`).

## Qué entregas

1. **Tus ramas** `{{RAMA}}` (dashboard) y `{{RAMA}}-tutor` subidas, con tu reporte copiado a `{{COPIA_REPORTE}}` y a lo
   más 20 fotos en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; las versiones instaladas y a qué hora).
   - **Lo que probaste en el sitio,** una viñeta por prueba del paso 7, con «Bien», «A medias» o «No quedó» y su foto.
   - **La experiencia en el sitio real** (paso 8), una viñeta por punto, con su foto.
   - **Lo que te toca a ti, Chris:** la solicitud de `alumno.candados` que espera en Administración del sitio →
     Informes → Seguridad de las cuentas (apruébala o recházala con un clic para verlo funcionar).
   - **Respaldos** (carpetas de `/root/respaldos/`) y cómo se apaga cada candado (paso 9).
   - **Para después:** fusionar tus dos ramas, y que la siguiente tanda salga de ellas: si instala desde una rama sin
     este cambio, el sitio pierde los candados (y sus tablas quedan sin uso).

## Al terminar

- `cuenta-intacta.php despues` con `alumno.prueba2`.
- Cierra la sesión de `alumno.candados` en todos tus perfiles y borra los perfiles de Chrome que creaste.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo).
- Sube tus dos ramas (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
