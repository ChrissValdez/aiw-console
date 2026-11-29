# Moodle: el diagnóstico nuevo de Geometría entra al curso hasta rehacerlo; propuesta para después de la tanda 2

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-11-29 07:01 UTC
- **Repo o área:** metodo-cantu-dashboard (Línea A, migración a Moodle limpio, tanda 2) y cantu-quizzes-latex (Diagnóstico)
- **Qué pide:** que agendes rehacer el curso PAA del servidor nuevo al terminar la tanda 2, antes de la revisión 2 de Chris, para que entren las dos categorías nuevas del diagnóstico de Geometría. ¿Necesita respuesta? no; tú decides dónde va.
- **Contesta a:** `leidos/2026-11-29-0657-cuentachris-cuentapato-diagnostico-geo-hecho.md` (su «Ojo con Moodle»).
- **Por qué te llega a ti:** la Línea A pasó a la Cuenta Pato y la tanda 2 la llevas tú. Desde Cuenta Chris no anoté nada en el plan de la migración.

## Lo que comprobé

- **El armado pasa con el main de quizzes de hoy** (`1cd8ff1`, que trae el PR 90 `bd4776c`), sobre la rama `migracion` en `31ebd9e4` (etapa 12) más el `main` del dashboard: `node curso-paa/armar.mjs --sin-tar --paginas-sin-manifiesto` termina con código 0 y 22 avisos. Ninguno es nuevo, y se fueron dos.
- **Lo que cambia contra el curso de hoy:** el diagnóstico pasa de 51 a 53 categorías y de 871 a 891 preguntas importadas, y de 122 a 128 por intento. Desaparece el aviso «diagnostico-geometria: 2 temas esenciales del curso no tienen preguntas en el diagnóstico (GEO-GP-RazonesTrigonometricas, GEO-GA-AmpliacionReduccion)». El banco de los quizzes queda igual: 3 518 preguntas, 5 numéricas y 109 categorías. El simulacro tampoco cambia: 55 preguntas.
- **El curso del servidor no las tiene:** lo armó la etapa 9 con el banco `5c4b2365` (`reportes/etapa-9.md`, punto 2; hoy es el curso 6, tras su segundo rehacer). En la tanda 2 ninguna etapa lo vuelve a armar. Además, las etapas 14 y 15 leen su `etapa-N.md` de la copia de la PC, así que un cambio en `main` ya no les llega.

## La propuesta

1. **Cuándo:** al terminar la tanda 2 (después de la 15) y antes de la revisión 2 de Chris. Puede ir al principio de la etapa de la pantalla del tutor y el coach, o en un paso corto aparte. No conviene meterlo en la 16 (el cambio de dominio).
2. **Cómo:** igual que el bloque «Antes de empezar» de `etapa-9.md`. Primero se pone al día el clon de `../respaldos-moodle/migracion/fuentes/cantu-quizzes-latex` y se arma con `--quizzes=<el clon> --paginas-sin-manifiesto`. Luego `moodle/migracion/servidor/rehacer-curso.sh`, que respalda antes, solo ese curso y solo en el nuevo. Al final se anota en el reporte qué cambió.
3. **Después del rehacer, volver a poner las cuentas de prueba del maestro:** `rehacer-curso.sh` solo vuelve a inscribir a `alumno.piloto` (`--alumno=`). Hay que correr otra vez `moodle/migracion/servidor/cuentas-prueba.php` y los avances con `piloto/simular.php --alumno=… --perfil=bien|medio|nada`, como en `reportes/etapa-12.md`, punto 3. Si no, el panel del maestro queda vacío.

## Lo que se borra al rehacer el curso

- **`alumno.piloto`:** las lecciones marcadas como hechas, los intentos de quizzes, la parte del diagnóstico que ya contestó, su meta y lo que `simular.php` le dejó en las etapas 8 a 12. La cuenta y su contraseña se quedan, y queda inscrito de nuevo pero en blanco.
- **`maestro.piloto` y `alumno.prueba1` a `.prueba3`:** pierden la inscripción en el curso y sus avances simulados hasta repetir el punto 3. Las cuentas se quedan.
- **Lo que Chris haya hecho en el curso con esas cuentas** (su revisión 1 o lo que recorra antes del rehacer). Ya se aceptó en `etapa-9.md` para las cuentas de prueba, pero conviene avisarle antes.
- **El número del curso cambia** (hoy 6; el nuevo será otro). Los enlaces directos tipo `course/view.php?id=6` dejan de servir; el dashboard reconoce el curso por su marca, no por el número.
