# Lote ux-moodle-6 · {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-6` (Línea A,
Dashboard): las nueve decisiones que Chris aprobó el 10 dic al cerrar la segunda revisión de Moodle. Tu carpeta es un
worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la
hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y scripts), fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias código, ajustes ni contenido.

## Lo que ya pasó

- **La revisión completa (`ux-moodle-4`, 10 dic):** `{{REG4}}/LISTA-4.md` y `{{REG4}}/REPORTE-FINAL-4.md`.
- **La segunda revisión (`ux-moodle-5`, 10 dic):** siete miradas por personas (`{{REG5}}/e-*.md`), la lista
  `{{REG5}}/LISTA-5.md`, los arreglos y remates, y `{{REG5}}/REPORTE-FINAL-5.md`. Dejó nueve decisiones para Chris
  (`{{REG5}}/REPORTE-PARA-CHRIS-5.md`); Chris aprobó la opción a) de las nueve.
- **Este lote (`ux-moodle-6`):** las nueve decisiones, hechas en `{{REGISTRO}}/d-ruta.md`, `d-alumno.md`, `d-tutor.md`,
  `d-grupos.md` y `d-maestro.md`.

## Lo que haces

{{TAREA}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-6/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas, como hacen las herramientas de `moodle/migracion/herramientas/` y
  `moodle/revision-ux/`. Nunca `admin` (la cuenta de Chris), y nunca una contraseña equivocada. `cuenta-intacta.php
  antes` y `despues` con cada cuenta tuya.
- **En el servidor solo lees:** consultas de solo lectura a la base, registros de nginx y PHP y las páginas pintadas en
  memoria. Nada de `instalar.sh` ni `purge_caches`.
- **Las personas, en memoria:** los scripts de las miradas (`{{REG5}}/<mirada>/`, en el servidor
  `/root/migracion/ux5-<mirada>/`) y los que dejaron los trabajos `d-*` (`/root/migracion/ux6-<trabajo>/`) pintan la
  página dentro de una transacción que se deshace. Nunca guardes datos simulados.
- **Coli no gasta:** nada de OpenAI ni de voz; sus respuestas se contestan en el navegador, como en las herramientas.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, con las barras de desplazamiento a la vista (REGLAS §7).

## Qué entregas

{{ENTREGA}}

Todo lo que es para Chris, que no es técnico, va en español claro, frases cortas, subtítulos pequeños y una idea por
viñeta, sin contraseñas, correos, teléfonos ni nombres de personas. Las fotos en `{{TRABAJO}}/fotos/`, con el contacto
del pie tapado. Al terminar, `cuenta-intacta.php despues` con cada cuenta, detén Chrome y todo lo que arrancaste, y
cambia el primer renglón a `RESULTADO: LISTO`.
