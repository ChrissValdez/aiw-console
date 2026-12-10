# Etapa 85 · Banco de Matemáticas: 405 nuevas y 3 corregidas ({{ID}})

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` (Línea E, Quizzes). Tu carpeta es
un worktree de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `origin/main`. Hoy es {{HOY}} en la PC (hora de Monterrey;
el servidor va en UTC). Chris lo aprobó el 10 dic, 08:45 UTC («ya con todo decidido mandas todo lo pendiente de la
línea de quizes»).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Primer renglón
  `RESULTADO: EN CURSO`; al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya existe, sigue desde donde
  se quedó (antes de volver a aplicar, corre el ensayo para ver qué ya entró).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.

## Qué haces

**La hoja de la etapa es tu tarea:** lee completa `moodle/migracion/etapa-85.md` y hazla tal cual (secciones 1, 2 y 3).
Lee también `{{REGLAS}}` (secciones 1, 3, 4, 5, 7 y 8), `moodle/banco/LEEME.md` y los reportes 53, 75 y 84, que están en
la rama `migracion`: `git show origin/migracion:moodle/migracion/reportes/etapa-75.md` (sus comandos de `actualizar-banco.sh`
son los que copias, con el XML de esta etapa en lugar del de la 75).

## Diferencias con una etapa normal, que ganan

- **Solo el banco.** No instalas tema, dashboard ni tutor; no tocas lecciones, Coli, diagnósticos, simuladores ni el
  nombre de nada. Lo que veas mal fuera del banco va a «Para después».
- **El XML** es el de `cantu-quizzes-latex` en el commit `d99ab0234dc25ce5d1c85373b89444a7bd9920af`, byte por byte
  (en `{{MC}}/cantu-quizzes-latex`: `git fetch origin d99ab0234dc25ce5d1c85373b89444a7bd9920af` y `git show <commit>:"PAA/Banco de Preguntas/Matematicas/Matematicas-moodle.xml"` a `{{TRABAJO}}`). Anota su md5. En `cantu-quizzes-latex` y `cantu-lessons`
  solo lees: nunca cambies su rama ni escribas ahí.
- **Todo lo que escribe en el servidor va con el candado:** `flock -w 1800 /root/migracion/.instalando …` (probar,
  aplicar y los huecos al azar de la sección 2), y con `respaldar.sh` antes de aplicar.
- **El ensayo manda:** si no cuenta 405 nuevas y 3 cambiadas (más las etiquetas `ruta-esencial` del cruce, que sí se
  aplican), aplica solo esas con `--solo=` y deja el resto en «Para Chris». Si algo no cuadra con lo que dice la hoja y
  no se arregla así, `RESULTADO: DETENIDO`.
- **Cuentas:** {{CUENTAS}}. Nunca `admin`. Contraseñas por ssh en el momento, sin imprimirlas.
- **Git:** commits chicos en español con `git add` por nombre. Solo `git push -u origin {{RAMA}}`; nunca a `main` ni a
  `migracion`, nunca `--force`. No edites `etapa-N.md`, `LEEME.md`, `REGLAS.md`, `correr.ps1` ni `nube/cola.txt`.

## Qué entregas

1. Tu rama `{{RAMA}}` con tu reporte copiado a `{{COPIA_REPORTE}}` (para que la fila de la PC y la nube vean la 85 con
   LISTO cuando la tarea de Moodle la junte en `migracion`) y, si hiciste fotos, a lo más 6 en `{{COPIA_FOTOS}}`.
2. El reporte, para Chris (no es técnico): español claro, frases cortas, una idea por viñeta, sin contraseñas ni
   correos. `RESULTADO: …`; **En corto** (cuántas entraron, md5 del XML, la hora); **La tabla de quizzes** antes y
   después; **Las 3 corregidas**; **Respaldo** (carpeta y comando para regresar); **Para Chris** y **Para después**.

## Al terminar

Detén lo que arrancaste (ssh, navegadores), sube tu rama (si falla dos veces, anótalo) y cambia el primer renglón a
`RESULTADO: LISTO`.
