# Lote pruebas-moodle · una sola orden que prueba todo Moodle, sin GitHub Actions

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `pruebas-moodle` (Línea
A, Dashboard; lo administra la Cuenta Chris y lo corre la Cuenta Pato). Tu carpeta es un worktree propio de `{{REPO}}`
en la rama `{{RAMA}}`, que sale de `{{DESDE}}`: la rama `migracion`, idéntica a lo instalado en el sitio (dashboard
0.6.8, tema 0.6.103 y tutor 0.11.1, medido el 15 dic). Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en
UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (salidas de corridas, fotos, scripts sueltos), fuera de git.

## Para qué

Moodle ya tiene muchas pruebas, pero hoy **ninguna corre sola** y están regadas:

- **`moodle/pruebas/pruebas.mjs`** (8 dic): recorre el sitio como visitante, alumno y maestro en 390, 768 táctil, 1024
  táctil y 1366. Corría cada mañana en GitHub Actions; **Actions quedó apagado** (Chris no quiere pagarlo), así que no
  corre desde el 8 dic.
- **La auditoría de conexiones** (`moodle/auditoria-conexiones/`, 6 dic): datos, servidor, punta a punta en una
  transacción que se deshace. También vivía en Actions.
- **Las pruebas del servidor** (`moodle/migracion/herramientas/probar-*.php`, unas 35): cada tanda las corría con su
  propia copia de `correr-probar.mjs` con rutas fijas de su worktree (la última:
  `{{MC}}/_tandas/registro/ux-moodle-8/v-tema/correr-probar.mjs`), y nadie sabe cuáles siguen al día.
- **La guarda `moodle/pruebas/sin-paa.mjs`.**

Desde el 15 dic, la regla del proyecto es que **cada tarea corre las pruebas por su cuenta antes de fusionar**. Para eso
falta **una sola orden** que las corra todas, en orden, contra el sitio real, y diga en una línea si pasa o falla. Eso
haces tú. **No cambias el sitio:** no instalas ningún complemento ni cambias datos; solo escribes pruebas y su
documentación.

## Lo que entregas en el código

1. **`moodle/pruebas/todo.mjs`**, la orden única. `node moodle/pruebas/todo.mjs` desde la raíz del repo, en la PC de
   Chris, sin más argumentos, y que también corra en Linux con una llave ssh del servidor (opciones `--chrome=`,
   `--puppeteer=`, `--sitio=`, `--ip=`, `--salida=`; nada de rutas de un worktree). Corre, en este orden:
   1. **La guarda de archivos:** `sin-paa.mjs` (con el tutor al lado si se le pasa `--tutor=<carpeta>`).
   2. **El servidor sano:** lo de `moodle/auditoria-conexiones/servidor.sh` y `web.sh` que solo lee.
   3. **Las pruebas del servidor:** cada `probar-*` que siga al día, por ssh con `sudo -u www-data php` (como hace
      `correr-probar.mjs`), cada una con su tiempo y su resultado.
   4. **Los datos y la punta a punta:** `datos.php`, `fresco.php` y `punta-a-punta.php` de la auditoría de conexiones
      (solo leen o deshacen su transacción).
   5. **El recorrido del sitio:** `pruebas.mjs` como visitante, alumno y maestro, en los cuatro anchos.
   6. **`cuenta-intacta.php`** antes y después con cada cuenta que usó.

   Deja en `--salida` (por omisión, una carpeta con la fecha fuera del repo) un `RESUMEN.md` que empiece con
   `PASA` o `FALLA`, una tabla de cada parte (pasó, falló, saltada y por qué, minutos) y, si algo falló, qué página,
   qué ancho y qué esperaba. Sale con 0 si todo pasa y con 1 si algo falló dos veces seguidas. Opciones `--solo=` y
   `--sin=` para correr o saltar partes. Meta: **20 minutos o menos** la corrida completa.
2. **Que no se enciman:** antes de empezar, si existe `/root/migracion/.instalando` ocupado (alguien instala), espera
   hasta 30 minutos con `flock` y, si sigue ocupado, sale con «saltada: hay una instalación». Un candado propio en el
   servidor (`/root/migracion/.probando`, con `flock`) para que dos corridas no usen las mismas cuentas a la vez.
3. **Cada prueba vieja, clasificada.** Revisa una por una las `probar-*` (y `.sh`/`.mjs`) de
   `moodle/migracion/herramientas/` y la auditoría de conexiones:
   - **Al día:** entra a `todo.mjs`.
   - **Vieja** (falla porque el sitio cambió a propósito, con una decisión de Chris en un reporte o en REGLAS):
     ponla al día para que compruebe lo correcto de hoy, como hizo `ux-moodle-8` con tres. **Nunca cambies una prueba
     para esconder una falla de verdad del sitio:** si falla por un error real, déjala fallando, y anótalo en tu
     reporte, en «Fallas de verdad», con la página, la evidencia y qué complemento lo arreglaría.
   - **Fuera:** las que gastan (OpenAI, ElevenLabs, cualquier voz o chat de Coli de verdad), las que mandan correo,
     las que escriben datos que no se deshacen y las de una sola vez (de una etapa que ya pasó). No entran; anota por qué.
4. **El diagnóstico a medias del maestro, comprobado.** Una auditoría del 6 dic encontró que el maestro veía «—» en un
   área por temas hasta que el alumno terminaba todos sus temas. La etapa 70 (7 dic, dashboard 0.5.77) lo arregló con
   `maestro::parcial()` («4 de 7 temas · 85» en la ficha, «85» con «4/7» en la lista y en el Excel) y su prueba
   `probar-parcial70.php`. Asegúrate de que esa prueba entre a `todo.mjs` y pase con el sitio de hoy (0.6.8); si falla,
   va a «Fallas de verdad» con su evidencia (no lo arregles tú).
5. **Que la prueba sí ve las fallas:** demuestra con al menos tres descomposturas hechas **solo en memoria o en una
   copia local** (nunca instalando ni cambiando el sitio) que `todo.mjs` las detecta: por ejemplo, una prueba del
   servidor que recibe una cifra cambiada dentro de su transacción, una página local con un texto sin traducir, o un
   selector que ya no existe. Anota cuáles y qué dijo la orden.
6. **La documentación:**
   - `moodle/pruebas/LEEME.md` al día: la orden única primero (cómo se corre, qué revisa, cuánto tarda, cómo leer
     `RESUMEN.md`), qué quedó fuera y por qué, y que los flujos de GitHub Actions están apagados por decisión de Chris
     (no los borres ni los cambies).
   - En `moodle/migracion/REGLAS.md`, una sección corta **«Antes de fusionar: las pruebas»**: todo cambio de Moodle
     (tanda, etapa o hilo) corre `node moodle/pruebas/todo.mjs` después de instalar y antes de fusionar; si dice
     `FALLA` por su cambio, lo arregla o regresa la instalación; si la falla ya estaba antes, la anota. Es lo único que
     cambias de REGLAS.
   - Las copias de `correr-probar.mjs` de las tandas dejan de hacer falta: dilo en el LEEME.

## Las reglas

Lee completo `{{REGLAS}}` y síguelo (secciones 1, 3, 4, 7 y 8; la 5, de instalar, no te toca), con estas diferencias,
que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites, ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo`.
- **Solo cambias:** `moodle/pruebas/`, las pruebas de `moodle/migracion/herramientas/` (`probar-*` y
  `cuenta-intacta.php` si hace falta), `moodle/auditoria-conexiones/` (para que corra desde la PC) y la sección nueva
  de `moodle/migracion/REGLAS.md`. **Nunca** el código de un complemento (`moodle/metodocantu_dashboard/`,
  `moodle/theme_metodocantu/`, el tutor), las hojas `etapa-N.md`, `LEEME.md` de la migración,
  `reportes/pendientes.md`, `correr.ps1` ni `.github/`.
- **No instalas nada ni cambias datos del sitio.** Lo que se escribe en la base va dentro de una transacción que se
  deshace, como ya hacen las pruebas de las tandas. Tus scripts del servidor van en `/root/migracion/pruebas/` (puedes
  dejar ahí lo que `todo.mjs` necesite, copiado desde git en cada corrida).
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Los candados están prendidos:** una sesión a la vez por cuenta, aparato registrado y avisos de actividad. Lee en
  `{{REGC}}/candados.md` cómo entran las cuentas de prueba (las exentas) y respétalo: nunca apagues un candado, nunca
  apruebes un cambio de aparato y no dejes una cuenta bloqueada. Si una cuenta de prueba ya no entra por un candado,
  eso es una falla que se anota, no algo que se apaga.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas en ningún archivo. Nunca `admin` (la cuenta de Chris) ni `alumno.candados`. Coli no
  gasta: nada de OpenAI ni de voz.
- **Sin «PAA» frente al alumno:** el sitio nunca le dice «PAA» al alumno; la guarda y `pruebas.mjs` ya lo revisan, que
  siga así.
- **Si no cabe todo en tu corrida** (unas 2 horas): hazlo en el orden de «Lo que entregas», deja funcionando y probado
  lo que hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Cómo trabajas

1. Lee `{{REGLAS}}`, `moodle/pruebas/LEEME.md`, `moodle/auditoria-conexiones/LEEME.md`, `{{REGC}}/candados.md` y, para
   ver cómo se corrieron las pruebas la última vez, `{{MC}}/_tandas/registro/ux-moodle-8/v-tema.md`.
2. **Corre todo como está hoy** (cada pieza por separado) y anota qué pasa, qué falla y cuánto tarda.
3. **Clasifica** las pruebas viejas y pon al día las que toque.
4. **Escribe `todo.mjs`** y lo que necesite.
5. **Las descomposturas** del punto 5.
6. **Dos corridas completas seguidas** de `node moodle/pruebas/todo.mjs` desde tu carpeta, sin tocar nada entre una y
   otra. Las dos tienen que decir lo mismo: `PASA`, o `FALLA` solo por lo que está en «Fallas de verdad».

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código y tu reporte copiado a `{{COPIA_REPORTE}}`, más el `RESUMEN.md` de tu
   última corrida en `moodle/migracion/reportes/pruebas-moodle-resumen.md`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo: qué revisa la orden, cuánto tarda, cómo
     salieron las dos corridas).
   - **Qué revisa:** cada parte en una viñeta, en palabras de Chris.
   - **Fallas de verdad:** lo que el sitio tiene mal hoy, con su evidencia y qué complemento lo arreglaría.
   - **Lo que quedó fuera** y por qué; **Lo que escogí yo;** **Lo que no alcancé;** **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
