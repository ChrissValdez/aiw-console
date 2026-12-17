- **Ejemplo guiado (o «Ejemplo paso a paso»):** el problema resuelto al final de la lección, con pasos numerados.
- **Área gris:** el recuadro gris donde va una cuenta.
- **Recuadro verde:** donde va el resultado final.
- **Guion:** lo que Coli dice. Se divide en **pasos** de «Explícame» (de 2 a 9 segundos cada uno).
- **Guarda:** una revisión automática. **Rojo** detiene la publicación; **amarillo** solo avisa.
- **GUION:** el archivo `cantu-lessons/voz-coli/REGLAS-DEL-GUION.md`, historial desde el 13-dic. Las claves como «D.12» o
  «H23» son sus reglas, y aquí se citan como origen.
- **DISEÑO:** el archivo `cantu-lessons/docs/DISENO-DE-LECCIONES.md`. Historial: el porqué, no lista vigente.
## 2. Lecciones de mate: las bases y el texto en pantalla
### Las bases (lo que todas las demás reglas dan por sabido)
- **B1 · El paso del ejemplo guiado: la tarjeta muestra lo que hay que hacer (Chris, 13-dic, opción A).** Cada tarjeta
  enseña la cuenta como está ANTES de su paso y su título nombra lo que se va a hacer con ella; el resultado se ve en la
  tarjeta siguiente, que a su vez nombra lo que sigue. La última es «Resultado».
- **B2 · Resaltar no es poner negrita.** «Resaltar» es lo que hace Coli al explicar: lo que señala va en negro normal y todo
  lo demás de la cuenta en gris claro #AEB6C3. La «negrita» es solo del resultado (C18). El gris fijo escrito en la
  pantalla solo se usa para la cuenta de antes completa, arriba del paso (B1); nunca para un trozo de la cuenta que se opera
  (el «10,000» gris de ARI-23: Chris, 15-dic). Atenuar un trozo es trabajo de Coli al señalar.
- **B3 · Un paso de Coli.** Un paso de «Explícame» es una frase corta (2 a 9 segundos) con su número fijo («S1-04»), que se
  graba en su propio audio y señala un renglón.
- **B4 · Área gris y recuadro verde.** Toda cuenta en bloque va en su área gris; el resultado final, en el recuadro verde.
### El texto en pantalla
- **T1 · Texto ligero.** Breve, pero se entiende sin el audio de Coli; lo que sobra se quita y no se pasa a la narración.
- **T2 · Párrafos de 1 a 2 frases cortas.** El texto de una figura es una frase que dice qué se busca y qué hay que ver
  en ella para sacarlo, no una descripción de lo que el alumno ya está viendo (Chris, 14-dic, GEO-21: «la descripción de la
  figura debe ser enfocada a lo que te preguntan»; «no empezar a describir la figura como si no pudiera verla»).
  - Bien (GEO-21): «Nos piden el perímetro: el borde de afuera son tres lados del cuadrado y medio círculo.»
  - Mal (GEO-21 antes): «En el dibujo, el borde de afuera va en azul: tres lados del cuadrado y la media vuelta.»
  - La descripción completa de la figura solo va en su texto para lector de pantalla (`aria-label`), que no se ve.
- **T3 · Definiciones, reglas y fórmulas van completas,** dichas con menos palabras.
- **T4 · No forzar un solo formato.** Una lección bien diseñada con otro formato se conserva y solo se pule; ante la duda,
  cambiar menos.
- **T5 · Una cosa por oración.** En una oración solo cabe nombrar algo corto («x² + 10»), sin «=»; la cuenta va en su bloque.
- **T6 · Registro sobrio,** sin «súper» y sin «¡» fuera de una felicitación.
- **T7 · «Tú» solo en la frase de entrada;** lo demás, impersonal («se suma…»). Nunca «usted».
- **T8 · Sin «Aquí» de muletilla** en pantalla.
- **T9 · La frase de entrada.** Cada sección abre con UNA frase que dice de qué va, como primera línea normal: mismo tamaño
  y color, sin etiqueta («Meta:») y sin resalte. Estilos, en este orden: puente a algo que el alumno ya sabe, pregunta,
  atajo. Sin verbos de examen.
- **T10 · El título de la lección no lleva «Explícame».** ↳ Origen: B.16.
- **T11 · Sin secciones opcionales nuevas** sin pedirlo a Chris. ↳ Origen: 8-dic.
- **T12 · Debajo de todo dibujo con medidas va la frase del dibujo,** con este texto exacto: «**Del dibujo solo valen los
  datos marcados:** las medidas y los ángulos. Medirlo con regla no cuenta.» «Los datos» de un problema (C31) salen solo de
  lo marcado.
- **T13 · Lo que cambia se dibuja (Chris, 15-dic, ARI-23: «quitar contenido no es la solución ideal»; con las gráficas,
  «mucho mejor»; la regla, «sí, adelante»).** Cuando una sección explica cómo cambia una cantidad, o compara cantidades, lleva
  un dibujo sencillo en lugar de texto repetido: barras que crecen o bajan, dos grupos lado a lado, una recta con puntos.
  - Los datos se escogen para que el cambio se note a simple vista (en ARI-23, 20 % y 15 % en 5 periodos, no 2 % en 2).
  - Se marca lo que se suma o se pierde; el dibujo lleva 7 números o menos (los extremos y lo que importa).
  - La fórmula va abajo del dibujo, y el texto queda en una frase. Va igual en la web y en la slide (E10); si en la slide
    no cabe con letra de 29,3 px o más (S8), va en dos slides.
  - El dibujo reemplaza texto (N1), nunca se agrega encima; una sección que ya se entiende se queda (T4).
  - Cada dibujo es un bloque hecho a mano con su fila en `BLOQUES-PROVISIONALES.md`.
  - Bien (ARI-23, «Crecimiento y depreciación»): 1,000 bacterias al 20 % por hora y un auto de $300,000 que pierde el 15 % al
    año, 5 barras cada uno, con lo que se suma o se pierde marcado.
  - Cada lección nueva con este dibujo pasa por un boceto que Chris aprueba antes de aplicarlo.
## 3. Las cuentas y los procedimientos
### Cómo se acomoda una cuenta
- **C1 · Texto y fórmula no van en el mismo renglón.** Toda operación con su resultado, comparación o comprobación va en su
  bloque centrado, debajo del texto, con los renglones desde el mismo borde izquierdo. El «Procedimiento» va a todo lo
  ancho y sus cuentas en ese bloque centrado.
- **C2 · Procedimientos completos (no negociable).** Cada transformación en su renglón; si entre dos renglones hay dos
  operaciones, va el renglón de en medio.
- **C3 · Una sola cosa por paso,** también con una flecha: pasar a común denominador es un paso y restar es otro.
  - Bien: ¾ − ½ → ¾ − 2/4 → ¼. Mal: ¾ − ½ → ¼.
  - Cambiar una letra o una constante por su valor también es un paso: 60 + 18π → 60 + 18(3.1416) → 60 + 56.55 (C26).
    Mal (GEO-21 antes): 60 + 18π → 60 + 56.5.
- **C4 · Primero el problema, después el procedimiento.** El primer renglón de un ejemplo es el problema tal cual; dos
  caminos van en dos columnas, cada una con su área gris que empieza con el mismo problema y su título con el concepto
  completo y su sigla.
- **C5 · Un cálculo auxiliar va en un solo recuadro** dentro del procedimiento (el mcm y sus múltiplos), y Coli lo explica
  en un paso.
- **C6 · Las cuentas arrancan del mismo borde** y el «=» cuelga a su izquierda (es la «una sola orilla» de C14); un «=» no
  cuelga bajo un renglón que empieza con palabras.
- **C7 · Una cuenta por renglón.** Dos fórmulas con operación no van seguidas separadas por «:» o «,»; un dato y su cuenta
  tampoco («Con x = 2:» arriba, la cuenta abajo). Una lista de datos sueltos sí cabe en un renglón.
- **C8 · Simplificar se ve como operación:** la fracción que se simplifica lleva su renglón \(\dfrac{15 \div 3}{24 \div 3}\)
  antes del resultado. Sin notas al pie que expliquen un renglón intermedio. Ese «÷» dentro de la fracción es parte de la
  regla y no choca con C22.
- **C9 · Una fracción que se invierte se ve invertida,** dentro de la expresión completa (nunca sola en su renglón), con la
  flecha curva solo sobre la fracción que se voltea; luego la multiplicación por el recíproco escrito como fracción. Las
  flechas en cruz son solo del zigzag.
- **C10 · Ningún recuadro fijo además del de Coli.** El énfasis estático de la pantalla va en gris (lo que no cambia) y
  tinta (lo que cambia), nunca en un borde. Excepciones: las escritas en el detector (la casilla de ALG-05, los círculos de
  ALG-65); el recuadro del cálculo auxiliar (C5, «Buscar el mcm», clase `.fs-mcm`) y el contorno punteado de «Aparte» (C29);
  el recuadro de la fórmula que se usa en un problema (C31, clase `uf`), que pidió Chris el 13-dic, y el cuadro de las
  fórmulas y los datos (C31, clase `.fd-c`), con el estilo de «Buscar el mcm» de C5 (Chris, 14-dic).
  **Franjas sí, cajitas no (Chris, 15-dic):** la franja de color de las piezas del motor (la tarjeta de la fórmula, la tabla,
  las tarjetas de la slide y los pasos del ejemplo guiado) se queda. Lo que no va es una cajita de color alrededor de un
  número dentro de una cuenta (los «+100», «+105» de ARI-23).
- **C11 · Comprobar sale del resultado y lo dice.** El primer renglón de una comprobación dice qué se comprueba con el
  resultado; el comentario del paso «Comprobar» empieza con «Si…».
  - Bien: «Si \(x = 3\), los dos lados deben dar 15.»
- **C12 · Sin notas «Ver cálculo».** Lo indispensable va en la fórmula del paso. ↳ Origen: 8-dic.
- **C13 · Fracciones apiladas llevan aire** (`\underset{\phantom{.}}`, `\\[.8em]`). ↳ Revisión: rojo en `compila-web.cjs` ·
  Origen: 8-dic, H21.
### La cadena
- **C14 · Cuando se calcula, cadena:** la partida sola en el primer renglón, en la columna de las expresiones, y cada
  renglón de abajo empieza con «=». Nunca dos «=» en un renglón.
  **La letra que se define (Chris, 15-dic, ARI-23 S2):** cuando la cadena calcula una letra, la letra va con su «=» en el
  primer renglón («i = 0.12 ÷ 2», debajo «= 0.06»), no sola arriba. La partida sola queda para las cadenas que parten de una
  expresión («2,000(1.05)(1.05)(1.05)», debajo «= 2,000(1.05)³»).
  **Una sola orilla (Chris, 14-dic, tarjeta «A: Una orilla, el = colgado»):** en todo procedimiento, los renglones
  empiezan en la misma orilla izquierda y el «=» de la cadena cuelga a la izquierda de esa orilla; vale en la lámina y en
  los ejemplos de dos columnas (datos, cadena y pasos, en el mismo borde). No se alinea por el «=». Pieza: GEO-11, S3.
- **C15 · Se repite el lado izquierdo solo cuando cambia la ecuación entera** (despejar: «5b = 56», luego «b = 11.2») o al
  sustituir en una fórmula (C31: debajo de «A = bh» va «A = 12(5)», y de ahí la cadena con «=»). En el ejemplo guiado, si a
  la izquierda está la incógnita, cada paso es la ecuación completa.
- **C16 · La leyenda de un renglón va al margen,** con su raya, todas a la misma altura. ↳ Origen: regla 29.
  **Excepción (Chris, 15-dic):** el rótulo corto de un periodo en una tabla de periodos («AÑO 1», «AÑO 2») va junto a su
  cuenta, a la izquierda, como en ARI-23 S1; no cuenta como texto para C1. ↳ Revisión: a mano (revisión profunda).
  **Excepción:** en los problemas con fórmulas (C31) el procedimiento va sin leyendas al margen (Chris, 14-dic).
### Color y negrita
- **C17 · Sin color en la cuenta.** Lo que cambia en el paso va en tinta y lo demás en gris claro #AEB6C3 (solo la cuenta
  de antes completa: B2). Se acabaron los colores de bloque (las reglas viejas 356, 372, 159 y 41.12). Excepciones: la raya
  de lo que se cancela (C19), el zigzag (C20) y los signos en rojo y verde de ARI-03, que son el tema de esa lección (Chris,
  15-dic).
- **C18 · La negrita, solo en el resultado.** El resultado final del ejemplo (el recuadro verde) y el resultado que cierra
  cada explicación («= 2,315.25», «C = 1,000»; Chris, 15-dic): uno por explicación. Ni la pieza que se opera, ni el paso,
  ni el planteamiento, ni un número suelto.
- **C19 · Lo que se cancela** lleva una raya fina en gris oscuro solo sobre el número. ↳ Origen: 5-dic.
- **C20 · El zigzag** de la división de fracciones: el camino del numerador en azul y el del denominador en ámbar; es el
  único color permitido en una cuenta, porque es el tema. ↳ Origen: H21.
### Cómo se escribe la matemática
- **C21 · Multiplicar con paréntesis:** `2(3)(5)`, sin «·» ni «×» (salvo donde el signo es el tema).
- **C22 · Dividir con fracción** (`\dfrac`); «÷» solo en la división en columna o donde el signo es el tema (orden de
  operaciones, división de fracciones, notación científica). El «÷» de arriba y abajo al simplificar una fracción (C8) sí va.
- **C23 · Números:** punto decimal, coma de miles y el menos «−».
- **C24 · Fracciones:** en una cuenta, con `\dfrac`; en una oración, en palabras («un medio») o como fórmula (`\tfrac`), nunca
  «1/2». Los exponentes (`x^{3/2}`) sí llevan diagonal.
- **C25 · Raíz con índice:** `{}^{3}\!\sqrt{…}` con un solo `\!`. **El ±:** `\pm` normal (lo acomoda el motor). ↳ Origen: D.5, D.6.
- **C26 · El resultado con medida:** la cuenta sin unidad; el resultado exacto y luego «≈» con su unidad; si el problema no
  dice, a dos decimales. Al pasar π (o una raíz) a decimal, primero el renglón con el valor puesto y después la cuenta
  (C3); π vale lo que diga el problema y, si no dice, 3.1416.
  **Un decimal largo en medio de una cuenta (Chris, 15-dic, ARI-23):** se escribe exacto para que el resultado no cambie,
  y Coli lo lee redondeado a tres decimales («más o menos uno punto uno cinco ocho»). ↳ Revisión: a mano (revisión profunda).
- **C27 · Cálculo integral y Ecuaciones diferenciales:** la tabla T1 a T12 (`cantu-lessons/docs/referencias/
  TABLA-DE-ESCRITURA-CALCULO.md`), con su revisión `escritura-calculo`. En corto: `\operatorname{sen}`, `\ln`, `\log_b`,
  «lim» sin acento, `y'`, `\displaystyle\int … \,dx`, `+ C`, `[F(x)]_a^b`, intervalos con `\cup`, `\to` solo para «tiende a»
  y `\Rightarrow` para «entonces».
### Procedimientos largos y la gráfica
- **C28 · Un ejemplo de más de 6 pasos se parte** en partes con nombre (verbo en infinitivo), de 6 pasos o menos; la última
  es «Comprobar». Numeración 1.1, 1.2, 2.1…; el planteamiento es el 0 y el Resultado no lleva número. La slide lleva sus
  partes en `<lección>.partes.json`; la web, en `data-partes` del bloque del planteamiento, y el ejemplo se ve como uno solo:
  la línea va sin cortes del paso 0 al Resultado, con el nombre de cada parte entre rayas finas (Chris, 15-dic: «el paso 0
  no conecta con 1.1»). El detalle, en `REGLA-PROCEDIMIENTOS-POR-PARTES.md`.
- **C29 · «Aparte»:** una cuenta al lado cuyo resultado entra en un paso, con título «Aparte: <qué se calcula>», contorno
  punteado e ícono de calculadora; siempre visible.
- **C30 · Un solo dibujador de gráficas** para web y slide (`plano.mjs`), con ejes con nombre y unidad, escala propia por eje,
  varias curvas con su nombre, punto hueco y relleno, y regiones sombreadas. ↳ Origen: decisión 8 del 5-dic.
### Problemas con fórmulas
- **C31 · Primero las fórmulas, luego los datos, luego el cálculo (Chris, 13-dic).** Todo problema que se resuelve con una o
  más fórmulas (áreas, perímetros, volúmenes, Pitágoras, pendiente, distancia, interés, media, probabilidad; en física,
  velocidad o fuerza) va en tres tiempos, en este orden: (1) «La fórmula» o «Las fórmulas»: cada fórmula que se usará,
  escrita en letras y con su nombre formal; (2) «Los datos»: lo que da el problema, uno por renglón y con su letra; (3) el cálculo:
  lo que falta se saca de los datos con esas fórmulas. Ninguna cuenta usa una fórmula que no se haya escrito antes en ese
  problema, aunque la sección la haya explicado arriba.
  - **Al usar una fórmula (Chris, 13 y 14-dic):** primero un renglón con la fórmula sola en un recuadro (la excepción de
    C10), con aire arriba y abajo para que no se vea apretada, y **sin nota al margen** (Chris, 14-dic: «la fórmula sin la
    nota a la derecha»; ya no se escribe «usamos esta fórmula»); debajo, la sustitución, con lo que ya se tiene o se calculó puesto en su lugar
    (de dónde sale cada valor lo dice Coli, no una nota); luego la cadena (C14, C15). Lo que se calcula antes (el radio) va antes del
    recuadro.
  - Bien (GEO-21, el semicírculo): «r = 12/2» → «= 6» → [A = πr²] → «A = π(6²)» → «= 36π», y la mitad en el
    cálculo: «36π/2» → «= 18π» (el recuadro lleva la fórmula del libro, como en «Las fórmulas»; la parte que se toma se
    dice en el cálculo).
  - Mal (GEO-21 antes): «π(6²)/2 = 36π/2» sin haber escrito A = πr² en ningún lado.
  - **El nombre formal de la fórmula (Chris, 14-dic, GEO-21: «por qué dice vuelta del círculo, por qué esa expresión tan
    informal»).** Cada fórmula se nombra como en el libro: «Perímetro del cuadrado: P = 4l», «Perímetro del círculo: C = πd»,
    «Área del triángulo: A = bh/2»; nunca «la vuelta del círculo» ni otro apodo, ni en pantalla ni en Coli. Si el problema
    usa dos fórmulas, se escriben las dos, aunque de una solo se tome una parte (tres lados, medio círculo); esa parte se
    dice en el cálculo. Los títulos de los pasos también usan el nombre formal («Medio círculo», no «La media vuelta»).
  - **Cada medida es su propio dato (Chris, 14-dic, GEO-21: «tenemos dos datos técnicamente, l = 8, d = 8; esos detalles
    importan»).** Si una misma longitud cumple dos papeles (el lado del cuadrado y el diámetro del semicírculo), van dos
    renglones en «Los datos», cada uno con su nombre y su letra: «Lado: l = 8» y «Diámetro: d = 8». Coli dice por qué
    valen lo mismo («el diámetro también mide ocho, porque va sobre ese lado»). Ningún dato se saca a mitad del cálculo.
  - En el ejemplo guiado, la fórmula va en la tarjeta del problema (E2), arriba de «Los datos», y la slide lleva los mismos
    renglones que la web (E10). **Los pasos siguen el mismo formato que las explicaciones (Chris, 15-dic, «Sí, mismo
    formato»):** cada dato con su nombre y su letra, una medida por renglón; el paso que usa una fórmula escribe la
    sustitución con su letra a la izquierda («A = 16(20)», luego «= 320»), nunca la cuenta suelta («16(20) = 320»); y sin
    comentario a la derecha (la excepción de E5 y E6), salvo el «Si…» de «Comprobar» (C11). La frase verde del resultado
    (E9) sí va.
    - Bien (GEO-21): datos «Largo del jardín: b = 16», «Ancho del jardín: h = 12», «Ancho del sendero: s = 2»; paso
      «Calcular el área grande» con «A = 20(16)» y «= 320».
    - Mal (GEO-21 antes): «Jardín: 12 m por 16 m» y el paso «16(20) = 320» con la nota «Se multiplica largo por ancho».
    - Si no caben, si no caben, la slide se parte (S10). La slide de una explicación resume la parte («Parte
    por parte»): ahí cada renglón que usa una fórmula la escribe en su rótulo («Área del rectángulo, \(A = bh\):»).
  - Coli lee la fórmula tal cual (K2) y dice para qué se usa (K34): «Para el área del semicírculo usamos a igual a pi por
    erre al cuadrado, entre dos»; en la sustitución lee el renglón y dice de dónde sale el valor («con erre igual a seis»).
  - **El cuadro de las fórmulas y los datos (Chris, 13 y 14-dic):** dos recuadros lado a lado, «Las fórmulas» a la
    izquierda y «Los datos» a la derecha, con el estilo del recuadro «Buscar el mcm» de ARI-16 (Chris, 14-dic: «era sobrio
    y se veía bien dentro del área gris»): casi blancos, borde gris muy fino, **sin franja ni color**, el título pequeño en
    mayúsculas y gris, con aire por dentro, y **los dos a la misma altura** («cuando pones los dos recuadros, que tengan la
    misma altura»). Cada renglón lleva su nombre **antes**, en gris y con dos puntos, alineado a los dos puntos:
    «Área del rectángulo: A = bh», «Base: b = 12». Sin raya «|» (la raya «hace que la tabla se vea menos limpia») ni el nombre
    suelto a la derecha («se ve como texto flotante»). En celular, un recuadro debajo del otro y nada se sale del borde.
    Pieza de referencia: GEO-11, S1, y EST-11, S1 (clases `.fd`, `.fd-c`, `.fd-f` y `.fd-d`).
  - **Solo el cuadro de fórmulas y datos va en recuadro (Chris, 14-dic, GEO-11: «porque pusiste en tarjetas todo el
    procedimiento, es too much»).** Los ejemplos resueltos, sus figuras y sus procedimientos van sueltos sobre el gris de la
    lámina, sin tarjeta, recuadro ni franja. Cuando se comparan dos ejemplos (la regla 10: uno en frío y otro en cálido), cada uno es
    una columna bien definida (Chris, 14-dic: «se ve todo amontonado… como se separan las columnas se siente mejor definida
    la división»): una raya fina de color a la izquierda (azul el frío, arena el cálido), el título en negritas y oscuro, el
    enunciado debajo en gris, la figura suelta y la cuenta en un bloque gris suave, sin borde, sobre fondo blanco, alineada a
    la misma altura en las dos columnas: es «Las áreas grises» de ALG-16, S1 («¿Directa o inversa?»). En celular, una columna
    debajo de la otra. Pieza de referencia: GEO-11, S2 (clases `.gc.fr` y `.gc.ca`).
  - **En los ejemplos que se comparan, la figura va dentro del área gris (Chris, 14-dic, GEO-11: «que las figuras sean parte
    del área gris, se ve raro que estén afuera»).** La figura y la cuenta forman una sola área gris; el título y el enunciado
    quedan arriba, fuera. Clase `.gc-z`, en GEO-11, S2.
  - **El procedimiento, sin notas a la derecha y alineado (Chris, 14-dic, GEO-11: «el resultado no se ve alineado al resto
    del procedimiento»; «se ve súper amontonado el interlineado»; «tanto espacio desperdiciado»; votó quitar las notas).**
    Los pasos van solos, sin leyenda ni raya al margen (la excepción de C16); el título del procedimiento lleva aire antes
    del recuadro de la fórmula; el título, los pasos, el «Resultado» y su frase empiezan en la misma orilla izquierda (en
    pantalla ancha, una columna centrada; en celular, a la orilla). En los ejemplos que se comparan, el área gris ocupa todo
    el ancho de su columna; el texto va a su orilla izquierda y la cuenta (fórmula, datos y pasos) va **centrada como bloque**,
    con sus renglones desde el mismo borde y con interlineado holgado (Chris, 14-dic: «debería ser alineado al centro el bloque
    de procedimiento como siempre»; «todavía falta espacio de interlineado»). Pieza de referencia: GEO-11, S1 y S2.
  - **El recuadro claro es exclusivo del cuadro de fórmulas y datos (Chris, 14-dic: «el recuadro blanco se ve horrible;
    solo lo aprobé para que sutilmente diga arriba las fórmulas y los datos, no para que lo metas en los procedimientos»).**
    Ningún procedimiento, cuenta o ejemplo lleva tarjeta ni bloque blanco: la cuenta va en gris suave o suelta. Las únicas
    cajas dentro de una cuenta son las de C10 (el recuadro de la fórmula, «Buscar el mcm» de C5).
- **C32 · El piso de la cuenta en la web, con una excepción (Chris, 15-dic).** Ninguna cuenta de la web se pinta con letra
  de menos de 24,3 px, ni en pantalla ancha (1366) ni en el celular (380); si no cabe, se parte por el «=» o se reacomoda,
  nunca se encoge. **Excepción (Chris, 15-dic: «es la forma que el alumno ve en el examen»):** la distancia entre dos
  puntos, \(d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}\), y la longitud de la tangente,
  \(t^2 = x_1^2 + y_1^2 + Dx_1 + Ey_1 + F\), en la lámina con fórmula de GAN-02, GAN-09, GAN-16 y GAN-20, se escriben
  enteras aunque en el celular queden bajo el piso. Solo ellas: cualquier otro renglón bajo el piso sigue en rojo.
- **C33 · La escalera de las cuentas en el celular (Chris, 17-dic: «si se desborda, aplica esta solución»; «al generar
  excepciones por doquier, las reglas ya no sirven»).** Cuando una cuenta no cabe a lo ancho de la web, la hoja de la casa
  la mide y prueba estos escalones en orden; se queda con el primero que cabe:
  1. **Escalón 1 · Cabe:** se queda como está.
  2. **Escalón 2 · Una lista, una frase o una serie de datos con comas** pasan a renglones, uno debajo de otro.
  3. **Escalón 3 · Se parte en el signo:** primero en el «=» (o «<», «>», «≤», «≥», «≠», «≈», «→», «⇒»); si no hay, en un «+»,
     «−», «×» o «·». Se parte primero el renglón más largo, con su color, y cada trozo nuevo empieza con su signo, desde
     la misma orilla (C6, C14). Después de cada corte se prueba si achicar un poco basta sin bajar del piso; si no, se
     vuelve a partir, hasta seis cortes.
  4. **Escalón 4 · Se achica,** nunca debajo de 24,3 px (C32).
  5. **Escalón 5 · No cabe con nada:** la cuenta se queda entera, se desliza de lado con una sombra que lo avisa y sale en rojo
     (V8), para partirla a mano en el borrador, en dos pasos.
  Un caso nuevo que la escalera no resuelve se arregla con un escalón nuevo para todas las lecciones, nunca con una
  excepción de una sola. Solo vale en la web: la slide tiene su propio acomodo (S8 a S11). Una tarjeta escondida del ejemplo
  se mide cuando aparece.
## 4. El ejemplo guiado
- **E1 · Va al final de la lección,** con el modelo de tarjeta de B1.
- **E2 · La tarjeta del problema es una sola para todas las áreas:** título = el tema; la instrucción corta (S6); si el problema usa
  fórmulas, arriba de los datos van «La fórmula» o «Las fórmulas» (C31); los datos en una losa gris «Los datos», uno por
  renglón, «dato: valor», sin negritas (si el problema usa fórmulas, cada medida es su propio dato y lleva su letra,
  «Base: b = 12», y los pasos siguen C31: sustitución con su letra y sin comentario); la figura si la hay. Con figura: el problema a lo
  largo arriba con la pregunta en negritas (único texto en negrita fuera del resultado), y abajo los datos a la izquierda y
  la figura a la derecha. En la web, la tarjeta entra en lugar del enunciado suelto.
- **E3 · El paso 0 solo trae el problema y la pregunta (Chris, 13-dic).** No explica el primer movimiento ni anuncia lo que
  todavía no se resuelve: eso va en la tarjeta donde se hace.
  - Mal (ARI-16): paso 0 con «Se empieza por el numerador».
- **E4 · Título de cada paso: de 2 a 5 palabras, en infinitivo,** y nombra lo que se va a hacer con la cuenta de esa tarjeta
  (B1).
  - Bien: «Igualar los denominadores» sobre ¾ − ½. Mal: «Resolver el numerador» (no dice qué se hace).
- **E5 · Sin descripción del paso.** En un problema con fórmulas, solo el «Si…» de «Comprobar» (C31, Chris 15-dic). En los demás, solo si el paso no se entiende sin ella, un comentario de 6 palabras o menos que no
  repita la fórmula (en la slide, la nota del paso: S7). El de «Comprobar» empieza con «Si…» (C11).
- **E6 · En la web, columnas 61/39** en escritorio: la fórmula a la izquierda y el comentario a la derecha, cuando lo hay
  (E5); en un problema con fórmulas no hay comentario. ↳ Origen: E.7.
- **E7 · Un cambio por paso** y un solo «=» por renglón; si un renglón tendría dos, va un paso extra.
- **E8 · «Comprobar» es paso propio en todas las áreas:** se sustituye el resultado en el problema; no se repite la cuenta.
  En Cálculo, se deriva lo que se integró.
- **E9 · El resultado, solo y en su forma más simple:** un paso «Resultado» con solo el valor final, en negrita, en el
  recuadro verde. En un problema con texto, abajo una nota verde sin etiqueta que responde con sus unidades («Quedan $32.»).
  En los problemas con fórmulas (C31), el «Resultado» y su frase van en la misma orilla que los pasos, no centrados aparte.
- **E10 · La slide sale de la web:** los mismos renglones, el mismo modelo de tarjeta (B1) y el mismo error común. Puede
  partir un paso en dos tarjetas, nunca saltarse un renglón ni cambiar un número.
## 5. Errores comunes, notas y «Para saber más»
- **N1 · Pocos y que aporten mucho.** Lo que es relleno se quita, con sus pasos de Coli. ↳ Origen: A.4.
- **N2 · Error común:** ocasional y corto, una frase y su cuenta, en «Incorrecto» y «Correcto». Solo si es muy común, afecta
  mucho y se explica claro en poco espacio; como mucho uno por lección. En el ejemplo guiado, solo si es el error típico de
  ese ejercicio y la lección no tiene otro. Si es complicado o ambiguo, se quita.
- **N3 · Nota:** corta y solo si aporta mucho; si queda tantito ambigua o repite la explicación, se quita. ↳ Origen: A.4, D.12.
- **N4 · «Para saber más»:** solo en la web, cerrado, al final de una sección; unas 120 palabras como tope, y la sección se
  entiende sin abrirlo. ↳ Origen: A.4.
## 6. Las slides
### Las tarjetas fijas
- **S1 · Índice «En esta lección veremos»** después de la portada: de 3 a 7 temas de 3 a 7 palabras, sin fórmulas, con el
  número grande en azul y una raya fina entre temas; el último, «Un ejemplo completo, paso a paso».
- **S2 · Slide del problema (P1)** antes de cada problema directo o del ejemplo: título = el tema; sin subtítulo; la
  instrucción en una línea y el problema grande en el panel gris; sin la etiqueta «El problema». La pregunta va aquí, no en
  el paso 0. La frase de entrada de la sección (T9) va en esta tarjeta, sin etiqueta.
- **S3 · Problemas razonados** (enunciado con datos y pregunta): la tarjeta de E2 (`problema-slide`), sin P1. La P1 de S2
  es solo para el problema directo (una cuenta sin enunciado); si el ejemplo tiene enunciado, manda S3 (15-dic, ARI-23).
- **S4 · No resolver dos veces:** una slide que ya resuelve el ejemplo va después del paso a paso, como cierre.
- **S5 · El paso a paso de la slide** sigue B1 y E4 a E9: la tarjeta muestra lo que hay que hacer, su título lo nombra y la
  siguiente muestra el resultado.
### La instrucción y las notas
- **S6 · La instrucción corta:** un verbo y, como mucho, lo que se busca («Simplifica», «Resuelve para x»); letras sueltas o
  una expresión de 7 símbolos o menos. Los datos y toda expresión larga van en el área gris; lo que ya está ahí no se repite.
- **S7 · Notas en la slide solo si ayudan.** Una nota entre muchos números no se alcanza a leer: se quita o se reescribe en
  una frase. Nota de un paso del ejemplo: solo si sin ella no se entiende, 8 palabras o menos, en la mitad de los pasos como
  mucho (en la web, 6: E5).
### Densidad y letra (detalle y medidas en `REGLAS-DE-DENSIDAD-SLIDE.md`)
- **S8 · Letra:** cuerpo 35,2 px; niveles 29,3 · 35,2 · 42,2 · 50,7, tres como mucho por slide. Mínimo 28 px en un renglón
  y 20 px en lo que va arriba o abajo de otro símbolo. La letra nunca se encoge para que algo quepa.
- **S9 · Ni amontonada ni vacía:** una tarjeta, 40 palabras de prosa o menos; un renglón de prosa, 70 caracteres o menos; el
  subtítulo, un renglón; 65 palabras por slide como mucho; entre dos bloques de una tarjeta, 0,9 em o más.
- **S10 · El aire se reparte en orden:** si la tarjeta va apretada y hay lugar, primero más hueco entre renglones (hasta 1,6
  em), luego más relleno; si no alcanza, la slide se parte. Cuando se quita algo, se devuelve el aire.
- **S11 · Renglones apilados de una cuenta, 1 em entre ellos.** ↳ Lo aplica: `slide-formatos.cjs` · Origen: D.8.
- **S12 · Cada renglón dice solo lo nuevo;** la frase que se repite va una vez.
- **S13 · Sin color en la cuenta** (C17), igual que en la web. ↳ Revisión: `color-en-cuenta.cjs` (rojo, en `compila-slide`).
- **S5 y S10 no tienen revisión automática:** las ve el revisor de la slide de la sección 11.
### Publicar
- **S14 · Se compila solo lo que cambió** (`compila-slide.cjs` con su huella); las vueltas grandes, de 3 en 3. ↳ Origen: D.9.
  Una slide en rojo no se publica y la de antes se queda en la plataforma sin aviso: por eso cada vuelta grande deja la
  lista de las que salieron en rojo, y esa lista entra a los pendientes de la línea (15-dic).
- **S15 · La galería marca «Cambió»** cada slide nueva o distinta, que entra a «Por votar» hasta que Chris la vota. ↳ Origen: D.10.
- **S16 · Los votos de Chris son la referencia** donde se repite la misma pregunta; si una regla de este documento contradice
  un voto, gana la regla. ↳ Origen: E.6.
## 7. Coli: el guion de «Explícame» y su voz
### Qué señala y qué dice
- **K1 · Narra lo que hay que hacer donde se va a hacer (Chris, 13-dic).** En cada tarjeta o renglón, Coli dice qué se va a
  hacer con lo que se ve; al avanzar, ya se ve hecho y Coli arranca desde ese resultado. Nunca explica en una tarjeta lo que
  se hizo para llegar a ella, ni anuncia en el planteamiento lo que aún no se resuelve.
  - Bien: en ¾ − ½, «Para restar, el medio se pasa a cuartos»; en ¾ − 2/4, «Ya con el mismo denominador, se restan los
    numeradores».
  - Mal: en ¾ − 2/4, «Para restar, el medio se pasa a cuartos».
- **K2 · Lo que señala es lo que lee: tal cual, y después comentario.** Coli resalta un renglón y primero lo lee palabra por
  palabra; después, solo si aporta, un comentario corto. Si hay que decirlo distinto, se corrige la pantalla. Las siglas,
  los símbolos y las cifras se leen como se dicen en voz alta (K18): «MCM» en pantalla se lee «mínimo común múltiplo».
- **K3 · Lo que Coli lee va dentro de lo resaltado.** En un paso con `trozo`, todo lo que dice de la fórmula está en el
  pedazo resaltado, porque lo demás está en gris (B2).
- **K4 · Sigue el orden de la página.** Al entrar a una parte: resalta el título y lo lee, luego la frase de entrada, luego la
  segunda línea; anuncia cada subtítulo de tarjeta antes de explicarla y narra cada ejemplo. Nunca se salta un renglón.
- **K5 · Explica cada cuenta del procedimiento** en su propio paso y señala el renglón de esa cuenta, no el título.
- **K6 · Cada paso hace su acción y se une al anterior** con un conector natural («Con eso…», «Luego…», «Ya con…», «Para…»),
  sin repetir el mismo paso tras paso; dice primero la acción del renglón y después lo que queda.
- **K7 · El título del paso no se lee como etiqueta** («Juntar las be: …»). ↳ Revisión: `etiqueta-paso.cjs` (rojo) · Origen: H17.
- **K8 · Nunca dice solo un número:** dice qué es («be igual a cuatro»). ↳ Revisión: `pasos.cjs` · Origen: H1.
- **K9 · El resultado de una cuenta se une con «da» o con un conector,** nunca con una coma ni pegado a una letra («da be»);
  si el resultado es una fracción que se reduce, primero la fracción y luego lo que vale.
- **K10 · Sus palabras siguen a cómo está escrita la cuenta** en ese momento (con «( … ) ÷ ( … )» ya no dice «el numerador»).
- **K11 · Una inversión nunca pasa sin aviso:** Coli dice que la fracción se voltea y que la división se vuelve
  multiplicación. ↳ Origen: H21.
- **K34 · Toda transformación dice para qué se hace.** Cuando Coli multiplica o divide arriba y abajo, convierte o pasa algo
  a otra forma, dice en el mismo paso qué se busca con eso; no basta con decir por cuánto se multiplica.
  - Bien: «Para igualar denominadores, cada una se multiplica arriba y abajo por el denominador de la otra: el cuarto, por
    seis, y el sexto, por cuatro»; «Para tener doce abajo, el cuarto se multiplica por tres arriba y abajo, y el sexto, por
    dos».
  - Mal: «El cuarto va por seis arriba y abajo, y el sexto, por cuatro».
  - Si la pantalla trae dos caminos, el paso que abre el segundo dice que cambia la estrategia.
- **K35 · Toda figura la señala y la explica Coli.** Una figura (dibujo, barras, gráfica, diagrama) nunca se brinca: Coli la
  encierra y dice qué se busca y qué hay que ver en ella para sacarlo, parte por parte si tiene varias (en barras, cada barra
  con su fracción). No la describe como si el alumno no la viera (T2; Chris, 14-dic, GEO-21). Cuenta
  como la explicación de un renglón de procedimiento: si la parte llega al tope de duración (K19), se recorta otra cosa.
  - Para no crecer la parte: si ya hay un paso que explica la figura y hoy señala otro renglón de texto, ese paso pasa a
    señalar la figura en lugar de agregar uno. Un paso que señala una cuenta o un enunciado no se mueve (K5): para la
    figura se agrega un paso corto.
  - Bien (ARI-16, barras de doceavos): «Cada barra tiene doce partes: un cuarto son tres doceavos» · «Y un sexto son dos» ·
    «Juntos son cinco doceavos», cada frase con su barra encerrada.
  - Bien (GEO-21): «Nos piden el perímetro. La figura es un cuadrado con un semicírculo encima, así que el borde de afuera
    tiene dos partes: tres lados del cuadrado y la mitad del círculo. El lado de arriba del cuadrado queda adentro y no
    cuenta.»
  - Mal: leer el texto de abajo de la figura sin encerrarla; o describirla («en el dibujo, el borde va en azul») sin decir
    para qué sirve.
- **K12 · Lo que Coli dice está en pantalla;** no agrega advertencias, ejemplos, números ni trucos que no estén ahí.
- **K13 · El paso a paso cierra con el resultado final.** ↳ Origen: F.8c.
- **K14 · Sin datos del sistema:** nada de ids, «S2.3», «ARI-02», «bloque» ni «en esta tarjeta».
### Cómo habla
- **K15 · Apertura directa:** nada de «En esta parte…», «Vamos a…», «Ahora vas a…»; no se repite la misma entrada en todas
  las partes. ↳ Revisión: `reglas.cjs` (rojo) · Origen: B.8.
- **K16 · Sin muletillas:** «Ojo» una vez por lección como mucho; nunca «Aquí», «Ahora», «Fíjate», «O sea», «Mira», «La
  clave», «El truco», «Vamos a» al arrancar una frase. No se cambia una muletilla por otra.
- **K17 · Tono plano y explicativo, ritmo ágil;** sin preguntas retóricas; emoción solo para felicitar; el error común con
  tono tranquilo («Un error común es…; lo correcto es…»). ↳ Origen: B.10 a B.12, B.14.
- **K18 · De «tú», español mexicano,** sin «¡Hola!» ni «Soy Coli». Todo como se dice en voz alta: sin símbolos ni cifras,
  y sin siglas: en voz se dice el término completo, aunque la pantalla lleve la sigla.
  - Bien: pantalla «Buscar el mcm», Coli «…el mínimo común múltiplo». Mal: «el mcm» o «el eme ce eme».
  - Una sigla entre paréntesis después de su nombre («mínimo común múltiplo (mcm)») no se lee.
- **K19 · La duración de hoy es la base:** una parte no crece más de 15 % salvo por un paso que faltaba (de procedimiento,
  de figura K35 o de fórmula C31), y nunca pasa de 1,800 letras narradas (unos 2 minutos; la meta es 1,500). Si un paso
  que falta no cabe, se recorta otra cosa de la parte.
### Las etiquetas de voz
- **K20 · Pocas por paso (1 a 3),** donde cambia el ritmo: `[warm]` al abrir la parte; `[fast]` en lo mecánico; `[pause]` al
  terminar cada oración dentro de un paso; `[curious]` suave solo si se pide pensar; `[happy]` solo para felicitar.
- **K21 · `[slow]` solo en la regla o la fórmula que hay que recordar,** nunca en el resultado de una cuenta ni después de un
  paso con `[fast]`. ↳ Revisión: `pasos.cjs` (rojo, «frenón») · Origen: H12 (la v2 de este documento decía «en el resultado»).