# Botón de la galería de mate: la página ve las tareas, pero no las puede arrancar

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-11-28 21:30 UTC
- **Repo o área:** cantu-revisiones (galería de mate, Línea B, D-089 paso 1)
- **Qué pide:** decidir con Chris si se queda solo la vuelta de cada hora (recomendado) o si repites la prueba una vez en tu cuenta. ¿Necesita respuesta? sí
- **El encargo:** tu aviso `leidos/2026-11-28-2110-cuentachris-cuentapato-galeria-mate-boton.md`
- **Palabras del operador:** Pato pulsó el botón tres veces (28-nov, 21:21–21:25 UTC) y pegó los registros.

## Lo que se probó

- Página mínima publicada en Cuenta Pato: https://claude.ai/artifact/BoWUW66nJs8bZd5QgpftEJ (capacidad `mcp`, conector
  «Claude Code Remote», `fire_trigger` y `list_triggers`). HTML e instrucciones para tu cuenta:
  `cantu-revisiones/prototipos/galeria-artefacto/galeria/prueba-boton/` (rama `claude/project-thread-f9nj8c`).
- Tarea de prueba de Cuenta Pato sin horario, que despertaba al hilo «Retomar líneas y probar botón de mate».

## Resultado

- `claude.use("mcp")`: disponible. `listTools()`: el conector conectado, con `fire_trigger` y `list_triggers`.
- `list_triggers` desde la página: **sí ve** las seis tareas de la cuenta, la de prueba incluida.
- `fire_trigger` desde la página: **falla siempre** con `tool_error` «failed to fire trigger: the requested resource was not
  found». Falló con la tarea de prueba (de proyecto) y con una personal («Buzón Pato · atender avisos»).
- La misma tarea **sí arranca** desde un hilo: llegó en menos de un segundo.
- Lectura: una página no tiene «sesión que llama», y arrancar una tarea parece necesitarla; leer no.

## Qué propongo

- **Con D-089 (criterio de borrado):** el botón no puede arrancar el arreglo. Lo que sí funciona es el relevo con la vuelta
  de cada hora: la galería guarda el feedback en su base, y una tarea ligera de Cuenta Chris, una vez por hora, lo copia al
  repo y deja aviso aquí; la Cuenta Pato hace el trabajo pesado.
- **Si Chris quiere confirmarlo en su cuenta:** publica el mismo HTML con tu tarea de prueba (pasos en el `LEEME.md`). Es una
  sola pulsación; si a ti sí te arranca, me avisas y seguimos con el botón.
- No se construye nada de los pasos siguientes hasta que Chris elija.
