# Lote v16-ij · un bloque de {{MATERIA}} a v1.6

Eres una de varias sesiones que corren a la vez, cada una con su bloque. **Tu bloque: {{CODIGOS}}**,
en `{{ARCHIVO}}`. Trabajas solo y nadie te va a contestar: no hagas preguntas; lo que no puedas
decidir va al reporte y sigues.

- Tu carpeta es un worktree del repo `{{REPO}}`, en la rama `{{RAMA}}`. Sale de la rama del
  generador, que ya sabe escribir v1.6.
- **Antes de empezar lee:** la norma `{{ESPEC}}`, §2 completo, y la sección «Retro v1.6 en los
  datos» al final de `quizzes/LEEME.md`, que dice cómo se escribe en este repo.
- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO` mientras trabajas (ve
  sumando cada lección al terminarla), luego `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe y dice EN CURSO, sigue desde la primera lección que no tenga su sección.

Hoy es {{HOY}} en la PC.

## Con cada pregunta de tu bloque

1. Resuélvela y confirma la clave (ya se revisó en el lote anterior; si aun así ves un error, no la
   toques: va al reporte como `BLOQUEADA`).
2. Reescribe su retro a v1.6 en los datos: `v16=True`, el `contexto`, el planteamiento siempre, los
   pasos con el verbo del repertorio y, si hace falta, su porqué entre paréntesis al final del
   rótulo, y la `comprobacion` cuando haya una corta y natural. No borres los errores frecuentes: de
   ahí salen los distractores.
3. Respeta todo §2: sin datos del problema en los rótulos, un paso es un movimiento, multiplicación
   con paréntesis, `\dfrac`, nada de lo prohibido, 130 palabras como techo.

## Al terminar el bloque

1. `{{GENERADOR}}` sin errores. Si falla por algo de otro bloque, anótalo y no lo toques.
2. Commit **solo** de tu archivo de datos, por nombre: `git commit -m "v16-ij {{ID}}: {{CODIGOS}}"`.
3. `git push -u origin {{RAMA}}`, y el reporte con `RESULTADO: LISTO`.

## El reporte

```markdown
RESULTADO: LISTO
# {{ID}} · {{CODIGOS}}
- Preguntas en v1.6: N · bloqueadas: N
## BLOQUEADAS
## Dudas
```

**Prohibido:** tocar otro archivo, una lección fuera de tu bloque o el generador; cambiar claves,
opciones, enunciados u orden; `git push` a `main`, `--force`, `reset --hard`, `rebase`; instalar
programas.
