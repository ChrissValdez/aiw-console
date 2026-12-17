# Auditoría del panel del maestro en Moodle

**Línea A, Dashboard.** 6 dic 2026, de 4:47 a 5:10 p. m. (hora de Monterrey). Solo lectura: no se instaló ni se cambió nada en el servidor.

- **Cuentas:** maestro.piloto (profesor del curso PAA) y admin.piloto (profesor y gestor del curso, la que ve «Uso de Coli»).
- **Qué se abrió:** 38 páginas del panel y de Moodle, en 390, 768, 820, 900, 1024, 1100, 1280 y 1366 px, más 20 pruebas de permisos.
- **Versión revisada:** dashboard 2026120612 y tema 2026120609, las mismas al empezar y al terminar (las etapas 63 a 65 todavía no estaban instaladas).
- **Cómo se hizo:** con el flujo «Auditoría del panel del maestro» de GitHub Actions (corridas 47712231749, 47714109897 y 47714329536), en la nube y sin la PC.

## En corto

- **Todo carga y responde:** cada página tarda de 0.2 a 0.5 s en el servidor, sin errores de JavaScript ni avisos de Moodle.
- **Lo que se despliega funciona:** el buscador en vivo, el orden por columna, «Colapsar todas», los mosaicos de «Desempeño», «Otro quiz» y «Exportar».
- **Los permisos están bien:** el maestro no ve «Uso de Coli» en pantalla, en el orden ni en el Excel, y el administrador sí.
- **Lo más urgente:** el maestro entra a la vista del alumno, la ficha da dos cifras distintas para lo mismo, y en tableta dos listas se deslizan de lado y esconden lo importante.

## Prioridad 1 · Arreglar primero

### 1. El maestro entra a la vista del alumno, no a su panel

- **Qué pasa:** al entrar, el maestro llega a «Tus cursos» (la portada del alumno) con un botón «Seguir».
- **A dónde lleva «Seguir»:** al Resumen del alumno, con «Presentar diagnóstico», «Presenta tu simulador» y «Configura tu meta», como si él fuera alumno.
- **Cómo llega a su panel:** solo por el menú del círculo «MP» → «Panel del maestro»; la barra de arriba no lo muestra.
- **Capturas:** `01-al-entrar-tus-cursos-1366.jpg` y `02-seguir-lleva-al-resumen-del-alumno-1366.jpg`.
- **Propuesta:** que quien tiene el permiso de maestro aterrice en «Panel del maestro» y que la barra de arriba diga «Panel del maestro» en lugar de «Mis cursos».

### 2. El panel cambia de cabecera entre una página y otra

- **«Mis cursos» del panel:** usa la barra de Método Cantú (logo, «Mis cursos» y el círculo «MP»).
- **El grupo, la ficha, los quizzes y los reportes:** usan la barra de Moodle («Inicio», «Modo de edición», campana y «Maestro»), más el título del curso y seis pestañas de Moodle.
- **Por qué confunde:** el maestro ve dos menús distintos, y hay dos páginas que se llaman «Mis cursos» (la del panel y la del alumno).
- **Captura:** `03-dos-cabeceras-mis-cursos-y-grupo-1366.jpg`.
- **Propuesta:** una sola cabecera para todo el panel, la de Método Cantú, sin «Modo de edición» ni las pestañas de Moodle en las páginas del panel.

### 3. En la ficha, «Temas listos» y «Domina» dicen cosas distintas

- **Arriba:** «Temas listos 0/44», y en «Avance por área», Aritmética «0/7».
- **Abajo, en «Desempeño»:** «Domina 4 de 44 temas», y Aritmética «4 de 7».
- **Por qué pasa:** «Temas listos» cuenta lecciones y quizzes terminados; «Domina» cuenta lo dominado (también por el diagnóstico).
- **Captura:** `04-ficha-temas-listos-contra-domina-1366.jpg`.
- **Propuesta:** dejar una sola medida a la vista (la de «Domina») y revisar de nuevo cuando quede la etapa 65, que cambia cómo cuenta lo dominado.

### 4. «Domina» en la lista del grupo no cuadra con la ficha

- **En el grupo:** Alumno Piloto «6» y Alumno Prueba 1 «19», sin decir de cuántos.
- **En la ficha:** «Domina 4 de 44» y «16 de 44», porque la ficha muestra solo Matemáticas y el grupo suma Matemáticas y Español (57 temas).
- **Captura:** `05-grupo-domina-sin-de-1366.jpg`.
- **Propuesta:** mostrar «6 de 57» en el grupo o separar la columna por materia, igual que el diagnóstico.

### 5. La lista de quizzes se desliza de lado en tableta y esconde el estado

- **A 768 px (iPad vertical):** la lista mide unos 1,220 px dentro de una caja de 610, así que «Promedio», «Estado» y la flecha quedan fuera.
- **A 900 px:** sobran unos 120 px y el estado se corta («Nadie lo ha p…»).
- **A 1024 px o más:** cabe completa.
- **Por qué pasa:** desde 860 px hacia abajo la lista se hace más ancha a propósito (mínimo 1,000 px), siguiendo al prototipo.
- **Capturas:** `06-quizzes-768-se-corta.jpg` y `07-quizzes-900-estado-cortado.jpg`.
- **Propuesta:** debajo de 1,000 px apilar cada quiz como ya se hace en la ficha (nombre arriba, barra y estado abajo), sin deslizar.

### 6. La tabla de alumnos se desliza de lado y los nombres se van

- **De 390 a 900 px:** solo se ven el nombre, la alerta y los primeros diagnósticos; «Domina», «Contra su meta» y la flecha quedan a la derecha, sin aviso de que hay más.
- **A 1024 px:** le faltan solo 14 px, así que aparece una barra de desplazamiento casi inútil y la flecha queda a medias.
- **Al deslizar:** la columna del nombre no se queda fija, así que se pierde de quién es cada renglón.
- **Capturas:** `08-grupo-768-tabla-se-desliza.jpg`, `09-grupo-1024-tabla-casi-cabe.jpg` y `13-grupo-390-tabla.jpg`.
- **Propuesta:** fijar la columna del nombre, ganar esos 14 px a 1024 (por ejemplo, con la columna «Alerta» más angosta) y, en celular, una lista compacta (nombre, alerta y «Domina»).

## Prioridad 2 · Siguiente tanda

### 7. Dos temas se llaman «Ecuaciones lineales»

- **Dónde:** en «Desempeño» de la ficha y en la lista de quizzes (2 de 15 y 3 de 15).
- **Por qué pasa:** el tema «Fundamentos» (ALG-EXP-Fundamentos, cuyo quiz en Moodle se llama «Quiz de Fundamentos») sale con el nombre «Ecuaciones lineales».
- **Captura:** `10-quizzes-algebra-ecuaciones-lineales-dos-veces.jpg`.
- **Ojo:** el alumno ve el mismo nombre repetido en «Tu desempeño».

### 8. La lista de quizzes salta números

- **Álgebra:** dice «14 quizzes», pero los numera «de 15» y se salta el 10 (Radicales).
- **Geometría:** dice «9 quizzes», numera «de 10» y empieza en el 2 (falta «Leer una figura»).
- **Por qué pasa:** esos dos temas no tienen quiz en el curso (las secciones 17 y 24 de Moodle no tienen ninguno).
- **Propuesta:** numerar solo los que existen, o mostrar el tema con «Sin quiz todavía».

### 9. La ficha es larga y repite información

- **Largo:** mide 2,340 px a 1366, 3,130 a 768 y 3,860 en celular.
- **Repetido:** «Avance por área» y «Desempeño» enseñan lo mismo por área, con cifras distintas (punto 3).
- **Ruido arriba:** antes del nombre del alumno van la barra de Moodle, el título del curso y seis pestañas (unos 250 px).
- **Propuesta para una vista limpia:** quitar «Avance por área», poner el diagnóstico junto al nombre de cada área en «Desempeño» y abrir las áreas cerradas, con su resumen a la vista.

### 10. Información que le falta al maestro

- **Último acceso en la lista del grupo:** hoy solo aparece si lleva 7 días o más sin entrar.
- **El % de «Tu progreso»:** en el curso PAA el grupo muestra «Contra su meta» en su lugar, así que el maestro nunca ve el % que ve el alumno.
- **Tiempo de estudio:** el dashboard ya guarda el tiempo activo de cada alumno, pero el maestro no lo ve.
- **Fecha y puntos del último simulador en la lista:** solo están en la ficha.
- **Exportar:** el Excel no trae esos datos y guarda las cifras como texto (no se pueden sumar ni promediar).

### 11. Lo que solo se explica al pasar el ratón no se ve en tableta

- **Qué:** las abreviaturas de la tabla (Arit., Álg., Geom., Datos, Func., Lect., Red.), «Domina» y «Pocos datos» solo se explican con el texto flotante del ratón.
- **Por qué importa:** en tableta y celular ese texto no aparece.
- **Propuesta:** una leyenda corta debajo de la tabla o los nombres completos desde 1100 px.

### 12. Toques chicos y letra de 11 px

- **Encabezados para ordenar:** miden unos 15 px de alto, poco para un dedo (lo mínimo cómodo es 32 a 44).
- **Letra:** los encabezados de las tablas, la leyenda del diagnóstico y «complementario» van en 10 y 11 px.

### 13. En tableta vertical la lista de alumnos queda al final

- **A 768 px:** primero van las cuatro tarjetas y el diagnóstico del grupo, y la lista de alumnos empieza hasta unos 1,100 px abajo.
- **Propuesta:** en tableta, poner «Alumnos» antes del diagnóstico del grupo.

## Prioridad 3 · Detalles

- **«1 grupo» sin grupos:** «Mis cursos» dice «1 grupo» aunque el curso no tiene grupos (es «Todo el curso»).
- **Mejor contra último simulador:** la tarjeta del grupo promedia el mejor simulador y la columna «Contra su meta» usa el último.
- **Datos de la ficha a 768–1024:** seis datos en una rejilla de cuatro más dos, con hueco a la derecha (`12-ficha-datos-768-cuatro-mas-dos.jpg`).
- **Encabezado de «Mis cursos» a 768:** «Activos esta semana» se parte en tres renglones.
- **Menú de Moodle repetido:** en la barra de Moodle salen «Ver como alumno» y «Cambiar rol a…», que hacen casi lo mismo.
- **Productos notables:** su quiz en Moodle dice «(opcional)», pero el panel lo trata como esencial; falta confirmar cuál es el correcto.
- **El curso de Moodle para el maestro:** el calificador de Moodle mide unos 48,000 px de ancho; conviene no mandarlo ahí desde el panel.

## «Uso de Coli»: los permisos están bien, pero las cifras no se pueden validar todavía

- **Permisos:** maestro.piloto no tiene el permiso; admin.piloto sí, por su papel de gestor del curso.
- **Lo que ve el administrador:** la caja «Uso de Coli» de la ficha y la columna «Coli» del grupo (`11-uso-de-coli-admin-1366.jpg`).
- **Por qué todo sale en ceros:** las dos tablas del tutor (uso y pláticas) están vacías en todo el sitio, con 0 renglones.
- **Propuesta:** una prueba controlada (una pregunta real a Coli con una cuenta de prueba, de centavos) para ver que el renglón llega y la cifra aparece; esto ya escribe, así que necesita tu visto bueno.

## Permisos probados (todos bien)

| Prueba | maestro.piloto | admin.piloto |
|---|---|---|
| Sin entrar, abrir el panel o un grupo | Pide entrar | Pide entrar |
| Ver «Uso de Coli» en la ficha y la columna «Coli» | No la ve | La ve |
| Ordenar el grupo por Coli escribiendo la dirección | Se ignora | Ordena |
| Columna de Coli en el Excel de «Exportar» | No viene | Viene |
| Ficha de alguien que no es alumno | Negado | Negado |
| Ficha de un alumno que no existe | Negado | Negado |
| Reporte que no existe | Aviso amable | Aviso amable |
| Curso o grupo que no existe | Lo lleva a «Mis cursos» o al primer grupo | Igual |
| «Exportar datos» del sitio | Acceso denegado | Acceso denegado |
| Administración del sitio | Acceso denegado | Acceso denegado |

## Datos que se cotejaron directo en la base

- **Alumnos:** el curso tiene 34 alumnos inscritos, pero 30 (carga.01 a carga.30) están suspendidos, así que el panel muestra bien a 4.
- **Último acceso y «Nunca ha entrado»:** coinciden con la base (Alumno Prueba 3 nunca ha entrado).
- **Grupos:** el curso no usa grupos, así que el panel muestra «Todo el curso», como debe.
- **Reportes:** 3 «nuevos», los mismos que dice el botón «Reportes (3 por atender)».

## Una nota sobre las fotos

- **Las fotos de página completa** pueden verse cortadas unos 15 px a la derecha o con el pie recortado: es un efecto de la herramienta al fotografiar, no del sitio (se midió aparte y el pie está completo).
- **Las capturas de este reporte** salen de fotos de la primera pantalla o de recortes revisados.

## Archivos

- **Capturas:** la carpeta `capturas/` junto a este reporte.
- **La herramienta:** `moodle/revision-ux/auditoria-maestro.mjs` y `sonda-maestro.php` en metodo-cantu-dashboard, con su flujo `.github/workflows/auditoria-maestro.yml`.
- **La salida completa** (todas las fotos en 8 anchos, medidas y HTML) queda 30 días como artefacto de cada corrida en GitHub Actions.
