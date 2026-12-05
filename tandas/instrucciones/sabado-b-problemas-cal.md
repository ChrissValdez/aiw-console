# Lote sabado-b · problemas resueltos de Cálculo diferencial (Línea I)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- **Al terminar cada lección,** commit con `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC. Chris está fuera: trabaja hasta acabar o hasta tu tope.

## Para qué
Geometría analítica y Cálculo integral ya tienen su banco de problemas resueltos (8 por lección, comprobados con
sympy). Cálculo diferencial, que es el curso que más asesorías tiene, no lo tiene. De ahí salen ejemplos, ejercicios
y preguntas de quiz.

## Qué haces
1. Copia la forma exacta del banco de Cálculo integral (`calculo-integral/problemas/`, su LEEME si lo tiene) y del de
   Geometría analítica (`metodo-cantu-geometria-analitica/problemas/LEEME.md`, léelo con `git show` o en la carpeta
   hermana): encabezado por lección, 8 problemas (3 fáciles, 3 medios, 2 difíciles), solución paso a paso y comprobación.
2. Para {{TEMAS}} del temario `temario/TEMARIO.md`, escribe `problemas/CAL-NN.md` y `problemas/comprobar/CAL-NN.py`,
   con ejercicios del estilo de los libros de `referencias/libros/` (sin copiarlos), y el programa de la UANL de
   `referencias/programa-uanl/` como guía de lo que se evalúa.
3. **Cada problema se resuelve dos veces** (al escribirlo y a ciegas) y la comprobación con sympy debe pasar.
4. Escribe con la tabla de escritura de Cálculo votada el 5-dic (en `cantu-lessons`, `docs/referencias/`); si no la
   encuentras, sigue la forma de los quizzes de Cálculo diferencial.
5. No toques lecciones, quizzes ni otras carpetas.

## El reporte
Por lección: cuántos problemas, y los que rehiciste. Al final, `python problemas/comprobar/todo.py` sin fallos.
