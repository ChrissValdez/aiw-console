# Lote ux-moodle-2 · las decisiones de Chris en Moodle: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-2` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: ya trae los
arreglos de la tanda anterior que están instalados en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor
va en UTC; mide la hora con `date`, no la adivines).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.

## Para qué

El lote `ux-moodle` recorrió Moodle como alumno y como maestro, juntó lo encontrado en `{{REG1}}/LISTA.md` y arregló lo
que no necesitaba a Chris (los reportes de los arreglos están en `{{REG1}}/f-*.md`; la verificación, en
`{{REG1}}/verificar.md`). Diez cosas sí necesitaban su decisión (`{{REG1}}/REPORTE-PARA-CHRIS.md` y la sección
«Decisiones de Chris» de `LISTA.md`, con sus fotos). **Chris contestó «sí a todas» el 10 dic a las 01:37 UTC:** se hace
la opción recomendada de cada una, tal como está escrita ahí. Tú haces las que viven en tu complemento:

{{DECISIONES}}

**Después, si te alcanza:** {{PENDIENTES}}

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8), con estas
diferencias, que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle` o `{{MC}}/moodle-503`).
  Las herramientas de `moodle/migracion/herramientas/` y `moodle/revision-ux/` del dashboard ya traen las rutas
  completas; los trabajos de la tanda anterior dejaron más en `{{REG1}}/<trabajo>/`.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Solo tu complemento:** {{SOLO}}. Si una decisión pide un cambio en otro complemento, haz tu parte y anota la otra
  en «Para después» con el porqué (los demás trabajos de este lote tienen su propia parte de cada decisión).
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento: tiene que ser {{BASE_VERSION}} o una
  tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales, escribe
  `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (dos o tres en todo el trabajo), cada una con su versión nueva (`$plugin->version` y
  `release`, REGLAS §5.4), el paquete con `git archive` de un commit a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh {{INSTALA}} /root/migracion/paquetes/<archivo>.tgz ux2-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Datos guardados:** si una decisión cambia cómo se calcula algo que ya está guardado (por ejemplo, lo dominado),
  recalcúlalo con el camino que el complemento ya tenga (una tarea, un script del repo que se pueda correr dos veces),
  después del respaldo de `instalar.sh`, y compara antes y después en las cuentas de prueba. Hoy no hay alumnos reales.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas. `cuenta-intacta.php antes` al empezar y `despues` al terminar con cada una (si enviaste intentos,
  no corras `despues` en esa cuenta: anota qué cambió). Nunca `admin` (la cuenta de Chris). Coli no gasta: nada de
  OpenAI ni de voz (REGLAS §4).
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx, PHP y el curso PAA (no se rehace).

## Cómo trabajas

1. Lee `REGLAS.md`, la sección «Decisiones de Chris» de `LISTA.md` y, de cada decisión tuya, el reporte del recorrido
   que la encontró (con su foto) y lo que hizo el arreglo de la tanda anterior en tu complemento.
2. **Mide «antes»** cada decisión en el sitio, con la cuenta y el ancho de su foto.
3. **Hazla** con la opción recomendada. Si al hacerla ves que la recomendación tal como está escrita no se puede, haz lo
   más cercano que respete su intención y explícalo con la evidencia. Si eso cambiaría lo que Chris aprobó, no lo hagas:
   déjalo en «Para Chris» con las opciones.
4. **Instala** (pocas veces, con el candado) y **mide «después»**: foto antes y después lado a lado, la medida, que no
   brinque (CLS) y que no suba ningún aviso de axe. Para lo que cambia datos, una tabla de antes y después por cuenta.
5. **Que nada más cambió:** corre `moodle/pruebas/pruebas.mjs` contra el sitio con tus cuentas y las pruebas que dejó la
   tanda anterior para tu complemento. Si algo se rompió por tu cambio, arréglalo o regresa esa instalación.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 16 fotos de antes y
   después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora).
   - **Lo que cambió:** cada decisión con su número (D-01…), qué ve ahora el alumno o el maestro, y la evidencia.
   - **Lo pendiente que también hice** y **lo que no hice,** con el porqué.
   - **Para Chris:** lo que de verdad necesite una decisión nueva (lo menos posible), con opciones y recomendación.
   - **Respaldos:** las carpetas que dejó `instalar.sh` en `/root/respaldos/`.
   - **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya (salvo la excepción de arriba).
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
