# Líneas de trabajo: cuáles hay, quién lleva cada una y en qué estado

> **v0 · 2026-11-26, 04:48 UTC (`date -u`). Propuesta en PR, sin fusionar.** La escribió un hilo del Project «Metodo_Cantu» de
> `cuentachris`, a pedido de Chris: *«hay que pulir el sistema de estados para que jale al 100»*. Vale cuando Chris la apruebe.
> La decisión es D-088.
>
> **Por qué existe:** hasta hoy las líneas y sus estados solo vivían en las instrucciones de cada Project, una copia por cuenta,
> escrita a mano. Quién tiene cada repo vive en `ASIGNACIONES.md`. Las dos copias y el registro se separaban en cuanto algo
> cambiaba (por ejemplo, la Línea B pasó a `cuentachris` a las 04:41 y la Línea F se quedó sin poder escribir en su repo).

## Qué es una línea

**Una línea es un frente de largo plazo con su propia meta.** Se nombra con una letra y un nombre corto: «Línea A, Dashboard».
- Una línea puede usar uno, varios o **ningún** repo (la Línea H no tiene).
- Un repo nunca es una línea. Un hilo es una tarea corta dentro de una línea. Lo que no es de ninguna línea es «Otros temas»
  y no se registra aquí.
- **Las letras no se reusan.** Si una línea se archiva, su letra queda ocupada; la siguiente línea nueva toma la letra libre que sigue.

## El registro

**Este fichero es la única fuente de qué líneas hay y en qué estado está cada una.** Las instrucciones de cada Project ya no
llevan la lista: la leen de aquí (ver «Lo que va en las instrucciones de cada Project», abajo).

La cuenta se escribe con su nombre fijo (`cuentachris`, `cuentapato`), nunca como «Aquí» u «Otra cuenta»: eso depende de quién
lee. El script de abajo lo traduce.

| Línea | Nombre | Cuenta | Estado | Regresa a | Repos | Desde | Nota |
|---|---|---|---|---|---|---|---|
| A | Dashboard | `cuentachris` | activa | — | `metodo-cantu-dashboard`, `metodo-cantu-tutor` | 2026-12-03 | Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 29-nov (01:16 UTC) como traspaso completo, no préstamo. Pato (29-nov, 01:12 UTC): *«Toma la Línea A siguiendo «Cambiar el estado de una línea» en LINEAS.md»*. Traspaso: `mensajes/leidos/2026-11-29-0107-cuentachris-cuentapato-linea-a-prestamo.md` y su corrección `mensajes/leidos/2026-11-29-0110-cuentachris-cuentapato-linea-a-traspaso.md`. Antes: Soltada por `cuentachris` el 29-nov (01:07 UTC) para pasársela a `cuentapato` del todo (traspaso, no préstamo): el prototipo con el tutor y el coach, sus revisiones, la supervisión de la migración y el diseño de los personajes. Chris (29-nov, 01:08 UTC): *«me recomiendas traspasarlo a cuenta pato de una vez? seran muchas revisiones del tutor entonces es buen momento para seguir alla»* y *«tambien pasarle el diseño de los pesronaejs»*. Antes, a las 01:07, se soltó como préstamo para una sola ronda. Chris (28-nov, 23:58 UTC): *«la siguietne ronda de arreglos uqe salga Quisisea que se hiceira en la cuenta de pato entonces para mandarselo por buzon la linea A de dasbhoard que ahora incluye el prototipo de tutor y coach»*. Antes: Se queda en `cuentachris` con el nuevo reparto (28-nov, 21:12 UTC): se supervisa aquí y el trabajo pesado corre con la Cuenta Pato en PowerShell en la PC de Chris. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Antes: Reparto de D-087. Pausada por Chris el 26-nov para avanzar otras líneas; quedó en la v41 (MAESTRO-16 y PIEZAS-27). Reanudada el 27-nov (03:05 UTC): ya se trabaja en esta cuenta con el piloto de Moodle. Sus dos repos son de `cuentachris`; el del tutor entró el 27-nov y, si se abre una línea propia del tutor, se mueve ahí. Chris (27-nov): *«Si reanudala se está trabajando los estados deben de reflejar el estado de la linea»*. |
| B | Lecciones mate | `cuentachris` | activa | — | `cantu-lessons`, `cantu-revisiones` | 2026-12-03 | Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Regresó de `cuentachris` (08:15 UTC) con la galería como artefacto (v28, PR #3 de `cantu-revisiones`); la tomó `cuentapato` a las 08:20 UTC. Pato (26-nov): *«Toma la Línea B y sus dos repos, y reanuda la Línea F, como dice el aviso»*. |
| C | Lecciones español | `cuentachris` | activa | — | `cantu-espanol` | 2026-12-03 | Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Repo nuevo que creó Pato. Su galería irá aparte de la de mate. |
| D | Landing | `cuentachris` | activa | — | `metodo-cantu-landing` | 2026-12-03 | Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Antes de escribir, leer `context/cabinas/landing/MEMORIA-PC-CHRIS.md`. |
| E | Quizzes | `cuentachris` | activa | — | `cantu-quizzes-latex` | 2026-11-28 | Se queda en `cuentachris` con el nuevo reparto (28-nov, 21:12 UTC): la revisión va aquí y las compilaciones pesadas corren con la Cuenta Pato en PowerShell en la PC de Chris. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Siguen con Pato en la PC de Chris solo la revisión v1.6 del Simulador y el Diagnóstico (tokens de Pato) y la subida a Moodle con la llave de API de Pato. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: La soltó `cuentachris` el 24-nov. |
| F | Revisiones | `cuentachris` | activa | — | `cantu-revisiones`, `cantu-lessons` | 2026-12-08 | Reanudada por `cuentachris` el 8-dic (20:15 UTC) al trabajar en ella: la página «Estado de las lecciones» (las 219 de mate con la tanda 1 marcada; `cantu-revisiones/informes/estado-lecciones/`). Chris (8-dic, 20:00 UTC): *«lo que quiero de revisiones / Es saber el estado de las leciones»*. Antes: Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Queda pausada porque comparte repos con la Línea B, activa (regla 2). Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Queda pausada porque comparte repos con la Línea B, activa (regla 2). Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Queda pausada en esta cuenta porque comparte repos con la Línea B (regla 2); se reanuda en cuanto se trabaje en ella. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Reanudada a las 08:20 UTC, al regresar sus repos de la Línea B. La ronda CR-LX3 sigue abierta en la galería local. |
| G | Studio | — | archivada | — | `cantu-studio` | 2026-11-26 | Chris la archivó el 26-nov. En `ASIGNACIONES.md` su repo sigue libre y en pausa (D-079). |
| H | Asesorías UANL | `cuentachris` | pausada | — | — | 2026-11-26 | Sin repo. Se nombró a las 03:19 UTC (aviso del formato de cierre). Pausada a las 10:28 UTC: el trabajo de asesorías sigue en las Líneas I y J, una por materia. Chris (26-nov): *«vamos a hacer dos lineas nuevas y pausar la linea H»*. |
| I | Cálculo diferencial | `cuentachris` | activa | — | `metodo-cantu-uanl` | 2026-12-03 | Repo unido el 5-dic (19:52 UTC): `metodo-cantu-calculo` y `metodo-cantu-geometria-analitica` se juntaron en `metodo-cantu-uanl`, una carpeta por materia (PR 37). Chris (5-dic): *«solo que metodo-cantu-calculo habra que renombrar el repo y organizarlo para que en la raiz sea una carpeta por mateira»*. Antes: Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Pasó de `cuentachris` a `cuentapato` el 27-nov (11:20 UTC). Chris (27-nov, 11:11 UTC): *«lo demas pasaselo a la cuenta de pato / para seguirlo trabajando alla»*; Pato (27-nov, 11:17 UTC): *«Te treaspaso trabajo aca»*. Traspaso: `mensajes/2026-11-27-1114-cuentachris-cuentapato-traspaso-pendientes.md`. Antes: Línea nueva para preparar las asesorías UANL de Cálculo diferencial (Plan 440). Referencias ordenadas en el PR #1 de su repo. Chris (26-nov): *«vamos a hacer dos lineas nuevas … la linea de gemoetria analitica Y la linea de caluclo»*. |
| J | Geometría analítica | `cuentachris` | activa | — | `metodo-cantu-uanl` | 2026-12-05 | Repo unido el 5-dic (19:52 UTC): `metodo-cantu-calculo` y `metodo-cantu-geometria-analitica` se juntaron en `metodo-cantu-uanl`, una carpeta por materia (PR 37). Chris (5-dic): *«solo que metodo-cantu-calculo habra que renombrar el repo y organizarlo para que en la raiz sea una carpeta por mateira»*. Su carpeta es `geometria-analitica/`. El repo viejo `metodo-cantu-geometria-analitica` ya no se usa: lo último que corría ahí (`gan-q30-f1`) entró al repo unido el 5-dic (PR 41) y se archiva. Antes: Se queda en `cuentachris` con el nuevo reparto (28-nov, 21:12 UTC). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Pasó de `cuentachris` a `cuentapato` el 27-nov (11:20 UTC). Chris (27-nov, 11:11 UTC): *«lo demas pasaselo a la cuenta de pato / para seguirlo trabajando alla»*; Pato (27-nov, 11:17 UTC): *«Te treaspaso trabajo aca»*. Traspaso: `mensajes/2026-11-27-1114-cuentachris-cuentapato-traspaso-pendientes.md`. Antes: Línea nueva para preparar las asesorías UANL de Geometría analítica (Plan 440). Repo nuevo con el programa analítico y un solucionario de Lehmann. Mismas palabras de Chris que la Línea I. |
| K | Redes sociales | `cuentachris` | activa | `cuentapato` | `metodo-cantu-redes` | 2026-12-19 | Prestada a `cuentachris` el 19-dic (04:00 UTC) mientras la Cuenta Pato está suspendida unos días por un tema de pago. Como esa cuenta no puede soltarla, la suelta y la toma `cuentachris` en el mismo commit por orden de Chris (excepción a «nunca se cambia la línea de la otra cuenta»). Chris (19-dic, 03:47 UTC): *«me suspendieron la cuenta un par de dias … se reanudara pronto pero quisiera poder seguir trabjanado mientras»*; a la Cuenta Pato le dejó dicho: *«cuando vuelvan los tokens pausa todo lo que se estaba tabajando, no reaundes donde se quedo»*. Aviso: `mensajes/2026-12-19-0400-cuentachris-cuentapato-linea-k-prestamo.md`. Antes: Tomada por `cuentapato` el 11-dic (02:00 UTC) como traspaso completo, no préstamo. Solo cambia K: las demás líneas siguen en `cuentachris` (D Landing, A Dashboard y E Quizzes se usan sin cambiarlas). Pato (11-dic, 01:56 UTC): *«Desde hoy la Línea K (Redes sociales) es tuya … tómala siguiendo «Cambiar el estado de una línea»»*. Traspaso: `mensajes/leidos/2026-12-11-0153-cuentachris-cuentapato-linea-k-redes-traspaso.md`. Antes: Soltada por `cuentachris` el 11-dic (01:53 UTC) para que la tome `cuentapato` del todo (traspaso, no préstamo). Es una excepción a la orden del 3-dic («todas las lineas van a cuenta chris»): solo cambia K. Chris (11-dic, 01:49 UTC): *«K (Redes sociales) lo queiro cambiar a cuentaPAto … quiero que quede bien definido como se dividio el trabajo de esa linea»*. Traspaso y relevo: `mensajes/2026-12-11-0153-cuentachris-cuentapato-linea-k-redes-traspaso.md`. Antes: Tomada por `cuentachris` el 3-dic (07:40 UTC) por orden de Chris, hasta nuevo aviso, después del cambio de cuenta (`context/cambio-de-cuenta/CUENTA-ACTIVA.md`, aviso `mensajes/leidos/2026-12-03-0140-cuentapato-cuentachris-cambio-de-cuenta.md`). Chris (3-dic, 07:36 UTC): *«ahorita todas las lineas van a cuenta chris hasta neuvo aviso»*. Antes: Tomada por `cuentapato` el 28-nov (21:13 UTC) con el nuevo reparto. Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Traspaso: `mensajes/leidos/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Soltada por `cuentachris` el 28-nov (21:12 UTC) para que la tome `cuentapato` (nuevo reparto). Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la distribucion»*. Ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal de las 03:00 UTC. Traspaso: `mensajes/2026-11-28-2112-cuentachris-cuentapato-nuevo-reparto.md`. Antes: Tomada por `cuentachris` el 28-nov (03:00 UTC), de forma temporal. Chris (28-nov, 01:38 UTC): *«estoy traspasando las lineas de trabajo de pato aqui para aqui seguirle, dejar solo lo del simulador trabjaando y lo de usd para la plataforma y lo demas lo traigo aqui temporalmetne»*. Antes: soltada por `cuentapato` el 28-nov (01:45 UTC). Pato (28-nov, 01:37 UTC): *«ayudame a traspasar todos los hilos que se esten trabajando a cuenta Chris esta quiero reservar un porcentaje de toeksn que queda para otro proyecto fuera de metodo cantu»*. Traspaso: `mensajes/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`. Antes: Pasó de `cuentachris` a `cuentapato` el 27-nov (11:20 UTC). Chris (27-nov, 11:11 UTC): *«lo demas pasaselo a la cuenta de pato / para seguirlo trabajando alla»*; Pato (27-nov, 11:17 UTC): *«Te treaspaso trabajo aca»*. Traspaso: `mensajes/2026-11-27-1114-cuentachris-cuentapato-traspaso-pendientes.md`. Antes: Línea nueva para las redes sociales de Método Cantú; la investigación de estrategia está en curso (hilo «Definir estrategia de redes para Método Cantú»). Repo nuevo de Chris, con logo y flyer; Pato ya tiene acceso. Chris (26-nov): *«has una linea formal de Redes sociales de Método Cantú … porque lo vamos a trabajar e investigar a fondo ya hasta tengo repo»*. |
| L | Admisión UANL | `cuentachris` | pausada | — | — | 2026-11-27 | Pausada por Chris a las 10:54 UTC: la investigación queda como preliminar y no se implementa todavía; la prioridad es terminar el curso PAA y la plataforma. Chris (27-nov): *«ahorita pausa todo lo de la UANL excepto el curso de calculo y geoemtria analitica … ahi deja la investigacion pero no la quiero implementar todavia»*. Antes: línea nueva para el material del examen de admisión a licenciatura de la UANL (EXANI-II de Ceneval). Por ahora solo investigación: qué evalúa, cómo se agrupan los módulos por facultad, fechas, cómo se califica y cuánto del curso PAA se reutiliza; el plan de trabajo se arma cuando quede Cálculo integral. Sin repo todavía. Chris (27-nov): *«hay una nueva liena que vale la pena revisar / la linea del material para el examen de admision a la UANL»*. |

### Los estados

| Estado | Qué quiere decir | Cuenta |
|---|---|---|
| **activa** | Su cuenta trabaja en ella. | Una cuenta. |
| **pausada** | Nadie trabaja en ella por ahora; la cuenta la conserva. | Una cuenta. |
| **archivada** | Cerrada. No se muestra salvo que Chris lo pida. | `—` |
| **libre** | Nadie la tiene; es el paso intermedio cuando una línea cambia de cuenta. | `—` |

**«Regresa a»** marca un préstamo: la línea está con una cuenta, pero vuelve a la otra al terminar. Si no es préstamo, `—`.

### Cómo se ve desde cada cuenta

Cada cuenta arma el cierre de sus mensajes (📍 Estado) desde esta tabla, así:

| En la tabla | Lo lee `cuentachris` como | Lo lee `cuentapato` como |
|---|---|---|
| activa, `cuentachris` | 🟢 Aquí | 👤 Cuenta Chris |
| activa, `cuentapato` | 👤 Cuenta Pato | 🟢 Aquí |
| pausada (de cualquiera) | ⏸️ Pausadas (con su cuenta si es la otra) | ⏸️ Pausadas (con su cuenta si es la otra) |
| libre | ⏸️ Pausadas, «sin cuenta, en traspaso» | igual |
| archivada | no se muestra | no se muestra |

**El script lo hace solo** (ver abajo). Lo que el script no sabe es **en qué va** cada línea: esa frase la pone la sesión con lo
que midió.

### La planeación de cada línea

Lo que Chris pide para una línea y todavía no se hace (con su propuesta y si ya lo decidió) va en
`planeacion/linea-<letra>-<nombre>.md`, al lado de este fichero, no en la tabla. Hoy solo existe la de la Línea A, Dashboard:
`planeacion/linea-A-dashboard.md` (4-dic-2026).

## Las reglas con `ASIGNACIONES.md`

Las líneas y los repos son dos registros distintos, pero **no pueden contradecirse**:

1. **Una línea activa tiene sus repos.** Cada repo de una línea activa es de la misma cuenta en `ASIGNACIONES.md`, en estado `activo`.
2. **Un repo es de una sola cuenta a la vez**, aunque lo usen dos líneas. Si dos líneas comparten repo (B y F), solo puede estar
   activa la de la cuenta que tiene el repo; la otra queda pausada.
3. **Una línea archivada no tiene repos tomados:** los suyos están `libre` en `ASIGNACIONES.md`.
4. **Todo repo de `ASIGNACIONES.md` está en alguna línea**, salvo `aiw-console`, que es el contexto compartido.
5. **Una línea sin repo** (H) solo vive aquí.

**Leer sigue sin cambiar nada:** cualquier cuenta lee cualquier repo (Línea A lee de `cantu-lessons`; ver «Las dependencias
entre repos» en `ASIGNACIONES.md`).

## Cambiar el estado de una línea

**Quién aprueba:** Chris, igual que en `ASIGNACIONES.md` (pregunta 1), dicho en la sesión que hace el cambio. Para reanudar una
línea propia al empezar a trabajar en ella, el sí ya está dado (abajo).

**El estado sigue al trabajo.** La tabla dice lo que pasa de verdad, no lo que se planeó. Chris (27-nov): *«se está trabajando los
estados deben de reflejar el estado de la linea»*.
- **Si se trabaja en una línea propia que dice `pausada`, se reanuda.** La sesión que hace el trabajo la pone `activa` con la fecha
  en ese mismo hilo, a más tardar junto con el primer commit del trabajo. Que el operador pida trabajo en esa línea ya es su sí:
  no se le pregunta otra vez.
- **Pausar no es automático.** Una línea activa no se pausa porque nadie la tocó un rato: se pausa cuando Chris lo dice.
- **La línea de la otra cuenta no se reanuda desde aquí** (ver abajo): si hace falta trabajar en ella, se pide por el buzón.
- **Antes de armar el 📍 Estado**, la sesión mira si trabajó en alguna línea que la tabla no tiene `activa` en su cuenta. Si la
  hay, la corrige antes de mandar el mensaje.

**Siempre en un solo commit:** la línea de esta tabla y, si cambia algún repo, su línea de `ASIGNACIONES.md`. Así nunca queda
un momento en que los dos registros se contradicen. Antes del commit, `node context/metodo-cantu/lineas.mjs --revisar` debe salir
sin errores.

| Cambio | Lo hace | Pasos | ¿Aviso en el buzón? |
|---|---|---|---|
| **Pausar o reanudar** una línea propia | La cuenta que la tiene | Cambia su estado y la fecha. Reanudar, en cuanto se trabaja en ella (arriba). | No hace falta: la otra cuenta lo ve al hacer `git pull`. Sí, si le afecta algo (un repo que lee). |
| **Pasar a la otra cuenta** | Primero la que la tiene, luego la que llega | 1. La que la tiene **suelta**: suelta sus repos (`ASIGNACIONES.md`, «Soltar un repo») y aquí pone cuenta `—` y `libre`, en el mismo commit. 2. Deja aviso nombrando el relevo. 3. La que llega **toma**: toma los repos y aquí pone su cuenta y `activa`, en el mismo commit. | **Sí**, al soltar y al tomar. |
| **Prestar** (pasar y que regrese) | Igual que pasar | Igual que pasar, y quien toma escribe en «Regresa a» la cuenta dueña. | Sí, y otro aviso al regresarla, con la lista de regreso (accesos como Editor, todo en GitHub, enlaces de los PR). |
| **Regresar un préstamo** | La que la tiene prestada | Suelta como arriba; la dueña la toma y borra «Regresa a». Si una línea quedó pausada por el préstamo (F), su cuenta la reanuda en ese mismo commit. | Sí. |
| **Archivar o desarchivar** | La cuenta que la tiene, o cualquiera si Chris lo pide | Primero suelta sus repos. Luego cuenta `—` y `archivada`. Para desarchivar, una cuenta la toma como una línea libre. | Sí, una línea. |
| **Línea nueva** | Cualquier cuenta, con el sí de Chris | Agrega su fila con la siguiente letra libre. Si usa un repo, lo toma en `ASIGNACIONES.md` en el mismo commit. | Sí, una línea, para que la otra cuenta la vea con su nombre. |

**Nunca se cambia la línea de la otra cuenta** desde la cuenta que la quiere (igual que con los repos): se le pide por el buzón.

**Desde la nube**, la línea propia de esta tabla va directo a `main`, igual que la línea propia de `ASIGNACIONES.md` (pregunta 7).
Todo lo demás de este fichero (las reglas, los estados) va por PR.

## El script

```text
node context/metodo-cantu/lineas.mjs --cuenta cuentachris     # arma el 📍 Estado tal como lo ve esa cuenta
node context/metodo-cantu/lineas.mjs --revisar                 # revisa que LINEAS y ASIGNACIONES no se contradigan
```

- Solo lee estos dos ficheros; no hace `git` ni cambia nada.
- `--revisar` sale con error (código 1) si alguna de las reglas de arriba no se cumple, y dice cuál y en qué línea.
- `--cuenta` también revisa, y si hay algo mal lo pone arriba del Estado, para que la sesión lo diga en vez de esconderlo.

**Cuándo se corre:**
1. Al abrir cada sesión o hilo, después del `git pull` de `aiw-console` (la regla de oro de `ASIGNACIONES.md`).
2. Antes de commitear un cambio aquí o en `ASIGNACIONES.md`.
3. Si en un hilo largo hay duda del estado, otra vez. **El estado no se supone: se mide.**

## Lo que va en las instrucciones de cada Project

Las instrucciones de cada Project conservan el **formato** del cierre (la jerarquía, los tres encabezados, el vocabulario), pero ya
no la lista de líneas. Donde hoy dice «Líneas de este proyecto: …», va esto, con el nombre de la cuenta de ese Project:

```text
Líneas de este proyecto: la lista y el estado de cada una viven en aiw-console, context/metodo-cantu/LINEAS.md. Esta cuenta es
cuentachris. Antes de armar el 📍 Estado, haz git pull de aiw-console y corre
node context/metodo-cantu/lineas.mjs --cuenta cuentachris; usa sus grupos tal cual y añade a cada línea una frase de en qué va.
Si el script avisa de una contradicción, dilo en «Qué necesito de ti». Para cambiar el estado de una línea, sigue
«Cambiar el estado de una línea» en ese mismo fichero; nunca lo cambies solo en el mensaje.
```

Y, para el consumo de tokens (27-nov), también en las dos cuentas:

```text
Consumo de tokens: antes de estimar cuánto gasta una tarea, lee aiw-console, context/metodo-cantu/CONSUMO.md, y basa la cifra en sus
filas parecidas. Al cerrar una tarea grande (una noche, una tanda o más de una hora), pídele a Chris el % semanal de antes y de
después, o el costo en USD si fue con la API, y agrega su fila en ese fichero.
```

En el Project de Pato, lo mismo con `cuentapato`.

## Launchers

> 3-dic-2026, a pedido de Chris: *«que solo este dashboard, lecciones español y lecciones mate»*. Lo demás se archiva: sin
> acceso directo, solo su ruta aquí, para cuando Chris la pida.

**Regla: un launcher por línea (o uno por galería, si la línea tiene dos), nombrado con la letra y el nombre de la línea.** Los accesos van en la carpeta
«Método Cantú – Launchers» de la PC de Chris. Las rutas son desde `C:\Users\chris\Documents\AIW_Workspace\`.

### Activos (con acceso directo)

| Acceso | Abre | Qué hace |
|---|---|---|
| **A · Dashboard (Moodle)** | `Metodo_Cantu\metodo-cantu-dashboard\abrir-tablero.cmd` | El tablero del dashboard. |
| **B · Lecciones mate slides** | `Metodo_Cantu\Lecciones mate slides.cmd` | Trae cantu-revisiones y cantu-lessons y abre solo Lecciones mate slide (8791, el diseño del artefacto, con votos y «Sincronizar»). |
| **B · Lecciones mate web (Coli)** | `Metodo_Cantu\Lecciones mate web (Coli).cmd` | Trae cantu-revisiones, cantu-lessons y el prototipo de Coli (`metodo-cantu-dashboard-main`), arma y abre solo Mate con Coli (8806, con su «Sincronizar»). |
| **C · Lecciones español** | `Metodo_Cantu\cantu-espanol\abrir-espanol.cmd` | Las lecciones de español. |

- 3-dic-2026, Chris: *«prefiero un .cmd para cada uno / Seria diferente si fuera una sola navegacion pero aqui son dos»*.
  El acceso de antes, «B · Lecciones mate (Coli + slides)» (`Metodo_Cantu\Abrir galerias.cmd`), se sustituye por los dos de
  arriba; ese .cmd ya abre solo las slides y se puede borrar.
- Los dos .cmd de la línea B están fuera de los repos a propósito: primero traen cantu-revisiones y después abren
  `cantu-revisiones\abrir-galeria.cmd` (slides) o `cantu-revisiones\prototipos\galeria-coli\abrir-mate-con-coli.cmd` (Coli). Así, si el botón de adentro llega con un error, el arreglo se baja solo en el siguiente doble clic.
- **`Metodo_Cantu\metodo-cantu-dashboard-main` no se borra:** es el worktree del dashboard en main (rama `prototipo-local`, que
  sigue a origin/main) del que «B · Lecciones mate web (Coli)» arma Mate con Coli. `metodo-cantu-dashboard` está en otras ramas de trabajo y el
  launcher no la cambia de rama.

**En otra computadora (la laptop):** `context/metodo-cantu/laptop/preparar-laptop.ps1` deja todo igual que en la PC:
instala Git, Node y GitHub CLI si faltan, pide la sesión de GitHub, clona los repos activos en
`%USERPROFILE%\Documents\AIW_Workspace`, crea el worktree `metodo-cantu-dashboard-main`, escribe los dos .cmd de la
Línea B y pone en el Escritorio (carpeta «Metodo Cantu - Launchers») los cuatro accesos más «Prototipo único (tablero +
Coli)» (`metodo-cantu-dashboard\abrir-prototipo.cmd`). Se puede correr varias veces: a los repos que ya estaban les hace
`pull --ff-only`. Desde el 4-dic también deja la voz de Coli: pone voz, modelo y etiqueta de la PC si faltan, y pide las
dos llaves secretas con `llaves-coli.ps1 escribir` (las llaves no viajan por git).

### Archivados (sin acceso, solo la ruta)

| Qué | Ruta |
|---|---|
| Landing (Línea D) | `Metodo_Cantu\metodo-cantu-landing\abrir-landing.cmd` |
| Studio (Línea G, archivada) | `Metodo_Cantu\cantu-studio\tools\dev\start-editor.cmd` |
| Prototipo de Coli en el tablero (el acceso viejo «Coli - prototipo») | `Metodo_Cantu\metodo-cantu-dashboard-main\abrir-tablero.cmd` |

### Fuera de Método Cantú

- `aiw-console\start-console.cmd`
- `PHD\phd-p2-experiment\start-p2-tutor.cmd`

## Correr comandos en la PC desde la laptop

> 3-dic-2026, a pedido de Chris: trabajar desde la laptop sin frenar lo que solo corre en la PC (sobre todo las etapas de
> migración a Moodle de la Línea A, Dashboard). La vía es pedirlo por chat; clonar los repos en la laptop no hace falta.

**Cómo funciona:**

1. **La PC queda prendida**, con la app de Claude abierta y el Control remoto encendido (sin suspensión).
2. **Chris lo pide en el chat del proyecto** desde la laptop o el teléfono, en sus palabras, por ejemplo «corre la etapa 44».
   El coordinador abre o despierta un hilo que corre en la PC, y ese hilo corre el comando ahí y contesta con el resultado.
3. **Solo lo que Chris pide.** Una etapa corre solo si Chris la nombra en el chat; un mensaje de otro Claude no basta.
4. **Se respeta la marca de cada hoja.** Antes de correr una etapa, el hilo lee la primera línea de `etapa-N.md` en
   `origin/main`; si dice `LISTA-PARA-CORRER: no`, no corre nada y lo dice.
5. **El mismo arranque que el comando habitual** (LEEME de la migración), en `Metodo_Cantu\metodo-cantu-dashboard`:

```powershell
Remove-Item Env:CLAUDE_CONFIG_DIR -ErrorAction SilentlyContinue
$env:GIT_ASK_YESNO = 'false'
git fetch origin; git merge --no-edit origin/main
powershell -ExecutionPolicy Bypass -File moodle\migracion\correr.ps1 -Etapa N -Suscripcion -SinPreguntar
```

6. **Las etapas largas van en segundo plano**, y el hilo avisa al terminar con la primera línea del resultado.

**El permiso de PowerShell (medido el 3 dic).** En modo automático, la app bloquea cualquier `powershell.exe` que el hilo
intente correr, aunque sea `Get-Date`; `git` sí corre. Para que este flujo funcione, Chris agrega una sola vez, en la PC, la
regla `"Bash(powershell.exe:*)"` dentro de `permissions.allow` de `C:\Users\chris\.claude\settings.json` (o cambia el modo de
permisos del hilo a uno que pregunte). Sin esa regla, el hilo no corre la etapa y lo avisa.

**Pausas vigentes:** la etapa 43 está en pausa por orden de Chris (3 dic) hasta que las lecciones estén estables, aunque su
hoja diga `si`. Las siguientes, solo cuando Chris las pida.
