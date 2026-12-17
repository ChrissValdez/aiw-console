# Revisión a fondo de UI/UX de Moodle · lo que queda y en qué etapas arreglarlo

**Línea A, Dashboard** · 6 dic 2026, hora de Monterrey · metodocantu.com, antes de las etapas 64 a 68 · solo lectura: no se instaló ni se cambió nada en el servidor.

## En corto

- **Lo grueso está bien:** en 40 páginas del alumno y 10 tamaños de pantalla nada se sale a lo ancho y no hubo errores de JavaScript.
- **Lo más urgente ya va en camino:** las etapas 67 (maestro) y 68 (alumno) toman lo prioritario de las auditorías de alumno y de maestro.
- **Lo que queda lo junté en cuatro etapas:** tableta y ventanas medianas del alumno, el panel del maestro en tableta, las páginas de Moodle que no son del curso con la accesibilidad, y «¿qué hago ahora?» con las pantallas vacías.
- **Tres hallazgos nuevos:** el quiz en tableta parada deja la pregunta en una columna de 330 px, «Calificaciones» enseña letras y cifras que no son las del dashboard, y el alumno puede escribir en un blog de Moodle.
- **Falta una segunda pasada** cuando termine la 68, para confirmar «Tu desempeño» nuevo, el diagnóstico y lo que arreglan la 67 y la 68.

## Cómo se revisó

- **Recorrido automático en la nube:** 40 páginas del alumno (`alumno.prueba1`) en 390, 600, 768 táctil, 900, 1024, 1024 táctil, 1180, 1280, 1366 y 1920 px, con 400 fotos, medidas de acomodo, 824 ligas revisadas, 554 toques a lo que se despliega y accesibilidad con axe.
- **Las auditorías que corrieron al mismo tiempo:** la del alumno (`alumno.piloto`, 6 anchos) y la del maestro (`maestro.piloto` y `admin.piloto`, 9 anchos); aquí no repito lo que ya dicen, solo lo acomodo en etapas.
- **La vitrina del tema:** las mismas plantillas y estilos de Moodle, sin servidor, para ver el quiz por dentro, que no se puede abrir sin crear un intento.
- **Las fotos, medidas y ligas** están en `auditoria-moodle/recorrido-ux/` (el resumen en `RESUMEN.md`).

## Lo que ya está bien

- **Ancho:** ninguna página se sale a lo ancho en ningún tamaño, de 390 a 1920.
- **Errores:** ninguna página dio errores de JavaScript y no hay ligas rotas dentro del curso.
- **Velocidad:** casi todas las páginas cargan completas en 1.4 a 2.1 s, y el servidor contesta en 0.1 a 0.5 s.
- **Lo que se despliega:** en tableta y en compu respondió todo lo que se abre y cierra (temas del Temario, «Ver los 23 que siguen», mosaicos de «Tu desempeño», preguntas de la revisión, el menú de «Tu ruta»).
- **Se acomodan bien de 600 a 1920:** Historial, Simuladores, la meta, el diagnóstico, la portada del quiz y la revisión.

## Ya va en camino (no se repite aquí)

- **Etapa 65:** el reloj del intento que no se lee en el celular.
- **Etapa 67:** el maestro entra directo a su panel, y la ficha da una sola cifra de lo dominado.
- **Etapa 68:** la lección angosta de 900 a 1180 px, las pestañas «[[page_simuladores]]» e «[[page_historial]]», «Tu perfil» crudo y el correo visible a compañeros, el diagnóstico que contradice a «Tu desempeño», un solo encabezado en las páginas del menú y el mismo Coli en «Tu desempeño».

## Etapa propuesta A · Tableta y ventanas medianas del alumno

Lo que pediste primero: que de 768 a 1180 px todo se acomode tan bien como en celular y en compu.

### 1. El quiz por dentro en tableta parada (nuevo)

- **Qué pasa:** a 768 px la pregunta va en una columna de 360 px (330 de texto) y «Tus preguntas» ocupa la otra, así que la pregunta se lee más angosta que en un celular de 600 px (captura `01`).
- **Por qué importa:** es la pantalla donde el alumno pasa más tiempo, y las lecturas de Español y las fórmulas largas se parten en muchos renglones.
- **Propuesta:** de 761 a unos 1000 px, «Tus preguntas» como una tira plegable arriba de la pregunta y la pregunta a todo lo ancho; desde 1000 px, como hoy.
- **Ojo:** se vio en la vitrina, porque abrir un intento de verdad cambia los datos del alumno; la etapa lo confirma en Moodle con una cuenta de prueba.

### 2. Coli flotando tapa botones (auditoría del alumno, punto 5)

- **Qué pasa:** en la primera pantalla, de 768 a 1366 px, el colibrí tapa «Presenta tu simulador» (900), la meta «600» (900 a 1180), la pestaña «Tarjetas» (768, 1180 y 1366), la cuarta tarjeta de «Lo que sigue» (1180 y 1366), las lecciones del Temario y las marcas «Correcta» de la revisión (900).
- **Propuesta:** un Coli más chico en tableta (unos 88 px en lugar de 124) y que las páginas dejen libre su esquina, para que nada importante quede debajo.

### 3. Coli a pantalla completa en tableta (auditoría del alumno, punto 6)

- **Qué pasa:** en 768 y 1024 Coli tapa toda la página y pone el cursor en «Pregúntale a Coli», así que el teclado sale de una vez.
- **Propuesta:** desde 900 px, Coli como panel a la derecha; en pantallas táctiles, sin poner el cursor en el campo al abrir.

### 4. El Resumen, la barra de arriba y la portada (auditoría del alumno, puntos 10 y 16)

- **Resumen en 1024:** «¿Cómo voy?» y «Practica para tu examen» van una debajo de otra aunque caben lado a lado, como en 1180.
- **Barra de arriba en 768:** el nombre del curso se parte en dos renglones dentro de su pastilla.
- **Portada en 1024:** «Tu ruta» e «Iniciar sesión» se parten en dos renglones.

### 5. Detalles de tamaños intermedios (nuevo)

- **Revisión del quiz a 900:** «Sin responder» queda solo en un segundo renglón, debajo de «Correctas» e «Incorrectas» (captura `05`).
- **«Tu desempeño»:** la leyenda con uno solo en el segundo renglón (600 a 1024) y los mosaicos de nombre largo se revisan en la segunda pasada, porque la 64 rehízo la página.

- **Toca:** el tema, el tutor (Coli) y el dashboard.
- **Depende de:** la 68 (la lección y los encabezados).
- **Tamaño:** como la 68, tope de 60 USD y unas 3 horas, con esfuerzo xhigh.

## Etapa propuesta B · El panel del maestro en tableta y sus cifras

Todo viene de la auditoría del maestro; la 67 ya toma sus puntos 1 y 3.

### Lo que se desliza de lado en tableta (puntos 5, 6 y 13)

- **La lista de quizzes:** a 768 y 900 px se desliza de lado y esconde «Promedio» y «Estado»; debajo de 1000 px, cada quiz apilado como en la ficha.
- **La tabla de alumnos:** de 390 a 1024 px se desliza y el nombre no se queda fijo; nombre fijo, 14 px menos a 1024 para que quepa, y una lista compacta en celular.
- **Tableta parada:** la lista de alumnos queda al final de la página; subirla.

### Las cifras que no cuadran (puntos 4, 7 y 8)

- **«Domina» en el grupo:** decir «de cuántos» y separar por materia, como en la ficha.
- **Dos temas «Ecuaciones lineales»:** uno es de Fundamentos; darle su propio nombre.
- **La lista de quizzes salta números:** numerar igual que el Temario.

### Lo demás (puntos 2, 11, 12 y los detalles)

- **Una sola cabecera** para todo el panel, la de Método Cantú, sin «Modo de edición» ni las pestañas de Moodle.
- **Lo que solo se explica al pasar el ratón** (abreviaturas, cifras) también se ve con el dedo.
- **Letra de 10 a 11 px y toques chicos** subidos a 12 px y 32 px.
- **Los detalles** de su prioridad 3: «1 grupo» sin grupos, mejor contra último simulador, la rejilla de cuatro más dos, «Activos esta semana» en tres renglones y el menú repetido.

- **Toca:** el dashboard y el tema.
- **Depende de:** la 67 (el panel al entrar y la ficha).
- **Tamaño:** tope de 60 USD y unas 3 horas, con esfuerzo xhigh.
- **Fuera:** la ficha larga y la información que le falta al maestro (puntos 9 y 10) piden que decidas qué datos quieres ver; quedan en «Para Chris».

## Etapa propuesta C · Las páginas de Moodle que no son del curso, y la accesibilidad

### 1. «Calificaciones» enseña otras cifras (nuevo)

- **Qué pasa:** el menú de la bolita del alumno trae «Calificaciones», que dice «94 %» del curso y, en «Ver detalle», una tabla de Moodle con «Ponderación calculada 16.67 %», «Rango 0–10», «9.05» y la letra «A-» para el Diagnóstico de Aritmética, que en el dashboard es «91» (capturas `02` y `02b`).
- **Por qué importa:** son cuatro cifras distintas para el mismo examen, ninguna como las del dashboard, y el alumno no sabe cuál creer.
- **Propuesta:** quitar «Calificaciones» del menú del alumno (el Historial ya da sus resultados) y, si alguien entra de todos modos, esconder la ponderación, el rango y la letra.

### 2. El alumno puede escribir en un blog (nuevo)

- **Qué pasa:** desde su perfil llega a «Blog del usuario» con «Añadir una nueva entrada» (captura `03`).
- **Propuesta:** apagar los blogs del sitio; nada del curso los usa.

### 3. Otras páginas sueltas de Moodle (nuevo)

- **«Marcas»:** desde el perfil se llega a «Buscar marcas», una nube con las etiquetas internas del banco («tema-ALG-EQD-Desigualdades», «ruta-esencial», «simulacro»; captura `04`); quitar la liga, pero sin apagar las etiquetas, porque el dashboard las usa.
- **«Estudiante» en el perfil del curso:** lleva a una página de error de Moodle (la lista de participantes que el alumno no puede ver); quitar la liga.
- **Base:** la 68 ya cambia «Tu perfil»; esta etapa cierra lo que queda alrededor.

### 4. Accesibilidad (auditoría del alumno, puntos 14 y 15, y el recorrido)

- **Dos zonas principales** (`main`) en todas las páginas: dejar una.
- **Nombres que no dicen lo que se ve:** el menú de la bolita, el menú del curso y los `<details>` (87 casos en 41 páginas).
- **Contraste:** texto gris claro sobre verde en «Ajustar mi ruta» y las cifras de la gráfica semanal de «Tu desempeño» (si siguen después de la 64).
- **Los cinco íconos de Coli sin nombre** (silenciar, reiniciar, ocultar, ajustes y cerrar): con su nombre a la vista o al tocarlos.
- **Partes de Coli fuera de una zona** de la página, que el lector de pantalla se salta.

### 5. La revisión del diagnóstico tarda (nuevo, chico)

- **Qué pasa:** la revisión de un diagnóstico tarda de 4 a 5 s en cargar (el servidor, 1.9 s), contra 1.5 a 2 s del resto.
- **Propuesta:** medir de dónde viene y, si es fácil, aligerarla; ya se sabía que la del Simulacro 2 pesa 1.2 MB.

- **Toca:** el tema, el dashboard y ajustes del sitio (blogs y el menú del usuario), con respaldo antes.
- **Depende de:** la 68 («Tu perfil»).
- **Tamaño:** tope de 40 USD y unas 2 horas, con esfuerzo xhigh.

## Etapa propuesta D · «¿Qué hago ahora?» y las pantallas sin datos

Todo viene de la auditoría del alumno; pide una decisión tuya antes de escribir la hoja (abajo).

- **Un solo siguiente paso (punto 7):** hoy el Resumen tiene dos botones amarillos, «Tu desempeño» recomienda otra cosa y «Seguir con tu ruta» del diagnóstico regresa al Resumen; calcular uno solo y enseñarlo igual en los tres lugares.
- **Resumen de Español (punto 8):** esconder «Configurar ruta» y «Lista | Tarjetas» mientras no tenga lecciones, y dejar un solo botón del diagnóstico.
- **«Practica para tu examen» sin simulador (punto 9):** el mensaje del Temario, «Tu puntaje y tu meta salen de tu primer simulador», en lugar de «— puntos hoy».
- **Simuladores sin simulacros (punto 11):** un solo botón y una línea que diga qué es un simulador.
- **Nombres que cambian (punto 12):** «Desempeño» o «Tu desempeño», «Configurar ruta» o «Ajustar mi ruta», «Nuevo simulador» o «Presenta tu simulador», y el aviso viejo que manda al Temario.
- **Textos (punto 13):** qué es el «+4» del diagnóstico y una sola pregunta para la fecha del examen.

- **Toca:** el dashboard.
- **Depende de:** la 68 y tu decisión del siguiente paso.
- **Tamaño:** tope de 40 USD y unas 2 horas, con esfuerzo xhigh.

## Para Chris

1. **Aprobar las cuatro etapas y su orden.** Recomiendo A, B, C y D, después de la 68: primero tableta (lo que pediste), luego el maestro en tableta, luego lo rápido de Moodle y accesibilidad, y al final lo que pide tu decisión.
2. **El siguiente paso del alumno.** Recomiendo que sea la siguiente actividad de su ruta («Lo que sigue»), con el simulador como botón secundario hasta que presente el primero.
3. **«Calificaciones» en el menú del alumno.** Recomiendo quitarla, porque el Historial ya da sus resultados con las cifras del curso.
4. **La ficha del maestro (puntos 9 y 10 de su auditoría).** Qué datos quieres que vea: último acceso en la lista, el % de «Tu progreso», tiempo de estudio y el último simulador; recomiendo los cuatro.

## Lo que falta revisar

- **Segunda pasada después de la 68:** «Tu desempeño» de la 64, el diagnóstico de la 65, el tope de Coli de la 66, el panel del maestro de la 67 y lo que arregla la 68, en los 10 anchos, con `alumno.prueba2`.
- **El quiz por dentro en Moodle:** confirmar en la etapa A lo que se vio en la vitrina, con una cuenta de prueba que se pueda deshacer.

## Capturas

- `01-quiz-pregunta-600-768-912.jpg`: el quiz en un celular de 600, en tableta de 768 y a 912 px (vitrina).
- `02-calificaciones-crudas-1024.jpg` y `02b-calificaciones-94-1024.jpg`: «Calificaciones» del alumno.
- `03-blog-del-alumno-1024.jpg`: el blog con «Añadir una nueva entrada».
- `04-marcas-internas-1024.jpg`: «Buscar marcas» con las etiquetas internas.
- `05-revision-900.jpg`: la revisión del diagnóstico a 900 px.
