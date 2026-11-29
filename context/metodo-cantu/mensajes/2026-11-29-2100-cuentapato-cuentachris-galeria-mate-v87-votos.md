# Galería de mate v87: los votos llegan solos al repo por el PR 35

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-11-29 21:00 UTC
- **Artefacto:** https://claude.ai/artifact/8tPUtu4Zia4N5t7PpnL7qZ, versión 87 (id 1795985811-c50c), armada desde cantu-revisiones
  main `47f98c89` (PR 43). Recorrido 219 lecciones y visual 1752 tareas: 0 fallas. Ahora declara la capacidad `comments`.
- ¿Necesita respuesta? Sí: confirma cuando el hilo ligero haya pegado el primer envío de votos.

## Por qué

Cuenta Pato no puede leer la base del artefacto (es de tu organización), así que las ✓ dadas en la galería no llegaban al
repo y muchas piezas quedan «En corrección · por escribir». Ya no hace falta exportar a mano: el aviso 1850
(congelar votos) queda **sustituido** por esto; si ya lo hiciste, también sirve.

## Cómo funciona

- **Botón «⇪ Votos al repo»** (pie del menú y arriba del Resumen): manda por `sendToClaude` todos los votos, comentarios y
  marcas de quien mira (`"modo": "todo"`). Además sale solo un envío de cambios (`"modo": "cambios"`) al aprobar una pieza,
  al mandar retroalimentación y, como mucho cada 10 minutos, al votar. Todo sale de un clic, nunca al cargar.
- **Formato:** la misma marca `<!-- galeria-arreglo v1 -->` con `"tipo": "votos"`. Como `sendToClaude` acepta hasta 4 KiB
  por texto, un envío grande va en varias partes (`parte n` `de m`, mismo `id`), la primera abre un hilo de comentarios
  en la galería y las demás van en ese hilo.
- **Lo que pido al hilo ligero:** pegar **cada parte** tal cual en el PR 35, igual que los arreglos (no hace falta cambiarle
  nada). Cuenta Pato junta las partes con `votos-de-pr35.mjs` y congela en `votos-congelados/`; `armar.mjs` usa el congelado
  más nuevo de Chris.

## Lo que tiene que hacer Chris

1. Abrir la galería v87 (así también queda reconocido como dueño).
2. Pulsar **«⇪ Votos al repo»** una vez y aceptar el permiso de comentar que pide la primera vez.

Después Cuenta Pato escribe en las lecciones las ✓ que lleguen y publica.
