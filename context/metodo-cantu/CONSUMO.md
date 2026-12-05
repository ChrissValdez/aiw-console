# Consumo de tokens: cuánto gasta de verdad cada tarea

> **v0 · 2026-11-27, 23:05 UTC (`date -u`).** Lo escribió un hilo del Project «Metodo_Cantu» de `cuentachris`, a pedido de Chris:
> *«como quiera empieza a tener un registro de cuanto porcentaje se usa en tareas y lineas, porque me estoy dando cuenta que no
> estas midiendo bien que tantos tokens va a usar una tarea … ni cerquita»*. Y después: *«lo del registro de consumo de tokens
> pasale la misma instruccion a cuenta de pato»*.
>
> **Por qué existe:** las estimaciones de las sesiones han salido infladas por mucho (casos 1 y 2, abajo). La memoria del Project
> está apagada, así que lo medido se perdía al cerrar cada hilo. Este fichero lo guarda para las dos cuentas.

## La regla (para las dos cuentas)

1. **Antes de estimar cuánto va a gastar una tarea, se lee este fichero.** La estimación sale de las filas parecidas del registro,
   no de la intuición. Si no hay ninguna parecida, se dice así: «no tengo dato parecido; mi cálculo es [INFERENCIA]».
2. **Al cerrar una tarea grande, se le pide a Chris el % semanal de antes y de después** (lo ve en claude.ai, Ajustes → Uso), y se
   agrega su fila aquí. Si fue con la API, el costo en USD (lo da el script o la consola de Claude, página Cost).
   - «Grande» = una noche de trabajo, una tanda, varios hilos o más de una hora de trabajo seguido.
   - Si no se tiene el % de antes, se anota el de después y se marca `[SIN ANTES]`.
3. **Se anota lo que corrió a la vez.** El % semanal mezcla todo lo de la cuenta; si había otras tareas, se escriben en la nota.
4. **Una fila por tarea, nunca se borra una fila.** Si un dato se corrige, se agrega la corrección en la nota.
5. **Desde la nube, una fila nueva del registro va directo a `main`**, igual que un aviso del buzón (D-087). Cambiar las reglas o
   la sección «Cómo estimar» va por PR.
6. **Todo gasto que se le reporte a Chris va en USD y en % de la cuenta, siempre juntos:** «equivale a n USD y n %»
   (orden de Chris, 5-dic-2026). El % sale de la calibración de «Cómo estimar» (hoy, Cuenta Chris: 1 % ≈ 20 USD eq;
   Cuenta Pato: 1 % ≈ 17 a 22 USD eq) y se dice de qué cuenta es. Vale para estimaciones y para gastos ya hechos.
7. **Meta semanal de la Cuenta Chris: 100 % gastado el jueves a las 11:59 PM de Monterrey.** La cuenta se renueva el
   viernes a las 5:00 de Monterrey; esas horas son solo colchón de emergencia (orden de Chris, 5-dic-2026). El gasto se
   reparte en la semana sin bajar la calidad: Opus high para contenido, Sonnet para lo mecánico, xhigh o max solo para
   Moodle y lo crítico.

## El registro

`Cuenta`: `cuentachris` o `cuentapato`. `Antes → después`: % semanal usado de la suscripción, o USD si fue con la API.
`Estimado`: lo que dijo la sesión antes de empezar, si dijo algo.

| # | Fecha | Cuenta | Línea | Tarea | Modelo y esfuerzo | Estimado | Antes → después | Gasto real | Nota |
|---|---|---|---|---|---|---|---|---|---|
| 1 | ~2026-11-24/26 `[NO VERIFICADO]` | `cuentapato` | `[NO VERIFICADO]` | Trabajo pesado dejado corriendo toda la noche | `[NO VERIFICADO]` | De 50 % a 80 % o más, quizá hasta 100 % | ~50 % → ~52 % | **~2 %** | Chris (27-nov): *«al dia siguietne me levante y gasto un 2% y acabo normalmente las tareas que deje»*. La estimación se pasó unas 15 a 25 veces. |
| 2 | 2026-11-27 | `[NO VERIFICADO]` | `[NO VERIFICADO]` | Una tarea con 10 % restante | `[NO VERIFICADO]` | «No alcanza» (más de 10 %) | 90 % → ~92-93 % | **2-3 %** | Contado por el coordinador al abrir este hilo. |
| 3 | hasta 2026-11-27 | `cuentachris` (llave de API) | E, Quizzes | Revisión del banco v1.6 con la API: tandas 1 a 8 y parte de la 9 | Opus, high | — | USD | **~197 USD** | Unos 0.04 a 0.09 USD por pregunta según el archivo. La llave se quedó sin saldo a media tanda 9 (*«Credit balance is too low»*). |
| 4 | 2026-11-27, 15:53-17:03 (hora de Chris) | `cuentapato` (llave de API) | E, Quizzes | Revisión v1.6, resto de la tanda 9: 13 archivos, 458 preguntas | Opus, high | — | Saldo de la consola: 181.35 → 177 USD | **22.98 USD según el script** (0.050 USD por pregunta); **~4.35 USD según la consola** | Las dos cifras no cuadran; puede ser retraso de la consola. Hay que volver a mirar la página Cost en un día. Unos 70 min en total (~9 s por pregunta). Total del banco desde el piloto, según el script: **219.98 USD**. |
| 5 | 2026-11-27, 17:08-19:29 (hora de Chris) | `cuentapato` (suscripción) | A, Dashboard | Subida del dashboard a Moodle, etapas 1 a 4: respaldo, tutor, quiz (0.4.0) y lección (0.4.1), con `claude -p` desde la PC (`moodle/subida/correr.ps1`) | Opus (`--model opus`), high | Topes: 104 USD (6 + 8 + 50 + 40) | `[SIN ANTES]` → ~95 % | **38.79 USD equivalentes** según `claude -p` (0.74 + 2.14 + 1.97 + 25.80 + 8.14); 126 min | La etapa 1 corrió dos veces: la primera se detuvo a los 2.6 min por la regla de alumnos. La etapa 3 fue lo más pesado: 25.80 USD eq y 72 min. La etapa 4: 8.14 USD eq y 37 min. Más tres pruebas cortas del lanzador. Chris dio el 95 % a las 19:27, con la etapa 4 por cerrar. No se sabe qué más corrió esa tarde en la cuenta de Pato. A las 19:29 arrancó la etapa 5 con la suscripción y Chris la cortó en menos de un minuto, para dejarle a Pato ~3 %. |
| 6 | 2026-11-27, 19:33-19:48 (hora de Chris) | `cuentapato` (llave de API) | A, Dashboard | Subida, etapa 5: la prueba final como alumno (19 pantallas en celular y computadora, fotos, registros del servidor) | Opus (`--model opus`), high | Tope: 12 USD | USD | **3.40 USD según `claude -p`**; 15.2 min | Más unos centavos de la prueba de la llave con Haiku. Falta mirar la página Cost de la consola, que puede ir atrasada (fila 4). |
| 7 | 2026-11-27, 20:47-23:14 (hora de Chris) | `cuentapato` (llave de API) | A, Dashboard | Subida, segunda tanda, etapas 6 a 10: el Temario completo (0.4.2b), un solo menú (0.4.3), tamaño, entrada y tutor (0.4.4b, tutor 0.2.9), los pendientes del curso PAA (0.4.5c) y la revisión de los menús del maestro y el tema | Opus (`--model opus`), high | Topes: 140 USD (25 + 40 + 30 + 35 + 10) | USD | **48.17 USD según `claude -p`** (10.63 + 12.41 + 11.65 + 10.81 + 2.67); 147 min | Las cinco terminaron LISTO en una sola corrida. Las cuatro que programan, instalan y prueban costaron de 10.6 a 12.4 USD (30 a 38 min); la revisión sin cambios, 2.67 USD (8.8 min). Se gastó un tercio de los topes, como en la primera tanda. Más unos centavos de la prueba de la llave. Falta mirar la página Cost de la consola (fila 4). |
| 8 | 2026-12-04, 5:00-13:00 (hora de Chris) | `cuentachris` (suscripción) | A, Dashboard, más tareas en la nube | Etapas 45, 46 y 47 en la PC con `claude -p`, más unas ocho tareas en la nube (preparar las etapas, controles de Coli, prototipo global, 19 lecciones de español convertidas, propuesta de telemetría, seis slides) | Opus 5.5, xhigh | El coordinador dijo que 18 lecciones y la telemetría gastarían 100 %; Chris lo corrigió a 10-15 % a lo mucho | 2 % → 5 % | **~3 %** | `registro/costos.csv`: 19.32 + 21.35 + 21.06 = **61.73 USD equivalentes**, 167 min. Regla que sale de aquí: **1 % ≈ 20 USD equivalentes** de `claude -p` (techo, porque el 3 % incluye la nube). Con esa regla, la migración de la semana pasada (1,724 USD eq, 44 etapas) serían ~86 %. |
| 9 | 2026-12-04, 16:44-17:41 (hora de Chris) | `cuentapato` (suscripción) | E, Quizzes; I, Cálculo diferencial; J, Geometría analítica | Lote de tandas `rafaga-pato`: segunda revisión ciega de quizzes (PAA, Cálculo, Geometría) y base de Cálculo integral y Ecuaciones diferenciales; de 4 a 6 sesiones a la vez | Opus 5.5, xhigh | ~16 % en 4 h (regla de la fila 8) | ~77 % → 92 % | **~15 %** | `_tandas/registro/rafaga-pato/costos.csv`: 135.96 USD eq de los 10 trabajos terminados, más unos 20-40 USD de 4 sesiones cortadas al cerrar la ventana (sin registro). Pato también usó la cuenta un poco a la vez. **En la Cuenta Pato, 1 % ≈ 11 USD eq**, casi la mitad que la fila 8 de la Cuenta Chris: las dos cuentas no se comportan igual (o la fila 8 incluye más nube de lo que parece). Chris la frenó porque gastaba muy rápido: seis sesiones en xhigh fueron ~150 USD eq por hora. |
| 10 | 2026-12-04, 21:03-21:37 (hora de Chris) | `cuentapato` (suscripción) | E, Quizzes; B, Lecciones mate; I, Cálculo diferencial | `rafaga-pato` retomado con `-Max 5`: Español 2ª mitad, Estadística, Diagnóstico, Simulador, Ecuaciones diferenciales, auditoría de reglas y quizzes de Cálculo integral. **Medición limpia:** Pato no usó la cuenta en ese rato (Chris). | Opus 5.5, xhigh | 5 trabajos ≈ 50-80 USD | 92 % → 99 % | **7 % en 34 min** | `costos.csv`: 117.0 USD eq registrados (q-esp-b 0.55, q-est 2.39, q-dia 15.56, q-sim 41.47, ed-base 57.00) más dos sesiones cortadas sin registro (auditoría e int-quizzes, ~34 min cada una; calculo 20-40 USD). **En la Cuenta Pato, 1 % ≈ 17-22 USD eq**, igual que la fila 8: **corrige la fila 9** (su «11 USD» salió de un % de inicio mal supuesto). Ritmo: ~12 % por hora con 5 sesiones. Ojo: `ed-base` repartió su trabajo entre 9 agentes en paralelo dentro de su sesión, así que 5 sesiones pueden ser muchas más; por eso gasta tan rápido. |

## Cómo estimar (sale de los datos de arriba)

### Suscripción (% semanal)
- **Las estimaciones han salido infladas por mucho.** Con dos casos, el gasto real fue entre 2 y 3 % cuando se decía 10 a 50 %.
- **Hasta tener más datos, la referencia es:** una tarea grande, incluso una noche entera, ronda **2 a 3 % de la semana**.
- **Si se va a decir que algo «no alcanza» o «se pasa del 80 %»**, primero se compara con las filas del registro y se dice cuál se usó.
- La cifra se da como rango y con su fuente: «2-3 %, como las filas 1 y 2».

### API (USD)
- **Revisión v1.6 con Opus high:** unos **0.05 USD por pregunta** (0.04 a 0.09 según el archivo) y unos 9 segundos por pregunta.
- Un archivo de 20 preguntas cuesta ~1 USD; uno de 60, ~2.5 a 3.5 USD.
- El script da su propio total; la consola de Claude (página Cost) es la cifra que manda, pero puede ir atrasada (fila 4).
- **Subida a Moodle con `claude -p`, Opus high (filas 5 a 7):** una etapa que programa, instala y prueba costó de 8 a 26 USD
  (30 a 72 min); en la segunda tanda, las cuatro quedaron entre 10.6 y 12.4 USD. Una que solo revisa y prueba, de 2 a 3.4 USD.
  Los topes de las dos tandas sumaban 256 USD y se gastaron 90 USD: en cada tanda, un tercio de los topes.

### Lo que falta medir
- Cuánto gasta un hilo normal de una hora, por línea.
- La diferencia entre Opus high y xhigh en la misma tarea.
- Si el % semanal de `cuentachris` y de `cuentapato` se comporta igual.
