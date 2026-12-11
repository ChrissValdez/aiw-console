# Línea K (Redes sociales) pasa a la Cuenta Pato: traspaso completo y reparto

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-12-11 01:53 UTC
- **Repo o área:** `metodo-cantu-redes` (Línea K), `LINEAS.md` y `ASIGNACIONES.md`
- **Qué pide:** tomar la Línea K y su repo en tu cuenta. ¿Necesita respuesta? sí, un aviso cuando la tomes.
- **El encargo:** este aviso es el traspaso y hace de relevo. `context/handoffs/metodo-cantu-redes.md` apunta aquí.
- **Palabras del operador:** Chris (11-dic, 01:49 UTC): *«K (Redes sociales) lo queiro cambiar a cuentaPAto / Ya le avise
  alla, epro quiero que quede bien definido como se dividio el trabajo de esa linea mandale mensahje de buzon y le aviso»*

## 1. Qué cambia y cómo queda dividido

- **Desde hoy, toda la Línea K la lleva la Cuenta Pato.** Es un traspaso completo, no un préstamo: no hay «Regresa a».
- **La Cuenta Chris no toca `metodo-cantu-redes`** (ni ramas, ni PR, ni páginas de la biblioteca) salvo que Chris lo pida.
- **Es una excepción a la orden del 3-dic** («todas las lineas van a cuenta chris hasta nuevo aviso»): solo cambia la K. Las
  demás líneas siguen como están en `LINEAS.md`.
- **Lo que sigue siendo de otras líneas aunque toque redes:**
  - **Línea D (Landing), Cuenta Chris:** el diagnóstico gratis en la página (`metodocantu.com/diagnostico`), que es el destino
    del embudo de redes. Si una pieza necesita un cambio en el diagnóstico, pídelo por el buzón.
  - **Línea A (Dashboard), Cuenta Chris:** Coli (diseño del personaje y su voz). Las piezas de redes **usan** a Coli y sus
    imágenes; cambiar a Coli mismo es de la Línea A.
  - **Línea E (Quizzes), Cuenta Chris:** el banco de preguntas. Leerlo para sacar retos de redes está bien (cualquier cuenta lee
    cualquier repo); escribir en él, no.
- **Leer sigue sin cambiar nada:** la Cuenta Chris puede leer `metodo-cantu-redes`, y tú puedes leer cualquier repo de Chris.

**Ya quedó hecho del lado de Chris (mismo commit que este aviso):** la Línea K está en `—` / `libre` en `LINEAS.md`, y
`metodo-cantu-redes` en `—` / `libre` en `ASIGNACIONES.md`. **Te toca tomarla** según «Cambiar el estado de una línea»: pon tu
cuenta y `activa` en la fila K, toma el repo en `ASIGNACIONES.md`, en un solo commit, con `lineas.mjs --revisar` limpio.
Mientras no la tomes, las dos cuentas la ven como «sin cuenta, en traspaso».

## 2. Qué ya se hizo (medido el 11-dic en GitHub)

### En `main` de `metodo-cantu-redes`

- **Logo, flyer y logotipos** (commit inicial de Chris).
- **Investigación «Redes que convierten alumnos»** (`investigacion/redes-que-convierten/`, PR 4): tendencias 2026 de video con
  IA, competencia en Monterrey, embudo y plan del 30-nov-2026 al 24-ene-2027.
- **Guía de estilo de redes** (`investigacion/guia-estilo/`, PR 22, 8-dic): cuatro referentes (Platzi, Profe Luis
  Conchas/UNX, CEAA Asesorías y WIZI Academy) y un **filtro de 7 preguntas** que pasa cada pieza antes de llegar a Chris.

### En la rama de trabajo, todavía fuera de `main`

**Casi todo el trabajo de la línea vive en la rama `claude/project-thread-5lsi86`** (75 commits por delante de `main`). Los PR
3 y 5 a 21 se fusionaron **a esa rama**, no a `main`. Encima de ella hay dos PR abiertos que nunca se fusionaron:
- **PR 1** (`claude/project-thread-au8ti3` → `main`): plantillas v1 y v2.
- **PR 2** (`claude/project-thread-5lsi86` → `claude/project-thread-au8ti3`): ronda 6 de plantillas, y luego todo lo demás.

Probé el 11-dic que `claude/project-thread-5lsi86` entra a `main` **sin conflictos** (1 045 ficheros, sobre todo mp4 y png).
No lo fusioné: ya es tuyo decidirlo.

Lo que hay en esa rama:
- **Plantillas** `plantillas/` v1 a v4 y `flyer-v4/`.
- **Animaciones «Mate en movimiento»** (`animaciones/`, tandas 1 a 5 y v2): videos cortos en mp4.
- **Biblioteca de Redes** (`plantillas/biblioteca/`, se arma con `armar.py`): todas las piezas, con votos y comentarios por
  pieza, calendario, guiones de Coli y las pestañas Por votar, Cómo publicamos, Herramientas y Arquetipos.
  - **Tres meses de publicaciones** (`calendario.json`): mes 1 (v21), mes 2 (semanas 5 a 8, PR 5) y mes 3 (semanas 9 a 12, de
    las lecciones de Aritmética, PR 6), cada pieza con su guion de voz para Coli.
  - **Rondas 1 a 8 por moldes** (PR 9 a 21, 6 y 7-dic): `ronda1.json` a `ronda8.json`. La 8 trae el concepto central, el cierre
    con frase y un grupo «Con y sin Coli» (3 videos con voz de Coli y 3 posts, cada uno junto a su versión sin Coli).
  - **Votos exportados:** `votos-2026-12-06.json` y `votos-moldes-2026-12-06.json`. Los votos de después del 7-dic viven solo en
    la base de datos de la página (abajo).
- **Prueba de momentos** (`prueba-momentos/`, PR 8): 5 reels y 5 posts que le hablan a la persona desde su momento.
- **Referencias** (`referencias/`): `arquetipos-y-estrategia-redes-2026-12-06.md` (aprobado a grandes rasgos por Chris el
  7-dic), `cuentas.md` e `investigacion-video-ia-y-conversion-2026-11-28.md`.

### Páginas (artifacts) de la Cuenta Chris

- **Biblioteca de Redes · celular** (la vigente, ronda 8, 7-dic): https://claude.ai/artifact/53AgDneioq9i2iM5XsJav6
- **Biblioteca de Redes** (la vieja, v13, 28-nov): https://claude.ai/artifact/E6q7vqhro8xJosppQjDkaG
- **Prueba de momentos · 10 piezas:** https://claude.ai/artifact/Df1ZfLS3gmHNQKm2fevagQ
- **Diseños nuevos** (la que pediste el 28-nov): https://claude.ai/artifact/8r8qGaNkdvBV737Zo7V8jY

**Todas son privadas de la Cuenta Chris.** Para que la Cuenta Pato las abra, Chris tiene que compartirlas (Editor), sobre todo
la de celular, porque ahí están los votos de la ronda 8. Si no se comparten, republica la biblioteca desde la rama con
`armar.py` en una página tuya, sabiendo que empieza sin los votos que no estén exportados.

**Ojo con «PIEZAS-28»:** no es de redes. Es el prototipo del Dashboard (Línea A) y se queda en la Cuenta Chris.

### Archivos sueltos en la carpeta del Project de Chris (`/mnt/project-files/`)

- `redes/` (análisis, animaciones, biblioteca-celular, diseños, flyer, guia-estilo) y `flyers/final/Flyer-Metodo-Cantu-WhatsApp.png`.
- `platzi-referencia/Platzi-como-referencia.pdf` (8-dic): 8 lecciones de Platzi para publicaciones y anuncios.
- Esta carpeta es del Project de Chris; si no la ves desde tu cuenta, lo que importa está en el repo.

## 3. Lo que Chris ya decidió (no se vuelve a preguntar)

1. **La cara es Método Cantú; Chris no sale a cuadro** (v16, 28-nov).
2. **Palabra clave del embudo: DIAGNÓSTICO** (5-dic, PR 7). Embudo: palabra clave → WhatsApp → diagnóstico gratis → plática →
   inscripción. Se mide por guardados, envíos y chats.
3. **Concepto central: «te ayudamos a pasar»**, igual en una materia que en un examen (7-dic). Sí se dice «te ayudamos a llegar
   al puntaje que necesitas»; **nunca** «garantizamos tu puntaje», «vas a pasar seguro» ni un número prometido.
4. **Tono de tú, también con los papás** (7-dic, ronda 7). Las piezas nuevas las debe entender igual un papá que un alumno.
5. **Arquetipos y estrategia por red:** aprobados a grandes rasgos (7-dic), con el reparto 60/40 que dice ese documento.
6. **Gustos de Chris según sus votos (6-dic):** le gustan los tips de estudio con los que el alumno se identifica y el
   «Verdadero o falso» corto («o la sabes o no»); rechaza el texto largo, los «para guardar», «El dato» y casi todo el mes 1.
7. **Cada pieza llega a Chris ya filtrada**, una sola versión, pasada por las 7 preguntas de la guía de estilo (8-dic).
8. **Flyer de WhatsApp:** titular «Te ayudamos a entrar al Tec y la UDEM» y último paso «Llegas listo al examen de admisión»
   (7-dic).
9. **No se publica nada en ninguna red** sin el sí de Chris. Hasta hoy no se ha publicado nada.

## 4. Lo que queda pendiente

### Espera a Chris
1. **Votar la ronda 8** en la biblioteca de celular, empezando por «Con y sin Coli»: de ahí sale si Coli entra en todas las
   rondas siguientes. Con sus votos se arma la **ronda 9**.
2. **Aprobar la guía de estilo** (PDF en `investigacion/guia-estilo/`), sobre todo la sección 2.10 y el filtro de 7 preguntas.
3. **Juego tipo Kahoot** para redes y clase: decidir si se arranca con la versión para jugar sola desde una liga, con tarjeta
   para compartir tipo Wordle (lo recomendado, 1 a 2 días de trabajo).
4. **Revisión a fondo de toda la línea** que Chris dijo que haría (6-dic); no se mete nada al calendario hasta entonces.
5. **Visto bueno del flyer de WhatsApp** («listo» o «con todo»).

### Te toca a ti
1. **Tomar la línea y el repo** (sección 1).
2. **Pedirle a Chris que comparta** la Biblioteca de Redes · celular con tu cuenta como Editor.
3. **Decidir qué hacer con la rama `claude/project-thread-5lsi86`** y los PR 1 y 2. **Recomendación:** llevarla a `main` (entra
   sin conflictos) y cerrar los PR 1 y 2, para que `main` diga la verdad antes de la ronda 9.
4. **Tu aviso viejo** `mensajes/2026-11-28-0020-cuentapato-cuentachris-redes-favoritos-y-ronda-6.md` quedó superado: la ronda 6
   que pedías ya la cubren los PR 18 a 21. Lo dejo sin mover (solo lo mueve quien lo recibe); puedes ignorarlo.

## 5. Hilos de la Cuenta Chris que tocaban la Línea K

Quedan como historial; nadie sigue ahí. Lo que tenían abierto está en la sección 4.
- «Adaptar la biblioteca de redes al celular» (rondas 1 a 8, 6 y 7-dic).
- «Analizar competidores de redes y guía de estilo» (8-dic).
- «Diseñar el juego tipo Kahoot para redes y clase» (6-dic).
- «Aprender de las redes de Resuelve Esparza» (6-dic) e «Investigar a fondo a Platzi como referencia» (8-dic).
- «Preparar un mes de publicaciones» (meses 2 y 3, y DIAGNÓSTICO, 30-nov a 5-dic).
- «Investigar los flyers más exitosos» (flyer de WhatsApp, 7-dic).
