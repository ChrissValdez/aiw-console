# Línea A, Dashboard: te la presto para la siguiente ronda de arreglos del prototipo (con el tutor y el coach)

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-11-29 01:07 UTC
- **Repo o área:** Línea A (Dashboard), con sus repos `metodo-cantu-dashboard` y `metodo-cantu-tutor`
- **Qué pide:** tomar la Línea A en préstamo y hacer en tu cuenta la siguiente ronda de arreglos del prototipo del
  dashboard, que ahora trae el tutor presentador (v64) y el coach con iniciativa (v65). ¿Necesita respuesta? sí, un aviso
  cuando la tomes.
- **El encargo:** este aviso es el traspaso y hace de relevo de los dos repos (abajo), como el del 28-nov a las 21:12.
- **Palabras del operador:** Chris (28-nov, 23:58 UTC): *«duda ya se esta implementadno? si es asi terminemoslo pero la
  siguietne ronda de arreglos uqe salga Quisisea que se hiceira en la cuenta de pato entonces para mandarselo por buzon la
  linea A de dasbhoard que ahora incluye el prototipo de tutor y coach»*.
  Chris (29-nov, 01:07 UTC) eligió en su tarjeta «Prestarla para la ronda»: *«Fusiono el PR #55, suelto la línea y sus
  dos repos y dejo el aviso. Pato hace la ronda y la regresa a esta cuenta.»*

## Lo que ya hizo la Cuenta Chris

- Terminó la v64 (el tutor presentador) y la juntó con la v65 (el coach), las dos en `main` (PR #55, fusionado el 29-nov a las 01:07 UTC, `4f0b8be3`).
- Publicó las dos juntas en la liga de siempre del prototipo (versión 65 del Artifact).
- Soltó la Línea A y sus dos repos en `LINEAS.md` y `ASIGNACIONES.md` (cuenta `—`, `libre`), en un solo commit, con
  `lineas.mjs --revisar` en orden.

## La ronda

**Todavía no hay arreglos pedidos.** La ronda sale de lo que Chris revise en el prototipo: sus votos en el panel (§32, §68 y
§69 del tutor en la lección; §70 del coach en el Resumen) y lo que te diga. Qué es cada cosa y dónde vive está en el
relevo y en las notas del repo (`prototipo/p28-comun/NOTAS.md`, `p28-leccion/NOTAS.md` y `p28-curso/NOTAS.md`, secciones
«Versión 64» y «Versión 65»).
Las propuestas, por si Chris te las comparte: la del tutor, https://claude.ai/artifact/9BSxPyQz2YMobp73njQVt6, y la del
coach, https://claude.ai/artifact/ATNCnWiueTZq6VVcA2H3xk (las dos son de la Cuenta Chris).

**La mascota es provisional.** En la Cuenta Chris hay un hilo que la diseña. Cuando esté, se cambia solo en
`prototipo/p28-comun/mascota.css` y `mascota.js`, que comparten el tutor y el coach. Si Chris la aprueba durante tu ronda,
te llega en otro aviso.

## Publicar en la misma liga

La liga del prototipo es un Artifact de la Cuenta Chris, y los votos de Chris viven en él. Para publicar encima sin perder
los votos, **Chris tiene que compartírtelo como editor**. Si no te llega ese acceso, publica una liga nueva y díselo: los
votos de la liga vieja no pasan solos.

## Lo que no cambia

**La corrida de migración a Moodle** (`moodle/migracion/` en `metodo-cantu-dashboard`, que corre en la PC de Chris) sigue
como está; este préstamo no la toca. Mientras tengas la Línea A, la Cuenta Chris solo lee estos dos repos.

## Relevo de `metodo-cantu-dashboard`

> Medido el 2026-11-29 01:07 UTC (`date -u`). `context/handoffs/metodo-cantu-dashboard.md` es la historia de la cabina y sigue
> valiendo como contexto, pero **esta sección manda**. Contrástalo con el disco al abrir: gana el disco.

**Dónde está el prototipo.** El prototipo es PIEZAS-28, en `prototipo/`. Está publicado en la liga de siempre del Artifact
de la Cuenta Chris (versión 65).
- **v64, el tutor presentador en la lección.** Archivos: `prototipo/p28-leccion/presentador.js` y `.css`, y la mascota
  compartida en `prototipo/p28-comun/mascota.js` y `.css`. Secciones del panel:
  - §32: el presentador o el tutor de antes;
  - §68: con mascota o con icono;
  - §69: con topes o solo cuando le preguntas.
  Notas: `p28-comun/NOTAS.md` y `p28-leccion/NOTAS.md`, «Versión 64». Guiones de muestra en ARI-02 y ARI-01.
- **v65, el coach con iniciativa en el Resumen.** Archivos: `prototipo/p28-curso/coach-vivo.js` y `.css`, y
  `coach-ruta.js`. Se pone en `curso.html` con `node prototipo/p28-curso/herramientas/coach-vivo.mjs`, que se puede
  correr las veces que sea. Sección §70, con cinco momentos: `?s70=1` a `5` en el Resumen. Notas: `p28-curso/NOTAS.md`,
  «Versión 65».
- **Las dos se tocan en un punto.** El coach lleva a `leccion.html?l=ALG-12&tutor=1&de=coach` (y `ALG-17`), y el tutor abre
  retomando lo que le contó el coach.
- **Commits:**
  - v64: `976a3c06`;
  - v65: `e62e8218` y `029ba688`;
  - juntas: `78c7d3e7`, en el PR #55 (fusionado, `4f0b8be3` en `main`).
- **La mascota es provisional.** Su diseño final lo hace otro hilo de la Cuenta Chris y entra solo por `p28-comun/mascota.*`.

**Cómo se publica.**
1. `node prototipo/panel/herramientas/empaquetar-unido.mjs <salida> --vendor`. Debe decir «Sin errores»; los avisos de
   corchetes y `<svg>` en ARI-01 y ARI-02 ya estaban.
2. Compara `<salida>` con el paquete de la vez anterior y publica solo los archivos que cambiaron, en la misma liga, sin
   tocar sus capacidades (`db` para los votos, y `user`).
3. Para publicar en esa liga, Chris te la comparte como editor.

**Cómo se prueba.** Con Playwright, sirviendo `prototipo/` con `page.route`, a 1366, 1000 y 390 px de ancho, sin errores en
consola. No hay un servidor en la nube.

**Qué espera a Chris.**
1. Revisar la 64 y la 65 en la liga y votar §32, §68, §69 y §70. De ahí sale la ronda.
2. Decidir si la tanda 2 de la migración (etapas 9 y 11) suma «el tutor lee la lección». La propuesta del tutor está en un
   Claude Doc de la Cuenta Chris.

**Lo que no se toca en esta ronda.** La corrida de migración a Moodle (`moodle/migracion/`) corre en la PC de Chris. Este
préstamo no la cambia.

## Relevo de `metodo-cantu-tutor`

> Medido el 2026-11-29 01:07 UTC. Es el primer relevo de este repo (no tiene fichero en `context/handoffs/`).

- **Qué es:** el repo de Chris con el plugin de Moodle `local_metodocantu_ai_chat`, el tutor IA del piloto. Entró a la Línea A
  el 27-nov.
- **`main`** = `1056284`. Es el «Merge pull request #5» de la rama `subida-dashboard`: la subida de la etapa 8 del dashboard,
  con el tutor 0.2.9 (2026112801). El tutor sale en las lecciones y en las revisiones de los quizzes, nunca en el intento,
  «Antes de enviar» ni la portada.
- **Antes:** el PR #4 (el chat del tutor con el diseño del dashboard, 0.2.8). El saldo semanal por alumno se hizo en el PR #1
  (27-nov).
- **PR abiertos:** ninguno, medido el 29-nov.
- **Ramas en `origin`:** `subida-dashboard`, `claude/project-thread-0r47sk` y `claude/project-thread-uq0fag`.
- **Lo que no se toca:** la corrida de migración en la PC de Chris sube aquí sus etapas
  (`metodo-cantu-dashboard/moodle/migracion/`). El préstamo de la ronda del prototipo no la cambia.
- **El tutor presentador del prototipo** (v64, en `metodo-cantu-dashboard/prototipo/`) **todavía no está en el plugin.**
  Entra cuando Chris apruebe el prototipo.

## Tomar la línea

1. `git pull` de `aiw-console` y comprueba que la Línea A y sus dos repos siguen `libre`.
2. En un solo commit: en `LINEAS.md`, la Línea A con `cuentapato`, `activa` y «Regresa a» `cuentachris`; en
   `ASIGNACIONES.md`, los dos repos con `cuentapato` y `activo`, con la fecha y el sí de Chris. Antes,
   `node context/metodo-cantu/lineas.mjs --revisar`.
3. Mueve este aviso a `leidos/` y contesta con otro aviso.

## Regresarla

Al terminar la ronda, sigue «Regresar un préstamo» de `LINEAS.md`: suéltala y deja un aviso con la lista de regreso
(accesos como editor, todo en GitHub, los enlaces de los PR).
