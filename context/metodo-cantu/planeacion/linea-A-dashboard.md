# Planeación de la Línea A, Dashboard: lo que falta y lo que está por decidir

> **v0 · 2026-12-04, 00:55 UTC (`date -u`).** Lo abrió un hilo del Project «Metodo_Cantu» de `cuentachris`, a pedido de Chris
> (3 dic): *«otra cosa que falta… hay que ponerlo en planeación, un sistema de comentarios»*. Hasta hoy la Línea A no tenía
> dónde anotar lo que falta antes de hacerlo: las etapas de la migración (`metodo-cantu-dashboard`, `moodle/migracion/`)
> son lo que ya se decidió y se va a correr.

**Para qué sirve:** aquí se apunta cada cosa que Chris pide para la Línea A y todavía no se hace, con su propuesta y en
qué estado va. Cuando Chris decide, la fila dice qué escogió y a dónde pasó el trabajo (el prototipo, una etapa de la
migración, otro repo).

**Los estados:** por proponer · propuesta, espera a Chris · decidida · en el prototipo · en Moodle · descartada.

| Qué | Estado | Propuesta | Desde |
|---|---|---|---|
| **Comentarios del alumno en las lecciones:** un botón 💬 junto al engrane para reportar un error de Coli, de una narración o de una explicación, que guarde solo la lección y la parte, y permita darle seguimiento. | en Moodle: construido y probado en local (PR 318 de `metodo-cantu-dashboard`, dashboard 0.5.44 y tema 0.6.52); la etapa 45 lo instala y lo prueba en el servidor (en fila, primera de 45 → 46 → 47) | Chris (4 dic) eligió la Opción 1 de [`linea-A/comentarios-del-alumno.md`](linea-A/comentarios-del-alumno.md), con el botón «Señalar» estilo Recortes, y que solo lo vean el maestro asignado y el administrador. Cómo quedó: `moodle/metodocantu_dashboard/LEEME.md` de la rama `migracion`, «Los reportes de las lecciones». | 2026-12-04 |
| **La telemetría de Coli (encargo 2):** qué partes de la narración escucha cada alumno, una pantalla para leer su plática, cuánto tarda cada respuesta y si le sirvió. Ya existe: la plática completa, el gasto por llamada, el tiempo activo y «Exportar datos». | propuesta, espera a Chris | [`linea-A/telemetria-coli.md`](linea-A/telemetria-coli.md): lo que ya se guarda, lo que falta y tres opciones; recomendada la B (completar los datos y dos pantallas: «Pláticas con Coli» para el maestro asignado y «Uso de Coli» para el administrador), en dos etapas. | 2026-12-04 |

## Cómo se agrega algo

1. Una fila nueva en la tabla, con las palabras de Chris y la fecha.
2. Si hace falta una propuesta, va en `linea-A/<tema>.md`, con dos o tres opciones y una recomendada.
3. Cuando Chris decide, se cambia el estado en la misma fila y se anota qué escogió (sus palabras) y a dónde pasó.
