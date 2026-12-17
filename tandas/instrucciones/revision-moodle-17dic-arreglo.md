# Lote revision-moodle-17dic · arreglar lo que encontró la revisión: {{QUE}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `revision-moodle-17dic`
(Línea A, Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de
`origin/migracion`: el código instalado en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC;
mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó (revisa antes en qué estado quedaron tu rama y el servidor).
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos de trabajo, medidas, scripts sueltos), fuera de git.

## Para qué

Esta noche se revisó todo Moodle con dos modelos, a ciegas, y un juez confirmó en el sitio lo que de verdad está mal.
**Tu parte es la sección `{{ID}}` de `{{REG}}/LISTA.md`.** Léela completa, con su evidencia; el reporte del juez es
`{{REG}}/juez.md` y lo que decide Chris está en `{{REG}}/PARA-CHRIS.md` (eso **no** lo haces: espera su respuesta).

**Si tu sección dice «Nada»,** cambia el primer renglón de tu reporte a `RESULTADO: LISTO — nada que arreglar` y
termina sin tocar nada.

A la vez corre el otro trabajo de arreglo (`arreglo-sitio` o `arreglo-coli`), sobre otro complemento. Después de los
dos, `verificar` comprueba todo en el sitio y escribe el reporte para Chris.

## Las reglas

Eres como una etapa de la migración: **lee completo `{{REGLAS}}` y síguelo** (secciones 1, 3, 4, 5, 7 y 8, y «Antes de
fusionar»), con estas diferencias, que ganan:

- **Tu repo es tu carpeta,** no la carpeta de siempre de `{{REPO}}` (esa es de otros hilos: nunca la edites ni cambies
  su rama). Donde REGLAS dice `../algo`, es `{{MC}}/algo` (por ejemplo `{{MC}}/respaldos-moodle`). Los ayudantes del
  servidor, las pruebas y la herramienta de fotos están en `{{DASH}}` (`moodle/migracion/servidor/`, `moodle/pruebas/`,
  `moodle/migracion/herramientas/`).
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main` ni a `migracion`, nunca `--force`, `reset --hard`, `clean` ni `rebase`. Las hojas `etapa-N.md`, `LEEME.md`,
  `REGLAS.md`, `reportes/pendientes.md` y `correr.ps1` no se editan: lo que quieras dejar va a tu reporte.
- **Solo estos complementos:** {{SOLO}}. Si una parte vive en otro, va a «Para después» con el porqué.
- **Sin «PAA» frente al alumno:** antes de instalar, `node moodle/pruebas/sin-paa.mjs` (desde `{{DASH}}`{{SIN_PAA}})
  tiene que pasar.
- **Lo que Chris aprobó es regla:** las decisiones de los lotes `ux-moodle` a `ux-moodle-8` y lo que diga la lista. Lo
  que no esté dicho (un texto, un color, un número) lo escoges tú con el prototipo (`prototipo/` del dashboard), los
  patrones del sitio y REGLAS, y lo anotas en «Lo que escogí yo».
- **Antes de instalar,** lee por ssh la versión que tiene el sitio de tu complemento: tiene que ser la que midió
  `sembrar` (`{{REG}}/sembrar.md`) o una tuya de este trabajo. Si es otra, alguien más instaló en medio: no instales,
  escribe `RESULTADO: DETENIDO — el sitio tiene otra versión de <complemento>` y termina.
- **Instala pocas veces** (una, dos a lo mucho), cada una con su versión nueva (`$plugin->version` y `release`, REGLAS
  §5.4), el paquete con `git archive` de un commit (REGLAS §5.1) a
  `{{MC}}/respaldos-moodle/migracion/paquetes/<complemento>-<versión>-rm17-{{ID}}.tgz` y siempre con el candado:
  `flock -w 1800 /root/migracion/.instalando bash /root/migracion/instalar.sh <{{INSTALA}}> /root/migracion/paquetes/<archivo>.tgz rm17-{{ID}}-<versión>`.
  Si la instalación falla o rompe algo, regresa con `volver.sh` (primero `--seco`) y anótalo.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas en ningún archivo. `cuenta-intacta.php antes` al empezar y `despues` al terminar con
  cada una. Nunca `admin` (la cuenta de Chris). Los candados siguen prendidos (lee
  `{{DASH}}/moodle/migracion/reportes/candados.md`): nunca los apagues, nunca apruebes un cambio de aparato y no dejes
  una cuenta bloqueada.
- **Coli no gasta:** nada de OpenAI ni de voz (REGLAS §4).
- **Los datos simulados, en memoria:** si un punto solo se ve con otros datos, píntalo dentro de una transacción de la
  base que se deshace. Nunca guardes datos simulados. Tus scripts del servidor van en `/root/migracion/rm17-{{ID}}/`.
- **Lo que no tocas:** el contenido de las lecciones, el guion y la voz de Coli, el banco, la landing, el núcleo de
  Moodle y Boost, nginx, PHP y la base.
- **Si no cabe todo en tu corrida** (unas dos horas y media): hazlo en el orden de tu lista, deja funcionando y probado
  lo que hiciste, y lo que falte, bien descrito en «Lo que no alcancé». Eso es `LISTO`, no `DETENIDO`.

## Cómo trabajas

1. Lee `{{REGLAS}}`, tu sección de `{{REG}}/LISTA.md` y, de cada punto, su evidencia.
2. **Mide «antes»** cada punto en el sitio, a 390 y a 1366 (o con su prueba, si es de código).
3. **Arréglalo** en el orden de tu lista. **Cada arreglo lleva su prueba automática** que falla antes y pasa después,
   con sus bordes (el 80 exacto, cero intentos, un alumno sin datos, la maestra de otro grupo). Lo de seguridad
   (`require_login`, capacidades, `require_sesskey()`, SQL con parámetros) se prueba también desde afuera: la petición
   sin sesión o sin `sesskey` tiene que fallar.
4. **Instala** y **mide «después»**: foto de antes y después lado a lado, que no brinque (CLS) y que no suba ningún aviso
   de axe.
5. **Antes de dar por bueno:** corre `node moodle/pruebas/todo.mjs` desde `{{DASH}}` (revisa el tutor instalado). Tiene que decir
   `PASA`. Si dice `FALLA` por tu cambio, arréglalo o regresa esa instalación; si la falla ya estaba antes, anótala con
   lo que dice su `RESUMEN.md`. Si dice `SALTADA`, espera y córrela otra vez.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con el código y sus pruebas, tu reporte copiado a `{{COPIA_REPORTE}}` y a lo más 10
   fotos de antes y después en `{{COPIA_FOTOS}}`.
2. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
   idea por viñeta, sin contraseñas, correos, teléfonos ni nombres de personas.
   - `RESULTADO: …` y un título; **En corto** (cinco viñetas como máximo; la versión instalada y a qué hora; si
     `todo.mjs` pasó).
   - **Lo que arreglé:** cada punto con su código (`RM-…`), qué cambia para el alumno o la maestra y la evidencia.
   - **Lo que escogí yo;** **Lo que no alcancé,** con el porqué; **Respaldos;** **Para después.**

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
