# Tandas en paralelo

> **v0 · 2026-11-28.** Lo armó un hilo de `cuentachris` a pedido de Chris: quitar tiempos muertos y gastar de verdad
> las dos suscripciones. Una sola ventana de Claude Code gasta ~1 % por hora de la cuenta; diez sesiones a la vez gastan
> diez veces eso y terminan diez veces antes.

## La idea

- **Lo secuencial se programa en cadena; lo paralelo se lanza en paralelo.** Es la doctrina de
  `context/CLASIFICACION-DE-RUNS.md`: el cierre de cada trabajo (§2), la relación entre trabajos (§10) y a qué vehículo va
  (§11). Aquí se aplica a la semana de trabajo de Método Cantú.
- **Cada trabajo dice qué atención necesita**, con los tres modos de siempre:
  - `UNATTENDED`, **sin revisión**: corre sola y nadie la revisa;
  - `SEMI_ATTENDED`, **revisión al final**: corre sola y Chris la revisa cuando termina;
  - `ATTENDED`, **contigo**: no empieza sin Chris (por ejemplo, correcciones de UX que él tiene que dar primero).
- **El patrón que mejor ha funcionado:** revisiones sin atención en paralelo, una revisión al final de lo que se
  implementó, y una sola ronda de correcciones con Chris al cierre del lote.

## Los archivos

| Archivo | Qué es |
|---|---|
| `cola.json` | **La única fuente de la cola.** Cada trabajo: lote, línea, atención, relación, dependencias, repo, rama, instrucciones. |
| `instrucciones/*.md` | Lo que lee cada sesión. Lleva `{{VARIABLES}}` que el lanzador llena (`ID`, `RAMA`, `REPO`, `REPORTE`, `HOY`, `DEPS_RAMAS`, `DEPS_REPORTES` y las `vars` del trabajo). |
| `tandas.ps1` | El lanzador, en la PC de Chris. |
| `consola.mjs` + `consola.plantilla.html` | Arman la consola (una página) desde `cola.json` y el registro del lanzador. No guarda estado propio. |

## Cómo corre un lote

1. Para cada trabajo crea un **git worktree propio** en `Metodo_Cantu\_tandas\<lote>\<id>`, en la rama del trabajo,
   desde `origin/main`. Las sesiones no chocan entre sí ni con la carpeta normal del repo (la que usa la migración).
2. Arranca hasta `-Max` sesiones a la vez (`claude -p`, con la suscripción de la cuenta elegida; quita la llave de API
   de la ventana). Un trabajo arranca solo cuando todo su `depende_de` dijo LISTO.
3. Cada sesión escribe su reporte en `Metodo_Cantu\_tandas\registro\<lote>\<id>.md`; su primer renglón es
   `RESULTADO: LISTO`, `EN CURSO` o `DETENIDO — <por qué>`. Hace commit solo de sus archivos y sube su rama `tanda/...`.
   Nunca a `main`.
4. El estado de cada trabajo queda en `registro\<lote>\estado.json` (lo leen `-Estado` y la consola), y cada cosa que
   pasa en `avance.log`.
5. Si la cuenta llega a su límite, deja de arrancar trabajos, espera a los que corren y dice el comando para seguir con
   la otra cuenta (`-Cuenta chris -Continuar`).
6. Al terminar, un hilo lee los reportes, abre el PR de cada rama de cierre y lo fusiona.

**No corre** los trabajos `ATTENDED`, los `humano` (son de Chris), los `externo` (los lleva otro lanzador, como la
migración), los que tienen `aprobado: false` ni los que tienen `estado_cola: por-escribir`.

## Agregar un lote

1. Escribe sus instrucciones en `instrucciones/<lote>-*.md`.
2. Agrega sus trabajos a `cola.json`. Dos trabajos van en paralelo solo si **escriben en archivos distintos**, o en partes
   distintas del mismo archivo que un cierre junta después; si no, uno depende del otro.
3. Pruébalo sin gastar: `tandas.ps1 -Lote <lote> -Probar` enseña las olas en orden.
4. Si un trabajo necesita herramientas que las demás sesiones no tienen (por ejemplo `ssh` y `scp` para instalar en
   Moodle con las reglas de la migración), van en su campo `permisos_extra`; las prohibidas siguen ganando. Lo usa el
   lote `ux-moodle` (9 dic).
4. **Esfuerzo:** `"esfuerzo": "high"` por omisión (o menos, si alcanza). `xhigh` o `max` solo para Moodle (servidor,
   base de datos, cursos) y tareas críticas. Lo pidió Chris el 5-dic (17:51 UTC): «no use nada opus max a menos que
   sea crítico (como cuando maneja base de datos en moodle o cosas así)».
   Si un trabajo no dice esfuerzo, el lanzador usa `high`. **Modelos:** Opus crea y verifica el contenido; lo mecánico
   (buscar, contar, revisar formato, comparar listas, leer reportes de compilación) va a subagentes Sonnet, que el
   lanzador permite y pide en el arranque de cada sesión. Compilar y comprobar con sympy son scripts: no gastan modelo.
   Por omisión, nunca Fable (regla de `context/metodo-cantu/PROYECTO.md`).
   **Fable, solo cuando un trabajo lo pide por nombre** (Chris, 17-dic: la regla de modelos «no es una regla estricta,
   es una configuración para ser eficientes»): `"modelo": "claude-fable-5-2"` en la cola. A esa sesión el lanzador no le
   dice «Nunca Fable», y antes de arrancar el lote prueba una vez cada modelo que pide (gasta centavos), para no arrancar
   trabajos que van a fallar. Lo usa el lote `revision-moodle-17dic`: Opus contra Fable revisando, y Fable arreglando.

**Materias UANL (desde el 5-dic):** `metodo-cantu-calculo` y `metodo-cantu-geometria-analitica` son ahora un solo repo,
`metodo-cantu-uanl`, con una carpeta por materia en la raíz (`calculo-diferencial/`, `calculo-integral/`,
`ecuaciones-diferenciales/`, `geometria-analitica/`, `fisica-1/`, `algebra-superior/`, `precalculo/`, `algebra-lineal/`).
Un trabajo nuevo lleva `"repo": "metodo-cantu-uanl"` y sus rutas empiezan con la carpeta de su materia (por ejemplo
`calculo-diferencial/herramientas/quizzes/generar.py`). Los trabajos viejos de `cola.json` conservan sus rutas de antes;
los de Cálculo ya apuntan al repo nuevo y los de Geometría al viejo, que se archiva.

## Con los créditos de API (`-Cuenta api`)

Para gastar los créditos de API de una organización (por ejemplo los 200 USD mensuales de «Pato's Individual Org»), en
lugar de una suscripción. Aquí el gasto **es dinero de verdad**, así que siempre va con `-TopeTotal`.

1. En console.anthropic.com, dentro de esa organización, se crea una llave (API Keys → Create Key) y se copia.
2. En la ventana de PowerShell de la PC: `$env:ANTHROPIC_API_KEY = 'sk-ant-...'` (dura lo que dure la ventana). Si se
   quiere dejar guardada, va en el fichero `$HOME\.llave-anthropic-api`, que solo vive en la PC. Nunca en git ni en el registro.
3. Primero sin gastar: `tandas.ps1 -Lote <lote> -Probar`.
4. Después: `tandas.ps1 -Lote <lote> -Cuenta api -TopeTotal 170 -Max 2` (y `-Continuar` si el lote ya había corrido).

Con `-Cuenta api`, el `-TopeTotal` cuenta **solo lo que se pagó con la llave** (las filas `api` de `costos.csv`); lo que el
mismo lote gastó antes con una suscripción no se come el tope. `-Estado` enseña aparte lo pagado con la llave. `-Max 2`
porque una organización nueva tiene un límite de tokens por minuto bajo: más sesiones a la vez solo se estorban.

## Lo que todavía no hace

- La consola no se actualiza sola: un hilo la vuelve a armar leyendo el registro de la PC y la republica en la misma liga.
- No borra worktrees. Cuando un lote está fusionado, sus carpetas de `_tandas\<lote>` se quitan con `git worktree remove`,
  con el sí de Chris.
