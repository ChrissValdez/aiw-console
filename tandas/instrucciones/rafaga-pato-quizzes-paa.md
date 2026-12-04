# Lote rafaga-pato · segunda revisión de un grupo de quizzes del PAA ({{GRUPO}})

Eres una de varias sesiones que corren a la vez esta noche, cada una con su grupo de archivos. **Tu grupo: {{GRUPO}}**,
los `.tex` de `{{CARPETA}}` cuyo nombre empieza con `{{PREFIJOS}}`. Trabajas solo y nadie te va a contestar: no hagas
preguntas. Lo que no puedas decidir va al reporte y sigues con lo demás.

- Tu carpeta es un worktree propio del repo `{{REPO}}`, en la rama `{{RAMA}}`. No salgas de ella salvo para tu reporte.
- **Tu reporte:** `{{REPORTE}}`. Su primer renglón es siempre el resultado: `RESULTADO: EN CURSO` mientras trabajas,
  `RESULTADO: LISTO` al terminar, o `RESULTADO: DETENIDO — <por qué>`. Escríbelo al empezar.
- **Si el reporte ya existe**, una sesión anterior empezó el grupo y se cortó: sigue con el primer archivo que no tenga
  su sección en el reporte.
- **Los tokens de esta cuenta se acaban esta noche.** Por eso trabajas archivo por archivo: al terminar cada uno, haz
  commit solo de ese `.tex` y `git push origin {{RAMA}}`, y agrega su sección al reporte. Si la sesión se corta, solo
  se pierde el archivo en curso.

Hoy es {{HOY}} en la PC.

## Para qué

Este banco ya pasó la revisión v1.6 (noviembre). Chris quiere saber **en qué estado está de verdad** y que quede
**sin errores** antes de que lo vean alumnos reales. Es una segunda revisión ciega: no reescribes retros, buscas errores.

## Qué haces con cada archivo

1. **Lee las preguntas en forma compacta:** `python PAA/revision-v1.6/herramientas/retro.py preparar "<archivo>"` deja un
   `.md` en `PAA/revision-v1.6/trabajo/`. Léelo a él, no el `.tex` (si `python` no existe, usa `py`). No subas ese `.md`.
2. **Resuelve cada pregunta tú antes de mirar la clave y la retro.** En Matemáticas haz la cuenta completa; en Español
   localiza en el pasaje las líneas que contestan.
3. **Compara y comprueba:** que la opción marcada es correcta y la única correcta; que el enunciado trae todos los datos y
   no se lee de dos maneras; que no hay dos opciones equivalentes; que cada paso de la retro es correcto y lleva al
   resultado; que cada error frecuente produce de verdad su distractor.
4. **Lo que SÍ corriges tú en el `.tex`:** erratas que no cambian lo que se evalúa (ortografía, acentos, puntuación,
   palabra repetida, matemática fuera de `\( \)`, llaves o espacios de LaTeX) y un paso de la retro con la cuenta mal
   escrita cuando la clave está bien. Conserva los finales de línea del archivo. Las reglas de formato son las de
   `PAA/revision-v1.6/INSTRUCCIONES-REVISION.md` y `PAA/ANATOMIA-DE-UNA-PREGUNTA.md`.
5. **Lo que NO tocas** y va al reporte como `BLOQUEADA`, con la cuenta o la cita que lo demuestra: clave mal, dos
   correctas o ninguna, un dato que falta, un distractor que hay que cambiar de valor. No cambies clave, opciones,
   enunciado, orden ni códigos.
6. **Compila el archivo** como dice `PAA/CADENA-DE-HERRAMIENTAS.md` si es rápido; si no se puede, dilo en el reporte.

## El reporte, por archivo

Una sección por archivo con: cuántas preguntas revisaste, cuántas sin nada, las erratas que corregiste (una línea cada
una) y las `BLOQUEADA` con su demostración. Al final del reporte, un resumen del grupo en tres renglones: preguntas
revisadas, erratas corregidas y preguntas bloqueadas que necesitan a Chris.

No toques `main`, ni `PAA/INDICE.csv`, ni `PAA/INDICE.html`, ni archivos fuera de tu grupo.
