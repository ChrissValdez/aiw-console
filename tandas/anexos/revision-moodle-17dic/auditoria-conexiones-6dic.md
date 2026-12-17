# Auditoría de conexiones de Moodle

**Línea A, Dashboard.** 6 dic 2026, de 4:40 a 6:00 p. m. (hora de Monterrey). Solo lectura: no se instaló nada ni se cambiaron datos ni ajustes en el servidor.

- **Versión revisada:** las pruebas de datos corrieron con la etapa 63 (dashboard 0.5.67, tema 0.6.68 y tutor 0.9.9); al final ya estaba instalada la 64 (dashboard 0.5.68 y tema 0.6.69).
- **Cómo se hizo:** con el flujo «Auditoría de conexiones» de GitHub Actions, en la nube y sin la PC, entrando al servidor por ssh solo para leer.
- **Datos reales:** ninguna prueba dejó rastro; el alumno de mentiras y los mensajes a Coli con alumno.piloto se hicieron dentro de una transacción que se deshizo al final, y nunca se entró con esas cuentas por el navegador.
- **Lo que no se probó:** nada que gaste OpenAI ni ElevenLabs, ni el correo de verdad, porque escribiría o costaría.

## En corto

- **Lo que se conecta, se conecta:** un alumno de mentiras presentó un diagnóstico, un quiz y un simulador, y cada uno llegó a lo dominado, a Tu desempeño, al Historial, a Simuladores y a la lista y la ficha del maestro.
- **Los datos guardados cuadran:** lo dominado guardado contra los intentos tiene 0 diferencias en los 3 alumnos con intentos, y la caché del avance contra la base también tiene 0.
- **El servidor está sano:** el cron corre cada minuto con 0 fallas en 7 días, hay respaldos diarios y semanales, los permisos están bien y el código instalado es idéntico al de git.
- **Lo más urgente:** el correo no sale, y Coli no le contesta a ningún alumno real porque no hay llave de OpenAI ni categoría prendida.
- **La única falla de la prueba punta a punta:** el maestro no ve la cifra del diagnóstico por tema hasta que el alumno termina todos los temas del área.

## Prioridad 1 · Arreglar antes de abrir a alumnos reales

### 1. El correo no sale

- **Qué pasa:** Moodle no tiene servidor de correo (SMTP) configurado, así que intenta mandar con el correo interno de PHP y no llega.
- **Evidencia:** el cron registró 17 correos que no salieron en las últimas 24 h y 21 en 7 días.
- **A quién afecta:** a «Olvidé mi contraseña», a los avisos de reportes nuevos y de sus respuestas, y a todo aviso de Moodle que vaya por correo.
- **Propuesta:** dar de alta un servicio de envío (el de Google Workspace o uno transaccional como Brevo o Amazon SES) y probarlo con «Olvidé mi contraseña» en una cuenta de prueba.
- **Qué necesita de ti:** elegir el servicio y dar sus datos de acceso, porque es una cuenta externa.

### 2. Coli no le contesta a ningún alumno real

- **La llave de OpenAI:** está vacía, así que Coli en vivo y el chat de verdad no pueden contestar.
- **El curso PAA:** su categoría no está en «categorías activas» del tutor, y la pantalla nueva de Coli está apagada.
- **Quién lo ve hoy:** solo las 4 cuentas de la vista previa (alumno.piloto, alumno.prueba1, alumno.prueba2 y maestro.piloto), y les contesta en modo simulado, sin OpenAI.
- **Un alumno como los reales:** alumno.prueba3, que no está en la vista previa, no ve a Coli en ninguna página.
- **Lo que sí funciona (modo simulado):** el guion pregrabado de las 219 lecciones, leer la plática, mandar un mensaje y el coach del Resumen contestan bien.
- **Lo que deja cada mensaje:** su renglón en la plática y su renglón de uso, así que el «Uso de Coli» del maestro sí tendrá datos cuando se prenda.
- **Qué necesita de ti:** decidir cuándo se prende, porque desde ese momento gasta OpenAI.

### 3. Los audios de Coli no están grabados y la llave de voz no se pudo comprobar

- **Grabados:** hay solo 2 audios guardados para 219 lecciones con guion, así que cada renglón se grabaría la primera vez que alguien lo escuche.
- **La llave de ElevenLabs:** contesta «sin permiso» (401) al pedir el saldo, la voz y los modelos, así que no se pudo comprobar sin gastar que sí habla.
- **Qué puede significar:** si la llave solo tiene permiso de convertir texto a voz, funciona; si no, el alumno que pida escuchar se queda sin audio.
- **Uso registrado:** la tabla de uso de Coli tiene 0 renglones en toda la historia del sitio.
- **Cuánto costaría grabar todo:** `pregrabar.php` contó 13,365 audios y 1,013,297 letras en las 219 lecciones, unos 223 USD con el precio de los ajustes (0.22 USD por mil letras) y casi 1 GB de disco.
- **Por área:** Álgebra 82 USD, Geometría 49 USD, Aritmética 35 USD, Estadística 35 USD y Funciones 29 USD.
- **Con los precios de ElevenLabs de hoy:** el modelo que usa el servidor (Multilingual v2) cuesta 0.08 USD por mil letras, así que todo saldría en unos 81 USD, o unos 41 USD con un modelo Turbo; el precio guardado en los ajustes (0.22) está viejo.
- **El saldo de la cuenta:** no se pudo leer, porque las dos llaves (la del servidor y la de GitHub) no tienen permiso de ver el usuario; se ve en elevenlabs.io, en la página de la suscripción.
- **La prueba:** al terminar la etapa 68 se graba solo ARI-01 (4,634 letras, alrededor de 1 USD) por el mismo camino que Coli, para confirmar que la llave sí habla.
- **Cuándo importa:** antes de prender a Coli para alumnos reales (punto 2), porque hoy ellos no ven los botones de voz.

## Prioridad 2 · Importante

### 4. El maestro no ve el diagnóstico por tema hasta que el alumno termina el área

- **Qué pasó en la prueba:** el alumno de mentiras presentó el diagnóstico de Teoría de números con 100 y su Tu desempeño subió a «domina 1», pero la ficha del maestro siguió con «—» en Aritmética.
- **Por qué pasa:** desde la etapa 59, un área que va por temas solo da su cifra cuando el alumno ya presentó todos sus temas (`historial::diagnostico()` usa la nota del diagnóstico completo).
- **A quién afecta:** al maestro, que ve igual a un alumno que hizo 6 de 7 temas que a uno que no hizo ninguno.
- **Propuesta:** mientras el área no esté completa, mostrar algo como «4 de 7 temas · 85».

### 5. Tu progreso casi no se mueve

- **En la prueba:** el diagnóstico dejó Tu progreso en 0 %, el quiz lo subió a 1 % y el simulador lo dejó en 1 %.
- **Por qué:** cuenta 340 piezas (160 lecciones y 180 quizzes), y ni los diagnósticos ni los simuladores cuentan.
- **En los alumnos de prueba:** alumno.piloto va en 4 % aunque domina 6 de 57 temas, y alumno.prueba1 va en 3 % con 19 de 57.
- **Ojo:** esta decisión ya estaba pendiente desde la etapa 59; aquí solo se confirma con datos.

### 6. Las lecciones y las instrucciones de Coli se pueden bajar sin entrar

- **Qué:** cualquiera, sin cuenta, puede bajar las instrucciones de Coli (`local/metodocantu_ai_chat/instrucciones/coli.json`) y el guion de cada lección (por ejemplo, `guion/ARI-01.json`, de 19 KB).
- **Por qué importa:** es el contenido del curso y el «cerebro» de Coli, y los nombres de los archivos son fáciles de adivinar.
- **Propuesta:** que nginx niegue esas dos carpetas, como ya niega `context/`; Moodle las lee desde el disco, así que nada deja de funcionar.

### 7. Nadie avisa si el sitio se cae

- **Alertas:** DigitalOcean tiene 0 alertas (ni de CPU, ni de disco, ni de memoria).
- **Monitoreo:** no hay nada que revise desde fuera que el sitio conteste.
- **Propuesta:** prender las alertas gratis de DigitalOcean (disco arriba de 80 %, CPU y memoria) y una revisión de «¿contesta el sitio?» cada 5 minutos, por ejemplo con UptimeRobot o un flujo de GitHub Actions.

### 8. Los respaldos de cada día viven en el mismo servidor

- **Dónde:** los diarios y semanales se guardan en `/root/respaldos`, dentro del mismo droplet.
- **La copia de fuera:** es el respaldo semanal de DigitalOcean (cada lunes, guarda 28 días), así que si el droplet se perdiera se podría perder hasta una semana.
- **Los archivos de Moodle (moodledata):** viven en un volumen aparte que DigitalOcean no respalda; solo quedan dentro del respaldo semanal propio.
- **Propuesta:** copiar el respaldo diario fuera del droplet (por ejemplo, a un Space de DigitalOcean) antes de tener alumnos reales.

### 9. Los visitantes ven un error mientras se instala una etapa

- **Cuántos:** 232 respuestas de error del servidor (5xx) en las dos semanas que guarda nginx, casi todas el 28 y 29 de noviembre, días de la migración.
- **Los recientes:** del 30 de noviembre a hoy hubo 19 errores 500, y los 19 cayeron en el mismo minuto en que se estaba instalando una etapa (por ejemplo, 11:14 a. m. de hoy con la etapa 58, y 4:28 y 4:50 p. m. de ayer con la etapa 50).
- **Qué ve la gente:** la portada o la entrada dan una página de error de 1.3 KB durante unos segundos, en vez de un aviso de «en mantenimiento».
- **Fuera de las instalaciones:** 0 errores 500, así que el sitio no truena solo.
- **Propuesta:** que `instalar.sh` prenda el modo de mantenimiento de Moodle al empezar y lo apague al terminar, para que el visitante vea «volvemos en un momento».
- **Cuándo importa:** cuando haya alumnos reales, porque las etapas se instalan de día.

### 10. Páginas que no existen (404) en nuestras rutas

- **Cuántas:** 130 en el dashboard (`index.php`), 50 en `theme/switchdevice.php` y unas 25 en páginas de Moodle (revisión del quiz, participantes, editar curso).
- **De dónde llegan:** ninguno trae página de origen, así que no vienen de una liga rota sino de pruebas automáticas que piden páginas inexistentes a propósito (casi todos en los días de la migración y de auditorías).
- **Qué hacer:** nada por ahora; si aparecen 404 con página de origen, ahí sí habría una liga rota.
- **Del recorrido de ligas:** de 871 ligas que se abrieron como alumno, solo 2 páginas del sitio dieron error: la de mensajes (`/message/index.php`, porque la mensajería está apagada) y la lista de participantes a la que lleva la liga «Estudiante» del perfil (`/user/index.php`).
- **El ruido:** otros 4,728 404 son de robots que buscan archivos de WordPress, `.env` o `.git`, y no hay que hacer nada.

## Prioridad 3 · Detalles

- **Dos avisos de PHP:** «Only variables should be passed by reference» en `ruta.php:226` (Temario) y `desempeno.php:648` (Tu desempeño), al armar las páginas de alumno.piloto; el alumno no los ve, pero conviene corregirlos.
- **Mensajería apagada pero con página:** `/message/index.php` da una página de error porque la mensajería está apagada; si alguna liga la ofrece, conviene quitarla (la liga «Estudiante» ya está en la revisión UX).
- **El registro de Moodle no se borra nunca:** guarda unos 14,500 renglones al día y está puesto en «guardar para siempre»; conviene ponerle un año.
- **Respaldos acumulados:** hay 255 carpetas de respaldo (6.6 GB), una por cada instalación; el disco va en 19 %, así que no corre prisa.
- **Snapshot viejo:** sigue guardada la foto «EducaTalento» de noviembre de 2025 (5.9 GB), que cuesta unos 0.35 USD al mes; bórrala solo si ya no la necesitas.
- **Reportes sin atender:** hay 3 reportes de errores en estado «nuevo» desde hace un día.
- **Archivos de prueba sueltos:** quedan 5 archivos .json de pruebas y 40 carpetas en `/tmp` del servidor.
- **robots.txt:** no existe (da 404); conviene uno que deje entrar a la portada y cierre lo demás.
- **HTTPS estricto:** la cabecera que obliga a usar HTTPS dura solo un día; lo normal es un año.
- **El curso PAA está oculto:** los alumnos lo ven gracias a un permiso especial en el curso; está bien para el piloto, pero hay que recordarlo al abrir.
- **La hoja de estilos tarda la primera vez:** después de cada instalación, la primera carga de estilos tardó de 5 a 6 s (20 veces en 7 días); es normal al limpiar la caché.
- **La portada no tiene visitas reales:** recibe unas 130 visitas al día, pero ninguna mandó el aviso del contador, así que son robots que se hacen pasar por navegadores; el contador sí funciona (se probó con un navegador real).

## Lo que funciona (con su prueba)

### La cadena del alumno al maestro

- **Diagnóstico por tema:** el intento quedó terminado, llegó al libro de calificaciones y a la finalización, el observador guardó lo dominado y Tu desempeño subió de 0 a 1 tema dominado.
- **Quiz Nivel PAA:** lo mismo, y además la ficha del maestro contó el quiz aprobado (0 → 1).
- **Simulador:** el intento llegó a Simuladores con 800 puntos, al Historial y a la ficha del maestro, y lo dominado pasó de 2 a 4 temas.
- **El maestro ve lo mismo que el alumno:** domina 4, progreso 1 % e intentos 1, en la ficha y en la lista del curso.
- **Al enviar:** cada intento quedó calificado al momento, sin tareas pendientes ni avisos de PHP.

### Los datos y la caché

- **Lo dominado contra los intentos:** 43 renglones guardados, 0 diferencias.
- **La caché del avance contra la base:** 4 de 4 entradas iguales.
- **Las páginas de cada alumno:** Curso, Temario, Historial, Tu desempeño y Simuladores se arman sin errores para los 4 alumnos activos, en las dos materias.
- **El maestro y sus alumnos:** ve a los 4 alumnos activos, sin faltantes ni sobrantes (los 30 de carga están suspendidos).
- **Libro de calificaciones:** no falta ninguna calificación de un intento terminado.

### Lo que conecta las piezas por dentro

- **Observadores de eventos:** 31 de 31 registrados en Moodle (30 del dashboard y 1 del tutor).
- **Servicios web:** 16 de 16 registrados (11 del dashboard y 5 del tutor), y sin sesión contestan con un aviso, sin tronar.
- **Permisos:** el alumno no ve el panel del maestro ni el uso de Coli, el maestro no ve el uso de Coli ni exporta, y el administrador sí.
- **Código instalado contra git:** el tema (387 archivos), el dashboard (156) y el tutor (127) son idénticos a la rama de la migración.

### El servidor

- **Cron:** 1,430 corridas en 24 h y 8,278 en 7 días, con 0 tareas fallidas y 0 excepciones.
- **Tareas programadas:** las que usan nuestros datos corren a tiempo; las 17 «atrasadas» son de complementos apagados (LDAP, PayPal, Dropbox y similares).
- **Memoria y disco:** 0 cortes por falta de memoria en 7 días, disco al 19 % y volumen de datos al 1 %.
- **Respaldos:** el diario de hoy (27 MB) y el semanal (55 MB) salieron bien, y DigitalOcean guarda una copia semanal por 28 días.
- **Seguridad:** ssh solo con llave, fail2ban y firewall prendidos, `config.php` no se puede leer desde la web, y el certificado vale hasta el 3 de marzo de 2027.
- **Errores de nginx:** 25 renglones en 7 días, sin errores fatales de PHP ni tiempos agotados.

## Lo que ya cubren las otras auditorías

- **El panel del maestro a detalle:** está en `auditoria-moodle/maestro/REPORTE.md` (cabeceras distintas, «Temas listos» contra «Domina», tablas que se deslizan en tableta).
- **La revisión de UI/UX del alumno y el maestro:** está en `auditoria-moodle/revision-ux/REPORTE-REVISION-UX.md`, con cuatro etapas propuestas después de la 68.
- **El recorrido de ligas y desplegables:** está en `auditoria-moodle/recorrido-ux/RESUMEN.md` (871 ligas, 560 desplegables y accesibilidad).
- **Lo que este reporte agrega a esos tres:** el «—» del diagnóstico en la ficha del maestro (punto 4) no es de pantalla, sino de cómo se calcula la cifra.

## Cómo repetirla

- **Dónde:** en GitHub, repo metodo-cantu-dashboard, pestaña Actions, flujo «Auditoría de conexiones», botón «Run workflow».
- **Qué partes:** se pueden escoger (servidor, datos, fresco, punta, coli, web, codigo); vacío corre todas en unos 8 minutos.
- **Cuándo conviene:** al terminar la etapa 68, porque la 65 cambia cómo se cuenta lo dominado.
- **Si alguien está instalando:** el flujo espera solo a que termine antes de las pruebas que se deshacen, pero mientras se instalen etapas conviene correr solo «servidor», «datos» y «web», porque «fresco» y «coli» usan las cuentas alumno.piloto, alumno.prueba1 y alumno.prueba2 que las etapas miden.
- **La salida completa:** queda 30 días como artefacto de cada corrida, y la de hoy está en `salidas/` junto a este reporte.
