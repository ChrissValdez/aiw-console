# Lote sabado-c · referencias de {{MATERIA}} (investigación, sin problemas propios)

Trabajas solo y nadie te va a contestar: no hagas preguntas. Tu carpeta es un worktree propio de `{{REPO}}`, rama `{{RAMA}}`.

- **Tu reporte:** `{{REPORTE}}`. Primer renglón: `RESULTADO: EN CURSO`, `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
  Si ya existe, sigue desde donde se quedó.
- Al terminar cada parte, commit con `git add` por nombre (nunca `-A`) y `git push origin {{RAMA}}`. No fusionas a `main`.

Hoy es {{HOY}} en la PC.

## Lo que NO haces
**No escribes problemas, quizzes ni lecciones propias.** Chris quiere primero las referencias reales; los problemas
propios vendrán más adelante, basados en lo que encuentres. Tampoco tocas otras carpetas.

## Para qué
Chris da asesorías a alumnos de carrera de la UANL. Antes de crear material de {{MATERIA}} quiere saber, con fuentes,
qué se enseña, con qué libros, y qué tipo y dificultad de problemas se evalúan. {{ALCANCE}}

## Qué haces
Busca en la web, empezando por fuentes oficiales de la UANL, y guarda todo en `{{CARPETA}}/referencias/`:
1. **Programas oficiales:** el programa sintético y analítico de cada facultad que lleva la materia (PDF descargado en
   `programa-uanl/`, con el nombre de la facultad y el año). Anota el plan, las unidades, la evaluación y la bibliografía.
2. **Libros que piden las facultades:** cuáles son, qué edición, qué capítulos cubren cada unidad. No copies su
   contenido; anota capítulo, sección y qué ejercicios trae (por ejemplo «Stewart 2.3, ejercicios 1 a 40, límites
   algebraicos, de fácil a difícil»).
3. **Exámenes y problemarios publicados:** exámenes de academias, problemarios, guías de estudio o de extraordinario
   que publiquen las facultades o sus maestros (repositorio digital de la UANL, páginas de academia, Google Drive
   públicos enlazados desde sitios de la UANL). Descarga los públicos a `examenes/` y anota de dónde salen. Si un sitio
   pide inicio de sesión o pago, no entres: solo anótalo.
4. **Otras fuentes serias:** cursos abiertos de universidades mexicanas con el mismo temario, con su enlace.

## El entregable: `{{CARPETA}}/referencias/REFERENCIAS.md`
En español claro, fácil de leer:
- **Resumen arriba:** en cinco viñetas, qué tan buenas son las referencias que hay y qué falta.
- **Una tabla por unidad del programa:** tema · fuente · enlace o ruta · qué problemas trae (tipo, cantidad, dificultad)
  · si trae soluciones.
- **Tabla de libros:** libro · edición · facultad que lo pide · capítulos por unidad.
- **Tabla de exámenes:** facultad · año · tipo (parcial, ordinario, extraordinario) · temas · ruta.
- **Lo que no se encontró**, y cómo se podría conseguir (por ejemplo, pedir a un alumno).

## El reporte
Lo que encontraste, lo que no, y cuánto material de examen real hay por unidad.
