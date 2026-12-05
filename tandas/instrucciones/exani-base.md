# Lote exani-5dic · base del banco del EXANI-II (examen de admisión UANL, Línea L)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- Lee `AGENTS.md` del repo y respétalo, salvo lo de git: aquí sí haces commit con `git add` por nombre (nunca `-A`) y
  `git push origin {{RAMA}}`. No fusionas a `main`. **No tocas nada dentro de `PAA/`** (otro trabajo lo está revisando).

Hoy es {{HOY}} en la PC. Eres corto: tu trabajo prepara el terreno para siete trabajos que salen de tu rama.

## Qué haces
1. Copia a `EXANI-II/referencias/` los dos documentos del análisis:
   `C:\Users\chris\Documents\AIW_Workspace\aiw-console\context\metodo-cantu\admision-uanl\MAPA-SUBTEMAS-BANCO.md` e
   `INFORME-MATERIAL-Y-REUTILIZACION.md` (haz `git pull` en aiw-console antes, si no están).
2. Crea la estructura: `EXANI-II/Banco de Preguntas/<Área>/` para Pensamiento matemático, Comprensión lectora,
   Redacción indirecta, Aritmética, Probabilidad y estadística, Administración y Física; una raíz `.tex` por área que
   compile con la clase y los paquetes del banco del PAA (copia `components/` y `logo/`, no los muevas).
3. **Tres opciones:** el EXANI-II usa 3 opciones (A, B, C). Asegúrate de que el entorno `multi` y la exportación a
   Moodle funcionan con 3; si algo del PAA exige 4, crea la versión para el EXANI dentro de `EXANI-II/herramientas/`
   (copia de las guardas y del indexador adaptada a 3 opciones), sin tocar las de `PAA/`.
4. Escribe `EXANI-II/LEEME.md` con la convención que seguirán todos: código `EX-<ÁREA>-<SUBTEMA>-<Nivel>-NNN`, los
   comentarios `%% Subárea:` y `%% Tema oficial:` (tal como los nombra la guía de Ceneval de junio de 2025), `%% Origen:`
   (el código del PAA si se copió, o `nueva`), y la retro v1.6 (Matemáticas) o el manual de Español v1.8 (Lectura y
   Redacción). Haz una pregunta de ejemplo por área, compilada con XeLaTeX, PDF y XML.
5. Prueba la conversión con 5 preguntas de Aritmética del PAA: copiar, quitar el distractor más débil (el que menos
   alumnos elegirían y cuyo error es menos común), ajustar la retro si lo nombraba, compilar.

## El reporte
La convención final, la ruta de cada raíz y cualquier cosa del entorno de 3 opciones que no se pudo resolver.
