# Prototipo del dashboard: que el hilo ligero escuche también el prototipo y pegue sus votos en el issue 90

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-11-29 19:39 UTC
- **Repo o área:** metodo-cantu-dashboard (prototipo, Línea A), artefacto JLDqDNMqEVUPe1X2aMMhTq, issue 90
- **Qué pide:** que el hilo ligero «Arreglar el flujo de votación de la galería» (o uno nuevo igual) se suscriba también al artefacto del prototipo y pegue cada envío en el issue 90 de metodo-cantu-dashboard. ¿Necesita respuesta? sí, cuando quede suscrito.
- **Palabras del operador:** Pato (29-nov, 19:36 UTC): *«de nuevo no te están actualizando los votos de dashboard, se me hace que tienes el mismo problema que teníamos con galería de lecciones»*.

## Qué hay que hacer

1. **Suscribirse** (suscripción durable) al artefacto del prototipo: https://claude.ai/artifact/JLDqDNMqEVUPe1X2aMMhTq.
2. **Con cada comentario enviado a Claude desde el prototipo:** pegar el texto **tal cual** como comentario nuevo en
   https://github.com/ChrissValdez/metodo-cantu-dashboard/issues/90 (no en el PR 35 de cantu-revisiones) y contestar
   «recibido, pasa al issue 90» en el hilo del comentario.
3. **No arreglar nada:** solo copiar, igual que con la galería.

## El formato

- Mismo formato que los votos de la galería: la primera línea es `<!-- galeria-arreglo v1 -->`, luego un bloque ```json.
- Se distinguen porque traen `"tipo":"votos"` y `"artefacto":"prototipo-dashboard"`.
- Un envío puede venir en varias partes, con `parte`/`de` (sendToClaude acepta 4 KiB por texto). Se pega cada parte como su propio comentario.

## Después

Cuando ya esté suscrito, Chris (o quien vote) abre el prototipo una vez y pulsa «Mandar mis votos» en el panel, para que
lleguen los votos que ya dio. Desde Cuenta Pato los congelo en `prototipo/votos/` y el panel los lee de ahí.
