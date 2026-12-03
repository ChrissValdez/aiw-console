# Pasar todo el trabajo de una cuenta a la otra (Projects en la nube)

> **v0 · 2026-12-03 (`date -u`). Propuesta en PR, sin fusionar.** La escribió un hilo del Project «Metodo_Cantu» (Cuenta Pato), a
> pedido de Pato (2026-12-03, 01:08 UTC): *«quiero ir programando el protocolo para cambiar de cuenta todo lo que se esta trabajando
> mandarlo a cuenta chris nada tien uqe terminarse de forma correcta para no dejar trabajo a la mitad»*.
>
> Sirve en los dos sentidos (Pato → Chris y Chris → Pato). «La que sale» deja de trabajar; «la que entra» sigue. Las dos **nunca
> trabajan a la vez** en las mismas líneas. Reemplaza, para los Projects en la nube, al `PROTOCOLO.md` de al lado (que era para las
> cabinas de la PC); el registro de artefactos y su copia siguen en `../metodo-cantu/PROYECTO.md` §3.3.

## 0. Cuándo arranca

- Pato o Chris escriben en el chat del proyecto **«cambia a cuenta Chris»** (o «… Pato»), o
- la cuenta activa ve su uso semanal en **90 %** o más y lo avisa. Al 95 % ya no alcanza el cierre (ASIGNACIONES.md, pregunta 8).

Desde ese momento **no se abre ningún trabajo nuevo** en la cuenta que sale.

## 1. El interruptor

`CUENTA-ACTIVA.md`, al lado, dice qué cuenta trabaja. **Toda sesión de las dos cuentas lo lee al abrir** (va en las instrucciones
de los dos Projects, §6). Si no la nombra a ella, no escribe nada y se lo dice al operador.

- Al empezar el cierre, el coordinador que sale lo pone en `en traspaso → <cuenta que entra>`.
- Al terminar el cierre, lo pone en `<cuenta que entra>`, con la hora y la ruta de las notas.
- Va directo a `main`, como los avisos del buzón (excepción que pide el sí de Chris, ver el PR).

El interruptor **no cambia** a los dueños de `LINEAS.md` ni de `ASIGNACIONES.md`: mientras dure, la cuenta activa trabaja también
las líneas de la otra, como un préstamo que no hay que anotar línea por línea. Así un cambio de ida y vuelta no toca veinte filas.

## 2. El cierre limpio (lo hace la que sale)

El coordinador le manda a **cada hilo con trabajo en curso** este encargo, y espera a que todos contesten «cerrado»:

1. **Terminar el paso en el que está**, el más corto que deje algo entero (una versión publicada, una tanda de lecciones, una
   etapa de Moodle). Si no alcanza, lo deja **commiteado tal cual en su rama** y lo dice en su nota. Nada empieza después de esto.
2. **Git limpio:** ningún cambio sin commitear, toda rama empujada, cada rama con su **PR abierto o fusionado** (fusionar solo si
   sus pruebas pasan y la cuenta lo recomienda, PROYECTO.md §4). Un PR a medias va como borrador con «A MEDIAS» en el título.
3. **Votos congelados:** `ArtifactData list` de cada artefacto con base que toque la línea, guardado en su repo (`votos/…`,
   `votos-congelados/…`) y empujado. La versión publicada debe salir de un commit en `main`.
4. **Máquinas:** si la línea corre algo en una PC (Moodle, Mate con Coli, compilaciones), deja que termine la etapa en curso y no
   lanza otra. En la PC se corre `node aiw-console/context/cambio-de-cuenta/sincronia.mjs` hasta que diga **EN ORDEN**. Se cierra
   su Remote Control.
5. **Su nota de traspaso**, en `context/cambio-de-cuenta/traspaso-actual/LINEA-<letra>.md` (un fichero por línea, para que los
   hilos no choquen; se sobrescribe en cada cambio y git guarda los anteriores), con esta forma:

   ```markdown
   # Línea <letra> · <nombre> · <fecha UTC>
   - **Hilo de origen:** «<título del hilo>»
   - **En qué punto está:** <una frase>
   - **Siguiente paso:** <una frase, la primera cosa que hará la cuenta que entra>
   - **Espera a Pato o a Chris:** <qué decisión o voto, con su liga>, o «nada»
   - **Ramas y PR:** <repo · rama · PR con liga · estado (fusionado / abierto / borrador A MEDIAS)>
   - **Artefactos:** <liga · versión publicada · commit que la arma · capabilities>
   - **Votos congelados:** <ruta en el repo>, o «no aplica»
   - **Pruebas que deben quedar en 0:** <comando>, o «no aplica»
   - **Reglas y relevo:** <ruta del relevo `context/handoffs/<repo>.md` y de las notas de memoria que hay que leer>
   ```
6. Commit de su nota por ruta, push, y le contesta al coordinador «cerrado» con la ruta.

**Después, el coordinador:**

7. Revisa que estén todas las notas y que cada PR y rama nombrados existan en GitHub.
8. **Pausa sus tareas programadas** (no las borra) y anota cuáles en el aviso.
9. Escribe **un aviso** en el buzón, `mensajes/<fecha>-<sale>-<entra>-cambio-de-cuenta.md`: las palabras del operador, la lista de
   notas, las tareas pausadas, los artefactos que hay que compartir (§4) y qué línea conviene retomar primero.
10. Pone el interruptor en la cuenta que entra (§1), lo empuja, y le dice al operador **«listo, puedes cambiar»**.
11. Deja un último mensaje en cada hilo («pausado por cambio de cuenta; nota en …») y **no los resuelve**: vuelven a servir al regreso.

## 3. El arranque (lo hace la que entra)

1. `git pull` de `aiw-console`. **`CUENTA-ACTIVA.md` debe nombrarla.** Si dice otra cosa o `en traspaso`, no trabaja: el cierre no
   ha terminado.
2. Lee el aviso del cambio y las notas de `traspaso-actual/`.
3. Comprueba en GitHub cada rama y PR de las notas (`git ls-remote`). **Nada se rehace** sin mirar antes `git log origin/main`.
4. Le enseña al operador una tabla (línea, en qué punto está, siguiente paso, qué espera de él) y le pregunta **por cuáles
   empezar**: retomar todo de golpe gasta tokens.
5. Abre un hilo por línea elegida, con su nota como encargo, y activa sus propias tareas programadas si hacen falta.
6. Contesta el aviso en el buzón: «tomado», con la hora.

## 4. Los artefactos

**Cambio corto (el normal, por tokens, de ida y vuelta): los artefactos no se copian.**
- La dueña comparte cada artefacto del registro (PROYECTO.md §3.3) con la otra cuenta **como Editor**, una sola vez; el permiso se
  queda para los siguientes cambios.
- La que entra **publica en la misma liga** como Editor. Puede publicar versiones nuevas sin problema.
- **Lo que no puede:** leer la base del artefacto (los votos) ni recibir lo que la página le manda a Claude. Los votos que se
  junten mientras tanto **siguen guardados** en la base; los lee y los congela la dueña cuando vuelva (paso 1 de su arranque).
- Si en ese tiempo hace falta leer votos para seguir una ronda, se elige: esperar a la dueña, o hacer el cambio largo.

**Cambio largo (semanas, o la línea se queda en la otra cuenta): se copian.** Los pasos 4 a 11 de PROYECTO.md §3.3: copia nueva a
nombre de la que entra, comprobar la base, ajustar «quién es quién», compartir la nueva como Editor y cambiar las ligas en el
registro y en la memoria.

**Lo que no depende de la cuenta:** los ficheros salen siempre del repo, y lo que está en `main` vale en las dos cuentas.

## 5. Lo que no se pasa

- **Los hilos** de un Project no se mudan al otro: la cuenta que entra abre los suyos desde las notas.
- **Las llaves** (ElevenLabs, OpenAI) viven en el disco de cada PC, nunca en el chat ni en los repos.
- **La app de escritorio** tiene una sola cuenta abierta. En la PC donde corre una línea (por ejemplo Moodle, en la de Pato), el
  operador cambia la cuenta de la app; las carpetas son las mismas.

## 6. Lo que va en las instrucciones de los dos Projects

```text
Al abrir, haz git pull de aiw-console y lee context/cambio-de-cuenta/CUENTA-ACTIVA.md. Si no nombra a esta cuenta, no escribas
nada (ni repos, ni artefactos, ni tareas programadas): dile al operador que la cuenta activa es la otra. Para cambiar de cuenta,
sigue context/cambio-de-cuenta/TRASPASO-ENTRE-PROJECTS.md.
```

## 7. El prompt para la cuenta que entra

Se pega en el chat del Project de la cuenta que entra (cambiar «Chris» y «cuentachris» si va al revés):

```text
Cambio de cuenta: desde ahora trabaja Cuenta Chris (cuentachris) en todo Método Cantú.
1. Haz git pull de aiw-console y lee context/cambio-de-cuenta/CUENTA-ACTIVA.md. Debe decir «Activa: cuentachris». Si no, para y avísame.
2. Lee context/cambio-de-cuenta/TRASPASO-ENTRE-PROJECTS.md y sigue su «3. El arranque».
3. Lee el aviso más reciente de context/metodo-cantu/mensajes/ que termine en «cambio-de-cuenta.md» y las notas de
   context/cambio-de-cuenta/traspaso-actual/.
4. Comprueba en GitHub las ramas y PR de cada nota. No rehagas nada que ya esté en git.
5. Enséñame una tabla: línea, en qué punto está, siguiente paso y qué espera de mí. Pregúntame por cuáles empezar.
Las reglas del proyecto siguen en context/metodo-cantu/PROYECTO.md. Los artefactos de Cuenta Pato ya están compartidos contigo como
Editor: publica en las mismas ligas, y los votos los congela Cuenta Pato cuando vuelva.
```
