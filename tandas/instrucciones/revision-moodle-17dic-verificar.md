# Lote revision-moodle-17dic · verificar los arreglos y el reporte final para Chris

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `revision-moodle-17dic`
(Línea A, Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`, que sale de la rama de
`arreglo-sitio`. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y scripts), fuera de git. No haces commit ni push.
- **Solo miras:** no instalas, no cambias código, ajustes ni contenido.

## Lo que ya pasó esta noche

- **`sembrar`** armó el corpus y le sembró errores: `{{REG}}/sembrar.md`; la clave, en `{{CLAVE}}/clave.json`.
- **`rev-opus` y `rev-fable`** revisaron a ciegas: `{{REG}}/rev-opus.md` y `{{REG}}/rev-fable.md`.
- **El `juez`** midió a los dos (`{{REG}}/MEDICION.md`), armó la lista (`{{REG}}/LISTA.md`) y lo que decide Chris
  (`{{REG}}/PARA-CHRIS.md`).
- **`arreglo-sitio` y `arreglo-coli`** (Fable) arreglaron e instalaron: `{{REG}}/arreglo-sitio.md` y
  `{{REG}}/arreglo-coli.md`, con sus ramas.
- **El gasto** de cada trabajo está en `{{REG}}/costos.csv`.

## Lo que haces

1. **Cada punto de la lista que se dio por arreglado:** compruébalo en el sitio, a 390 y a 1366, con la persona y el
   momento de su evidencia (o desde afuera, si es de seguridad: la petición sin sesión o sin `sesskey` falla). Dale uno
   de tres estados: **bien**, **a medias** o **sigue igual**, con foto o con lo que contestó el sitio.
2. **Que no se rompió nada:** corre `node moodle/pruebas/todo.mjs` desde tu carpeta. Tiene que decir `PASA`. Si dice
   `FALLA`, di qué, dónde y si viene de esta noche o ya estaba (compáralo con la corrida del `juez`). Si dice `SALTADA`,
   espera y córrela otra vez.
3. **Lo instalado es lo de las ramas:** lee por ssh la versión de los tres complementos y compárala con la de las ramas
   `tanda/revision-moodle-17dic/arreglo-sitio` (de este repo) y `tanda/revision-moodle-17dic/arreglo-coli` (de
   `{{MC}}/metodo-cantu-tutor`, con `git -C … show`, sin cambiar de rama esa carpeta).
4. **Ningún error sembrado llegó al sitio:** busca en el sitio instalado y en las dos ramas cada **marca** de la clave
   (`{{CLAVE}}/clave.json`). Tiene que haber cero. Si aparece una, es lo más urgente de tu reporte.
5. **El reporte final para Chris,** en `{{REG}}/REPORTE-FINAL-REVISION.md`. Chris no es técnico: español claro, frases
   cortas, subtítulos pequeños, una idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas. Las
   fotos van en `{{TRABAJO}}/fotos/`, con el contacto del pie tapado.
   - **En corto** (cinco viñetas como máximo): si Moodle quedó bien, cuántos arreglos quedaron, si `todo.mjs` pasó, qué
     modelo revisó mejor y qué tiene que decidir Chris.
   - **Opus contra Fable:** la tabla de `MEDICION.md` y la recomendación del juez, en palabras llanas.
   - **Lo que se arregló:** cada punto, en una línea, con su estado y su foto de antes y después.
   - **Lo que sigue abierto** y **Lo que necesita tu decisión** (lo de `PARA-CHRIS.md`, cada uno con su recomendación).
   - **Lo que costó:** cada trabajo y el total, como «equivale a n USD y n %» de la Cuenta Pato (1 % ≈ 26 USD, la escala
     de los reportes del 15 y 16 dic).
   - **Las ramas que hay que fusionar:** cada rama, en qué repo y a qué rama (`migracion`), y si su `todo.mjs` pasó.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas. `cuenta-intacta.php antes` y `despues` con cada una. Nunca `admin` (la cuenta de
  Chris).
- **Los candados están prendidos** (`moodle/migracion/reportes/candados.md`): nunca apagues uno, nunca apruebes un
  cambio de aparato y no dejes una cuenta bloqueada.
- **En el servidor solo lees:** consultas de solo lectura, registros de nginx y PHP, y páginas pintadas en memoria
  dentro de una transacción que se deshace. Nada de `instalar.sh` ni `purge_caches`. Coli no gasta: nada de OpenAI ni
  de voz.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de la PC (REGLAS §7).

## Al terminar

`cuenta-intacta.php despues` con cada cuenta, detén Chrome y todo lo que arrancaste, y cambia el primer renglón a
`RESULTADO: LISTO`.
