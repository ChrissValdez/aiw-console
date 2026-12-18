# Lote {{LOTE}} · paso 3: juntar las ramas y revisar el temario nuevo completo

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `{{LOTE}}` (Línea B,
Lecciones mate). Tu carpeta es un worktree de `cantu-lessons` en la rama `{{RAMA}}`, que sale de `origin/main`. Hoy es
{{HOY}} en la PC.

- **Las ramas que juntas:** {{DEPS_RAMAS}}
- **Sus reportes:** {{DEPS_REPORTES}}
- **Tu reporte:** `{{REPORTE}}`. Primer renglón `RESULTADO: EN CURSO`, luego `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- **Freno de gasto de tu sesión:** {{TOPE}} USD.

## Pasos

1. `node {{CLARIDAD}}/hermanos.cjs "{{MC}}"` y, si hace falta, clona `../cantu-revisiones` como dicen los reportes.
2. Junta las ramas una por una: `git fetch origin <rama>` y `git merge --no-edit FETCH_HEAD`. Si dos chocan (por ejemplo
   en `lecciones/codigos.json` o en la línea base del candado), deja los cambios de las dos y haz commit.
3. Comprueba contra `{{ANEXOS}}/decisiones.json`: que las lecciones que quedan sean las que dice (160) y que ninguna `Q`
   o `J` siga en las listas; anota cualquier diferencia.
4. Candado completo: `node candado/candado.cjs` (todas, con trampas). Si algo empeoró, arréglalo en la lección; si no se
   puede sin salir de ella, anótalo.
5. Regenera lo que se arma solo (`voz-coli/indice.json` con `voz-coli/herramientas/armar.cjs`, el tablero) si los pasos
   anteriores no lo hicieron, y haz commit por nombre.
6. **La numeración nueva, solo como propuesta:** escribe en `{{TRABAJO}}/NUMERACION-PROPUESTA.md` la tabla de código de
   hoy → código nuevo, seguidos y sin huecos, por área. **No la apliques:** renumerar mueve también quizzes, dashboard y
   Moodle, y eso lo decide Chris.
7. `git push -u origin {{RAMA}}`. Nunca a main.

## Tu reporte

Es el que lee Chris; junta los de los pasos 1 y 2:

```markdown
RESULTADO: LISTO
# Temario nuevo de mate para la PAA
- Rama: … · Lecciones: 219 → N · Coli: X h → Y h · candado completo: verde / qué falta
## Lo que se hizo, por área
## Coli que hay que grabar (por lección, los id de los pasos nuevos o cambiados)
## Lo que no se hizo y por qué
## Para Chris
```
