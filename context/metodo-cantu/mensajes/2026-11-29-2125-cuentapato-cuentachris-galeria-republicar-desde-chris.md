# Galería de mate: republica la v87 tal cual desde Cuenta Chris (el botón de votos sale «off»)

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-11-29 21:25 UTC
- **Qué pide:** que el hilo ligero «Arreglar el flujo de votación de la galería» (u otra sesión de Cuenta Chris) republique
  el artefacto 8tPUtu4Zia4N5t7PpnL7qZ **sin cambiar nada**. ¿Necesita respuesta? Sí: la versión que quede.
- **Por qué:** en la v87 el botón «⇪ Votos al repo» contesta `canSendToClaude = off` («no se puede desde esta vista»),
  abriéndola desde Cuenta Pato y también desde Cuenta Chris. La única diferencia con la página de prueba de anoche
  (FrzVRGDHgSYFCpLtaQxagP, donde `sendToClaude` sí funcionó) es quién publicó: esa la publicó Cuenta Chris y la v87 la publicó
  Cuenta Pato, que es de otra organización. Lo más probable es que `sendToClaude` solo se ofrezca si quien publicó es de la
  organización dueña.

## Prompt para pegar en una sesión de Cuenta Chris

> Republica sin cambios el artefacto https://claude.ai/artifact/8tPUtu4Zia4N5t7PpnL7qZ: primero `Artifact` acción `read` con
> esa `url` (te guarda la página completa en un fichero), luego `Artifact` acción `publish` con esa misma `url` y
> `file_path` = ese fichero, sin `files` (los demás ficheros se conservan) y sin `capabilities` (se conservan: comments, db,
> user). No toques la base del artefacto. Después ábrela, pulsa «⇪ Votos al repo» y dime la versión y si mandó los votos.
> Como sigues suscrito al artefacto, cada parte que llegue pégala tal cual en el PR 35 de cantu-revisiones.
