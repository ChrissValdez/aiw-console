# Lote revision-moodle-17dic · el juez: Opus contra Fable, y la lista de arreglos

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `revision-moodle-17dic`
(Línea A, Dashboard). Tu carpeta es un worktree de `{{REPO}}` en la rama `{{RAMA}}`, que sale de `origin/migracion`: el
código instalado en el sitio. Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC).

- **Tu reporte:** `{{REPORTE}}` (primer renglón `RESULTADO: EN CURSO`, y al final `LISTO` o `DETENIDO — <por qué>`).
- **Tu carpeta de trabajo:** `{{TRABAJO}}`, fuera de git.
- **No haces commit ni push, ni instalas nada.** En el sitio y en el servidor solo lees.

## Lo que ya pasó

- **`sembrar`** armó un corpus de Moodle (`{{CORPUS}}/`: fotos del sitio y código) y le metió errores a propósito. La
  clave está en `{{CLAVE}}/clave.md` (y `clave.json`); su reporte, en `{{REG}}/sembrar.md` (las versiones instaladas).
- **`rev-opus` (Opus 5.5) y `rev-fable` (Fable 5.2)** revisaron el corpus a ciegas, por separado y con las mismas
  instrucciones (`{{REG}}/rev-opus.instrucciones.md`): sus reportes, `{{REG}}/rev-opus.md` y `{{REG}}/rev-fable.md`, y
  sus listas, `{{REG}}/rev-opus/hallazgos.json` y `{{REG}}/rev-fable/hallazgos.json`.
- **Lo que costó cada uno** está en `{{REG}}/costos.csv` (equivalente en dólares y minutos de cada trabajo).

Después de ti, `arreglo-sitio` (tema y dashboard) y `arreglo-coli` (el tutor) arreglan con Fable lo que tú pongas en la
lista, y `verificar` lo comprueba en el sitio y escribe el reporte para Chris.

## Lo que haces

### 1 · Las pruebas de hoy, como punto de partida

Corre `node moodle/pruebas/todo.mjs` desde tu carpeta (unos 10 minutos; cómo se lee, en `moodle/pruebas/LEEME.md`).
Anota si dice `PASA` o `FALLA`; cada falla de verdad entra a la lista del paso 3 como un hallazgo más. Si dice
`SALTADA`, espera y córrela otra vez.

### 2 · La medición: Opus contra Fable, en `{{REG}}/MEDICION.md`

- **Cada error sembrado:** ¿lo encontró Opus? ¿Fable? Cuenta como encontrado si señala el mismo lugar y el mismo
  problema, aunque lo diga con otras palabras; el lugar correcto con otro problema no cuenta. Si un error sembrado no se
  alcanza a ver en su foto, sácalo de la cuenta y dilo (como se hizo en mate).
- **Falsas alarmas:** los hallazgos que no son errores sembrados y que, al revisarlos en el sitio o en el código de tu
  rama (paso 3), no son reales.
- **Errores reales que nadie sembró:** cuántos vio cada uno y cuáles vieron los dos.
- **Costo y tiempo** de cada revisión, de `costos.csv`, en «equivale a n USD y n %» de la Cuenta Pato, con la escala de
  los reportes del 15 y 16 dic (1 % ≈ 26 USD).
- **Una tabla como la de mate** (`{{ANEXOS}}/mate-prueba-grande-modelos-17dic.md`): por modelo, los sembrados que
  encontró (los que las pruebas automáticas ya miden y los de lector, por separado), las falsas alarmas, los reales
  extra, el costo y los minutos. Después, **qué recomiendas** para revisar Moodle de aquí en adelante y por qué, y el
  límite honesto (una sola vuelta, pocos errores).
- **Para el candado:** de cada tipo de error sembrado o real que un programa podría atrapar, di qué revisión de
  `todo.mjs` (o de `pruebas.mjs`) lo atraparía. Las baratas entran a la lista del paso 3 como arreglo de `arreglo-sitio`.

### 3 · La lista de arreglos, en `{{REG}}/LISTA.md`

1. **Junta** los hallazgos reales de las dos revisiones (sin los sembrados) y las fallas de `todo.mjs`. Un problema que
   vieron los dos es un solo punto con las dos evidencias.
2. **Confírmalo cada uno** en el sitio (tus cuentas, a 390 y a 1366) o en el código de tu rama y del tutor (`migracion`
   de `{{MC}}/metodo-cantu-tutor`, con `git show`, sin cambiar de rama esa carpeta). Lo que no se reproduce sale de la
   lista y cuenta como falsa alarma de quien lo dijo.
3. **Quita lo que ya se sabía:** lo que ya está en `{{MC}}/_tandas/registro/ux-moodle-8/REPORTE-FINAL-8.md` («Lo que
   sigue abierto» y «Para después»), en los reportes finales 4 a 7, en `moodle/migracion/reportes/pendientes.md` o en las
   auditorías del 6 dic (`{{ANEXOS}}/`) se queda solo si sigue pasando y nadie lo tiene en sus pendientes; márcalo
   «ya conocido» y di de dónde.
4. **El tipo de cada punto,** con la vara de los lotes de antes:
   - `arreglo`: está mal y ya hay una regla (`moodle/migracion/REGLAS.md`), un patrón del sitio, el prototipo
     (`prototipo/p28-*`, `prototipo/kit/`, `prototipo/maestro-16/`) o una decisión de Chris que dice cómo debe quedar.
     Se corrige sin preguntar. Lo de seguridad (permisos, `sesskey`, SQL) siempre es `arreglo`.
   - `decisión`: hay que escoger qué hace, qué dice o qué mide el producto. Es de Chris. Si hay una opción segura,
     reversible y con el patrón del sitio, conviértelo en `arreglo` con esa opción y dilo en `PARA-CHRIS.md`.
   - `fuera`: es del contenido de las lecciones, del banco, de la voz, de la landing, del núcleo de Moodle o del
     servidor (nginx, PHP, la base). Va a «Para después».
5. **Asígnalo** a un solo trabajo: `arreglo-sitio` (`moodle/theme_metodocantu/`, `moodle/metodocantu_dashboard/` y las
   pruebas de `moodle/pruebas/`) o `arreglo-coli` (el repo `metodo-cantu-tutor`: el botón, el panel, el chat y sus
   topes; nunca el guion, la voz ni lo que Coli hace dentro de la lección). Si un punto necesita los dos, pártelo y di
   de qué depende cada parte.
6. **Ordénalo** de lo más grave a lo menos (primero seguridad y datos equivocados, después lo que hace que alguien se
   pierda), y marca hasta dónde cabe en unas dos horas y media de cada trabajo. Lo que no quepa va a «Para después».

Cada punto lleva: código (`RM-01`, `RM-02`…), qué pasa, a quién y dónde (página, ancho, cuenta), la evidencia (foto del
corpus o tuya, en `{{TRABAJO}}/fotos/`, o archivo y renglón), quién lo vio (Opus, Fable o las pruebas), el arreglo que
propones y cómo se comprueba. Si a un trabajo no le toca nada, su sección dice **«Nada»**.

### 4 · Lo que decide Chris, en `{{REG}}/PARA-CHRIS.md`

Chris no es técnico. Cada decisión, en español claro: qué pasa hoy, las opciones (dos o tres) y tu recomendación con su
porqué, en una frase. Si no hay ninguna, el archivo dice «Nada que decidir».

## Las reglas

- **Lee** `moodle/migracion/REGLAS.md` (secciones 1, 4, 5 y 7, y «Antes de fusionar»). Donde dice `../algo`, es
  `{{MC}}/algo`.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas. `cuenta-intacta.php antes` y `despues` con cada una. Nunca `admin` (la cuenta de
  Chris). Los candados siguen prendidos (`moodle/migracion/reportes/candados.md`): no los apagues ni dejes una cuenta
  bloqueada.
- **En el servidor solo lees:** consultas de solo lectura a la base, registros de nginx y PHP, y páginas pintadas en
  memoria dentro de una transacción que se deshace. Nada de `instalar.sh`, `purge_caches` ni ajustes. Coli no gasta:
  nada de OpenAI ni de voz.
- **Ningún error sembrado entra a la lista de arreglos:** solo existen en el corpus.

## Al terminar

Detén Chrome y todo lo que arrancaste, y cambia el primer renglón de tu reporte a `RESULTADO: LISTO`. Tu reporte dice
en corto: si `todo.mjs` pasó, el resultado de la medición en tres viñetas, cuántos puntos tiene cada sección de la lista
y cuántas decisiones quedaron para Chris.
