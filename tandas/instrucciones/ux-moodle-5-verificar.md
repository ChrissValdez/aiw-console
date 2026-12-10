# Lote ux-moodle-5 · {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-5` (Línea A,
Dashboard), la segunda revisión de Moodle, con otro ángulo, que Chris pidió el 10 dic. Tu carpeta es un worktree de `{{REPO}}` en la
rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y scripts), fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias código, ajustes ni contenido.

## Lo que ya pasó

- **Tanda 1 (`ux-moodle`, 9 dic):** recorridos, la lista `{{REG1}}/LISTA.md`, los arreglos `{{REG1}}/f-*.md` y su
  verificación `{{REG1}}/verificar.md`.
- **Tanda 2 (`ux-moodle-2` y `ux-moodle-3`, 9 y 10 dic):** las diez decisiones de Chris
  (`{{REG1}}/REPORTE-PARA-CHRIS.md`), hechas en `{{REG2}}/d-datos.md`, `{{REG3}}/d-tema.md`, `{{REG2}}/d-tutor.md` y
  `{{REG2}}/d-pantallas.md`, con la verificación `{{REG3}}/v-final.md`.
- **La revisión completa (`ux-moodle-4`, 10 dic):** diez recorridos página por página, la lista `{{REG4}}/LISTA-4.md`, los
  arreglos y remates, y el reporte final `{{REG4}}/REPORTE-FINAL-4.md`.
- **Sin «PAA» (`ux-moodle-5/sin-paa`, 10 dic):** el sitio dejó de decirle «PAA» al alumno (`{{REG5}}/sin-paa.md`); si una
  página del alumno lo dice, es un hallazgo.
- **Esta segunda revisión (`ux-moodle-5`, 10 dic):** siete miradas por personas y escenarios (`{{REG5}}/e-*.md`), la
  lista `{{REG5}}/LISTA-5.md` con el reporte `{{REG5}}/REPORTE-PARA-CHRIS-5.md`, y los arreglos `{{REG5}}/k-*.md`{{MAS}}.

## Lo que haces

{{TAREA}}

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas, como hacen las herramientas de `moodle/migracion/herramientas/` y `moodle/revision-ux/`. Nunca
  `admin` (la cuenta de Chris), y nunca una contraseña equivocada. `cuenta-intacta.php antes` y `despues` con cada
  cuenta tuya.
- **En el servidor solo lees:** consultas de solo lectura a la base, registros de nginx y PHP y las páginas pintadas por
  `/opt/piloto/foto-*.php`. Nada de `instalar.sh` ni `purge_caches`.
- **Coli no gasta:** nada de OpenAI ni de voz; sus respuestas se contestan en el navegador, como en las herramientas.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, con las barras de desplazamiento a la vista (REGLAS §7).
- **Las herramientas:** `moodle/revision-ux/`, `moodle/pruebas/pruebas.mjs`, `moodle/migracion/herramientas/` y los
  scripts que dejaron los trabajos de las tandas en sus carpetas del registro. Úsalos antes de escribir otros.

## Qué entregas

{{ENTREGA}}

Todo lo que es para Chris, que no es técnico, va en español claro, frases cortas, subtítulos pequeños y una idea por
viñeta, sin contraseñas, correos, teléfonos ni nombres de personas. Las fotos en `{{TRABAJO}}/fotos/`, con el contacto
del pie tapado. Al terminar, `cuenta-intacta.php despues` con cada cuenta, detén Chrome y todo lo que arrancaste, y
cambia el primer renglón a `RESULTADO: LISTO`.
