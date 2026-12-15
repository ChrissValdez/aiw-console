# Lote noche-15dic · Cálculo y Geometría: los votos de Chris, el gris sin rodeo y el boceto de CAL-41

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `noche-15dic` (Líneas I,
Cálculo diferencial, y J, Geometría analítica; las administra la Cuenta Chris y las corre la Cuenta Pato). Tu carpeta es
un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de
Monterrey; mide la hora con `date`). Chris se fue a dormir: lo ve en la mañana.

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas, scripts sueltos), fuera de git.

## Para qué

Hoy, el trabajo `reglas-uanl/r-uanl` llevó las reglas de mate v3.23 a las 80 lecciones (uanl PR 88). Su reporte, que
tienes que leer completo, es `calculo-diferencial/reglas-15dic-calculo-geometria.md`; su PDF de antes y después,
`{{MC}}/_tandas/registro/reglas-uanl/reglas-15dic-calculo-geometria.pdf`. **Chris aprobó (15 dic, noche) las
recomendaciones de ese reporte.** No son preguntas:

1. **Los 12 «después» del PDF se quedan.** No hay que cambiar nada por eso; no los deshagas.
2. **Las dos fórmulas que no caben en el celular se quedan como excepción** a la revisión del piso de la cuenta (la que
   el reporte llama «la 349»): la distancia entre dos puntos y la longitud de la tangente, en GAN-02, GAN-09, GAN-16 y
   GAN-20 (la lámina con fórmula). Que la revisión las acepte **solo a ellas**, con la razón escrita («Chris, 15 dic: es la
   forma que el alumno ve en el examen»), y que cualquier otro renglón que baje del piso siga saliendo en rojo. Si la
   revisión vive en `cantu-lessons` y no admite excepciones por lección, haz la excepción del lado de este repo (por
   ejemplo, al leer el informe de la compilación) y no cambies `cantu-lessons`. Escribe en tu reporte el texto de la
   excepción para REGLAS (sección y clave), para que la Cuenta Chris lo agregue.
3. **El gris de la cuenta, sin rodeo.** `cantu-lessons` ya respeta el gris en rgb (`formato.css`, PR 322, 15 dic). Quita
   el rodeo que `r-uanl` puso en la tarjeta del problema de cada lección (ver «Lo que escogí yo» de su reporte),
   recompila las 80 (slide y web) y comprueba con foto, en varias lecciones de las dos materias, que el gris de la
   cuenta de antes (B1) sigue viéndose gris en la web.
4. **El boceto de CAL-41 (T13, «lo que cambia se dibuja»), sin aplicarlo.** CAL-41 muestra cómo cambia el signo de la
   derivada en cada intervalo. Prepara **dos o tres bocetos** distintos de cómo se dibujaría eso (por ejemplo, la recta
   numérica con los intervalos y el signo, o la gráfica con la pendiente marcada), cada uno en su sección de la lección y
   como se vería en la web y en la slide. Sigue lo que dice T13 en REGLAS (`{{REGLAS}}`) y cómo se hizo en mate
   (`cantu-lessons`: el aviso de T13, `apoyo-visual.cjs`, y las lecciones con boceto aprobado, como ALG-42 y ARI-19). **No
   cambies la lección:** los bocetos son para que Chris elija uno.

## Cómo compilas (ya está preparado, igual que en r-uanl)

- **Tu copia de cantu-lessons:** `{{LESSONS}}`, un worktree solo de este lote, ya puesto en `origin/main` del 15 dic
  (con el PR 322), con sus cambios locales de compilación (`AREAS`, `codigos.json`, `BLOQUES-PROVISIONALES.md`) y
  `node_modules` y `fuentes` enlazados. **Cantu-studio:** `{{STUDIO}}`, solo se lee. Están junto a tu carpeta, así que las
  herramientas los encuentran solas. Nunca commit ni push en `{{LESSONS}}`, y nunca toques las carpetas de siempre de
  `cantu-lessons` ni de `cantu-studio`.
- **Python** es `python`; Chrome, `CHROME_PATH` (ya en la ventana). `r-uanl` dejó un adaptador de puppeteer-core para
  `pasos.sh renglones` en su carpeta de trabajo (`{{MC}}/_tandas/registro/reglas-uanl/r-uanl/`): úsalo si lo necesitas.

## Las reglas del trabajo

- **Solo cambias** `calculo-diferencial/` y `geometria-analitica/` (lecciones, borradores, páginas, galería, guiones de
  Coli, herramientas de lecciones). Nunca `calculo-integral/`, `ecuaciones-diferenciales/` ni las demás materias.
- **Nada de Moodle ni de voz.**
- **Antes de subir:** las 80 compiladas, slide y web, sin rojos nuevos frente al informe de `r-uanl` (los rojos que ya
  estaban, en tu reporte), las revisiones que corrió `r-uanl` otra vez en verde, y los 80 guiones de Coli sin errores en
  `pasos.sh revisar`.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Modelos:** tú decides y verificas; lo mecánico, a subagentes Sonnet.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con tu reporte copiado a `{{COPIA_REPORTE}}`.
2. **`{{REG}}/boceto-CAL-41.pdf`:** los dos o tres bocetos, cada uno con una foto de la web y de la slide, una frase de
   qué muestra y tu recomendación.
3. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** `RESULTADO: …` y un título; **En corto** (cinco viñetas
   como máximo); **La excepción de las dos fórmulas** (cómo quedó y el texto para REGLAS); **El gris** (qué se quitó y la
   foto que lo prueba); **El boceto de CAL-41** (las opciones y tu recomendación); **Lo que escogí yo;** **Lo que no
   alcancé;** **Para después.**

## Al terminar

- Detén todo lo que arrancaste (Chrome, servidores locales, tareas de fondo). Si algo queda vivo, el lanzador se queda
  esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
