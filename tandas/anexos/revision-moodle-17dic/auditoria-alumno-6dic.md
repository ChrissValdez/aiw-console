# Auditoría de la vista del alumno en Moodle

**Línea A, Dashboard** · 6 dic 2026, de 17:05 a 17:35 (hora de Monterrey) · metodocantu.com, con la cuenta de prueba `alumno.piloto`, ya con la etapa 63 instalada (los estados «de reojo»).

Solo se miró: no se instaló ni se cambió nada en el servidor. Las capturas están en la carpeta `capturas/`, junto a este reporte.

## Cómo se revisó

- **Anchos:** 20 páginas del alumno en 390 (celular), 768 y 834 (tableta parada, táctil), 1024 (tableta acostada, táctil), 1180 y 1366 (compu).
- **Medidas automáticas:** lo que se sale a lo ancho, botones partidos en dos renglones, textos cortados, rejillas con uno solo en el último renglón, toques chicos, errores de consola y accesibilidad con axe.
- **A ojo:** cada página en tableta, más lo que se despliega (detalle de un tema, Coli, el menú de la lección) y los caminos de una página a otra.
- **Barrido de la lección:** 12 anchos, de 768 a 1920, para ver dónde cambia su acomodo.

## Lo que ya está bien

- **Nada se sale a lo ancho:** ninguna de las 20 páginas tiene scroll de lado en ninguno de los 6 anchos.
- **Sin errores de consola:** ninguna página dio errores de JavaScript.
- **Ningún botón se parte en dos renglones** en ningún ancho (los mosaicos de «Tu desempeño» sí usan dos renglones, y así están pensados).
- **El foco del teclado se ve** en el Resumen y en «Tu desempeño».
- **Los íconos de la barra lateral** están todos centrados y del mismo tamaño, incluido el de «Tu desempeño».
- **El Temario y la revisión del quiz** se acomodan bien en tableta (capturas 17 y 18).
- **La página para entrar y la portada** no tienen desbordes ni errores en 7 anchos.

## Lo que pediste revisar: el título de «Tu desempeño»

- **La alineación en Moodle está bien:** el círculo del ícono y el título tienen el mismo centro (medido al décimo de pixel), igual que en Historial.
- **Lo desalineado era del prototipo:** hasta las 8:52 de Monterrey de hoy, su encabezado alineaba arriba y subía el ícono 6 px; ese cambio ya se corrigió en el prototipo y Moodle nunca lo tuvo.
- **Sí se ve más chico, y con razón:** las páginas del menú lateral usan cuatro tamaños de encabezado distintos (captura 08).

| Página | Título | Ícono |
|---|---|---|
| Tu desempeño | 26 px | círculo azul marino de 46 px |
| Historial | 26 px | círculo azul marino de 46 px |
| Simuladores | 32 px | cuadro redondeado de 50 px |
| Temario | 38 px | círculo azul claro de 56 px |
| Resumen | 35 px | banda de color con círculo de 68 px |

- **Recomendación:** un solo encabezado para Tu desempeño, Historial, Simuladores y Temario (por ejemplo, título de 32 px y círculo de 50 px), y dejar la banda grande solo para el Resumen.

## Prioridad alta

### 1. La lección en tableta acostada y ventanas medianas se angosta (900 a 1180 px)

- **Qué pasa:** entre 900 y 1024 px la lección deja 200 px vacíos a cada lado, su columna mide de 436 a 560 px y el título baja de 48 a 31 px (captura 01).
- **Por qué importa:** en una tableta acostada la lección se lee más angosta que en una tableta parada de 768 px, con renglones de unas 40 letras.

| Ancho de la ventana | Columna del texto | Título |
|---|---|---|
| 768 | 504 px | 48 px |
| 860 | 596 px | 48 px |
| 900 | 388 px | 31 px |
| 1024 | 512 px | 31 px |
| 1100 | 436 px | 48 px |
| 1180 (con «Tu ruta» abierta) | 440 px | 48 px |
| 1366 (con «Tu ruta» abierta) | 626 px | 48 px |

- **De dónde viene:** el modo «compu» de Coli (`local_metodocantu_ai_chat/vista-tutor`) empieza en 900 px y, con Coli cerrado, centra la lección en una «hoja» (`--tp-hoja`) con 200 px de margen a cada lado; la lección se pinta como si midiera lo que mide la hoja, por eso usa su letra de celular.
- **Recomendación:** con Coli cerrado, que la lección use todo el ancho hasta unos 760 px de texto, y que el espacio para Coli solo se aparte cuando Coli está abierto. Se arregla en el repo `metodo-cantu-tutor`.

### 2. Dos pestañas del navegador dicen «[[page_simuladores]]» y «[[page_historial]]»

- **Qué pasa:** el título de la pestaña de Simuladores es «[[page_simuladores]] · Curso para el examen…» y el de Historial, «[[page_historial]] · …».
- **Por qué importa:** se ve en la pestaña, en el historial del navegador y en los marcadores del alumno.
- **Recomendación:** agregar esas dos cadenas en `lang/es_mx` y `lang/en` del dashboard. Es un cambio de dos renglones.

### 3. «Tu perfil» abre la página cruda de Moodle

- **Qué pasa:** el menú de tu bolita lleva a `/user/profile.php`, que sale sin el diseño del curso y con «Reiniciar página a predeterminada», «Ver mis entradas del blog», «Mensajes en foros», «Planes de aprendizaje» y «Sesiones del navegador» (captura 03).
- **Privacidad:** esa página dice que el correo del alumno es «Visible para otros participantes del curso».
- **Recomendación:** que «Tu perfil» lleve a la página de la etapa 52 (nombre, apellidos y correo) y esconder lo demás; y revisar si el correo debe ser visible para los compañeros.

### 4. El diagnóstico y «Tu desempeño» le dicen cosas distintas al alumno sobre el mismo tema

- **Qué pasa:** el Diagnóstico de Aritmética marca Notación científica y Conjuntos «Para repasar» (0 de 3), pero «Tu desempeño» los marca «En camino» y su conteo dice «Para repasar 0» (capturas 04a y 04b).
- **Por qué:** «Tu desempeño» cuenta las lecciones leídas como avance y el diagnóstico solo ve su propio resultado.
- **Recomendación:** que el diagnóstico diga el resultado de ese diagnóstico sin la etiqueta de estado («0 de 3 en este diagnóstico»), o que use el mismo estado que «Tu desempeño» con una nota corta de por qué.

## Prioridad media

### 5. Coli flotando tapa botones en tableta

- **Qué pasa:** el botón de Coli mide 124 × 124 px en tableta; en 1024 × 768 tapa la «Meta» de «Practica para tu examen» y en 1180 × 820 tapa la pestaña «Tarjetas» de «Lo que sigue» (capturas 05a y 05b).
- **Recomendación:** un Coli más chico en tableta (unos 88 px) o que se haga a un lado cuando queda encima de un botón.

### 6. Coli abre a pantalla completa en tableta y saca el teclado de una vez

- **Qué pasa:** en 768 y en 1024 Coli tapa toda la página con un fondo vacío y el colibrí abajo (captura 06).
- **Además:** al abrir, el cursor brinca al campo «Pregúntale a Coli», así que en una tableta o un celular aparece el teclado y tapa media pantalla antes de que el alumno decida escribir.
- **Recomendación:** desde 900 px, Coli como panel a la derecha (como ya se hace al ajustar la ruta) para que el alumno siga viendo de qué pregunta; y en pantallas táctiles no poner el cursor en el campo al abrir.

### 7. «¿Qué hago ahora?» tiene tres respuestas distintas

- **Resumen:** dos botones amarillos a la vez, «Seguir en la última lección» y «Presenta tu simulador».
- **Tu desempeño:** Coli recomienda primero «Nivel PAA de Propiedades».
- **Lo que sigue:** la lista empieza en Propiedades, pero el botón principal lleva a Conjuntos.
- **Diagnóstico:** «Seguir con tu ruta» regresa al Resumen en lugar de llevar a la siguiente actividad.
- **Recomendación:** calcular un solo «siguiente paso» y mostrar ese mismo en el Resumen, en «Tu desempeño» y al terminar un diagnóstico, con un solo botón amarillo por pantalla.

### 8. El Resumen de Español tiene botones que no aplican

- **«Configurar ruta»** lleva a «Tu desempeño» de Matemáticas, sin avisar que cambia de materia.
- **«Lista | Tarjetas»** aparece aunque no hay lecciones que listar.
- **«Diagnóstico de Lectura»** sale dos veces, una azul y otra amarilla (captura 11).
- **Recomendación:** mientras Español no tenga lecciones, esconder «Configurar ruta» y el cambio de vista, y dejar un solo botón del diagnóstico.

### 9. «Practica para tu examen» sin simulador parece roto

- **Qué pasa:** sin simulador muestra «— puntos hoy», «Meta —» y una barra punteada (captura 05a).
- **Recomendación:** usar el mismo mensaje que ya tiene el Temario: «Tu puntaje y tu meta salen de tu primer simulador», con su botón.

### 10. Tamaños intermedios en el Resumen y en «Tu desempeño»

- **Tu desempeño en 1024:** la leyenda deja «Por empezar 37» solo en un segundo renglón (captura 09); una rejilla de 2 × 2 o menos espacio entre piezas lo arregla.
- **Resumen en 1024:** «¿Cómo voy?» y «Practica para tu examen» van una debajo de otra aunque cabrían lado a lado, como en 1180 (captura 10); ponerlas lado a lado desde unos 980 px acorta la página.
- **Barra de arriba en 768:** el nombre del curso se parte en dos renglones dentro de su pastilla.

### 11. Simuladores sin simulacros

- **Qué pasa:** la página dice «Aún no presentas tu primer simulador» con un botón «Presenta tu simulador», y arriba otro botón, «Nuevo simulador», que hace lo mismo (captura 12).
- **Recomendación:** un solo botón y una línea que explique qué es: «Es como el examen real: 55 preguntas en 60 minutos. Con él sabes tu puntaje».

## Prioridad baja

### 12. Nombres que cambian para lo mismo

- **Menú y página:** el menú dice «Desempeño» y la página «Tu desempeño».
- **Temario:** en el menú de las páginas normales es «Temario» y en la lección y el quiz, «Temario completo».
- **La ruta:** el Resumen dice «Configurar ruta» y el Temario y «Tu desempeño» dicen «Ajustar mi ruta»; los dos llevan al mismo lugar.
- **El simulador:** «Nuevo simulador» y «Presenta tu simulador» son la misma acción.
- **Un aviso viejo:** al quitar un tema de tu ruta, el aviso dice «préndelo en «Ajustar mi ruta» del Temario», pero desde la etapa 58 eso se hace en «Tu desempeño» (cadena `route_out`).

### 13. Detalles de texto

- **«+4» en el diagnóstico:** el número verde no dice qué es; para el lector de pantalla dice «temas nuevos dominados», y eso podría verse también.
- **Calificaciones «53 %»:** no dice de qué es ni coincide con ningún número del dashboard (captura 13); una línea como «Promedio de tus quizzes» lo aclara.
- **La meta:** la fecha usa el selector de Moodle con la casilla «Habilitar» y la fecha de hoy ya puesta; una sola pregunta, «¿Cuándo es tu examen? (opcional)», es más clara.

### 14. Coli en detalle

- **Íconos sin nombre:** arriba de Coli hay cinco íconos (silenciar, reiniciar, ocultar, ajustes y cerrar) sin texto; en pantalla táctil no hay forma de saber cuál es cuál, y «ocultar» y «cerrar» se confunden.
- **Celular (390):** el campo «Escribe tu duda…» sigue angosto junto al colibrí (ya anotado en la etapa 58).

### 15. Accesibilidad (axe)

- **Dos zonas principales:** todas las páginas tienen dos `main`, lo que confunde a los lectores de pantalla.
- **El menú del curso:** su nombre para el lector de pantalla no incluye el texto que se ve.
- **Contraste:** en «Ajustar mi ruta», los temas dominados tienen texto gris claro sobre verde (3.16, pide 4.5).
- **Tu perfil:** los enlaces del texto solo se distinguen por color.

### 16. La portada en 1024

- **Qué pasa:** en la barra de arriba, «Tu ruta» e «Iniciar sesión» se parten en dos renglones (captura 15).

## Lo que no se probó

- **Presentar un quiz o un simulador:** no se empezó ningún intento para no cambiar los datos de `alumno.piloto`; la portada y la revisión de un intento sí se revisaron.
- **Platicar con Coli:** no se le mandó ningún mensaje ni se pidió voz, para no gastar; solo se abrió y se cerró.
- **El panel del maestro:** lo revisa otra tarea.

## Un efecto de la revisión

- **La lección ARI-27 quedó vista:** para medirla se abrió «Qué es un conjunto y cómo se escribe» como `alumno.piloto`, así que «Seguir en la última lección» ahora lleva a «Operaciones, Venn y leyes» y el detalle de Conjuntos dice «1 de 3 leídas».
- **Lo demás no cambió:** no se enviaron formularios, no hubo intentos y no se tocó la meta ni la ruta.
