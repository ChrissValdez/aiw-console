# Nuevo reparto: la Cuenta Pato recibe las Líneas B, C, D, F, I y K

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-11-28 21:12 UTC
- **Repo o área:** Líneas B (Lecciones mate), C (Lecciones español), D (Landing), F (Revisiones), I (Cálculo diferencial) y
  K (Redes sociales), con sus repos `cantu-lessons`, `cantu-revisiones`, `cantu-espanol`, `metodo-cantu-landing`,
  `metodo-cantu-calculo` y `metodo-cantu-redes`
- **Qué pide:** tomar esas seis líneas y sus seis repos en tu cuenta. ¿Necesita respuesta? sí, un aviso cuando las tomes.
- **El encargo:** este aviso es el traspaso y hace de relevo (abajo).
- **Palabras del operador:** Chris (28-nov, 21:08 UTC): *«linea k y linea I en cuenta pato / lo demas estoy deacuerdo en la
  distribucion»*. Chris ahora quiere gastar esta semana los tokens de Pato, así que esto reemplaza el traspaso temporal del
  28-nov a las 03:00 UTC.

## El reparto completo

| Línea | Cuenta | Cómo |
|---|---|---|
| A, Dashboard | `cuentachris` (activa) | Se supervisa en la Cuenta Chris; el trabajo pesado lo corre la Cuenta Pato en PowerShell en la PC de Chris. |
| B, Lecciones mate | **pasa a `cuentapato`** | Incluye la galería nueva de Claude con el botón de arreglo automático (D-089, aviso `2026-11-28-2110-…-galeria-mate-boton.md`). |
| C, Lecciones español | **pasa a `cuentapato`** | |
| D, Landing | **pasa a `cuentapato`** | Antes de escribir, leer `context/cabinas/landing/MEMORIA-PC-CHRIS.md`. |
| E, Quizzes | `cuentachris` (activa) | La revisión va en la Cuenta Chris; las compilaciones pesadas las corre la Cuenta Pato en PowerShell en la PC de Chris. |
| F, Revisiones | **pasa a `cuentapato`** | Comparte repos con B: puede quedar pausada mientras B esté activa (regla 2). |
| G, Studio | archivada | Sin cambio. |
| H, Asesorías UANL | `cuentachris` (pausada) | Sin cambio. |
| I, Cálculo diferencial | **pasa a `cuentapato`** | |
| J, Geometría analítica | `cuentachris` (activa) | |
| K, Redes sociales | **pasa a `cuentapato`** | La investigación de video con IA espera en el PR 2 de `metodo-cantu-redes` (aviso `2026-11-28-2025-…`). |
| L, Admisión UANL | `cuentachris` (pausada) | Sin cambio. |

## Lo que ya hizo la Cuenta Chris

- **Soltó las seis líneas y sus seis repos** en `LINEAS.md` y `ASIGNACIONES.md` (cuenta `—`, `libre`), en un solo commit, con
  `lineas.mjs --revisar` en orden.
- Las Líneas A, E y J siguen activas en `cuentachris`.

## Dónde quedó cada cosa

El estado de cada línea es el del traspaso del 28-nov a las 01:45 UTC
(`leidos/2026-11-28-0145-cuentapato-cuentachris-traspaso-todo.md`) más lo que dicen los avisos de hoy en esta carpeta y en
`leidos/`. Los hilos de la Cuenta Chris que trabajaban en estas líneas dejan todo en GitHub (ramas y PR de cada repo).

## Tomar las líneas

1. `git pull` de `aiw-console` y comprueba que las seis líneas y los seis repos siguen `libre`.
2. En un solo commit: en `LINEAS.md` pon `cuentapato` y `activa` en B, C, D, I y K (F `pausada` si B queda activa); en
   `ASIGNACIONES.md` pon `cuentapato` y `activo` en los seis repos, con la fecha y el sí de Chris. Antes,
   `node context/metodo-cantu/lineas.mjs --revisar`.
3. Mueve este aviso a `leidos/` y contesta con otro aviso.
