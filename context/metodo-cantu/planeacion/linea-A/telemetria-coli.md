# La telemetría de Coli (encargo 2) · propuesta

> **Línea A, Dashboard · v0 · 2026-12-04, 12:05 UTC (`date -u`) · solo planeación, nada construido.**
> Chris (4 dic): *«el historial de chats del colibrí, ¿ya hicimos un sistema para registrar todo el historial de
> interacciones del alumno con Colibrí? Gasto de tokens, peticiones, toda la telemetría que necesitamos»* y *«lo de
> telemetría dejémoslo como encargo 2; sí revisa qué está construido, pero lo revisamos mañana, cómo implementarlo, porque
> es una implementación pesada»*.

Lo medido aquí sale del código de la rama `migracion`: tutor 0.9.7 (`metodo-cantu-tutor`) y dashboard 0.5.44
(`metodo-cantu-dashboard`).

## Lo que ya se guarda hoy

- **Cada mensaje de la plática**, del alumno y de Coli. Se guarda con:
  - el curso, la lección o el quiz, y el intento;
  - si fue el tutor o el coach, y si fue en vivo o escrito.
  - Lo que el alumno oculta con «Empezar de nuevo» nunca se borra (`metodocantu_ai_platica`).
- **Cada llamada a la IA:** el modelo, los tokens de entrada, de caché y de salida, el costo en dólares y en pesos, si
  fue simulada, de qué bolsa o paquete salió y a qué respuesta pertenece (`metodocantu_ai_usage`).
- **Cada audio de la voz:**
  - las letras, el costo y qué se dijo (respuesta, saludo, «Explícame», frase fija o aviso);
  - si salió de la caché, y por qué falló si falló.
- **Las bolsas, los paquetes y el saldo** de cada alumno por curso (la página «Bolsas de Coli»).
- **El tiempo activo** de cada alumno por página y por día, y si fue desde el celular. También cuándo entra y sale,
  cuándo abre o cierra a Coli y qué ajustes cambia (dashboard: `metodocantu_dash_actividad` y `metodocantu_dash_registro`).
- **«Exportar datos»** (Administración → Informes) baja todo eso en CSV o JSON. Se elige por alumno, curso y fechas, y
  trae diez tablas.
- **Desde la etapa 45:** los reportes de error de las lecciones, con lo que el alumno señaló.

## Lo que falta

1. **Qué partes de la narración escucha cada alumno.**
   - Hoy cada audio de «Explícame» deja su renglón con la lección, pero no con el paso.
   - Tampoco se sabe si lo oyó completo, si lo pausó o si lo saltó.
2. **Cuánto tarda cada respuesta de Coli.**
   - No se mide.
   - Una tabla vieja de la versión 0.4 tiene el campo, pero nadie lo llena.
3. **Si la respuesta le sirvió.**
   - No hay un 👍 / 👎 por respuesta.
   - Los «votos» que existen son del diseño del prototipo, no de las respuestas.
4. **Una pantalla para leerlo.**
   - Hoy la plática solo se ve bajando el CSV.
   - El maestro no puede leer la plática de su alumno.
   - El administrador no tiene un resumen por curso y semana: respuestas, gasto, tiempos, qué lecciones generan más
     preguntas.
5. **Las tablas viejas de la 0.4** (`metodocantu_ai_memory` y `metodocantu_ai_metrics_log`) siguen ahí sin uso.

## Las opciones

### Opción A · Solo completar los datos

- **Qué hace:** guarda el paso de la narración que se oyó (y si se completó o se saltó), el tiempo de cada respuesta y el
  👍 / 👎.
- **Cómo se ve:** todo se ve en «Exportar datos». No hay pantallas nuevas.
- **Peso:** una etapa chica (unos 30 USD).
- **Contra:** para leer algo hay que abrir un CSV.

### Opción B · Los datos y dos pantallas (recomendada)

- **Los datos:** lo mismo que la A.
- **Para el maestro asignado y el administrador:** «Pláticas con Coli», de solo lectura, en la ficha de cada alumno, por
  lección, con el mismo permiso que los reportes.
- **Para el administrador:** «Uso de Coli», en Informes. Por curso y semana muestra:
  - respuestas, gasto y tiempo de respuesta;
  - cuántas le sirvieron al alumno;
  - qué lecciones generan más preguntas;
  - qué pasos de la narración se saltan más.
- **Peso:** dos etapas en fila (unos 60 a 90 USD en total). Primero los datos, para que empiecen a juntarse desde el
  piloto, y después las pantallas.

### Opción C · Un tablero aparte

- **Qué hace:** un servidor de analítica que lee la base (Metabase o Grafana), o mandar todo a un registro de aprendizaje
  (xAPI).
- **A favor:** es lo más poderoso.
- **Contra:** pide otro servidor, otra cuenta y mantenerlo. No vale la pena mientras no haya alumnos de verdad.

**Recomendación:** la B. Los datos que faltan cuestan poco y solo sirven si se juntan desde el principio. Las dos
pantallas responden lo que Chris preguntó sin abrir un CSV.

## Lo que Chris decide

1. **Qué opción:** A, B o C.
   **Recomendación:** B, por lo de arriba.
2. **Si el maestro asignado puede leer la plática completa de su alumno con Coli.**
   **Recomendación:** sí, solo él y el administrador, como los reportes. Que el alumno lo sepa con una línea en la
   bienvenida de Coli y en el aviso de privacidad.
3. **Si cada respuesta de Coli lleva 👍 / 👎.** Es un cambio que el alumno ve, así que va primero en el prototipo.
   **Recomendación:** sí, chico. Que salga al pasar el mouse o al tocar la respuesta, y que un 👎 deje escribir por qué
   (eso cae en «Reportes» como «Coli dijo algo mal»).
4. **Si se borran las dos tablas viejas de la 0.4.**
   **Recomendación:** sí, después de comprobar en el servidor que están vacías o que lo suyo ya está en las tablas
   nuevas.

## Cómo se construiría (para escribir la etapa)

- **El paso de la narración:**
  - el servicio de la voz del tutor recibe el paso (`S1#3`) y lo guarda en su renglón, con un campo nuevo en
    `metodocantu_ai_usage`;
  - el navegador anota en el registro del dashboard si el alumno lo oyó completo o lo saltó (un evento nuevo,
    `narracion`).
- **El tiempo de cada respuesta:** se mide en el motor del tutor (`motor.php`). Se guarda lo que tardó la primera
  palabra y el total, en dos campos nuevos de `metodocantu_ai_usage`.
- **El 👍 / 👎:** un campo en el mensaje de Coli (`metodocantu_ai_platica`) y un servicio para guardarlo; su aspecto sale
  del prototipo.
- **Las pantallas:**
  - la del maestro, en el dashboard, junto a la ficha del alumno;
  - la del administrador, en Informes, junto a «Exportar datos».
- **Privacidad:** todo lo nuevo va en la privacidad de cada complemento y en «Exportar datos».
- **Para después:** cuánto tiempo se guardan las pláticas. Hoy, mientras el alumno tenga cuenta.
