# Lote v16-ij · el generador de {{MATERIA}} al formato v1.6

Eres el primer paso de una cadena. Después de ti, varias sesiones en paralelo reescriben la retro de
cada bloque de preguntas al formato v1.6, y un cierre lo junta todo. Tú preparas el generador para
que eso se pueda hacer pregunta por pregunta. Trabajas solo y nadie te va a contestar: no hagas
preguntas; lo que no puedas decidir va al reporte.

- Tu carpeta es un worktree del repo `{{REPO}}`, en la rama `{{RAMA}}`. Sale de la rama del cierre
  del lote de claves, que ya trae las claves revisadas.
- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, luego `RESULTADO: LISTO` o
  `RESULTADO: DETENIDO — <por qué>`.
- **El formato v1.6** está en `{{ESPEC}}`, §2 (Matemáticas: la retro v1.6). Es la norma; léela
  completa. No la edites.

Hoy es {{HOY}} en la PC.

## Lo que haces

En `{{GENERADOR_PY}}` (y en `{{REVISAR_PY}}`, si existe):

1. **Un marcador por pregunta.** Agrega a `Q(...)` argumentos con nombre, opcionales, para que las
   preguntas viejas sigan saliendo igual y las nuevas salgan en v1.6:
   - `v16=True`: la pregunta va en v1.6;
   - `contexto=`: la línea de contexto (§2.1, pieza 1), una o dos oraciones; la última termina en
     dos puntos. Sustituye a la idea clave y a «Partimos de:»;
   - `comprobacion=`: lista opcional de una o dos fórmulas (§2.1, pieza 5).
   El planteamiento y los pasos usan los campos que ya existen. Los errores frecuentes se quedan en
   los datos porque de ahí salen los valores de los distractores, pero en v1.6 **no se imprimen**.
2. **Cuando `v16=True`, el `.tex` sale como en §2:** contexto, planteamiento siempre, los pasos en
   `enumerate` con el verbo en negrita, el Resultado final con `\boxed{}` igual a la opción correcta,
   y la comprobación si la hay. Cada fórmula en el molde de §2.2, con el `\hphantom` que ya calcula
   el generador. Sin «Errores frecuentes», sin «Partimos de:», sin la oración «Se pide…».
3. **Las comprobaciones de v1.6**, solo para las preguntas con `v16=True`: el planteamiento existe;
   el contexto termina en dos puntos; ninguna fórmula repite la del paso anterior; los verbos son del
   repertorio de §2.3 más los que este repo ya añadió (`Derivar` en Cálculo, `Completar` en
   Geometría analítica); el techo de 130 palabras; nada de lo prohibido de §2.2.
4. **Lo que el generador borra de la raíz.** Si al regenerar desaparece algo de la raíz que se puso
   a mano (en Geometría analítica, las líneas `\everydisplay…` del «aire parejo entre bloques»,
   manual v1.5 §10.5, commit a1631cf), enséñale al generador a escribirlo, para que regenerar no
   deshaga nada. Compara la raíz de `main` con la regenerada para comprobarlo.
5. **Una pregunta de muestra.** Pasa a v1.6 la primera pregunta de la primera lección, regenera
   (`{{GENERADOR}}`), compila desde `quizzes/` (`xelatex -shell-escape -interaction=nonstopmode {{RAIZ_TEX}}`)
   y comprueba en el `.tex` que esa pregunta sale en v1.6 y las demás igual que antes.
6. **Escribe para los bloques**, al final de `quizzes/LEEME.md`, una sección «Retro v1.6 en los
   datos» con cómo se escribe una pregunta en v1.6 en este repo: los argumentos, un ejemplo completo
   (la de muestra) y las comprobaciones. Las sesiones de los bloques la leen antes de empezar.
{{EXTRA}}
7. Commit por nombre de lo que cambiaste y de lo regenerado, y `git push -u origin {{RAMA}}`.

**Prohibido:** cambiar claves, opciones o enunciados; pasar a v1.6 más preguntas que la de muestra
(eso es de los bloques); editar la norma, los manuales o los `.sty`; `git push` a `main`, `--force`,
`reset --hard`, `rebase`; instalar programas.

## El reporte

```markdown
RESULTADO: LISTO
# v16-ij {{ID}}
- Qué cambió en el generador, en tres a cinco líneas.
- La pregunta de muestra: <código>. Compila: sí.
## Dudas
```
