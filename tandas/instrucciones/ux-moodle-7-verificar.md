# Lote ux-moodle-7 · {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-7` (Línea A,
Dashboard): el remate de las decisiones de Chris en Moodle. Tu carpeta es un worktree de `{{REPO}}` en la rama
`{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y scripts), fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias código, ajustes ni contenido.

## Lo que ya pasó

- **La segunda revisión (`ux-moodle-5`, 10 dic):** `{{REG5}}/REPORTE-FINAL-5.md`.
- **Las nueve decisiones (`ux-moodle-6` y `ux-moodle-6b`, 10 y 11 dic):** `{{REG6}}/REPORTE-FINAL-6.md` (cinco bien,
  cuatro a medias) y `{{MC}}/_tandas/registro/ux-moodle-6b/d-tema.md`.
- **Los candados (11 dic):** `{{REGC}}/candados.md`.
- **Este remate (`ux-moodle-7`):** lo que Chris contestó el 11 dic, hecho en `{{REGISTRO}}/r-alumno.md` y
  `{{REGISTRO}}/r-maestro.md`.

## Lo que haces

{{TAREA}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-7/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas. Nunca `admin` (la cuenta de Chris), y nunca una contraseña equivocada.
  `cuenta-intacta.php antes` y `despues` con cada cuenta tuya.
- **Los candados están prendidos:** lee en `{{REGC}}/candados.md` cómo entran las cuentas de prueba; nunca apagues un
  candado, nunca apruebes un cambio de aparato y no dejes una cuenta bloqueada.
- **En el servidor solo lees:** consultas de solo lectura a la base, registros de nginx y PHP y las páginas pintadas en
  memoria (los scripts de `/root/migracion/ux5-*/`, `ux6-*/` y `ux7-*/`, en una transacción que se deshace). Nada de
  `instalar.sh` ni `purge_caches`.
- **Coli no gasta:** nada de OpenAI ni de voz; sus respuestas se contestan en el navegador, como en las herramientas.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, con las barras de desplazamiento a la vista (REGLAS §7).

## Qué entregas

{{ENTREGA}}

Todo lo que es para Chris, que no es técnico, va en español claro, frases cortas, subtítulos pequeños y una idea por
viñeta, sin contraseñas, correos, teléfonos ni nombres de personas. Las fotos en `{{TRABAJO}}/fotos/`, con el contacto
del pie tapado. Al terminar, `cuenta-intacta.php despues` con cada cuenta, detén Chrome y todo lo que arrancaste, y
cambia el primer renglón a `RESULTADO: LISTO`.
