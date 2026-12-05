# Lote sabado-c · referencias de {{MATERIA}} (investigación, sin problemas propios)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- Al terminar cada parte, commit con `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC.

## Lo que NO haces
**No inventas problemas, quizzes ni lecciones propias.** Chris quiere primero las referencias reales; los problemas
propios vendrán más adelante, basados en lo que encuentres. Lo único que pasas a LaTeX (fase 2) son problemas de
referencia reales, con su fuente. Tampoco tocas otras carpetas.

## Para qué
Chris da asesorías a alumnos de carrera de la UANL. Antes de crear material de {{MATERIA}} quiere saber, con fuentes,
qué se enseña, con qué libros, y qué tipo y dificultad de problemas se evalúan. {{ALCANCE}}

## El método: el mismo de Cálculo diferencial y Geometría analítica
La base de cada materia es **el programa oficial vigente de la UANL y los libros que ese programa cita como
bibliografía**, igual que en `referencias/README.md` de la raíz de este repo (léelo primero y copia su forma). Marca
como **libro principal** el que el programa analítico cita por páginas o capítulos en cada fase o unidad. Los
exámenes, problemarios y fuentes abiertas complementan esa base; no la reemplazan.

**Libros con derechos de autor:** no los descargues de sitios piratas ni de copias no autorizadas. Si el libro está
libre de forma legal (editorial, autor o repositorio de la UANL), descárgalo a `libros/`. Si no, anótalo en la lista
«Libros que Chris debe conseguir» (abajo).

## Qué haces
Busca en la web, empezando por fuentes oficiales de la UANL, y guarda todo en `{{CARPETA}}/referencias/`:
1. **Programas oficiales:** el programa sintético y analítico de cada facultad que lleva la materia (PDF descargado en
   `programa-uanl/`, con el nombre de la facultad y el año). Anota el plan, las unidades, la evaluación y la bibliografía.
2. **Libros que piden las facultades:** cuáles son, qué edición, qué capítulos cubren cada unidad. No copies su
   contenido; anota capítulo, sección y qué ejercicios trae (por ejemplo «Stewart 2.3, ejercicios 1 a 40, límites
   algebraicos, de fácil a difícil»).
3. **Exámenes y problemarios publicados:** exámenes de academias, problemarios, guías de estudio o de extraordinario
   que publiquen las facultades o sus maestros (repositorio digital de la UANL, páginas de academia, Google Drive
   públicos enlazados desde sitios de la UANL). Descarga los públicos a `examenes/` y anota de dónde salen. Si un sitio
   pide inicio de sesión o pago, no entres: solo anótalo.
4. **Otras fuentes serias:** cursos abiertos de universidades mexicanas con el mismo temario, con su enlace.

## El entregable: `{{CARPETA}}/referencias/REFERENCIAS.md`
En español claro, fácil de leer:
- **Resumen arriba:** en cinco viñetas, qué tan buenas son las referencias que hay y qué falta.
- **Una tabla por unidad del programa:** tema · fuente · enlace o ruta · qué problemas trae (tipo, cantidad, dificultad)
  · si trae soluciones.
- **Tabla de libros:** libro · edición · facultad que lo pide · capítulos por unidad.
- **Tabla de exámenes:** facultad · año · tipo (parcial, ordinario, extraordinario) · temas · ruta.
- **Lo que no se encontró**, y cómo se podría conseguir (por ejemplo, pedir a un alumno).
- **Libros que Chris debe conseguir:** una lista corta, ordenada por importancia: libro · edición que pide el
  programa · si es el principal · para qué unidades sirve · si otra edición cercana basta. Máximo cinco por materia.

## Fase 2: los mejores problemas de referencia, en LaTeX
Haz esta fase solo cuando `REFERENCIAS.md` esté completo y commiteado.

**Cuáles:** solo los que vale la pena tener en la base. Primero los de exámenes y problemarios reales de la UANL;
después los de fuentes abiertas serias. De libros comerciales no copies enunciados: ahí basta con la referencia en
`REFERENCIAS.md`. Escoge por calidad y representatividad (que cubran las unidades y la dificultad real de examen),
no por cantidad: **máximo 30 por materia**. Si no hay 30 que valgan la pena, pon menos y explica por qué.

**Formato:** el mismo de los quizzes ya aprobados de este repo. Lee antes `quizzes/LEEME.md` y copia la clase y los
paquetes de `quizzes/components/` y el logo de `quizzes/logo/`. Cada problema va como pregunta `multi` de opción
múltiple con su código, su nivel (Fácil, Media o Difícil) y **retroalimentación v1.6** (línea de contexto,
planteamiento, pasos numerados, resultado final enmarcado y comprobación opcional, con el mecanismo A de los bloques
matemáticos), igual que `quizzes/Temas/CAL-15.tex`. Si el problema original es abierto, conviértelo en opción
múltiple con distractores de errores típicos, sin cambiar lo que pide. Resuelve tú cada problema y verifica la
respuesta; si no estás seguro de una, no la incluyas.

**Fuente en cada pregunta:** debajo del código, un comentario `% Fuente: <facultad o autor> · <documento> · <año> ·
<problema n> · <ruta o enlace>`. Así la base sabe de dónde salió cada cosa.

**Dónde:** `{{CARPETA}}/referencias/latex/`, con un archivo por unidad (`Temas/REF-<unidad>.tex`), una raíz que los
junte y su PDF compilado con XeLaTeX (nunca pdfLaTeX). Debe compilar sin errores. No toques `quizzes/` ni
`herramientas/` del repo: aquí solo lees.

Agrega en `REFERENCIAS.md` una sección «Problemas pasados a LaTeX» con cuántos hay por unidad y de qué fuente.

## El reporte
Lo que encontraste, lo que no, la lista de libros que Chris debe conseguir, cuánto material de examen real hay por unidad, y cuántos problemas pasaste a LaTeX
(con la ruta del PDF).
