# Lote exani-5dic · banco del EXANI-II: {{AREA}} (examen de admisión UANL, Línea L)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama
`{{RAMA}}`, que sale de la del trabajo `exani-base` (reporte: {{DEPS_REPORTES}}).

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- Lee `AGENTS.md` y `EXANI-II/LEEME.md` y respétalos, salvo lo de git: aquí sí haces commit con `git add` por nombre
  (nunca `-A`) y `git push origin {{RAMA}}` **al terminar cada tema**. No fusionas a `main`.
- **Solo escribes dentro de `EXANI-II/Banco de Preguntas/{{AREA}}/`.** Nada en `PAA/` ni en otras áreas.

Hoy es {{HOY}} en la PC. Chris está fuera todo el día: trabaja hasta acabar o hasta tu tope, sin detenerte.

## Para qué
Chris va a preparar alumnos para el examen de admisión de la UANL (EXANI-II de Ceneval). Quiere el banco **de calidad**:
una pregunta con dos respuestas o una clave mal vale menos que ninguna. El banco del PAA terminó sin claves malas tras
dos revisiones a ciegas; este debe quedar igual.

## Qué haces
1. Lee `EXANI-II/referencias/MAPA-SUBTEMAS-BANCO.md`, sección de {{AREA}}: los temas oficiales, cuántos reactivos pesa
   cada subárea y qué del PAA se reusa (tal cual, adaptar o falta).
2. **Meta por tema oficial:** al menos 10 preguntas (4 fáciles, 4 medias, 2 difíciles), con el estilo y la dificultad
   de los ejemplos de la guía de Ceneval. {{NOTA}}
3. **Lo que se reusa del PAA:** cópialo (no lo muevas), quita el distractor más débil, ajusta la retro si lo nombraba y
   ponle sus comentarios de subárea, tema oficial y origen.
4. **Lo que falta:** escríbelo nuevo, con distractores que salgan de un error frecuente con nombre y la retro completa.
5. **Cada pregunta se resuelve dos veces antes de guardarse:** una al escribirla y otra a ciegas, sin ver la clave.
   En matemáticas y física, compruébala además con un script (sympy o cuentas en Python) en
   `EXANI-II/Banco de Preguntas/{{AREA}}/comprobar/`. Si no cierra, se rehace o se quita.
6. Compila la raíz de tu área con XeLaTeX (PDF y XML) y corre las guardas del EXANI sobre cada fichero.

## El reporte
Por tema oficial: cuántas preguntas (copiadas, adaptadas, nuevas), las que quitaste y por qué, y lo que necesitaría a
Chris (si algo).
