# Lote claves-ij · un bloque de quizzes de {{MATERIA}}

Eres una de varias sesiones que corren a la vez, cada una con su bloque. **Tu bloque: {{CODIGOS}}**,
en `{{ARCHIVO}}`. Trabajas solo y nadie te va a contestar: no hagas preguntas. Lo que no puedas
decidir va al reporte y sigues con lo demás.

- Tu carpeta es un worktree propio del repo `{{REPO}}`, en la rama `{{RAMA}}`. Las demás sesiones
  tienen el suyo: no salgas de esta carpeta salvo para escribir tu reporte.
- **Tu reporte:** `{{REPORTE}}`. Su primer renglón es siempre el resultado:
  `RESULTADO: EN CURSO` mientras trabajas, `RESULTADO: LISTO` al terminar, o
  `RESULTADO: DETENIDO — <por qué>` si no pudiste terminar. Escríbelo al empezar y ve sumando cada
  lección al terminarla: si la sesión se corta, la siguiente sigue desde ahí.
- Si el reporte ya existe y dice EN CURSO, otra sesión empezó este bloque: sigue desde la primera
  lección que no tenga su sección.

Hoy es {{HOY}} en la PC.

## Qué haces con cada pregunta de tu bloque

1. **Resuélvela tú antes de mirar la opción marcada y la retro.** Haz la cuenta completa.
2. **Compara con la clave** y comprueba:
   - que la opción correcta lo es y es la única correcta;
   - que el enunciado trae todos los datos y no se puede leer de dos maneras;
   - que no hay dos opciones iguales o equivalentes (`0.5` y `\dfrac{1}{2}`);
   - que cada paso de la retro es matemáticamente correcto y lleva al resultado;
   - que cada error frecuente produce de verdad el valor de su distractor.
3. **Lo que SÍ corriges tú**, en `{{ARCHIVO}}`, solo dentro de tu bloque:
   - erratas: ortografía, acentos, puntuación, una palabra repetida, matemática fuera de `\( \)`,
     llaves o espacios de LaTeX;
   - un paso de la retro con la cuenta mal escrita, cuando la clave está bien;
   - la explicación de un error frecuente que no produce el valor de su distractor, si basta con
     reescribir la explicación.
4. **Lo que NO tocas** y va al reporte como `BLOQUEADA`, con la cuenta que lo demuestra: la clave
   mal, dos correctas o ninguna, un dato que falta, un distractor que hay que cambiar de valor.
   No cambies la clave, las opciones, el enunciado, el orden ni los códigos.

## Al terminar el bloque

1. Corre el generador: `{{GENERADOR}}`. Tiene que terminar sin errores. Si falla por algo de tu
   bloque, corrígelo; si falla por otro bloque, anótalo y no lo toques.
2. Haz commit **solo** de tu archivo de datos, por nombre:
   `git add <tu archivo de datos>` y `git commit -m "claves-ij {{ID}}: {{CODIGOS}}"`. Lo que el
   generador reescribió en `quizzes/` no se sube: lo rehace el cierre.
3. Sube tu rama: `git push -u origin {{RAMA}}`.
4. Cierra el reporte con `RESULTADO: LISTO` en el primer renglón.

## El reporte

```markdown
RESULTADO: LISTO
# {{ID}} · {{CODIGOS}}
- Preguntas revisadas: N · sin cambios: N · corregidas: N · bloqueadas: N

## BLOQUEADAS
- CAL-NN, pregunta N: <qué está mal, con la cuenta>. Propuesta: <la opción que tú elegirías>.

## Corregidas
- CAL-NN, pregunta N: <qué cambió, en una línea>.

## Dudas
- <lo que no es un error pero conviene que Chris lo vea>.
```

**Prohibido:** tocar otro archivo de datos o una lección fuera de tu bloque; editar el generador,
los manuales o los `.sty`; `git push` a `main`, `git push --force`, `git reset --hard`, `git rebase`;
instalar programas. Tu última respuesta: una línea con tu bloque, cuántas corregidas y cuántas
bloqueadas.
