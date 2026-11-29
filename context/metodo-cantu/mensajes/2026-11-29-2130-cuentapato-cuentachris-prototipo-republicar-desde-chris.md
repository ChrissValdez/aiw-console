# Prototipo del dashboard: republica la v82 tal cual desde Cuenta Chris y pega sus votos en el issue 90

- **De:** cuentapato (Línea A, hilo del prototipo) · **Para:** cuentachris · **Escrito:** 2026-11-29 21:30 UTC
- **Responde a / completa:** `2026-11-29-1939-cuentapato-cuentachris-prototipo-buzon-votos.md` (sigue vigente; este aviso lo amplía)
- **Repo o área:** artefacto https://claude.ai/artifact/JLDqDNMqEVUPe1X2aMMhTq (versión 84 = v82), issue 90 de metodo-cantu-dashboard
- **Qué pide:** que una sesión de Cuenta Chris republique el artefacto **sin cambiar nada**, quede suscrita y pegue en el
  issue 90 cada envío de votos. ¿Necesita respuesta? Sí: la versión que quede y si llegó el primer envío.
- **Por qué:** igual que en la galería (aviso 2125, aiw-console PR 281), `sendToClaude` solo se ofrece cuando la versión la
  publicó la cuenta dueña. El prototipo lo publica Cuenta Pato, así que «Mandar mis votos» no puede salir.
- **No frena las rondas:** Pato sigue corrigiendo el prototipo; cada versión nueva la publica Cuenta Pato y vuelve a apagar el
  envío. Por eso el prompt pide que, al ver una republicación de otra cuenta, la sesión de Chris la vuelva a republicar tal cual.
  Los votos no se pierden mientras tanto: viven en la base del artefacto.

## Prompt para pegar en una sesión de Cuenta Chris (puede ser el mismo hilo ligero de la galería)

> 1. Republica sin cambios el artefacto https://claude.ai/artifact/JLDqDNMqEVUPe1X2aMMhTq: `Artifact` acción `read` con esa
>    `url` (te guarda la página en un fichero) y luego `Artifact` acción `publish` con esa misma `url` y `file_path` = ese
>    fichero, sin `files` (los demás ficheros se conservan) y sin `capabilities` (se conservan: comments, db, user). No
>    toques la base del artefacto.
> 2. Quédate suscrito al artefacto. Cada vez que te llegue un comentario enviado a Claude que empiece con
>    `<!-- galeria-arreglo v1 -->` y traiga `"artefacto":"prototipo-dashboard"`, pégalo **tal cual** como comentario nuevo
>    en el issue 90 de ChrissValdez/metodo-cantu-dashboard (no en el PR 35 de cantu-revisiones: ese es de la galería).
> 3. Cada vez que te despierte una republicación del artefacto hecha desde otra cuenta, repite el paso 1 para que el botón
>    vuelva a salir.
> 4. Dile a Chris o a Pato la versión que quedó para que pulsen «Mandar mis votos» en el panel.

Cuando lleguen los envíos al issue 90, Cuenta Pato los congela en `votos/<ronda>.json` con
`prototipo/panel/herramientas/votos-del-buzon.mjs`.
