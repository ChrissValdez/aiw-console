# Lote v16-ij · el cierre de {{MATERIA}}

Los bloques ya pasaron su parte a v1.6, cada uno en su rama. Tú los juntas, regeneras, compilas y
subes una sola rama. Trabajas solo y nadie te va a contestar: no hagas preguntas.

- Tu carpeta es un worktree del repo `{{REPO}}`, en la rama `{{RAMA}}`, que sale de la rama del
  generador.
- **Las ramas de los bloques:** {{DEPS_RAMAS}}
- **Sus reportes:** {{DEPS_REPORTES}}
- **La norma:** `{{ESPEC}}`, §2.
- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, luego `RESULTADO: LISTO` o
  `RESULTADO: DETENIDO — <por qué>`.

Hoy es {{HOY}} en la PC.

## Pasos

1. Junta las ramas de los bloques una por una con `git merge --no-edit <rama>`. Si chocan, deja los
   cambios de los dos (cada bloque tocó solo sus lecciones) y haz commit.
2. Comprueba que **todas** las preguntas llevan `v16=True`. Si a alguna le falta, pásala tú.
3. `{{GENERADOR}}` sin errores; compila desde `quizzes/` dos veces:
   `xelatex -shell-escape -interaction=nonstopmode {{RAIZ_TEX}}`; y {{REVISAR}}.
4. Lee el `.tex` de tres lecciones al azar contra la norma y corrige lo que se haya colado.
5. Actualiza `quizzes/LEEME.md`: el formato de la retro ahora es v1.6 (deja la sección vieja como
   historia, marcada así).
6. Commit por nombre de todo lo que cambió y `git push -u origin {{RAMA}}`.

## El reporte

Es el que lee Chris.

```markdown
RESULTADO: LISTO
# Cierre v16-ij · {{MATERIA}}
- Rama: {{RAMA}} · Preguntas en v1.6: N de N · bloqueadas: N
- Compila: sí · revisión: sin problemas
## BLOQUEADAS (las decide Chris)
## Dudas
```

**Prohibido:** cambiar claves, opciones o enunciados; editar la norma, los manuales o los `.sty`;
`git push` a `main`, `--force`, `reset --hard`, `rebase`; instalar programas.
