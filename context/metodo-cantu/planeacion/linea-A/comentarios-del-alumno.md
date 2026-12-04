# Comentarios del alumno en las lecciones · propuesta

> **Línea A, Dashboard · 4 dic 2026 (00:55 UTC) · solo planeación, nada implementado.**
> Chris (3 dic): *«si el alumno encuentra un error con Coli, una narración o una explicación, que tenga un botón para
> mandar comentarios y reportarlo… un botón de comentarios al lado del botón de configuración y guarde automáticamente en
> qué lección dijo el comentario; solo me falta algún sistema para que al poner comentarios puedas referenciar "tal parte"
> y sobre eso seguirle»*.

## Cómo lo ve el alumno (igual en las tres opciones)

- **El botón:** un globito 💬 «Reportar algo», en la barra azul de la lección, junto al engrane.
- **La tarjeta que abre**, chica y en tres pasos:
  1. **«¿Sobre qué parte?»** ya viene lleno (ver abajo, «Cómo se señala la parte»).
  2. **«¿Qué pasó?»** con botones: Coli dijo algo mal · No se entiende la explicación · Hay un error en un número o
     fórmula · Algo se ve mal · Otro.
  3. **«Cuéntanos en tus palabras»**, un cuadro corto, y **Enviar**. Contesta «¡Gracias! Te avisamos cuando lo revisemos».
- **Lo que se guarda solo**, sin que el alumno lo escriba: quién es, la lección, la versión de la lección que vio, la
  fecha y hora, y si estaba en celular o computadora.

## Cómo se señala «tal parte»

| | Cómo funciona | Qué tan bien ubica | Esfuerzo del alumno |
|---|---|---|---|
| **A. Lugar automático** | Al tocar 💬 se guarda lo que Coli estaba diciendo: su frase, el renglón que encuadraba y la sección. Se ve como etiqueta: «Sobre: Sección 2 · Coli decía: *“Una expresión algebraica mezcla números y letras…”*». Si la plática con Coli está abierta, ofrece su última respuesta. | Exacto cuando el error es de Coli o de lo que estaba explicando. | Ninguno. |
| **B. Modo «Señalar»** | Un botón «Señalar otra parte»: la lección se oscurece un poco, el alumno toca el renglón, la fórmula o el dibujo, y queda encuadrado con el mismo recuadro de Coli. También muestra las últimas tres frases de Coli para escoger, por si ya pasó de largo. | Exacto en cualquier parte de la lección, aunque Coli no la haya leído. | Un toque. |
| **C. Captura de pantalla** | Se manda una foto de lo que el alumno ve. | Aproximado: la foto no dice qué renglón arreglar. | Ninguno, pero pesa mucho y puede llevarse cosas que no son de la lección. |

Esto se puede porque cada paso de Coli ya sabe a qué renglón apunta (por ejemplo, el renglón 2 de la Sección 1 de
ALG-01, en los pasos de Coli de `cantu-lessons`). Así el reporte dice el renglón exacto, no «más o menos por ahí».

**Recomendación:** A y B juntas. A sale sola en casi todos los casos y B cubre el resto; C no, porque no ubica el renglón y
se lleva cosas de más.

## Dónde se guarda y cómo le das seguimiento: tres opciones

### Opción 1 · Dentro de Moodle, en el propio dashboard (recomendada)

- **Se guarda** en Moodle, en el servidor de metodocantu.com, junto con todo lo demás del dashboard; nada sale de la plataforma.
- **Lo ves** en una pestaña nueva, «Reportes», del Panel del maestro: agrupados por lección, con filtro por estado, y
  un botón «Ver en la lección» que abre la lección justo en ese renglón, encuadrado.
- **Los estados:** Nuevo → En revisión → Arreglado (con la fecha), o «No era error» con tu explicación.
- **Le contestas al alumno** desde ahí: le llega el aviso de Moodle (la campanita y el correo) y lo ve en «Mis reportes»,
  dentro de la misma tarjeta 💬. Él puede contestar, y la plática se queda pegada a esa parte de la lección.
- **Varios alumnos, mismo renglón:** se juntan en uno («3 alumnos reportaron esto»).
- **Al subir la lección corregida**, marcar «Arreglado» avisa a todos los que la reportaron: «Ya lo corregimos, gracias».
- **El puente a Claude:** un botón «Pasar a Claude» arma la lista sin nombres de alumnos (lección, parte, qué pasó, su
  texto) para que un hilo de la Línea B (Lecciones mate) o C (Lecciones español) arregle la lección.
- **A favor:** todo en un solo lugar, el renglón exacto, estados claros y respuesta al alumno dentro de la plataforma.
- **En contra:** es la que más hay que construir (la pantalla de reportes y la de «Mis reportes»).

### Opción 2 · Un foro privado de Moodle

- **El botón** abre un mensaje ya escrito en un foro escondido «Reportes» de cada curso, con la parte como texto y su liga.
- **A favor:** Moodle ya trae los avisos, las respuestas y los correos, así que se construye menos.
- **En contra:** no hay estados (Nuevo, Arreglado), la parte queda solo como texto (sin «Ver en la lección» exacto), cada
  alumno debe ir en su propio grupo para no ver los reportes de otros, y es difícil juntarlos por lección o pasarlos a Claude.

### Opción 3 · Fuera de Moodle (GitHub o la galería de revisiones)

- **Cada reporte** se vuelve un pendiente justo donde se arreglan las lecciones.
- **A favor:** llega directo a donde Claude corrige.
- **En contra:** los datos de los alumnos salen de la plataforma (muchos son menores de edad), el servidor necesitaría una
  llave de GitHub, no hay forma de contestarle al alumno dentro de la plataforma y tendrías que revisar en otro lugar.

**Recomendación:** la Opción 1, con el puente a Claude. Es la única que guarda el renglón exacto, te deja dar
seguimiento con estados y contestarle al alumno sin que nada salga de metodocantu.com.

## ¿Dashboard o Moodle?

Las dos cosas, porque el dashboard es un complemento que vive dentro de Moodle: el botón va en la vista de la lección del
dashboard, los reportes se guardan en Moodle y tú los revisas en el Panel del maestro. No hace falta otro servicio.

## Por partes

1. **Lo mínimo:** el botón, la tarjeta con el lugar automático (A) y «¿Qué pasó?», guardado en Moodle, la pestaña
   «Reportes» con sus estados y un correo para ti con cada reporte nuevo.
2. **El seguimiento:** contestarle al alumno, «Mis reportes», el modo «Señalar» (B) y juntar los reportes del mismo renglón.
3. **El cierre:** el puente a Claude y el aviso de «Arreglado» al subir la lección corregida.

Cada parte se arma primero en el prototipo para que la votes, y luego pasa a Moodle en su etapa de la migración (con
Opus 5.5 en esfuerzo extra, como todo lo de Moodle).

## Detalles a cuidar

- **El engrane en Moodle:** en el prototipo, el engrane de la barra azul lo pone el panel de votos, que no se sube a Moodle.
  Al pasar a Moodle, el engrane y el 💬 tienen que llegar juntos a la barra de verdad.
- **La versión de la lección:** el reporte guarda qué versión vio el alumno, para que siga apuntando bien aunque la
  lección cambie después.
- **Un tope:** por ejemplo, diez reportes por alumno al día, para que nadie lo llene por juego.
- **Privacidad:** la tarjeta dice que lo lee el equipo de Método Cantú, y los reportes se agregan a la parte de
  privacidad que el complemento ya tiene.
- **Después:** el mismo botón puede ir en el quiz y en su revisión con Coli; por ahora queda fuera.

## Lo que necesitas decidir

1. **Dónde se guarda:** Opción 1, 2 o 3.
   **Recomendación:** la Opción 1, por lo de arriba.
2. **Cómo se señala la parte:** A, A y B, o también C.
   **Recomendación:** A y B juntas.
3. **Si se arranca la parte 1 en el prototipo** cuando lo digas.
