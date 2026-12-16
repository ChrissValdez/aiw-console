# Lote decisiones-16dic · CAL-41 con la recta de signos (boceto A)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `decisiones-16dic`
(Línea I, Cálculo diferencial; la administra la Cuenta Chris y la corre la Cuenta Pato). Tu carpeta es un worktree propio
de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `{{DESDE}}`. Hoy es {{HOY}} en la PC (hora de Monterrey; mide la hora con
`date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas, scripts sueltos), fuera de git.

## Para qué

Anoche (15 dic) el trabajo `noche-15dic/uanl-2` preparó tres bocetos para la sección «El signo en cada tramo» de CAL-41
(T13, «lo que cambia se dibuja»), sin aplicarlos. **Chris eligió el boceto A, la recta de signos** (16 dic, 01:32 UTC:
«vamos a tus recomendaciones»), con lo que recomendaba el reporte: **los valores f′(0) = 9, f′(2) = −3 y f′(4) = 9 los dice
Coli, y el dibujo se queda con el signo.**

## Lo que lees primero

- **El reporte de anoche:** `calculo-diferencial/votos-15dic-calculo-geometria.md` (ya en `main`), sección «El boceto de
  CAL-41» y «Para después».
- **El boceto:** `{{REG_NOCHE}}/boceto-CAL-41.pdf` (hoja del boceto A y la recomendación) y su código, en
  `{{REG_NOCHE}}/uanl-2/boceto/` (`dibujos.py`, `hacer.py`, `boceto-CAL-41.html`) y sus fotos en
  `{{REG_NOCHE}}/uanl-2/fotos/boceto-a-*.png`. Parte de ahí; no lo dibujes de cero.
- **Las reglas:** `{{REGLAS}}` (copia de REGLAS v3.25), sobre todo T13, C30 (un solo dibujador de gráficas) y la sección 7
  (Coli).

## Qué haces

1. **La sección «El signo en cada tramo» de CAL-41** cambia la lámina de tres grupos de la web y la tabla de la slide por
   la recta de signos del boceto A: la recta partida por los números críticos 1 y 3; arriba, el signo de la derivada en el
   número que se prueba de cada tramo; abajo, si la función crece o decrece. La fórmula \(f'(x) = 3(x - 1)(x - 3)\) abajo
   del dibujo y una frase arriba, como en el boceto. En el celular, el dibujo angosto del boceto. Toda la letra en tinta y
   el color solo en las líneas.
2. **El guion de Coli de esa sección** se vuelve a escribir: lee la frase y la fórmula tal cual, señala cada tramo y dice
   el valor de la derivada en su número de prueba (f′(0) = 9, f′(2) = −3, f′(4) = 9) y por qué de ahí sale el signo.
3. **Su fila en BLOQUES-PROVISIONALES** (en tu copia de cantu-lessons, `{{LESSONS}}/docs/BLOQUES-PROVISIONALES.md`, que es
   local de compilación), para que el bloque nuevo no salga en rojo.
4. **Recompila CAL-41** (slide y web) y lo que dependa de ella (galería, miniaturas).

## Cómo compilas (ya está preparado, igual que anoche)

- **Tu copia de cantu-lessons:** `{{LESSONS}}`, con sus cambios locales de compilación (`AREAS`, `codigos.json`,
  `BLOQUES-PROVISIONALES.md`) y `node_modules` y `fuentes` enlazados. **Cantu-studio:** `{{STUDIO}}`, solo se lee. Están
  junto a tu carpeta, así que las herramientas los encuentran solas. Nunca commit ni push en `{{LESSONS}}`, y nunca toques
  las carpetas de siempre de `cantu-lessons` ni de `cantu-studio`.
- **Python** es `python`; Chrome, `CHROME_PATH` (ya en la ventana).

## Las reglas del trabajo

- **Solo cambias CAL-41** (`calculo-diferencial/`: su borrador, sus páginas, su guion de Coli y lo que la galería genere de
  ella) y la fila local de BLOQUES-PROVISIONALES. Ninguna otra lección ni materia.
- **Nada de Moodle ni de voz.**
- **Antes de subir:** CAL-41 compilada, slide y web, sin rojos nuevos frente a su informe en `main`; su guion de Coli sin
  errores en `pasos.sh revisar`; fotos nuevas a 1366 y a 380 y de la slide, comparadas con las del boceto A.
- **Git:** commits chicos, en español, con `git add` por nombre de archivo. Solo `git push -u origin {{RAMA}}`; nunca a
  `main`, nunca `--force`, `reset --hard`, `clean` ni `rebase`.
- **Modelos:** tú decides y verificas; lo mecánico, a subagentes Sonnet.

## Qué entregas

1. **Tu rama** `{{RAMA}}` subida, con tu reporte copiado a `{{COPIA_REPORTE}}`.
2. **`{{REG}}/CAL-41-recta-de-signos.pdf`:** la sección antes y después, en la web (1366 y 380) y en la slide.
3. **El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** `RESULTADO: …` y un título; **En corto** (cinco viñetas
   como máximo); **Qué cambió;** **Lo que escogí yo;** **Lo que no alcancé;** **Para después.**

## Al terminar

- Detén todo lo que arrancaste (Chrome, servidores locales, tareas de fondo). Si algo queda vivo, el lanzador se queda
  esperando.
- `git push -u origin {{RAMA}}` (si falla dos veces, anótalo) y cambia el primer renglón a `RESULTADO: LISTO`.
