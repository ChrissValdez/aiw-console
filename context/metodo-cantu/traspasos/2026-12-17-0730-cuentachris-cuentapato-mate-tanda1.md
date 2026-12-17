# Relevo · Lecciones mate: arreglos de la tanda 1 a la Cuenta Pato · 17-dic-2026

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-12-17 07:30 UTC
- **Línea:** B, Lecciones mate · **Repos:** cantu-lessons, cantu-revisiones
- **Por qué:** la Cuenta Chris gastó cerca del 51 % en unas 3 horas (la revisión de las 219 y 27 talleres de arreglo) y
  quedan ~24 % hasta el viernes. Chris (17-dic): «pulimos con la tanda 1… así podemos verificar si el método de revisión
  jaló realmente antes de terminar los arreglos del resto de las lecciones». Lo más urgente de todo el proyecto: terminar
  las lecciones de mate, web y slides.

## Lo que quedó hecho y fusionado

- **El candado** (`cantu-lessons/candado/`, PR 334, 335 y 336): una sola orden que atrapa los errores de Chris, con trampas
  y línea base que solo baja. La hoja de la casa (`tools/revision/lib/hoja-de-la-casa/`) y la escalera de las cuentas en el
  celular (C33). cantu-revisiones PR 238 y 239: la hoja pegada en las 438 páginas.
- **La revisión de las 219 lecciones** (17-dic, Opus, una lección por revisor, por fotos de cada lámina, de la web y el
  guion de Coli): 4,991 hallazgos (web 1,800, slide 1,879, guion 1,312). Tipos: reglas 4,045, contenido 471, se ve mal 365,
  ortografía 110. Están en los archivos del proyecto, `revision-de-fondo/Hallazgos-219-lecciones-17-dic.xlsx` y
  `hallazgos-219-lecciones-17-dic.json`; el encargo que siguieron los revisores, `encargo-revisor-17-dic.md`.

## Lo que quedó a medias (no fusionar)

- 27 talleres arreglaban contenido y ortografía; se detuvieron a los 8 minutos (06:38 UTC). Tocaron ficheros de 162
  lecciones sin compilar ni pasar el candado y **ninguna quedó terminada**. Está guardado como referencia en
  cantu-lessons, rama `claude/project-thread-a1jzzx` (PR 337, borrador, **no se fusiona**): quien retome una lección
  compara contra `main` y rehace el arreglo con el candado en verde.
- En la tanda 1, ese intento tocó las 10 lecciones a medias: cuenta como **nada hecho**. Faltan los 234 hallazgos.

## Lo que sigue (orden)

1. **Cuenta Pato, lote `arreglo-tanda1-17dic`** (`tandas/cola.json`): `pantalla` (Opus, tope 60 USD) aplica en la web y la
   slide de las 10 lecciones de la tanda 1 sus hallazgos, con el candado en verde, y publica las páginas en la rama
   `tanda/arreglo-tanda1-17dic/paginas` de cantu-revisiones; `coli` (Fable, tope 40 USD) corrige lo que dice Coli, deja
   `regrabar.json` y copia la hoja para Chris al registro. Orden para Chris, desde `aiw-console`:
   `powershell -ExecutionPolicy Bypass -File tandas\tandas.ps1 -Lote arreglo-tanda1-17dic -Cuenta pato -Max 1`
2. **Un hilo en la nube** (gasta poco): lee los dos reportes, fusiona las tres ramas, regraba con ElevenLabs los pasos de
   `regrabar.json` (mismos ajustes que `metodo-cantu-dashboard/herramientas/regrabar-pasos.mjs`, carpeta
   `regrabados/<fecha>/`, con transcripción y ritmo como en el PR 494) y le avisa a Chris con la lista de lecciones.
3. **Chris revisa la tanda 1** y anota lo que se escapó en `PARA-CHRIS-escapados-tanda1.xlsx`. Cada renglón se vuelve
   trampa del candado. Se mide cuántos de sus errores ya estaban en la tabla de hallazgos: si casi todos, la revisión sirve
   y se arreglan las otras 209 con la misma receta (los hallazgos ya están, no se vuelve a revisar); si no, se corrige el
   encargo del revisor antes de gastar más.

## Lo aprendido del gasto

- Calculé la revisión en unos 300 USD ≈ 10 % con «29 USD ≈ 1 %». Fue cerca del 50 %: en la Cuenta Chris, **1 % ≈ 5–6 USD
  de equivalente de API**. Con esa medida, el lote de la tanda 1 (tope 100 USD) son hasta ~17 % de la cuenta que lo corra.
- Muchos revisores o talleres a la vez gastan muy rápido: un trabajo grande, en una sola sesión, y medir antes de seguir.
