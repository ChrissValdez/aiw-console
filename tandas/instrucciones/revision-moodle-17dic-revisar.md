# Lote revision-moodle-17dic · revisión completa de Moodle, a ciegas

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `revision-moodle-17dic`
(Línea A, Dashboard). Hoy es {{HOY}} en la PC (hora de Monterrey).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo cada vez que termines una parte. Su primer
  renglón es `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- **Tu carpeta de trabajo:** `{{TRABAJO}}`. Ahí va también `hallazgos.json`.
- **No haces commit ni push.** Tu worktree es solo un lugar para trabajar.

## Para qué

Chris quiere una revisión completa de Moodle: lo que ven el alumno y la maestra, Coli y el código que decide lo que se
ve, se calcula y se protege. Dos modelos hacen la misma revisión por separado, sobre el mismo corpus y con estas mismas
instrucciones; tú eres uno de ellos. Después, un juez compara las dos revisiones contra una lista que tú no ves, y con lo
que se confirme se arregla el sitio. **Lo que cuenta es encontrar lo que de verdad está mal, sin falsas alarmas.**

## Lo que revisas: solo el corpus

El corpus está en `{{CORPUS}}/`. Empieza por su `LEEME.md`.

- `fotos/` y `paginas.md`: el sitio de hoy, foto por foto, en celular y en compu.
- `codigo/` y `codigo/LEEME.md`: el código que decide quién ve qué, lo que se calcula y los topes de Coli.
- `contexto/REGLAS.md` y `contexto/decisiones.md`: las reglas del producto y lo que Chris ya decidió. **Lo que Chris
  decidió no es error,** aunque a ti te parezca raro; si crees que una decisión le hace daño al alumno, va aparte, en
  «Para pensar».

**Solo el corpus, para que las dos revisiones se puedan comparar:** no entras al sitio, no usas ssh, no abres el código
del repo ni de git, ni los reportes, carpetas o salidas de los otros trabajos de este lote. Todo lo que necesitas está
en el corpus. **Haz tú toda la revisión, sin repartirla en subagentes:** lo que se mide es tu ojo. Un subagente solo
puede hacer algo mecánico, como listar archivos.

## Qué buscas

En cada foto y cada archivo, con calma:

1. **Números y datos:** que cuadren dentro de la página y entre páginas (lo que ve el alumno contra lo que ve la
   maestra, el Resumen contra Tu desempeño, la ficha contra el grupo), los porcentajes y los conteos («N de M»), las
   calificaciones y la vara de aprobado, y las fechas (con su año cuando el sitio lo pone).
2. **Textos:** ortografía y acentos; el sitio le habla de tú al alumno, nunca de usted; el alumno nunca lee «PAA» (para
   él es «el examen»); nada sin traducir (`[[clave]]`, `{$a}`) ni en inglés; cada botón dice a dónde lleva y cada aviso
   dice qué hacer.
3. **Acomodo:** nada que se salga a lo ancho, encimado, cortado o desalineado; lo importante se ve primero; lo que se
   toca en el celular se puede tocar; el contraste se lee.
4. **El producto:** que el sitio siempre le diga al alumno qué sigue, y a la maestra quién necesita ayuda; que nada
   contradiga las reglas o las decisiones de Chris.
5. **El código:**
   - quién puede ver o hacer qué: `require_login`, capacidades, `require_sesskey()` en todo lo que guarda, y que la
     maestra solo vea a sus alumnos;
   - las consultas a la base con parámetros, nunca con datos del usuario pegados;
   - los cálculos: el aprobado con 80 (y la vara de antes), lo dominado, la ruta, el progreso, el simulador, con sus
     bordes (el 80 exacto, cero intentos, un alumno sin datos);
   - los topes de Coli y su gasto (en pesos al mes, la voz incluida), y lo que pasa cuando no hay saldo;
   - los errores que se tragan sin avisar y lo que se rompe con datos raros.

No busques gustos: un hallazgo es algo que está mal, que confunde o que puede hacer daño, y dices por qué.

## Qué entregas

1. **`{{TRABAJO}}/hallazgos.json`**, una lista con un objeto por hallazgo:
   `{"id": "{{PREFIJO}}-01", "donde": "fotos/07-alumno-temario-mate-390.png" o "codigo/dashboard/classes/local/x.php:123",
   "que": "una frase", "por_que": "a quién le hace daño y cómo", "gravedad": "alta|media|baja",
   "seguridad": "seguro|probable|dudoso", "tipo": "datos|texto|acomodo|producto|seguridad|calculo"}`.
   Un hallazgo por problema; si el mismo problema sale en varias fotos, un solo hallazgo con todas en `donde`.
2. **El reporte (`{{REPORTE}}`)**, en español claro:
   - `RESULTADO: …` y un título;
   - **En corto:** cuántos hallazgos, por gravedad, y los cinco que más importan;
   - **Hallazgos:** una tabla con los mismos campos que el JSON, de lo más grave a lo menos;
   - **Lo que revisé:** cuántas fotos y archivos abriste (todos, o di cuáles no y por qué);
   - **Para pensar:** lo que no es error, pero crees que Chris debería ver.
   Sin contraseñas, correos, teléfonos ni nombres de personas.

Tienes unas dos horas. Si no alcanzas a ver todo, revisa primero todas las fotos del alumno, después las de la maestra
y al final el código, y di qué te faltó. Eso es `LISTO`, no `DETENIDO`. Al terminar, cambia el primer renglón a
`RESULTADO: LISTO`.
