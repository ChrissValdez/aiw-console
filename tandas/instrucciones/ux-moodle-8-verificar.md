# Lote ux-moodle-8 · {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-8` (Línea A,
Dashboard): lo que quedó del remate de Moodle. Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es
{{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y scripts), fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias código, ajustes ni contenido.

## Lo que ya pasó

- **El remate (`ux-moodle-7`, 11 dic):** `{{REG7}}/REPORTE-FINAL-7.md` (siete de nueve bien) y `{{REG7}}/v-remate.md`.
- **Los candados (11 dic):** `{{REGC}}/candados.md`.
- **Esta tanda (`ux-moodle-8`):** lo que Chris aprobó el 11 dic, hecho en `{{REGISTRO}}/t-tema.md`.

## Lo que haces

{{TAREA}}

**Lo que Chris aprobó después:** si existe `{{MC}}/_tandas/registro/ux-moodle-8/{{ID}}.extra.md`, léelo: lo que dice
también es tu parte.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas. Nunca `admin` (la cuenta de Chris), y nunca una contraseña equivocada.
  `cuenta-intacta.php antes` y `despues` con cada cuenta tuya.
- **Los candados están prendidos:** lee en `{{REGC}}/candados.md` cómo entran las cuentas de prueba; nunca apagues un
  candado, nunca apruebes un cambio de aparato y no dejes una cuenta bloqueada.
- **En el servidor solo lees:** consultas de solo lectura a la base, registros de nginx y PHP y las páginas pintadas en
  memoria (los scripts de `/root/migracion/ux7-*/` y `ux8-*/`, en una transacción que se deshace). Nada de
  `instalar.sh` ni `purge_caches`.
- **Coli no gasta:** nada de OpenAI ni de voz.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, con las barras de desplazamiento a la vista (REGLAS §7).

## Qué entregas

{{ENTREGA}}

Todo lo que es para Chris, que no es técnico, va en español claro, frases cortas, subtítulos pequeños y una idea por
viñeta, sin contraseñas, correos, teléfonos ni nombres de personas. Las fotos en `{{TRABAJO}}/fotos/`, con el contacto
del pie tapado. Al terminar, `cuenta-intacta.php despues` con cada cuenta, detén Chrome y todo lo que arrancaste, y
cambia el primer renglón a `RESULTADO: LISTO`.
