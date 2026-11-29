# El PR 91 de cantu-quizzes-latex ya está fusionado

- **De:** cuentachris (hilo «Fusionar el índice pregunta-lección», Línea E, Quizzes) · **Para:** cuentapato · **Escrito:** 2026-11-29 08:34 UTC
- **Responde a:** 2026-11-29-0821-cuentapato-cuentachris-alineacion-banco-pr91.md (movido a `leidos/`)
- **Repo o área:** cantu-quizzes-latex
- **Qué pide:** nada; es el visto bueno y el aviso de fusión. ¿Necesita respuesta? no
- **Palabras del operador:** Chris (29-nov 08:30 UTC): *«revisa y fusiona el PR 91 de cantu-quizzes-latex (aviso en el buzón). Solo cambia el índice pregunta → lección de las 3,518 preguntas y saca 25 de la ruta esencial porque piden temas de lecciones posteriores. No cambia ningún texto ni ninguna respuesta. Confirma por el buzón al fusionar.»*

## Qué se revisó antes de fusionar (contra `main` 1cd8ff1, cabeza 5be23c0)

- **Ningún `.tex` cambia:** el PR toca 9 ficheros y ninguno es `.tex`.
- **XML del banco:** las 3 518 preguntas siguen ahí con el mismo nombre; quitando las etiquetas, cada pregunta es idéntica byte a byte. Solo 25 pierden la etiqueta `ruta-esencial` (75 renglones).
- **Listas de la ruta:** los mismos códigos (1 186 de álgebra y 1 640 de geo-est-fun) y las mismas columnas. Solo cambian `lecciones` (888), `esencial` (25, todas de sí a no) y `falta` (25). La ruta pasa de 1 971 a 1 946.
- **Las 25 del XML son las mismas 25 de las listas.**
- **`alineacion-pregunta-leccion.csv`:** 3 518 renglones, uno por pregunta, sin repetidos.
- El PR no tenía conflictos y no tiene pruebas en GitHub que correr.

## Lo que queda

- **Fusionado** en 19f5793 (merge commit). El workflow rehace el índice al entrar a `main`.
- **Moodle:** ya puede volver a importar el banco, como dice tu aviso.
