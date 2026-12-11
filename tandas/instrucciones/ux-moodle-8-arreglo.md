# Lote ux-moodle-8 · lo que quedó del remate de Moodle: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-8` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: la rama
`migracion` del 11 dic, que ya trae, idéntico a lo instalado en el sitio, el dashboard 0.6.7 y el tema 0.6.101. Hoy es
{{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.

## Para qué

El 11 dic, el remate de Moodle (`ux-moodle-7`) dejó siete de nueve puntos bien. Lo que falta es casi todo del tema, que
ese lote no tocaba: `{{REG7}}/REPORTE-FINAL-7.md` («Lo que sigue abierto», «Lo que necesita tu decisión» y «Para
después»). **Chris aprobó hacerlo ya, en esta tanda chica** (11 dic). No son preguntas:

{{DECISIONES}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-8/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte, con la misma prioridad que lo de arriba.

Después de ti, `v-tema` verifica todo en el sitio y escribe el reporte para Chris.

## Dónde está el código de hoy

- **El tema y el dashboard están en tu rama** (`moodle/theme_metodocantu/` y `moodle/metodocantu_dashboard/`).
- **Lo que el dashboard ya le pasa al tema** está descrito en «Para el siguiente» y «Para después» de
  `{{REG7}}/r-alumno.md`, y en `{{REG7}}/v-remate.md`: el gancho `hooks::errores_frecuentes()` (llama a
  `poner_errores(array $porslot)` del gancho `quiz_del_alumno` del tema si existe) y `hooks::vara_de_antes`.
- **El tutor** (Coli) está en `migracion` de `{{MC}}/metodo-cantu-tutor`; léelo con `git show`/`git grep` si hace
  falta, sin cambiar de rama esa carpeta. No lo tocas.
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
- **Solo estos complementos:** {{SOLO}}. Si una parte vive en otro, va a «Para después» con el porqué.
- **Lo que Chris aprobó es regla,** aunque `REGLAS.md` de tu rama todavía no lo diga: lo de arriba, las decisiones de
  los lotes 5, 6 y 7 y las anteriores. Los detalles que no estén dichos (un texto, un color, un número) los escoges tú
  con el prototipo (`prototipo/`), los patrones del sitio y REGLAS, y los anotas en «Lo que escogí yo». No te detengas
  por eso.
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de cada complemento: tiene que ser {{BASE_VERSION}} o
  una tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (una por complemento, dos a lo mucho), cada una con su versión nueva (`$plugin->version` y
  `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-ux8-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh <tema|dashboard> /root/migracion/paquetes/<archivo>.tgz ux8-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas en ningún archivo (tampoco en tu carpeta de trabajo). `cuenta-intacta.php antes` al
  empezar y `despues` al terminar con cada una. Nunca `admin` (la cuenta de Chris). Coli no gasta: nada de OpenAI ni de
  voz (REGLAS §4).
- **Las personas, en memoria:** para ver una pregunta con 19 y con 20 respuestas, o un intento aprobado con la vara de
  antes, usa los scripts que dejó el lote 7 (`{{REG7}}/<trabajo>/` y en el servidor `/root/migracion/ux7-*/`): el
  servidor arma la página dentro de una transacción de la base que se deshace. Nunca guardes datos simulados. Tus
  scripts del servidor van en `/root/migracion/ux8-{{ID}}/`.
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx y PHP.
- **Si no cabe todo en tu corrida** (unas 2 horas): hazlo en el orden de tu lista, deja funcionando y probado lo que
  hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Cómo trabajas

1. Lee `REGLAS.md`, `{{REG7}}/REPORTE-FINAL-7.md`, `{{REG7}}/r-alumno.md`, `{{REG7}}/v-remate.md` y
   `{{REGC}}/candados.md`.
2. **Mide «antes»** cada punto en el sitio, a 390 y a 1366.
3. **Hazlo** en el orden de tu lista. Cada regla nueva va en una función con su prueba automática, con casos en el borde
   (19 y 20 respuestas, la opción que el alumno eligió y la que no).
4. **Instala** y **mide «después»**: foto antes y después lado a lado, que no brinque (CLS) y que no suba ningún aviso de
   axe.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas y las pruebas que dejaron
   las tandas (`correr-probar.mjs`, como en `{{REG7}}/v-remate.md`). Si algo se rompió por tu cambio, arréglalo o
   regresa esa instalación.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 10 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; las versiones instaladas y a qué hora).
   - **Lo que hice:** cada punto, qué cambia para el alumno o la maestra, y la evidencia (foto de antes y después).
   - **Lo que escogí yo;** **Lo que no alcancé,** con el porqué; **Para el siguiente;** **Respaldos;** **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
