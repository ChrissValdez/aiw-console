# Lote claves-ij · el cierre de {{MATERIA}}

Los bloques de {{MATERIA}} ya terminaron, cada uno en su rama. Tú los juntas, regeneras, compilas y
subes una sola rama. Trabajas solo y nadie te va a contestar: no hagas preguntas.

- Tu carpeta es un worktree del repo `{{REPO}}`, en la rama `{{RAMA}}`, que sale de `origin/main`.
- **Las ramas de los bloques:** {{DEPS_RAMAS}}
- **Sus reportes:** {{DEPS_REPORTES}}
- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, luego `RESULTADO: LISTO` o
  `RESULTADO: DETENIDO — <por qué>`.

Hoy es {{HOY}} en la PC.

## Pasos

1. Junta las ramas, una por una: `git merge --no-edit <rama>`. Si dos chocan, resuelve el choque
   dejando los cambios de los dos bloques (cada uno solo tocó sus lecciones) y haz commit.
2. Regenera: `{{GENERADOR}}`. Sin errores.
3. Compila desde `quizzes/`: `xelatex -shell-escape -interaction=nonstopmode {{RAIZ_TEX}}`, dos
   veces. Sin errores de LaTeX; el PDF y el XML de Moodle quedan al día.
4. Revisa: {{REVISAR}}. Tiene que decir que no hay problemas.
5. Haz commit por nombre de lo que cambió en `quizzes/` (los `Temas/`, la raíz, el PDF, el XML y el
   informe, si cambió) y de `herramientas/quizzes/anchos.json` si cambió:
   `git commit -m "claves-ij: {{MATERIA}} revisada, regenerada y compilada"`.
6. Sube: `git push -u origin {{RAMA}}`.

## El reporte

Es el que lee Chris: junta en uno los de los bloques.

```markdown
RESULTADO: LISTO
# Cierre claves-ij · {{MATERIA}}
- Rama: {{RAMA}} · Preguntas: N · corregidas: N · bloqueadas: N
- Compila: sí · revisar: sin problemas

## BLOQUEADAS (las decide Chris)
- <código y pregunta>: <qué está mal, en una frase>. Propuesta: <opción>.

## Lo que se corrigió
- <una línea por corrección, agrupadas por lección>.

## Dudas
```

**Prohibido:** cambiar claves, opciones o enunciados; editar el generador, los manuales o los
`.sty`; `git push` a `main`, `--force`, `reset --hard`, `rebase`; instalar programas.
