# Reglas de formato y guion de Método Cantú

> **v3.30 · 17 de diciembre de 2026 · Cuenta Chris.** C34 nueva, «El aire entre renglones, de tinta a tinta» (Chris, 17-dic:
> «se calcula entre el final de lo que se gastó en la línea y el inicio del tope de la siguiente»). La sección 10 suma V9
> (el encabezado «Resultado» y las insignias de color llevan letra blanca), V10 (renglones amontonados) y V11 (raíz cortada),
> los tres errores que Chris vio en ALG-65; la guarda del contraste ya no oscurece la letra blanca sobre una barra de color.
>
> **v3.29 · 17 de diciembre de 2026 · Cuenta Chris.** Dos escalones de español que salieron de los hallazgos de Opus que
> aprobó Chris: la pregunta del examen dentro de una frase anotada va en la letra de la interfaz (`.frase-pq`, ESP-L2), y en
> el ejemplo paso a paso las filas de una tabla se señalan como renglones (`tr data-n`, ESP-L26).
>
> **v3.28 · 17 de diciembre de 2026 · Cuenta Chris.** Español entra al candado, como mate (Chris, 17-dic: «sí, a las tres»).
> ESP-L45 pasa a ser `node candado/candado.mjs` en `cantu-espanol`: una sola orden con línea base que solo baja, los errores
> de Chris con su trampa y los estándares de lo dibujado D1 a D9 (ESP-L48). ESP-L47 nueva: «línea 7», el número de un
> enunciado y una cuenta no se parten al final del renglón. Coli de español queda sin avisos (ESP-L41 y ESP-L43).
>
> **v3.27 · 17 de diciembre de 2026 · Cuenta Chris.** La revisión de las lecciones de mate se arregla de fondo (Chris,
> 17-dic: los errores se escapaban de las revisiones y las correcciones «para todas» regresaban). Toda revisión entra al
> candado de cantu-lessons (`node candado/candado.cjs`), que sale en rojo si algo empeora contra su línea base, y cada
> corrección de Chris lleva una trampa que prueba que el candado la atrapa (sección 11). C33 nueva, «La escalera de las
> cuentas en el celular»: una cuenta que no cabe se acomoda con escalones fijos, nunca con una excepción de una sola lección.
> La sección 10 suma los ocho estándares de diseño que se miden en lo dibujado (V1 a V8) y la hoja de la casa. C1 gana su
> revisión en lo dibujado (R4, de ALG-12). Sin variantes de web ni de slide, y la revisión con IA queda en «Opus revisa,
> Fable reescribe» (Chris, 17-dic: «apruebo tu estrategia»). El punto 6 de la sección 12 pide a Chris cómo leer el «nunca
> se encoge» de C32 junto a C33.
>
> **v3.26 · 15 de diciembre de 2026 · Cuenta Chris.** Español: ESP-L2, ESP-L3, ESP-L13, ESP-L21, ESP-L30, ESP-L35 y ESP-L36
> dicen lo que Chris aprobó sobre la revisión a fondo de la tanda 1 («vamos a tus recomendaciones»): la slide con Roboto
> Slab e Inter, los rótulos y la acción en tinta café, la trampa pegada a su opción en vocabulario, la acción en el mismo
> renglón que su porqué, Coli sin leer «Aquí veremos» y un paso «toda» por lectura. Lo aplicó cantu-espanol (lote
> decisiones-16dic).
>
> **v3.25 · 15 de diciembre de 2026 · Cuenta Chris.** C32 nueva, «El piso de la cuenta en la web, con una excepción»:
> la distancia entre dos puntos y la longitud de la tangente, en GAN-02, GAN-09, GAN-16 y GAN-20, se escriben enteras
> aunque en el celular queden bajo el piso de 24,3 px (Chris, 15-dic: «es la forma que el alumno ve en el examen»). La
> aplica `excepciones.py` de metodo-cantu-uanl (PR 89); todo lo demás bajo el piso sigue en rojo.
>
> **v3.24 · 15 de diciembre de 2026 · Cuenta Chris.** C17 también se revisa en lo que pinta el estilo de la página
> (`color-en-cuenta-web.cjs`, rojo dentro de `compila-web`): la revisión de antes solo leía el color escrito dentro de las
> fórmulas, y el azul de las cuentas armadas a mano se colaba (Chris en ARI-19: «la palabra inicial está de otro color,
> otra vez»). Encontró 66 lecciones; 64 ya se limpiaron y ARI-01 queda anotada.
>
> **v3.23 · 15 de diciembre de 2026 · Cuenta Chris.** T13 nueva, «Lo que cambia se dibuja», con su aviso en amarillo
> (`apoyo-visual.cjs`). Sale de las gráficas de crecimiento y depreciación de ARI-23 (Chris: «sí, adelante»). Se aplica
> primero a 7 lecciones (ARI-19, ARI-22, ALG-42, EST-23, FUN-11, FUN-28 y FUN-29), una por una y con boceto aprobado.
>
> **v3.22 · 15 de diciembre de 2026 · Cuenta Chris.** Las revisiones de la slide, con lo que se aprendió de por qué fallan
> las de la web (Chris: «analiza todo lo que descubrimos de por qué fallan las revisiones y aplícalo a slide también»; plan
> aprobado: «Sí, todo el plan»). E10 pasa a rojo renglón por renglón (`slide-igual-web.cjs`), S3 y S4 tienen revisión en
> rojo (`slide-problema.cjs`), y C17 ya se revisa también en la slide. Lo que ya fallaba el 15-dic queda anotado como
> pendiente (amarillo) y se arregla por tandas; lo nuevo sale en rojo, así que ninguna lección empeora («trinquete»). C28
> dice cómo va en la web el ejemplo partido en partes, con su revisión (`linea-del-ejemplo.cjs`). La sección 11 agrega a la revisión
> a fondo las fotos frescas de cada pantalla de la slide, un sexto revisor que compara web contra slide, y que todo aviso
> amarillo entra a la tabla con su destino.
>
> **v3.21 · 15 de diciembre de 2026 · Cuenta Chris.** Siete decisiones de Chris tras la revisión de ARI-23 («arregla las
> recomendaciones», 15-dic): la letra que se define va con su «=» (C14); negrita también en el resultado de cada explicación
> (C18); franjas de las piezas del motor sí, cajitas de color en una cuenta no (C10); el rótulo de periodo («AÑO 1») junto a
> su cuenta (C1, C16); el gris fijo solo para la cuenta de antes completa, nunca para un trozo de la que se opera (B2, C17); el
> color de los signos de ARI-03 se queda (C17); y el resultado de un redondeo se escribe exacto (C26). C17 ya tiene revisión
> en rojo (`color-en-cuenta.cjs`, dentro de `compila-web` y `compila-slide`): la regla quitó el color el 5-dic, pero sin
> revisión sobrevivió en 35 lecciones. S3 aclara cuándo no va la slide P1 de S2.
>
> **v3.20 · 15 de diciembre de 2026 · Cuenta Chris.** El ejemplo paso a paso con fórmulas sigue el mismo formato que las
> explicaciones (C31): cada dato con su letra, el paso que usa la fórmula escribe la sustitución con su letra («A = 16(20)»)
> y sin comentario a la derecha (Chris eligió «Sí, mismo formato», 15-dic). Revisadas C31, E2, E5 y E6.
>
> **v3.19 · 15 de diciembre de 2026 · Cuenta Chris.** Revisión a ciegas de las reglas de mate tras la v3.18 (lo pidió
> Chris el 15-dic: «lo nuevo… aseguránd[o]te que no haga problema con reglas viejas»). Sin reglas nuevas: se corrigen
> ejemplos y frases que la v3.18 dejó atrás (C31: «Área del rectángulo:», el medio círculo en el cálculo), C10 nombra
> las cajas de C5 y C29, C6 remite a C14, E2 pide la letra de cada dato (C31), C8 y C22 dicen que el «÷» de simplificar
> sí vale, y la sección 8 nombra bien la versión vigente de la retro de mate (v1.7).
>
> **v3.18 · 14 de diciembre de 2026 · Cuenta Chris.** La figura se explica desde lo que piden, no se describe (T2, K35);
> cada fórmula lleva su nombre formal y cada medida es su propio dato, aunque valgan lo mismo (C31). Revisadas T2, T12,
> K35, C31 y E2 para que no se contradigan (Chris, GEO-21).
>
> **v3.17 · 14 de diciembre de 2026 · Cuenta Chris.** Una sola regla de alineación para todo procedimiento: la misma
> orilla izquierda y el «=» de la cadena colgado (C14), también en los ejemplos de dos columnas (Chris votó la A).
>
> **v3.16 · 14 de diciembre de 2026 · Cuenta Chris.** En los ejemplos que se comparan, la cuenta va centrada como bloque
> dentro del área gris (no a la orilla) y con más interlineado (Chris, GEO-11).
>
> **v3.15 · 14 de diciembre de 2026 · Cuenta Chris.** En los problemas con fórmulas (C31), el procedimiento va **sin notas
> a la derecha** (Chris votó la opción B en GEO-11), el título lleva aire antes de la fórmula, el resultado y su frase
> empiezan en la misma orilla que los pasos, y en los ejemplos que se comparan el área gris ocupa toda la columna, con los
> pasos alineados a los datos y más interlineado. Revisadas C16, C31, E9 y la tabla de reemplazos para que no se contradigan.
>
> **v3.14 · 14 de diciembre de 2026 · Cuenta Chris.** El cuadro de fórmulas y datos copia el recuadro «Buscar el mcm» de
> ARI-16 (sin franja ni color, los dos a la misma altura, con aire), el recuadro de la fórmula gana aire arriba y abajo y
> se quita «usamos esta fórmula» en todas las lecciones (Chris, 14-dic). Revisadas C10, C31 y la tabla de reemplazos para que
> no se contradigan: C10 suma el cuadro como excepción y la tabla anota las dos reglas que quedan atrás.
>
> **v3.13 · 14 de diciembre de 2026 · Cuenta Chris.** En los ejemplos que se comparan, la figura va dentro del área gris
> con la cuenta, y la fórmula, sin la nota «usamos esta fórmula» a la derecha (Chris, GEO-11).
>
> **v3.12 · 14 de diciembre de 2026 · Cuenta Chris.** Lo blanco con franja es solo del cuadro de fórmulas y datos; la cuenta
> de los ejemplos va en gris suave sobre blanco, como «Las áreas grises» de ALG-16 (Chris, GEO-11, «se ve horrible»).
>
> **v3.11 · 14 de diciembre de 2026 · Cuenta Chris.** Los ejemplos que se comparan en C31 van en columnas: raya fina de
> color a la izquierda, título oscuro, enunciado debajo y la cuenta en un bloque blanco (Chris, GEO-11, «amontonado»).
>
> **v3.10 · 14 de diciembre de 2026 · Cuenta Chris.** Solo el cuadro de fórmulas y datos de C31 va en tarjeta; los ejemplos y
> los procedimientos, sin tarjeta ni franja, y lo que se compara lleva su frío o su cálido solo en el título (Chris, GEO-11).
>
> **v3.9 · 14 de diciembre de 2026 · Cuenta Chris.** El cuadro de C31 pasa a dos tarjetas sobrias: blancas, borde gris fino
> y una franja delgada arriba (azul las fórmulas, arena los datos), con el nombre antes, en gris (Chris, 14-dic).
>
> **v3.8 · 14 de diciembre de 2026 · Cuenta Chris.** El cuadro de las fórmulas y los datos de C31 lleva el nombre antes, en
> negritas y con dos puntos («Base: b = 12»): la forma A que eligió Chris entre tres propuestas.
>
> **v3.7 · 14 de diciembre de 2026 · Cuenta Chris.** El cuadro de las fórmulas y los datos de C31 va sin la raya «|»
> entre cada fórmula o dato y su leyenda: la leyenda, en gris pequeño a su lado (Chris, 14-dic). Las notas al margen de
> una cuenta conservan su raya.
>
> **v3.6 · 13 de diciembre de 2026 · Cuenta Chris.** Chris aprobó (13-dic, «sí») el cuadro de dos columnas de C31 para
> todas las lecciones, y que la retro de los quizzes de mate escriba la fórmula antes de los datos solo en las retros nuevas
> o que se corrijan (sección 8). Salen de la sección 12 los puntos 5 y 6.
>
> **v3.5 · 13 de diciembre de 2026 · Cuenta Chris.** Revisión de todas las reglas contra las correcciones de Chris del
> 13-dic (siglas, para qué, figuras, la frase del dibujo y el método de fórmulas), para que ninguna se contradiga. C31 suma
> «usamos esta fórmula» en recuadro y la sustitución debajo; C3 y C26, el paso intermedio al pasar π a decimal; C10, la
> excepción del recuadro de la fórmula; C15, la sustitución; K2, las siglas; K19, el tope de 1,800 letras; K35, cómo se
> agrega la figura sin crecer la parte; y la frase del dibujo entra como T12 (vivía en el DISEÑO, que es historial). Lo pidió
> Chris el 13-dic («no quiero reglas que se contradigan»). El reporte: `/mnt/project-files/formulas-primero/REVISION-REGLAS-v3.5.pdf`.
>
> **v3.4 · 13 de diciembre de 2026 · Cuenta Chris.** Todo problema con fórmulas sigue el método de Chris: primero las
> fórmulas, escritas; luego los datos; luego el cálculo (C31, nueva). Salió de la corrección de Chris a GEO-21 el 13-dic
> («todo el procedimiento asume que ya te sabes la fórmula»), y vale también para materias nuevas, como física.
>
> **v3.3 · 13 de diciembre de 2026 · Cuenta Chris.** Coli señala y explica toda figura (K35, nueva), de la corrección de
> Chris a las barras de ARI-16; la pidió agregar el 13-dic.
>
> **v3.2 · 13 de diciembre de 2026 · Cuenta Chris.** Coli no lee siglas en voz (K18: «mínimo común múltiplo», no «mcm») y
> toda transformación dice para qué se hace (K34, nueva). Salieron de las correcciones de Chris a ARI-16 el 13-dic, cuando
> preguntó si ameritaba actualizar alguna regla; se agregaron por recomendación del hilo, y Chris las puede quitar.
>
> **v3.1 · 13 de diciembre de 2026 · Cuenta Chris.** La sección 9 (lecciones de español) se reescribió por tema, igual
> que las de mate, con claves ESP-L1 a ESP-L48. Español tiene sus propias reglas de pantalla: las secciones 2 a 6 no le
> valen, y de la 7 valen las de Coli que dice ESP-L34. `cantu-espanol/docs/ESTRUCTURA-LECCION.md` pasa a historial. Lo
> aprobó Chris el 13-dic («sí a tus recomendaciones»).
>
> **v3 · 13 de diciembre de 2026 · Cuenta Chris.** Las secciones 2 a 7 (lecciones de mate, web y slide, y Coli) se
> reescribieron por tema: cada regla con su clave, dónde vale, quién la aplica, cómo se revisa y de dónde salió. Ya no
> hay otro documento vigente para las lecciones de mate: el GUION, el DISEÑO, DENSIDAD, el sistema de diseño de la slide y
> las guías de área pasan a historial. Lo decidió Chris el 13-dic («estoy de acuerdo con todas tus recomendaciones»): la
> tarjeta del ejemplo guiado muestra lo que hay que hacer (B1), el paso 0 solo trae el problema (E3) y se retira la H26 (K25).
>
> **v2 · 9 de diciembre de 2026 · Cuenta Chris.** La v2 agrega cómo se mide cada corrección de Chris que se repetía en
> otras lecciones (auditoría del 9-dic, `feedback.cjs`).
>
> **v1 · 8 de diciembre de 2026 · Cuenta Chris.** Juntó en un solo lugar las reglas vigentes que estaban repartidas en
> `cantu-lessons`, `cantu-revisiones`, `cantu-quizzes-latex`, `cantu-espanol`, `metodo-cantu-dashboard`,
> `metodo-cantu-tutor` y `aiw-console`. Lo pidió Chris (8-dic): que los hilos dejen de preguntarle lo mismo.

## Cómo se usa este documento

- **Es la fuente única.** Antes de preguntarle a Chris algo de formato, de guion, de quizzes o de cómo se escribe una
  cuenta, búscalo aquí. Si la respuesta está aquí, no se pregunta.
- **Para las lecciones de español tampoco (v3.1, 13-dic):** `ESTRUCTURA-LECCION.md` es historial; las reglas están en la
  sección 9.
- **Para las lecciones de mate no hay otro documento vigente (v3, 13-dic).** El GUION (`REGLAS-DEL-GUION.md`), el
  DISEÑO, DENSIDAD, el sistema de diseño de la slide y las guías de área son historial: guardan las palabras de Chris y el
  porqué. Donde digan otra cosa, manda este documento, siempre. Solo siguen como detalle vigente las tablas que este
  documento nombra (la escritura de Cálculo y los procedimientos por partes).
- **Una regla nueva o corregida se escribe en su lugar,** no al final: se reescribe la regla con su clave, y la versión
  vieja se queda solo en el historial. Ninguna regla vieja que choque se deja escrita aquí.
- **Si la aplica un programa** (el presentador de Coli, el programa que graba, una herramienta), el programa se cambia en el
  mismo cambio que la regla. Si tiene revisión, la revisión también, y entra al candado de `cantu-lessons`
  (`node candado/candado.cjs`) el mismo día, con su trampa (sección 11).
- **Si dos reglas chocan** y no está claro cuál vale, o el choque cambia lo que ve el alumno, va a la sección 12, «Lo que
  necesita a Chris», y no se adivina.
- **Lo que este documento no cubre:** cómo se reparten las líneas y las cuentas (`LINEAS.md` y `ASIGNACIONES.md`, al
  lado), las reglas de los servidores de Moodle (`metodo-cantu-dashboard/moodle/migracion/REGLAS.md`) y las del diseño
  del dashboard y de la landing.

## Contenido

1. Palabras que usamos
2. Lecciones de mate: las bases y el texto en pantalla
3. Las cuentas y los procedimientos
4. El ejemplo guiado
5. Errores comunes, notas y «Para saber más»
6. Las slides
7. Coli: el guion de «Explícame» y su voz
8. Los quizzes y su retroalimentación
9. Lecciones de español (Línea C)
10. Lo que ve el alumno
11. Cómo se trabaja una lección o un banco
12. Lo que necesita a Chris
13. Contradicciones que ya se resolvieron
14. Dónde está el detalle

---

## 1. Palabras que usamos

- **Web:** la página de la lección que el alumno lee solo, en Moodle.
- **Slide:** la diapositiva de clase, para el maestro.
- **Ejemplo guiado (o «Ejemplo paso a paso»):** el problema resuelto al final de la lección, con pasos numerados.
- **Área gris:** el recuadro gris donde va una cuenta.
- **Recuadro verde:** donde va el resultado final.
- **Guion:** lo que Coli dice. Se divide en **pasos** de «Explícame» (de 2 a 9 segundos cada uno).
- **Guarda:** una revisión automática. **Rojo** detiene la publicación; **amarillo** solo avisa.
- **GUION:** el archivo `cantu-lessons/voz-coli/REGLAS-DEL-GUION.md`, historial desde el 13-dic. Las claves como «D.12» o
  «H23» son sus reglas, y aquí se citan como origen.
- **DISEÑO:** el archivo `cantu-lessons/docs/DISENO-DE-LECCIONES.md`. Historial: el porqué, no lista vigente.

---

## 2. Lecciones de mate: las bases y el texto en pantalla

> **Cómo se lee una regla de las secciones 2 a 7 (v3, 13-dic).** Cada regla lleva una clave (B1, C4, E2…), su nombre y una
> sola frase. Debajo, en una línea: **Vale en** (web, slide, Coli), **Lo aplica** (quien escribe la pantalla, quien escribe
> el guion, el presentador de Coli, el programa que graba o una herramienta), **Revisión** (la que la mide, en rojo o en
> amarillo, o «a mano») y **Origen** (la clave del historial `REGLAS-DEL-GUION.md` o la fecha). Donde ayuda, un ejemplo
> **Bien** y uno **Mal**. Una regla que cambia se reescribe en su lugar; la vieja se queda solo en el historial.

### Las bases (lo que todas las demás reglas dan por sabido)

- **B1 · El paso del ejemplo guiado: la tarjeta muestra lo que hay que hacer (Chris, 13-dic, opción A).** Cada tarjeta
  enseña la cuenta como está ANTES de su paso y su título nombra lo que se va a hacer con ella; el resultado se ve en la
  tarjeta siguiente, que a su vez nombra lo que sigue. La última es «Resultado».
  ↳ Vale en: web y slide · Lo aplica: quien escribe el ejemplo · Revisión: `narra-antes.cjs` (amarillo) y a mano ·
  Origen: H23 y decisión 1 del reporte del 13-dic.
  - Bien (ARI-16): tarjeta 1 «Igualar los denominadores» con ¾ − ½; tarjeta 2 «Restar los cuartos» con ¾ − 2/4.
  - Mal (el modelo viejo, ALG-72): tarjeta «Multiplicar» que ya muestra \(\sqrt{8x^4}\), el resultado de multiplicar.
  - Vale también (Chris, 13-dic): una tarjeta puede hacer la cuenta completa si la operación va escrita, con la cuenta de
    antes en gris y lo que se opera en negro (por ejemplo «2x = 24 − 10» y luego «2x = 14»). Lo que no vale es mostrar el
    resultado sin la operación que lo da.
  - El «203 de 216» del 13-dic salió de una cuenta automática que no sirve. La revisión a mano de las cinco áreas quedó
    hecha el 13-dic (ver la sección 12, punto 3).
- **B2 · Resaltar no es poner negrita.** «Resaltar» es lo que hace Coli al explicar: lo que señala va en negro normal y todo
  lo demás de la cuenta en gris claro #AEB6C3. La «negrita» es solo del resultado (C18). El gris fijo escrito en la
  pantalla solo se usa para la cuenta de antes completa, arriba del paso (B1); nunca para un trozo de la cuenta que se opera
  (el «10,000» gris de ARI-23: Chris, 15-dic). Atenuar un trozo es trabajo de Coli al señalar.
  ↳ Vale en: web y slide · Lo aplica: el presentador de Coli (`enfocaProc` y `atenua`) y quien escribe la pantalla ·
  Revisión: `trozo-lee.cjs` (amarillo) y `feedback.cjs` regla «negrita» (amarillo) · Origen: G.2, H24.
- **B3 · Un paso de Coli.** Un paso de «Explícame» es una frase corta (2 a 9 segundos) con su número fijo («S1-04»), que se
  graba en su propio audio y señala un renglón.
  ↳ Vale en: Coli · Lo aplica: `pasos.cjs` (pone el número) · Origen: B.18.
- **B4 · Área gris y recuadro verde.** Toda cuenta en bloque va en su área gris; el resultado final, en el recuadro verde.
  ↳ Vale en: web y slide · Lo aplica: quien escribe la pantalla · Origen: regla 29, G.2.

### El texto en pantalla

- **T1 · Texto ligero.** Breve, pero se entiende sin el audio de Coli; lo que sobra se quita y no se pasa a la narración.
  ↳ Vale en: web · Lo aplica: quien escribe la pantalla · Revisión: a mano (`paquete.cjs L --sin-guion`) · Origen: A.1.
- **T2 · Párrafos de 1 a 2 frases cortas.** El texto de una figura es una frase que dice qué se busca y qué hay que ver
  en ella para sacarlo, no una descripción de lo que el alumno ya está viendo (Chris, 14-dic, GEO-21: «la descripción de la
  figura debe ser enfocada a lo que te preguntan»; «no empezar a describir la figura como si no pudiera verla»).
  - Bien (GEO-21): «Nos piden el perímetro: el borde de afuera son tres lados del cuadrado y medio círculo.»
  - Mal (GEO-21 antes): «En el dibujo, el borde de afuera va en azul: tres lados del cuadrado y la media vuelta.»
  - La descripción completa de la figura solo va en su texto para lector de pantalla (`aria-label`), que no se ve.
  ↳ Vale en: web, slide y Coli (K35) · Revisión: a mano · Origen: A.1; Chris 14-dic, GEO-21.
- **T3 · Definiciones, reglas y fórmulas van completas,** dichas con menos palabras.
  ↳ Vale en: web y slide · Revisión: a mano · Origen: A.1, E.2.
- **T4 · No forzar un solo formato.** Una lección bien diseñada con otro formato se conserva y solo se pule; ante la duda,
  cambiar menos.
  ↳ Origen: E.1.
- **T5 · Una cosa por oración.** En una oración solo cabe nombrar algo corto («x² + 10»), sin «=»; la cuenta va en su bloque.
  ↳ Vale en: web y slide · Revisión: regla 29 (rojo) · Origen: regla 29.
- **T6 · Registro sobrio,** sin «súper» y sin «¡» fuera de una felicitación.
  ↳ Origen: guías UDEM.
- **T7 · «Tú» solo en la frase de entrada;** lo demás, impersonal («se suma…»). Nunca «usted».
  ↳ Origen: B.16 y arreglo 1 de la auditoría del 4-dic.
- **T8 · Sin «Aquí» de muletilla** en pantalla.
  ↳ Revisión: `feedback.cjs` regla «aqui» (rojo) · Origen: B.9, 6-dic.
- **T9 · La frase de entrada.** Cada sección abre con UNA frase que dice de qué va, como primera línea normal: mismo tamaño
  y color, sin etiqueta («Meta:») y sin resalte. Estilos, en este orden: puente a algo que el alumno ya sabe, pregunta,
  atajo. Sin verbos de examen.
  ↳ Vale en: web y la slide del problema · Revisión: a mano · Origen: B.16.
- **T10 · El título de la lección no lleva «Explícame».** ↳ Origen: B.16.
- **T11 · Sin secciones opcionales nuevas** sin pedirlo a Chris. ↳ Origen: 8-dic.
- **T12 · Debajo de todo dibujo con medidas va la frase del dibujo,** con este texto exacto: «**Del dibujo solo valen los
  datos marcados:** las medidas y los ángulos. Medirlo con regla no cuenta.» «Los datos» de un problema (C31) salen solo de
  lo marcado.
  ↳ Vale en: web y slide · Lo aplica: quien escribe la pantalla · Origen: DISEÑO v152, regla 46.3 (13-dic), que se trae aquí
  porque el DISEÑO es historial.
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
  ↳ Vale en: web y slide · Revisión: `apoyo-visual.cjs` (amarillo: una sección con dos o más palabras de cambio y sin
  dibujo; el revisor de texto decide «corrijo» o «no aplica») · Origen: 15-dic, ARI-23.

---

## 3. Las cuentas y los procedimientos

Vale para la web, la slide y, donde se dice, la retroalimentación de los quizzes.

### Cómo se acomoda una cuenta
- **C1 · Texto y fórmula no van en el mismo renglón.** Toda operación con su resultado, comparación o comprobación va en su
  bloque centrado, debajo del texto, con los renglones desde el mismo borde izquierdo. El «Procedimiento» va a todo lo
  ancho y sus cuentas en ese bloque centrado.
  ↳ Vale en: web y slide · Revisión: regla 29 (rojo en las cinco áreas) y, en lo dibujado, R4 de `revisa-dibujado.cjs`
  (rojo, en el candado) · Origen: regla 29; lo dibujado, Chris 16-dic en ALG-12 (en `REGLAS-DEL-GUION.md` quedó como
  «E8», que aquí es otra regla: «Comprobar» es paso propio).
- **C2 · Procedimientos completos (no negociable).** Cada transformación en su renglón; si entre dos renglones hay dos
  operaciones, va el renglón de en medio.
  ↳ Vale en: web, slide y quizzes · Revisión: `un-paso.cjs` (criba, a mano) · Origen: A.3.
- **C3 · Una sola cosa por paso,** también con una flecha: pasar a común denominador es un paso y restar es otro.
  - Bien: ¾ − ½ → ¾ − 2/4 → ¼. Mal: ¾ − ½ → ¼.
  - Cambiar una letra o una constante por su valor también es un paso: 60 + 18π → 60 + 18(3.1416) → 60 + 56.55 (C26).
    Mal (GEO-21 antes): 60 + 18π → 60 + 56.5.
  ↳ Vale en: web, slide y quizzes · Revisión: `un-paso.cjs` · Origen: Chris 9-dic; el ejemplo de π, Chris 13-dic (GEO-21).
- **C4 · Primero el problema, después el procedimiento.** El primer renglón de un ejemplo es el problema tal cual; dos
  caminos van en dos columnas, cada una con su área gris que empieza con el mismo problema y su título con el concepto
  completo y su sigla.
  ↳ Revisión: `feedback.cjs` «dos-caminos» (rojo) · Origen: 9-dic, H7.
- **C5 · Un cálculo auxiliar va en un solo recuadro** dentro del procedimiento (el mcm y sus múltiplos), y Coli lo explica
  en un paso.
  ↳ Revisión: `feedback.cjs` «caja-paso» (rojo) · Origen: H8.
- **C6 · Las cuentas arrancan del mismo borde** y el «=» cuelga a su izquierda (es la «una sola orilla» de C14); un «=» no
  cuelga bajo un renglón que empieza con palabras.
  ↳ Revisión: `feedback.cjs` «etiqueta-igual» (amarillo) y la alineación de `compila-web.cjs` · Origen: H9.
- **C7 · Una cuenta por renglón.** Dos fórmulas con operación no van seguidas separadas por «:» o «,»; un dato y su cuenta
  tampoco («Con x = 2:» arriba, la cuenta abajo). Una lista de datos sueltos sí cabe en un renglón.
  ↳ Vale en: web y slide · Revisión: `cuentas-seguidas` (D9 de densidad) · Origen: D.14.
- **C8 · Simplificar se ve como operación:** la fracción que se simplifica lleva su renglón \(\dfrac{15 \div 3}{24 \div 3}\)
  antes del resultado. Sin notas al pie que expliquen un renglón intermedio. Ese «÷» dentro de la fracción es parte de la
  regla y no choca con C22.
  ↳ Revisión: a mano · Origen: H20.
- **C9 · Una fracción que se invierte se ve invertida,** dentro de la expresión completa (nunca sola en su renglón), con la
  flecha curva solo sobre la fracción que se voltea; luego la multiplicación por el recíproco escrito como fracción. Las
  flechas en cruz son solo del zigzag.
  ↳ Revisión: a mano · Origen: H21.
- **C10 · Ningún recuadro fijo además del de Coli.** El énfasis estático de la pantalla va en gris (lo que no cambia) y
  tinta (lo que cambia), nunca en un borde. Excepciones: las escritas en el detector (la casilla de ALG-05, los círculos de
  ALG-65); el recuadro del cálculo auxiliar (C5, «Buscar el mcm», clase `.fs-mcm`) y el contorno punteado de «Aparte» (C29);
  el recuadro de la fórmula que se usa en un problema (C31, clase `uf`), que pidió Chris el 13-dic, y el cuadro de las
  fórmulas y los datos (C31, clase `.fd-c`), con el estilo de «Buscar el mcm» de C5 (Chris, 14-dic).
  **Franjas sí, cajitas no (Chris, 15-dic):** la franja de color de las piezas del motor (la tarjeta de la fórmula, la tabla,
  las tarjetas de la slide y los pasos del ejemplo guiado) se queda. Lo que no va es una cajita de color alrededor de un
  número dentro de una cuenta (los «+100», «+105» de ARI-23).
  ↳ Revisión: `cajas-fijas.cjs` · Origen: H3 (su frase «con color o negrita» queda sin efecto por G.2).
- **C11 · Comprobar sale del resultado y lo dice.** El primer renglón de una comprobación dice qué se comprueba con el
  resultado; el comentario del paso «Comprobar» empieza con «Si…».
  - Bien: «Si \(x = 3\), los dos lados deben dar 15.»
  ↳ Revisión: `feedback.cjs` «comprobar» (rojo) · Origen: 9-dic.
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
  ↳ Vale en: web y slide · Revisión: regla 29 (rojo) y `cadena-partida-5`; la letra que se define la acepta
  `formaCuenta.mjs` (15-dic) · Origen: G.3.
- **C15 · Se repite el lado izquierdo solo cuando cambia la ecuación entera** (despejar: «5b = 56», luego «b = 11.2») o al
  sustituir en una fórmula (C31: debajo de «A = bh» va «A = 12(5)», y de ahí la cadena con «=»). En el ejemplo guiado, si a
  la izquierda está la incógnita, cada paso es la ecuación completa.
  ↳ Origen: G.3 y D.15 (dicen lo mismo); la sustitución, Chris 13-dic (GEO-21).
- **C16 · La leyenda de un renglón va al margen,** con su raya, todas a la misma altura. ↳ Origen: regla 29.
  **Excepción (Chris, 15-dic):** el rótulo corto de un periodo en una tabla de periodos («AÑO 1», «AÑO 2») va junto a su
  cuenta, a la izquierda, como en ARI-23 S1; no cuenta como texto para C1. ↳ Revisión: a mano (revisión profunda).
  **Excepción:** en los problemas con fórmulas (C31) el procedimiento va sin leyendas al margen (Chris, 14-dic).

### Color y negrita
- **C17 · Sin color en la cuenta.** Lo que cambia en el paso va en tinta y lo demás en gris claro #AEB6C3 (solo la cuenta
  de antes completa: B2). Se acabaron los colores de bloque (las reglas viejas 356, 372, 159 y 41.12). Excepciones: la raya
  de lo que se cancela (C19), el zigzag (C20) y los signos en rojo y verde de ARI-03, que son el tema de esa lección (Chris,
  15-dic).
  ↳ Vale en: web y slide · Revisión: `color-en-cuenta-web.cjs` (rojo, en `compila-web`: el color que pinta el navegador en
  cada cuenta, también el que pone el estilo) y `color-en-cuenta.cjs` (rojo, dentro de `compila-web` y `compila-slide`, desde el
  15-dic) y `foco-del-paso` (rojo: negrita fuera del resultado) · Origen: G.2.
- **C18 · La negrita, solo en el resultado.** El resultado final del ejemplo (el recuadro verde) y el resultado que cierra
  cada explicación («= 2,315.25», «C = 1,000»; Chris, 15-dic): uno por explicación. Ni la pieza que se opera, ni el paso,
  ni el planteamiento, ni un número suelto.
  ↳ Revisión: `feedback.cjs` «negrita» (amarillo) y `foco-del-paso` · Origen: G.2.
- **C19 · Lo que se cancela** lleva una raya fina en gris oscuro solo sobre el número. ↳ Origen: 5-dic.
- **C20 · El zigzag** de la división de fracciones: el camino del numerador en azul y el del denominador en ámbar; es el
  único color permitido en una cuenta, porque es el tema. ↳ Origen: H21.

### Cómo se escribe la matemática
- **C21 · Multiplicar con paréntesis:** `2(3)(5)`, sin «·» ni «×» (salvo donde el signo es el tema).
- **C22 · Dividir con fracción** (`\dfrac`); «÷» solo en la división en columna o donde el signo es el tema (orden de
  operaciones, división de fracciones, notación científica). El «÷» de arriba y abajo al simplificar una fracción (C8) sí va.
  ↳ Revisión: `feedback.cjs` «division» (amarillo; no marca el «÷» dentro de una fracción).
- **C23 · Números:** punto decimal, coma de miles y el menos «−».
- **C24 · Fracciones:** en una cuenta, con `\dfrac`; en una oración, en palabras («un medio») o como fórmula (`\tfrac`), nunca
  «1/2». Los exponentes (`x^{3/2}`) sí llevan diagonal.
  ↳ Revisión: `feedback.cjs` «fraccion» (rojo).
- **C25 · Raíz con índice:** `{}^{3}\!\sqrt{…}` con un solo `\!`. **El ±:** `\pm` normal (lo acomoda el motor). ↳ Origen: D.5, D.6.
- **C26 · El resultado con medida:** la cuenta sin unidad; el resultado exacto y luego «≈» con su unidad; si el problema no
  dice, a dos decimales. Al pasar π (o una raíz) a decimal, primero el renglón con el valor puesto y después la cuenta
  (C3); π vale lo que diga el problema y, si no dice, 3.1416.
  **Un decimal largo en medio de una cuenta (Chris, 15-dic, ARI-23):** se escribe exacto para que el resultado no cambie,
  y Coli lo lee redondeado a tres decimales («más o menos uno punto uno cinco ocho»). ↳ Revisión: a mano (revisión profunda).
  ↳ Origen: 5-dic; el paso de π, Chris 13-dic (GEO-21: «debió haber cambiado 18 (3.1416) en un paso intermedio»).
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
  ↳ Revisión: `linea-del-ejemplo.cjs` (rojo, en `compila-web`): la línea toca cada punto, y dos ejemplos seguidos sin
  partes salen en rojo.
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
  ↳ Vale en: web, slide y Coli, en todas las áreas y en cualquier materia nueva · Lo aplica: quien escribe la pantalla y
  quien escribe el guion · Revisión: `formulas-primero.cjs` (amarillo, criba: el caso se confirma a mano), también en
  `feedback.cjs --todo` · Origen: Chris 13-dic, GEO-21 («primero se muestran las fórmulas, se identifican los datos y lo
  demás se calcula sobre los datos y las fórmulas»).
- **C32 · El piso de la cuenta en la web, con una excepción (Chris, 15-dic).** Ninguna cuenta de la web se pinta con letra
  de menos de 24,3 px, ni en pantalla ancha (1366) ni en el celular (380); si no cabe, se parte por el «=» o se reacomoda,
  nunca se encoge. **Excepción (Chris, 15-dic: «es la forma que el alumno ve en el examen»):** la distancia entre dos
  puntos, \(d = \sqrt{(x_2 - x_1)^2 + (y_2 - y_1)^2}\), y la longitud de la tangente,
  \(t^2 = x_1^2 + y_1^2 + Dx_1 + Ey_1 + F\), en la lámina con fórmula de GAN-02, GAN-09, GAN-16 y GAN-20, se escriben
  enteras aunque en el celular queden bajo el piso. Solo ellas: cualquier otro renglón bajo el piso sigue en rojo.
  ↳ Vale en: web · Revisión: «El piso de la cuenta» de `tools/revision` en cantu-lessons (rojo); la excepción la aplica
  `geometria-analitica/herramientas/gan/excepciones.py` de metodo-cantu-uanl al traer el informe (PR 89) · Origen: la
  349; la excepción, Chris 15-dic. Cómo se parte o se reacomoda sin decidirlo lección por lección: C33 (y el punto 6 de la
  sección 12).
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
  ↳ Vale en: web · Lo aplica: la hoja de la casa (`tools/revision/lib/hoja-de-la-casa/casa.js` en cantu-lessons), que se
  agrega a cada página al compilar. La cuenta partida sigue diciendo por dentro su LaTeX de siempre, porque Coli halla cada
  renglón por él · Revisión: V8 de `candado/estandares.cjs`, a 390 px y con todas las tarjetas abiertas, y R5 de
  `revisa-dibujado.cjs` (Coli halla la cuenta partida), las dos en rojo dentro del candado · Origen: Chris 17-dic, piloto con el bloque de cuentas (de 187 cuentas que no cabían en el
  celular quedaron 22, en 20 lecciones, anotadas en la línea base para partirse en el borrador).
- **C34 · El aire entre renglones, de tinta a tinta (Chris, 17-dic: «el espaciado entre líneas se calcula entre el final de
  lo que se gastó en la línea y el inicio del tope de la siguiente… los pasos que usan fracciones, o fracciones entre
  fracciones, consumen más altura… se ven amontonadas»).** En una pila de renglones (el despeje con la operación al margen,
  una cuenta de varios renglones), el aire se mide de lo más bajo que se ve en un renglón a lo más alto que se ve en el
  siguiente: letras, rayas de fracción y raíces. Entre dos renglones con fracciones va el mismo aire que entre dos
  renglones sencillos de la misma pila, nunca menos (0,85 em en el despeje y 0,7 em en una cuenta de KaTeX, como mínimo).
  Escalones: 1 · el aire alcanza: no se toca; 2 · falta: se agrega lo que falta en ese renglón, nunca se quita. Lo
  transparente (un `\phantom`) no cuenta como tinta. Vale igual en todas las lecciones; nunca una excepción de una sola.
  ↳ Vale en: web (la slide del motor ya pone el mismo aire entre renglones, S8 a S11) · Lo aplica: la hoja de la casa
  (`casa.js`, sección 4, en cantu-lessons) · Revisión: V10 de `candado/estandares.cjs`, en la computadora y en el celular
  con todas las tarjetas abiertas, en rojo dentro del candado; trampas `aire-de-tinta-a-tinta` (ALG-65) y
  `aire-en-cuentas-de-varios-renglones` (FUN-10) · Origen: Chris 17-dic, ALG-65 (127 pilas amontonadas en 65 lecciones).
---

## 4. El ejemplo guiado

- **E1 · Va al final de la lección,** con el modelo de tarjeta de B1.
- **E2 · La tarjeta del problema es una sola para todas las áreas:** título = el tema; la instrucción corta (S6); si el problema usa
  fórmulas, arriba de los datos van «La fórmula» o «Las fórmulas» (C31); los datos en una losa gris «Los datos», uno por
  renglón, «dato: valor», sin negritas (si el problema usa fórmulas, cada medida es su propio dato y lleva su letra,
  «Base: b = 12», y los pasos siguen C31: sustitución con su letra y sin comentario); la figura si la hay. Con figura: el problema a lo
  largo arriba con la pregunta en negritas (único texto en negrita fuera del resultado), y abajo los datos a la izquierda y
  la figura a la derecha. En la web, la tarjeta entra en lugar del enunciado suelto.
  ↳ Vale en: web y slide · Origen: G.6.
- **E3 · El paso 0 solo trae el problema y la pregunta (Chris, 13-dic).** No explica el primer movimiento ni anuncia lo que
  todavía no se resuelve: eso va en la tarjeta donde se hace.
  - Mal (ARI-16): paso 0 con «Se empieza por el numerador».
  ↳ Vale en: web y slide · Revisión: `feedback.cjs` «paso0» (amarillo) · Origen: decisión 2 del 13-dic (retira esa parte de
  la D.12 y de la D8 de densidad).
- **E4 · Título de cada paso: de 2 a 5 palabras, en infinitivo,** y nombra lo que se va a hacer con la cuenta de esa tarjeta
  (B1).
  - Bien: «Igualar los denominadores» sobre ¾ − ½. Mal: «Resolver el numerador» (no dice qué se hace).
  ↳ Origen: G.4, decisión 1 del 13-dic.
- **E5 · Sin descripción del paso.** En un problema con fórmulas, solo el «Si…» de «Comprobar» (C31, Chris 15-dic). En los demás, solo si el paso no se entiende sin ella, un comentario de 6 palabras o menos que no
  repita la fórmula (en la slide, la nota del paso: S7). El de «Comprobar» empieza con «Si…» (C11).
  ↳ Origen: A.2 y G.4 (la E.7, «un comentario en cada paso», ya no vale).
- **E6 · En la web, columnas 61/39** en escritorio: la fórmula a la izquierda y el comentario a la derecha, cuando lo hay
  (E5); en un problema con fórmulas no hay comentario. ↳ Origen: E.7.
- **E7 · Un cambio por paso** y un solo «=» por renglón; si un renglón tendría dos, va un paso extra.
  ↳ Revisión: `un-igual-por-renglon` (D10 de densidad) · Origen: G.4, D.15.
- **E8 · «Comprobar» es paso propio en todas las áreas:** se sustituye el resultado en el problema; no se repite la cuenta.
  En Cálculo, se deriva lo que se integró.
- **E9 · El resultado, solo y en su forma más simple:** un paso «Resultado» con solo el valor final, en negrita, en el
  recuadro verde. En un problema con texto, abajo una nota verde sin etiqueta que responde con sus unidades («Quedan $32.»).
  En los problemas con fórmulas (C31), el «Resultado» y su frase van en la misma orilla que los pasos, no centrados aparte.
  ↳ Revisión: `resultado-simple` (D11 de densidad) · Origen: D.16, D.17.
- **E10 · La slide sale de la web:** los mismos renglones, el mismo modelo de tarjeta (B1) y el mismo error común. Puede
  partir un paso en dos tarjetas, nunca saltarse un renglón ni cambiar un número.
  ↳ Revisión: `slide-igual-web.cjs` (rojo, dentro de `compila-web` y `compila-slide`): cada renglón de cuenta del ejemplo
  guiado de la web se busca en su slide; las notas de un paso (S7) y los datos sueltos («b = 12») no cuentan. Las faltas
  que ya había el 15-dic (86 lecciones, casi todas un renglón de en medio de una cadena o la simplificación «(8÷4)/(20÷4)»)
  están en `slide-igual-web.pendientes.json` y salen en amarillo hasta arreglarse; `web-slide` (amarillo) sigue para los
  números sueltos · Origen: G.5, 15-dic.

---

## 5. Errores comunes, notas y «Para saber más»

- **N1 · Pocos y que aporten mucho.** Lo que es relleno se quita, con sus pasos de Coli. ↳ Origen: A.4.
- **N2 · Error común:** ocasional y corto, una frase y su cuenta, en «Incorrecto» y «Correcto». Solo si es muy común, afecta
  mucho y se explica claro en poco espacio; como mucho uno por lección. En el ejemplo guiado, solo si es el error típico de
  ese ejercicio y la lección no tiene otro. Si es complicado o ambiguo, se quita.
  ↳ Origen: A.4, Chris 8-dic.
- **N3 · Nota:** corta y solo si aporta mucho; si queda tantito ambigua o repite la explicación, se quita. ↳ Origen: A.4, D.12.
- **N4 · «Para saber más»:** solo en la web, cerrado, al final de una sección; unas 120 palabras como tope, y la sección se
  entiende sin abrirlo. ↳ Origen: A.4.

---

## 6. Las slides

La slide es la diapositiva de clase, para el maestro, y sale de la web (E10). Lo que no se dice aquí, vale igual que en la
web (secciones 2 a 5).

### Las tarjetas fijas
- **S1 · Índice «En esta lección veremos»** después de la portada: de 3 a 7 temas de 3 a 7 palabras, sin fórmulas, con el
  número grande en azul y una raya fina entre temas; el último, «Un ejemplo completo, paso a paso».
  ↳ Lo aplica: `slide-formatos.cjs` (nunca a mano) · Origen: D.2.
- **S2 · Slide del problema (P1)** antes de cada problema directo o del ejemplo: título = el tema; sin subtítulo; la
  instrucción en una línea y el problema grande en el panel gris; sin la etiqueta «El problema». La pregunta va aquí, no en
  el paso 0. La frase de entrada de la sección (T9) va en esta tarjeta, sin etiqueta.
  ↳ Lo aplica: `slide-formatos.cjs` (etiqueta `problema-p1`) · Origen: D.3, D.12, G.6 (la D.3 pedía subtítulo «Problema N
  de M»; desde la D.12 va sin subtítulo).
- **S3 · Problemas razonados** (enunciado con datos y pregunta): la tarjeta de E2 (`problema-slide`), sin P1. La P1 de S2
  es solo para el problema directo (una cuenta sin enunciado); si el ejemplo tiene enunciado, manda S3 (15-dic, ARI-23).
  ↳ Revisión: `slide-problema.cjs` (rojo, en `compila-slide`): una P1 con pregunta o con más de 12 palabras de prosa.
- **S4 · No resolver dos veces:** una slide que ya resuelve el ejemplo va después del paso a paso, como cierre.
  ↳ Revisión: `slide-problema.cjs` (rojo, en `compila-slide`): una slide del mismo tema, antes de su paso a paso, que ya
  trae el renglón del «Resultado» · Origen: D.7.
- **S5 · El paso a paso de la slide** sigue B1 y E4 a E9: la tarjeta muestra lo que hay que hacer, su título lo nombra y la
  siguiente muestra el resultado.

### La instrucción y las notas
- **S6 · La instrucción corta:** un verbo y, como mucho, lo que se busca («Simplifica», «Resuelve para x»); letras sueltas o
  una expresión de 7 símbolos o menos. Los datos y toda expresión larga van en el área gris; lo que ya está ahí no se repite.
  ↳ Revisión: `instruccion-corta.cjs` (y `slide-formatos.cjs` no la escribe si falla) · Origen: D.11.
- **S7 · Notas en la slide solo si ayudan.** Una nota entre muchos números no se alcanza a leer: se quita o se reescribe en
  una frase. Nota de un paso del ejemplo: solo si sin ella no se entiende, 8 palabras o menos, en la mitad de los pasos como
  mucho (en la web, 6: E5).
  ↳ Revisión: `notas-del-ejemplo` (amarillo) · Origen: D.4, D.12 (la ronda 2 de slides gana a la G.4 en la slide).

### Densidad y letra (detalle y medidas en `REGLAS-DE-DENSIDAD-SLIDE.md`)
- **S8 · Letra:** cuerpo 35,2 px; niveles 29,3 · 35,2 · 42,2 · 50,7, tres como mucho por slide. Mínimo 28 px en un renglón
  y 20 px en lo que va arriba o abajo de otro símbolo. La letra nunca se encoge para que algo quepa.
  ↳ Revisión: `letra` (rojo) · Origen: decisión 10 del 5-dic, D.13.
- **S9 · Ni amontonada ni vacía:** una tarjeta, 40 palabras de prosa o menos; un renglón de prosa, 70 caracteres o menos; el
  subtítulo, un renglón; 65 palabras por slide como mucho; entre dos bloques de una tarjeta, 0,9 em o más.
  ↳ Revisión: `den-tarjeta`, `den-renglon`, `den-subtitulo`, `den-aire` (todas en amarillo) · Origen: D.13.
- **S10 · El aire se reparte en orden:** si la tarjeta va apretada y hay lugar, primero más hueco entre renglones (hasta 1,6
  em), luego más relleno; si no alcanza, la slide se parte. Cuando se quita algo, se devuelve el aire.
- **S11 · Renglones apilados de una cuenta, 1 em entre ellos.** ↳ Lo aplica: `slide-formatos.cjs` · Origen: D.8.
- **S12 · Cada renglón dice solo lo nuevo;** la frase que se repite va una vez.
  ↳ Revisión: el revisor de la slide (sección 11). Una revisión automática daba 93 avisos en 68 lecciones, casi todos el
  enunciado repetido a propósito, así que no se usa · Origen: D2 de densidad.
- **S13 · Sin color en la cuenta** (C17), igual que en la web. ↳ Revisión: `color-en-cuenta.cjs` (rojo, en `compila-slide`).
- **S5 y S10 no tienen revisión automática:** las ve el revisor de la slide de la sección 11.

### Publicar
- **S14 · Se compila solo lo que cambió** (`compila-slide.cjs` con su huella); las vueltas grandes, de 3 en 3. ↳ Origen: D.9.
  Una slide en rojo no se publica y la de antes se queda en la plataforma sin aviso: por eso cada vuelta grande deja la
  lista de las que salieron en rojo, y esa lista entra a los pendientes de la línea (15-dic).
- **S15 · La galería marca «Cambió»** cada slide nueva o distinta, que entra a «Por votar» hasta que Chris la vota. ↳ Origen: D.10.
- **S16 · Los votos de Chris son la referencia** donde se repite la misma pregunta; si una regla de este documento contradice
  un voto, gana la regla. ↳ Origen: E.6.

---

## 7. Coli: el guion de «Explícame» y su voz

### Qué señala y qué dice
- **K1 · Narra lo que hay que hacer donde se va a hacer (Chris, 13-dic).** En cada tarjeta o renglón, Coli dice qué se va a
  hacer con lo que se ve; al avanzar, ya se ve hecho y Coli arranca desde ese resultado. Nunca explica en una tarjeta lo que
  se hizo para llegar a ella, ni anuncia en el planteamiento lo que aún no se resuelve.
  - Bien: en ¾ − ½, «Para restar, el medio se pasa a cuartos»; en ¾ − 2/4, «Ya con el mismo denominador, se restan los
    numeradores».
  - Mal: en ¾ − 2/4, «Para restar, el medio se pasa a cuartos».
  ↳ Vale en: ejemplo guiado y todo procedimiento · Lo aplica: quien escribe el guion · Revisión: `narra-antes.cjs`
  (amarillo) y `senala-paso.cjs` (rojo) · Origen: H23 y H16 (dicen lo mismo; la B.7 y la F.8f, que pedían explicar cada
  paso sobre su fórmula, quedan sin efecto).
- **K2 · Lo que señala es lo que lee: tal cual, y después comentario.** Coli resalta un renglón y primero lo lee palabra por
  palabra; después, solo si aporta, un comentario corto. Si hay que decirlo distinto, se corrige la pantalla. Las siglas,
  los símbolos y las cifras se leen como se dicen en voz alta (K18): «MCM» en pantalla se lee «mínimo común múltiplo».
  ↳ Revisión: `lee-igual.cjs` · Origen: B.7, B.17, F.5.
- **K3 · Lo que Coli lee va dentro de lo resaltado.** En un paso con `trozo`, todo lo que dice de la fórmula está en el
  pedazo resaltado, porque lo demás está en gris (B2).
  ↳ Revisión: `trozo-lee.cjs` (amarillo) · Origen: H15, H24.
- **K4 · Sigue el orden de la página.** Al entrar a una parte: resalta el título y lo lee, luego la frase de entrada, luego la
  segunda línea; anuncia cada subtítulo de tarjeta antes de explicarla y narra cada ejemplo. Nunca se salta un renglón.
  ↳ Revisión: `pasos.cjs` (rojo) · Origen: F.6, 8-dic.
- **K5 · Explica cada cuenta del procedimiento** en su propio paso y señala el renglón de esa cuenta, no el título.
  ↳ Revisión: `pasos.cjs` y `senala-gris.cjs` (rojo), `solo-lee.cjs` · Origen: H2, H22.
- **K6 · Cada paso hace su acción y se une al anterior** con un conector natural («Con eso…», «Luego…», «Ya con…», «Para…»),
  sin repetir el mismo paso tras paso; dice primero la acción del renglón y después lo que queda.
  ↳ Revisión: a mano · Origen: H19 (sus ejemplos con «Ahora» chocan con K16: «Ahora» no se usa como conector).
- **K7 · El título del paso no se lee como etiqueta** («Juntar las be: …»). ↳ Revisión: `etiqueta-paso.cjs` (rojo) · Origen: H17.
- **K8 · Nunca dice solo un número:** dice qué es («be igual a cuatro»). ↳ Revisión: `pasos.cjs` · Origen: H1.
- **K9 · El resultado de una cuenta se une con «da» o con un conector,** nunca con una coma ni pegado a una letra («da be»);
  si el resultado es una fracción que se reduce, primero la fracción y luego lo que vale.
  ↳ Revisión: `pasos.cjs` con `cuenta-sin-da.cjs` (aviso) · Origen: H11, H13, H21. Nunca se corrige en masa con un programa.
- **K10 · Sus palabras siguen a cómo está escrita la cuenta** en ese momento (con «( … ) ÷ ( … )» ya no dice «el numerador»).
  ↳ Origen: H25.
- **K11 · Una inversión nunca pasa sin aviso:** Coli dice que la fracción se voltea y que la división se vuelve
  multiplicación. ↳ Origen: H21.
- **K34 · Toda transformación dice para qué se hace.** Cuando Coli multiplica o divide arriba y abajo, convierte o pasa algo
  a otra forma, dice en el mismo paso qué se busca con eso; no basta con decir por cuánto se multiplica.
  - Bien: «Para igualar denominadores, cada una se multiplica arriba y abajo por el denominador de la otra: el cuarto, por
    seis, y el sexto, por cuatro»; «Para tener doce abajo, el cuarto se multiplica por tres arriba y abajo, y el sexto, por
    dos».
  - Mal: «El cuarto va por seis arriba y abajo, y el sexto, por cuatro».
  - Si la pantalla trae dos caminos, el paso que abre el segundo dice que cambia la estrategia.
  ↳ Vale en: Coli, en explicaciones, ejemplos y ejemplo guiado · Lo aplica: quien escribe el guion · Revisión: a mano · Origen:
  Chris 13-dic, ARI-16 («no explica por qué se multiplica»).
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
  ↳ Vale en: Coli, en todas las áreas (sobre todo Geometría) · Lo aplica: quien escribe el guion, y el presentador, que
  vuelve renglón cada figura · Revisión: `extrae-renglones.cjs` lista las figuras de cada lección y los renglones que las
  tocan · Origen: Chris 13-dic, ARI-16 («Coli se salta explicar la figura… se volverá más evidente en geometría»).
- **K12 · Lo que Coli dice está en pantalla;** no agrega advertencias, ejemplos, números ni trucos que no estén ahí.
  ↳ Revisión: `reglas.cjs` (trozos) · Origen: 9-dic, B.14.
- **K13 · El paso a paso cierra con el resultado final.** ↳ Origen: F.8c.
- **K14 · Sin datos del sistema:** nada de ids, «S2.3», «ARI-02», «bloque» ni «en esta tarjeta».

### Cómo habla
- **K15 · Apertura directa:** nada de «En esta parte…», «Vamos a…», «Ahora vas a…»; no se repite la misma entrada en todas
  las partes. ↳ Revisión: `reglas.cjs` (rojo) · Origen: B.8.
- **K16 · Sin muletillas:** «Ojo» una vez por lección como mucho; nunca «Aquí», «Ahora», «Fíjate», «O sea», «Mira», «La
  clave», «El truco», «Vamos a» al arrancar una frase. No se cambia una muletilla por otra.
  ↳ Revisión: `reglas.cjs` (rojo) · Origen: B.9.
- **K17 · Tono plano y explicativo, ritmo ágil;** sin preguntas retóricas; emoción solo para felicitar; el error común con
  tono tranquilo («Un error común es…; lo correcto es…»). ↳ Origen: B.10 a B.12, B.14.
- **K18 · De «tú», español mexicano,** sin «¡Hola!» ni «Soy Coli». Todo como se dice en voz alta: sin símbolos ni cifras,
  y sin siglas: en voz se dice el término completo, aunque la pantalla lleve la sigla.
  - Bien: pantalla «Buscar el mcm», Coli «…el mínimo común múltiplo». Mal: «el mcm» o «el eme ce eme».
  - Una sigla entre paréntesis después de su nombre («mínimo común múltiplo (mcm)») no se lee.
  ↳ Revisión: `pasos.cjs` (cifras y símbolos); `reglas.cjs` (aviso «sigla») y `lee-igual.cjs` (leen «mcm» y «mcd» como el
  término completo) · Origen: Chris 13-dic, ARI-16 («El mcm de cuatro y seis…» → «El mínimo común múltiplo…»).
- **K19 · La duración de hoy es la base:** una parte no crece más de 15 % salvo por un paso que faltaba (de procedimiento,
  de figura K35 o de fórmula C31), y nunca pasa de 1,800 letras narradas (unos 2 minutos; la meta es 1,500). Si un paso
  que falta no cabe, se recorta otra cosa de la parte.
  ↳ Revisión: `reglas.cjs` (rojo desde 25 %) y `pasos.cjs` (rojo arriba de 1,800 letras) · Origen: B.6; el tope, la guía de
  revisión de la noche (`GUIA-REVISION-NOCHE.md`).

### Las etiquetas de voz
- **K20 · Pocas por paso (1 a 3),** donde cambia el ritmo: `[warm]` al abrir la parte; `[fast]` en lo mecánico; `[pause]` al
  terminar cada oración dentro de un paso; `[curious]` suave solo si se pide pensar; `[happy]` solo para felicitar.
  ↳ Lo aplica: quien escribe el guion y `pausa-entre-oraciones.cjs` · Origen: B.14, F.8g.
- **K21 · `[slow]` solo en la regla o la fórmula que hay que recordar,** nunca en el resultado de una cuenta ni después de un
  paso con `[fast]`. ↳ Revisión: `pasos.cjs` (rojo, «frenón») · Origen: H12 (la v2 de este documento decía «en el resultado»).
- **K22 · Nunca `[serious]`.** ↳ Revisión: `feedback.cjs` «serious» (rojo).
- **K23 · Un paso de menos de 60 letras no lleva `[fast]`,** ni en el guion ni al grabar. ↳ Revisión: `pasos.cjs` (rojo) y
  `mide-audio.cjs` · Origen: H18.
- **K24 · `t` es exactamente `dice` sin etiquetas.** ↳ Revisión: `pasos.cjs`.

### Grabar
- **K25 · La voz «Rápida mexicana»:** modelo `eleven_v4_turbo`, idioma `es`, estabilidad 0.65, una sola voz para todo. El
  programa que graba (el tutor de Moodle, `voz-probar.php` y `regrabar-pasos.mjs`) agrega `[mexican accent]` a todo paso y
  `[fast]` al inicio de los pasos de 60 letras o más que no empiezan ya con `[slow]` o `[fast]`. Esas dos no se escriben en
  `dice`. El ritmo sale de las etiquetas (el modelo no hace caso del ajuste de velocidad).
  ↳ Origen: 8-dic, H18. La H26 («sin `[fast]` al inicio») se retiró el 13-dic: la prueba con y sin la etiqueta sonó igual.
- **K26 · Cada tanda grabada pasa por transcripción automática** y se compara con `t`: una palabra que falta o sobra se
  regraba en ese paso. Después se mide el ritmo con `mide-audio.cjs` (±25 % contra la mediana de la lección).
  ↳ Lo aplica: quien graba la tanda · Origen: Chris 13-dic (ARI-16, «se brinca una palabra»), H14.
- **K27 · Cada paso es su propio audio** con su número fijo; se regraba solo el paso que cambió (`por-grabar.cjs`). Con
  errores de `pasos.cjs`, no se graba; se graba por tandas, con el sí de Chris.
  ↳ Origen: B.18.

### El guion por bloque («Pregúntale a Coli»)
- **K28 · Cada guion es autocontenido** (nunca «como vimos arriba»), de 2 a 5 frases por bloque; valen las reglas de tono y
  muletillas. ↳ Revisión: `guiones-bloque.cjs`.

### Lo que hace el presentador (no el guion)
- **K29 · Resaltar:** lo que Coli señala en negro normal, sin negritas; todo lo demás de la cuenta, también lo ya explicado,
  en gris claro #AEB6C3; lo invisible (`\phantom`) se queda invisible. ↳ `presentador.js` (`enfocaProc`, `atenua`) · Origen: H24.
- **K30 · El recuadro de Coli tiene aire** (14 px, 9 en una pieza pequeña) y no se encima a un número de sección. ↳ Origen: H4.
- **K31 · Al saltar de columna, lo señalado queda a la vista** (a un tercio de la pantalla). ↳ Origen: H6.
- **K32 · Pausas entre pasos:** 0,4 s en el mismo bloque y 1,2 s al cambiar de bloque o tras el resultado; el `[pause]` al
  final de un paso no cuenta. ↳ Origen: F.8g.
- **K33 · Cierre de cada parte:** «Cuando estés listo, pasamos al siguiente tema.» (o «…a la siguiente lección.»); el guion no
  lo repite. ↳ Origen: F.8i.

---

## 8. Los quizzes y su retroalimentación

### Matemáticas (manual v1.7, Chris 9-dic; antes v1.6, 27-nov)
- **Una sola operación por renglón y una sola cosa por paso, igual que en las lecciones (§3).** Entre un renglón y el
  siguiente hay una sola operación (`f(5) = 3(5) + 1`, `f(5) = 15 + 1`, `f(5) = 16`), y un paso lleva un solo verbo en
  negrita. Se retiró la v1.6, que pedía «una operación encadenada por renglón, con su resultado» y permitía dos verbos
  en un rótulo. La comprobación va después del Resultado final y empieza con una frase que dice qué se comprueba, con
  el resultado y terminada en dos puntos. Se mide con `cantu-quizzes-latex/PAA/herramientas/un-paso/un_paso.py
  revisar`, que también corre sola en cada PR del banco. Las 5,827 retros de mate se corrigieron el 9-dic.
- **La retro explica a detalle solo la respuesta correcta.** Los «Errores frecuentes» se retiraron.
- **El orden:** la línea de contexto (una o dos oraciones; la última dice qué vamos a hacer y termina en dos puntos);
  el planteamiento (el problema en símbolos, un dato por renglón); los pasos numerados; el Resultado final; y, si hay
  una corta y natural, la comprobación.
- **Cada paso:** un verbo del repertorio en negrita y lo que se hace. El porqué, si hace falta, entre paréntesis al final
  del rótulo, en 10 palabras o menos. **Sin notas.**
- **Dentro del bloque solo van fórmulas,** rótulos de una o dos palabras y conectores. Ninguna frase.
- **Resultado final:** paso propio y numerado, en recuadro, **igual letra por letra que la opción correcta.** Se
  enmarca el valor, no la operación. Sin frase de cierre en prosa.
- **La comprobación no repite los pasos:** si comprobar es rehacer la cuenta, sobra.
- **La negrita significa acción:** solo el verbo del rótulo y «Resultado final».
- **Tono:** primera del plural («Convertimos a fracción impropia:»). Nunca sobre la persona («te equivocaste») ni
  adjetivos de dificultad («como es obvio»).
- **Techo: 130 palabras.**
- **Escritura:** multiplicar con paréntesis, fracciones con `\dfrac`, sin `\div` ni «mod»; las mismas reglas de la
  sección 3.
- **Lo mecánico lo revisa** `retro.py verificar`.
- **Problemas con fórmulas (C31, Chris 13-dic):** en el planteamiento, la fórmula va antes de los datos. Vale para las
  retros nuevas y las que se corrijan; no hay vuelta en masa a las que ya están.

### Español (manual v1.8, Chris 27-nov)
- **Cuatro piezas, en orden:** Tipo de pregunta · Dónde lo dice el texto · Por qué (solo si hace falta) · Respuesta.
- **La cita lleva enlace a sus líneas** (`\lineas{5}{7}`), va sin comillas y con lo que contesta en negrita, en un solo
  renglón del pasaje.
- **Se retiró el «Descarte de las otras opciones».**
- **El tipo de pregunta se nombra con un sustantivo** («localizar un dato explícito»), nunca con una oración suelta.
- **La evidencia en Redacción** es aquello contra lo que se juzga la opción, no el sitio donde está escrita
  (`cantu-quizzes-latex/PAA/ANEXO-REDACCION-FORMATO.md`).
- **Atajos de superficie:** que la opción más larga no sea casi siempre la correcta, y que los marcadores absolutos
  («siempre», «solo», «todos») no vayan casi solo en los distractores.

### El banco
- **Una sola opción correcta,** comprobada con la cuenta (sympy o conteo) antes de entrar.
- **Quien revisa resuelve antes de mirar la clave.**
- **Cada quiz llega a tres intentos sin repetir preguntas:** al menos 3 veces su largo en preguntas que puede sacar
  (7-dic).
- **Una pregunta que solo enseñaba una sección que se quitó, sale del banco** y del Diagnóstico (8-dic).
- **Los finales de línea de cada archivo se respetan** tal cual estén (unos son LF y otros CRLF, a propósito).
- **Simulador, Diagnóstico, Aprende Libre, Cálculo y Geometría analítica** siguen en las versiones anteriores de la
  retro hasta que se sincronicen. Lo que se escriba nuevo ya sigue la v1.7 de mate (9-dic) y la v1.8 de español.

---

## 9. Lecciones de español (Línea C)

> **v3.1 · 13-dic · Chris aprobó** («sí a tus recomendaciones») que español tenga su propia sección, escrita igual que las
> de mate: cada regla con su clave (ESP-L1…), dónde vale, quién la aplica, cómo se revisa y de dónde salió. El «Origen» da
> el número de la regla en `cantu-espanol/docs/ESTRUCTURA-LECCION.md` (ESTR), que desde hoy es historial y es el número que
> todavía citan las revisiones. «La lección» es la web (`lecciones/ESP-xx/guion-web.html`); la diapositiva sale de ella.

### Las bases
- **ESP-L1 · Español tiene sus propias reglas de pantalla.** Las secciones 2 a 6 (pantalla de mate, cuentas, ejemplo guiado
  de tarjetas, errores comunes y slides de mate) **no valen** para español. Valen la sección 7 de Coli en lo que dice
  ESP-L34, la 10 (lo que ve el alumno) y la 11 (cómo se trabaja).
  ↳ Vale en: todo español · Origen: Chris, 13-dic (decisión 2 del reporte de reglas de español).
- **ESP-L2 · Letra de libro.** Lo que el alumno lee (títulos, prosa, pasajes) va en Literata; la letra de la interfaz queda
  para lo del margen: notas, rótulos, la pregunta del examen y «Trampa:». Una pregunta del examen dentro de una frase
  anotada también va en la letra de la interfaz (`.frase.frase-pq`; ESP-01, 17-dic). En la diapositiva manda el diseño «S2 · Mate en
  papel»: los títulos van en Roboto Slab y la idea que abre cada sección en Inter; los pasajes y las frases, en Literata.
  ↳ Vale en: lección y diapositiva · Lo aplica: `lecciones/_estilo/espanol.css` y `slide.css` · Revisión: a mano · Origen:
  identidad (Pato, 25-nov); la diapositiva, Chris 16-dic (decisión 15).
- **ESP-L3 · Las tres tintas.** Ámbar (marcatextos) para lo que se estudia o se marca, verde para la pista y lo correcto, rojo
  para la trampa y lo incorrecto. El texto, en tinta café. Sin azules: los rótulos («Por ejemplo», «Para contestarla») y la
  acción del paso, también en tinta café sobre papel (Chris, 16-dic, decisión 13).
  ↳ Vale en: lección y diapositiva · Lo aplica: `espanol.css` y `colores.css` (ninguna variante de color cambia el verde ni el
  rojo) · Revisión: a mano · Origen: identidad (25-nov); los rótulos y la acción, Chris 16-dic.
- **ESP-L4 · El gris es de lo descartado.** El círculo de la letra en «Por qué no las otras» va en gris, y en la prueba de
  «Cómo encontrar la respuesta» van en gris las opciones que no tienen sentido.
  ↳ Vale en: lección · Lo aplica: `espanol.css` · Revisión: a mano · Origen: ESTR 12 y 15 (Chris, 9-dic); manda sobre el «sin
  grises» de la identidad de noviembre (Chris, 13-dic).
- **ESP-L5 · La negrita marca la acción y la respuesta.** Va en la acción de cada paso, en la opción de la respuesta y de la
  prueba, y en las preguntas de una pregunta de dos partes. No es el resaltado de Coli: B2 y K29 son de las cuentas de mate y
  no valen aquí.
  ↳ Vale en: lección y diapositiva · Origen: ESTR 15, 17, 20 y 40; Chris, 13-dic (decisión 4).
- **ESP-L6 · Nada se tacha.** Lo que se quita en Elisión va con onda roja (`.sobra`), nunca con `<del>`. Única excepción: en el
  ejemplo paso a paso la opción descartada se tacha en su paso (`.pp-fuera`), porque el alumno ya leyó por qué.
  ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 10 y 28.

### La lección y sus secciones
- **ESP-L7 · La portada:** el título, una frase de qué vas a aprender y el mini índice «Aquí veremos» con los nombres de las
  secciones. Sin ejemplos ni índice grande. («Aquí veremos» no es la muletilla de T8: es el nombre del índice).
  ↳ Lo aplica: `direcciones.js` (pone el índice) · Revisión: a mano · Origen: ESTR 1 y 19.
- **ESP-L8 · Las secciones, en orden:** «Qué pregunta el examen», de una a tres de explicación (cada una con el tema en su
  título, nunca «Tema 1»), «Cómo encontrar la respuesta» y «Ejemplo paso a paso». Si el tema no tiene una prueba propia
  (ESP-14), «Cómo encontrar la respuesta» no va.
  ↳ Revisión: a mano · Origen: ESTR 2, 3, 23 y 25 (la 3 decía «cuatro» porque ESP-02 tiene una sola explicación).
- **ESP-L9 · Sin «Lo que te llevas»** y sin fondo propio en ninguna sección.
  ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 18 y 21.
- **ESP-L10 · Cada sección se entiende sola.** La idea abre la sección sin rótulo «La idea», escrita completa, y toda palabra
  técnica o ejemplo se presenta antes de usarse.
  - Bien: «Cuando el examen te pregunta por el significado de una palabra por su contexto, no te pregunta qué significa la
    palabra en general, sino qué significa en esa frase».
  - Mal: «El examen no pregunta qué significa una palabra, sino qué significa en esa frase».
  ↳ Revisión: `revisar-estructura.mjs` (el rótulo, rojo) y a mano · Origen: ESTR 4 y 16.
- **ESP-L11 · La primera frase nombra el tipo de pregunta.** Si llega de varias formas, van numeradas (`.dos-formas`).
  - Bien: «Las preguntas de elegir la mejor evidencia aparecen de dos formas en el examen».
  - Mal: «Hay dos formas…», «Este tipo de pregunta…».
  ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 39 y 24. (No vale T9 de mate.)
- **ESP-L12 · La prosa de cada sección cabe en 60 palabras,** sin frases repetidas entre la prosa y la respuesta.
  ↳ Revisión: `revisar-estructura.mjs` (rojo) y la plantilla las marca en rojo · Origen: ESTR 41.
- **ESP-L13 · Los rótulos son conectores** («Por ejemplo», «Para contestarla», «Respuesta», «Cuidado con las trampas», o
  «Cuidado con la trampa» si es una), no etiquetas, y se pegan a lo que introducen: 36 px arriba y 8 abajo. Ningún rótulo
  sin nada debajo.
  ↳ Lo aplica: `espanol.css` · Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 5 y 22; la trampa en singular, 16-dic.
- **ESP-L14 · De «tú» en toda la lección,** con el alumno como quien lee: «Lee qué te preguntan», «Busca la pista». (No vale
  T7 de mate.) ↳ Origen: ESTR 4, 26 y Chris, 13-dic (decisión 2).
- **ESP-L15 · Nada remite a lo que viene después** como si ya se hubiera visto: se dice «el ejemplo paso a paso», no «el
  ejemplo de arriba». ↳ Revisión: a mano · Origen: ESTR 27.
- **ESP-L16 · Un ejemplo se resuelve completo** antes de pasar a otro, y su pasaje trae la línea de la pista.
  ↳ Revisión: a mano · Origen: ESTR 6 y 8.

### La pregunta, sus opciones y la respuesta
- **ESP-L17 · La pregunta va aparte del pasaje,** en su bloque (`.pregunta-ex`): línea dorada al lado, «Pregunta» arriba y las
  opciones en lista. ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 7.
- **ESP-L18 · La letra de una opción va siempre en círculo:** con borde en la pregunta, verde relleno en la respuesta (la
  opción en negritas en su renglón y la explicación debajo) y gris en los descartes. Nunca «A,» en texto plano.
  ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 12.
- **ESP-L19 · «Respuesta» y «Por qué no las otras».** La respuesta dice qué línea da la pista y qué dice; debajo, un renglón
  por cada opción incorrecta con su porqué y «Trampa: …».
  ↳ Vale en: la lección (la retro de los quizzes de español no lleva descartes, sección 8) · Revisión: `revisar-estructura.mjs`
  · Origen: ESTR 6, 10, 13 y 24.
- **ESP-L20 · «Trampa: …» se lee fácil:** letra de la interfaz, cursiva, peso normal y un poco más chica, en su propio renglón.
  ↳ Lo aplica: `espanol.css` · Origen: ESTR 35.
- **ESP-L21 · «Cómo encontrar la respuesta» es la prueba del tema.** En vocabulario, cada una de las cuatro opciones en el
  lugar de la palabra (`ul.prueba`), con «Tiene sentido» / «No tiene sentido» y su porqué; en inferir, «¿qué líneas la
  sostienen?»; en elisión, leer sin el recorte; en generalización, «¿caben las demás debajo?»; en comparar, cada mitad en su
  texto. Las trampas, al final, bajo «Cuidado con las trampas»; en vocabulario no: cada trampa va pegada a su opción en la
  prueba («Trampa: …»). Nunca se prueba una palabra que la sección no presentó.
  ↳ Revisión: a mano · Origen: ESTR 15 y 25; vocabulario, Chris 16-dic (decisión 18).
- **ESP-L22 · Dos frases frente a frente, en tres niveles:** lo que se compara como rótulo pequeño arriba (`.par-tema` o
  `.par-et`), la frase como cita (`.par-cita`) y el veredicto con ícono (`.par-ver`) y su porqué debajo. Los íconos van en el
  primer renglón de su texto.
  ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 34 y 43.
- **ESP-L23 · Una pregunta de dos partes se lee en tres renglones:** «Pregunta 1», «Respuesta 1», «Pregunta 2»; las preguntas en
  negritas y la respuesta en verde. ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 40.
- **ESP-L24 · Números de línea sin cero a la izquierda** en las opciones y el texto («(9)», «Líneas 6-7»); los del margen de la
  lectura se quedan «01, 02…». ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 46.

### El ejemplo paso a paso
- **ESP-L25 · Escenario fijo en una columna:** arriba el pasaje con su altura completa (sin scroll propio), debajo la pregunta
  con sus opciones en 2 × 2 (una columna en el celular) y al final la franja del paso. Cada paso solo cambia marcas (pregunta,
  líneas, pista, descartada, correcta); la página nunca se mueve sola y nada va fijo.
  ↳ Lo aplica: `interaccion.js` · Revisión: `revisar-pasoapaso.mjs` P1–P3 y `revisar-margenes.mjs` M4 (rojo) · Origen: ESTR 17.
- **ESP-L26 · Cada paso dice lo que hay que hacer y lo marca en ese mismo paso.** El orden es siempre: «Esta es una pregunta
  de …» (sin marcar nada), «Lee qué te preguntan», «Busca la pista» (o «Así se decide»), una opción descartada por paso con
  su trampa, y «Queda la …», que es la respuesta. Cada paso que cita una línea la señala; si la figura es una tabla, la fila
  lleva `data-n` («2023») y el paso la señala igual con `data-pp-lineas` (ESP-15, 17-dic). Es K1 dicho para español: Coli dice
  la acción mientras la franja la muestra (Chris, 13-dic, decisión 3).
  - Bien: «Descarta la A. Prueba lo contrario: que rehacerlo sí hace falta. Trampa: invertir la dirección.», y la A se tacha.
  - Mal: un paso «Busca la pista» sin la pista subrayada, o uno que la subraya y habla de otra cosa.
  ↳ Lo aplica: quien escribe la lección · Revisión: `revisar-pasoapaso.mjs` P1 y `revisar-estructura.mjs` (rojo) ·
  Origen: ESTR 26 y 33.
- **ESP-L27 · Sin párrafo de entrada y sin instrucciones:** después del título va directo el pasaje; ningún paso habla de
  flechas, botones o clics, y no hay paso 0 de uso. ↳ Revisión: `revisar-estructura.mjs` (rojo) · Origen: ESTR 30 y 32.
- **ESP-L28 · Márgenes y tarjeta.** La lección va en la tarjeta del ancho de mate (1120 px por fuera en la compu); el pasaje,
  la pregunta y la franja empiezan y terminan donde el título y el texto; la raya dorada de la pregunta cae en la raya de los
  números del pasaje; cada renglón numerado cabe en uno solo en la compu; la línea dorada de avance va de orilla a orilla.
  ↳ Lo aplica: `capitulos.css` e `interaccion.css` · Revisión: `revisar-margenes.mjs` M1–M3 y M7 (rojo) · Origen: ESTR 29 y
  36; manda sobre el «sin tarjetas» de la identidad de noviembre (Chris, 13-dic).
- **ESP-L29 · Se ve entero en una pantalla** de 1366 × 768 y de 1920 × 1080 dentro del dashboard: pasaje con interlineado 1.6,
  opciones en 2 × 2 con aire, franja baja. Al abrir, nada resaltado; la pregunta resaltada deja 10 px arriba y abajo.
  ↳ Revisión: `revisar-margenes.mjs` M5 y M6 (rojo) · Origen: ESTR 31 y 33.
- **ESP-L30 · El texto del paso va en la franja,** sin caja, sin rótulo ni título repetido: la acción en negritas y tinta
  café, y en el mismo renglón su porqué; la trampa, debajo. (La acción sola arriba no cabe: con ella, 6 lecciones ya no
  entran en 1366 × 768). Se queda la franja (P1); la nota (P2) y la barra (P3) siguen en el menú «Diseño» solo como prueba,
  y salen cuando alguien toque ese código. ↳ Lo aplica: `interaccion.js` y `.css` · Revisión: `revisar-pasoapaso.mjs` P7 ·
  Origen: ESTR 17; la elección quedó en la franja (reporte del 13-dic); la acción en el mismo renglón que su porqué, Chris
  16-dic (decisión 17).
- **ESP-L31 · Los estados no se rompen:** la bocinita no cambia el paso; cuando Coli explica la parte, la lista no se despliega
  y la franja sigue a Coli; al terminar vuelve el paso donde iba el alumno; al recargar, vuelve al paso 1.
  ↳ Lo aplica: `interaccion.js` y `presentador.js` (evento `pp-coli`, repo del dashboard) · Revisión: `revisar-pasoapaso.mjs`
  P4–P8 (rojo), antes de fusionar cualquier cambio a `interaccion.js` · Origen: ESTR 17 (10 y 11-dic).
- **ESP-L32 · «Escuchar la lectura»:** junto al pasaje va la bocinita que lee los renglones uno por uno y marca el que va
  leyendo; en el dashboard la lee Coli en vivo, fuera, la voz del navegador. No es un paso de Coli ni sale en la diapositiva.
  ↳ Lo aplica: `interaccion.js` · Revisión: `revisar-estructura.mjs` · Origen: ESTR 44.

### La diapositiva
- **ESP-L33 · La diapositiva sale de la web, nunca a mano:** `python3 tools/slides_desde_web.py [ESP-xx]`, con las mismas
  secciones, texto y orden; el pasaje (o la figura) y su pregunta lado a lado; el ejemplo paso a paso en una sola escena que
  avanza con →. Diseño «S2 · Mate en papel». Sin punto y coma en el texto.
  ↳ Lo aplica: `slides_desde_web.py` (se detiene con un punto y coma) · Origen: ESTR 37.

### Coli en español
- **ESP-L34 · Qué reglas de Coli de la sección 7 valen.** Valen K1, K2, K4, K6, K12 a K15, K17, K18, K20 a K24, K32 y K33; K16
  vale, menos el «Queda la …» del último paso, que es su renglón y Coli lo lee tal cual (K2). No valen las de cuentas y
  fórmulas (K3, K5, K7 a K11, K29 a K31). K25 a K27 valen cuando se grabe (ESP-L39).
  ↳ Origen: Chris, 13-dic (decisión 2).
- **ESP-L35 · Sigue el orden de la sección:** lee la idea, dice cada conector al llegar a su parte, lee la pregunta con sus
  opciones y explica la respuesta señalando la línea de la pista. No agrega rótulos que no están en pantalla. No lee el
  índice «Aquí veremos» de la portada: cada parte empieza con el título de su sección.
  ↳ Lo aplica: quien escribe el guion · Revisión: a mano y `revisar-coli.mjs` R15 (el índice y el título) · Origen: ESTR 11
  y 42; el índice, Chris 16-dic (decisión 20).
- **ESP-L36 · En el ejemplo paso a paso no lee la lectura:** un paso la señala completa (`"toda": true`), dice de qué trata
  y pide leerla; con dos lecturas, un paso así por cada una. Después señala solo las líneas que deciden.
  ↳ Revisión: `revisar-estructura.mjs` · Origen: ESTR 44; dos lecturas, Chris 16-dic (decisión 19).
- **ESP-L37 · El recuadro de Coli queda dentro de su renglón** de la lectura, sin pasar al de arriba ni al de abajo.
  ↳ Lo aplica: `presentador.js` (repo del dashboard) · Revisión: a mano · Origen: ESTR 45.
- **ESP-L38 · El guion vive en `cantu-espanol/coli/guiones/ESP-xx.json`,** sobre la lección de siempre: cada paso con `id`
  fijo, `dice` con etiquetas, `t` y `ver` (el renglón que señala; `vez` si se repite). Si la lección cambia, el guion se
  reescribe en el mismo cambio. Lo mete al prototipo `metodo-cantu-dashboard/prototipo-unico/armar.mjs`.
  ↳ Origen: `coli/LEEME.md` (9 y 10-dic). `coli/ESP-06.html` es la página vieja de referencia, ya no el modelo.
- **ESP-L39 · Sin voz grabada por ahora:** suena con la voz del navegador, o Coli en vivo dentro del dashboard. Grabar se
  consulta antes con Chris, con el gasto estimado. ↳ Origen: ESTR 44 y `coli/LEEME.md`.
- **ESP-L40 · Lo que Coli señala está en la lección y lo que dice es lo que se ve.**
  ↳ Revisión: `revisar-coli.mjs` R1 (rojo: cada `ver` existe en su lección) y a mano en el dashboard · Origen: ESTR 42.
- **ESP-L41 · `t` es `dice` sin etiquetas** (K24). ↳ Revisión: `revisar-coli.mjs` A1. Desde el 17-dic ningún paso avisa, y
  el candado no deja que vuelva.
- **ESP-L42 · Sin cifras ni símbolos en lo que dice** (K18): «líneas seis a siete». ↳ Revisión: `revisar-coli.mjs` R2 (rojo).
- **ESP-L43 · Sin muletillas al arrancar una frase** (K16). ↳ Revisión: `revisar-coli.mjs` A2. Desde el 17-dic ningún paso
  avisa, y el candado no deja que vuelva.
- **ESP-L44 · Nunca «PAA», «el Banco» ni «la retro»** frente al alumno: en la lección, la diapositiva y la voz; las notas
  internas (`.anot`) sí pueden. ↳ Revisión: `revisar-estructura.mjs` y `revisar-coli.mjs` R3 (rojo) · Origen: ESTR 38 y sección 10.

### Cómo se revisa
- **ESP-L45 · Una sola orden, el candado:** `node candado/candado.mjs` (en `cantu-espanol`; `herramientas/revisar-todo.mjs`
  es su atajo) corre `revisar-estructura`, `revisar-coli`, el estilo pegado, el generador de la slide, `revisar-margenes`,
  `revisar-pasoapaso` y `revisar-dibujado`, y sale en rojo si algo queda peor que en `candado/linea-base.json`. Lo que ya
  fallaba el 17-dic está anotado ahí y solo puede bajar (`--apretar`); subirla es solo con el sí de Chris. Cada corrección de
  Chris entra a `candado/errores-de-chris.json` con su trampa, una copia con el error metido que tiene que salir en rojo.
  Se corre antes de fusionar cualquier cambio a una lección, a un guion de Coli, a `lecciones/_estilo/` o al generador; el
  generador lo corre sobre cada slide que arma y el dashboard no publica español si sale en rojo. Una revisión nueva entra
  ahí el día que se crea. ↳ Origen: Chris, 17-dic (el candado de mate, llevado a español).
- **ESP-L46 · Una regla nueva de español se escribe aquí,** en su lugar y con su clave, no en `ESTRUCTURA-LECCION.md`.
- **ESP-L47 · Lo que no se parte al final del renglón:** «(línea 7)», el número de un enunciado y su frase («(5) Los
  domingos…») y una cuenta («40 × 0.25 = 10») van con espacio que no se corta, en la web y en la slide.
  ↳ Lo aplica: `herramientas/sin-corte.mjs` · Revisión: `revisar-estructura.mjs` ESP-L47 · Origen: revisión con Opus, 17-dic.
- **ESP-L48 · Lo dibujado se mide:** en la slide y en la web (1440 y 390 px), `revisar-dibujado.mjs` mide D1 letra achicada
  (zoom de la escena bajo 1.3), D2 se sale, D3 orilla (menos de 24 px), D4 texto de más (más de 80 palabras fuera de pasajes y
  opciones), D5 escena desaprovechada (menos del 35 % del alto), D6 contraste bajo 3:1, D7 letra chica (bajo 18 px en la
  slide y 11 px en la web), D8 azul y D9 letra de respaldo. Los topes viven en `candado/estandares.mjs`.
  ↳ Origen: Chris, 17-dic (los estándares medibles de mate, llevados a español).

---

## 10. Lo que ve el alumno

- **Nunca «PAA» frente al alumno (Chris, 8-dic y 10-dic).** Los alumnos no saben qué es el PAA: saben que es «el examen»
  de admisión de su universidad (UDEM o Tec, y después quizá otras). Se dice «así viene en el examen», nunca «así viene
  en el PAA»; o «el examen de admisión del Tec y la UDEM». Vale para lecciones de mate y de español, guiones y voz de
  Coli, quizzes, Moodle, el diagnóstico y la landing. Los nombres internos (carpetas, categorías de administrador, el
  nombre corto y el número de ID del curso, el campo `course` de un borrador) pueden seguir diciendo PAA.
- **El nivel medio del quiz es «Nivel examen»** (antes «Nivel PAA»): Fundamental, Nivel examen y Reto (10-dic).
- **Guardas (10-dic):** en `cantu-lessons`, `tools/revision/notas-cortas.mjs` y `voz-coli/herramientas/pasos.cjs`; en
  `metodo-cantu-dashboard`, `prototipo/p28-comun/herramientas/sin-paa.mjs` (el prototipo), `moodle/pruebas/sin-paa.mjs`
  (Moodle, el curso y el tutor) y `moodle/pruebas/pruebas.mjs`, que falla si una página del alumno en el sitio dice «PAA».
  El curso instalado se cambia en su lugar con `moodle/migracion/servidor/sin-paa.sh`.
- **Los guiones de mate no dicen «PAA» ni «sin calculadora»,** para que las grabaciones sirvan también en el curso de
  admisión UANL.
- **Sin palabras del sistema:** ni ids, ni «bloque», ni nombres de archivos.
- **Los estándares de diseño se miden en lo dibujado (Chris, 17-dic: espaciados, márgenes, combinación de color, exceso de
  texto, diapositiva mal aprovechada).** Ocho medidas sobre la página ya pintada, en rojo dentro del candado
  (`candado/estandares.cjs`): **V1** el motor achicó la letra a menos de 90 %; **V2** algo se sale de la lámina o la web se
  mueve de lado en el celular; **V3** texto a menos de 24 px de la orilla de la lámina; **V4** más de 80 palabras de prosa
  en una lámina; **V5** lo que hay ocupa menos de 35 % del alto de la lámina; **V6** contraste menor a 3:1 entre la letra y
  su fondo; **V7** letra de menos de 18 px en la slide o de 11 px en la web; **V8** una cuenta que no cabe en el celular
  (C33); **V9** el encabezado «Resultado» o una insignia de color perdió su letra blanca; **V10** renglones amontonados
  (C34); **V11** una raíz cuyo signo no llega a su raya. Se llaman V para no confundirlas con las D de densidad.
- **La forma común vive en la hoja de la casa (Chris, 17-dic: «corrijo algo en una lección y más adelante me vuelvo a
  topar el mismo error»).** Lo que vale para todas las lecciones se escribe una vez en
  `cantu-lessons/tools/revision/lib/hoja-de-la-casa/` y se agrega a cada página al compilar: la escalera de C33, la guarda
  del contraste, las raíces unidas y el aire de tinta a tinta de C34. Ninguna lección lleva un `<style>` nuevo; el candado lo marca en rojo.
- **La guarda del contraste (17-dic):** una letra que quedaría con menos de 3:1 porque usa el color del borde de un papel
  (el verde o el dorado) se pinta con la tinta de ese mismo papel. Si Chris quiere otro tono, se cambia en la hoja de la
  casa, en un solo lugar. La letra blanca sobre una barra o insignia de color (el encabezado «Resultado» del paso a paso,
  los números en círculo) no se toca: es el diseño (Chris, 17-dic: «siempre había sido color de letra blanco»; V9), y V6
  no la cuenta, salvo sobre el papel claro.
- **Las raíces de la pieza del despeje (17-dic):** el signo √ se dibuja unido a su raya, del alto de lo que lleva adentro
  (Chris: «los iconos de raíz todos están como discontinuos»; V11).
- **El nombre del curso** que ve el alumno es «Curso para el examen de admisión UDEM y Tec» (el de PIEZAS-28, versión 49,
  sin el «(PAA)» que llevó hasta el 10-dic; antes, PIEZAS-9 decía «Curso para Examen de admisión»).

---

## 11. Cómo se trabaja una lección o un banco

- **Siempre sobre la última versión** de `main`. Nada de copias aparte.
- **Lo que Chris corrige en una lección se vuelve regla aquí**, no solo un arreglo en esa lección, y vale para cualquier
  curso nuevo.
- **Una regla nueva entra con su guarda el mismo día,** y la guarda vieja que la contradiga se apaga en el mismo cambio.
- **Cada corrección de Chris es una de tres cosas, y se arregla en su lugar (17-dic):**
  - **Una regla nueva** (vale para todas las lecciones): se escribe aquí, se arregla donde la comparten todas (la hoja de la
    casa, el generador o el reproductor) y entra a `candado/errores-de-chris.json` con la revisión que la atrapa y su
    trampa, una copia con el error metido que tiene que salir en rojo.
  - **Un escalón nuevo** de una regla que ya existe (un caso que no cubría): se agrega a la escalera de esa pieza, para
    todas las lecciones, con su prueba (C33). Nunca una excepción de una sola lección.
  - **Un error de una sola lección** (un número, una palabra): ese sí se arregla en la lección.
  Una corrección no se da por hecha hasta que el candado la atrapa.
- **El candado no deja empeorar:** lo que ya fallaba queda en su línea base (`candado/linea-base.json`) y solo puede bajar.
  Subirla para que pase un cambio necesita el sí de Chris.
- **Sin variantes (Chris, 17-dic):** no se hacen variantes de web ni de slide, salvo que Chris pida ideas para un concepto
  nuevo.
- **La revisión con IA (Chris, 17-dic: «apruebo tu estrategia»):** primero el candado, que no cuesta; luego Opus 5.5 revisa
  las fotos de las láminas y el guion de Coli, y Fable 5.2 solo reescribe las frases de Coli que se marcaron. Sonnet no
  revisa: en la prueba del 17-dic vio 20 de 23 errores sembrados en las láminas, contra 22 o 23 de Opus y Fable, y se le fue
  una falta de ortografía en las dos vueltas. El reporte: `/mnt/project-files/revision-de-fondo/Prueba-grande-modelos-17-dic.md`.
- **Herramientas de la lección:** `node candado/candado.cjs` (todas las revisiones juntas, contra su línea base; incluye
  `feedback.cjs`), `pasos.cjs`, `por-grabar.cjs`,
  `guiones-bloque.cjs`, `validar.cjs`, `compila-web.cjs` y `compila-slide.cjs` (en `cantu-lessons/voz-coli/herramientas/` y `tools/revision/`).
- **Resumen de cada lección** en `voz-coli/resumen/<L>.md`: lo narrado, el texto que se quitó, los pasos agregados, los
  errores comunes y la revisión final.
- **Esfuerzo según la lección:** en cada área, las 5 más representativas se revisan a fondo; las demás, con una pasada
  guiada. Lo mecánico, con un script.
- **Git:** los hilos del proyecto administran git, abren su PR y lo fusionan cuando lo recomiendan, y avisan al terminar.
  Las sesiones de taller que un repo declare así (por ejemplo `cantu-quizzes-latex/AGENTS.md`) siguen sin tocar git.
- **Las páginas se publican** en la plataforma de revisión (`cantu-revisiones`) y suben a Moodle por etapas, cada una
  con el sí de Chris.
- **No se graba audio en masa** sin el sí de Chris, y nunca con errores de `pasos.cjs`.
- **Cómo se revisa una lección a fondo (Chris, 15-dic, tras ARI-23: «otra vez se brincó la revisión errores obvios»).**
  Las revisiones sí veían los errores; lo que fallaba era el paso de los hallazgos a la corrección. Desde hoy:
  - Fotos frescas: la web y cada pantalla de la slide se fotografían en el momento, nunca desde carpetas guardadas
    (`miniaturas/` no se actualiza al compilar); en la web, cada tarjeta del ejemplo abierta; en la slide, cada pantalla del
    mazo recién compilado (`slide-mazo.html`), y si la slide sale en rojo, se dice antes de revisar, porque la publicada es
    la vieja.
  - Seis revisores en paralelo, uno por grupo de reglas (texto, cuentas, ejemplo y notas, slide, voz de Coli, y web contra
    slide), sobre la lección completa. El de la slide ve S5, S10 y S12; el de web contra slide pone cada sección de la web
    junto a sus pantallas y busca lo que falta, sobra o cambia (E10).
  - Todo aviso amarillo de `compila-web` y `compila-slide` entra a la tabla como un hallazgo más: un amarillo nunca se deja
    pasar sin destino.
  - Una sola tabla con todos los hallazgos, sin repetidos, y cada uno con su destino: **corrijo**, **decide Chris** (choca
    con una regla o un diseño aprobado) o **no aplica** con su razón. Ninguno queda en «sigue». Chris ve la tabla completa.
  - Se corrige la causa, no el síntoma, y por cada hallazgo se pregunta por qué no lo atrapó una revisión automática; si se
    puede, se agrega esa revisión en rojo en el mismo cambio.
  - La lección no se da por terminada hasta que una verificación nueva, con fotos nuevas, deja la tabla sin «corrijo».
- **Moodle se trabaja con Opus 5.5 en esfuerzo extra (xhigh).**

---

## 12. Lo que necesita a Chris

Choques que no se pueden resolver con «gana la más reciente», o que cambian lo que ve el alumno.

1. **El comentario de cada paso en la web.** La regla de procedimientos por partes (5-dic, §4) pide «una línea corta a
   la derecha (3 a 6 palabras)… nunca un hueco vacío» en cada paso. La G.4 del GUION (5-dic, mismo día) dice «6
   palabras o menos y solo si hace falta». Hoy las partes solo están en la slide, así que no choca en ninguna lección,
   pero lo hará cuando la web lleve partes.
   **Recomendación:** que mande la G.4 también en las partes (comentario solo si hace falta), porque Chris pidió quitar
   el ruido visual de las descripciones (3-dic) y así hay una sola regla.
2. **«PAA» donde hoy sí lo ve el alumno.** *Resuelto el 10-dic:* Chris pidió «el examen» en todo lo que ve el alumno
   (sección 10). Las lecciones se limpian en sus líneas; Moodle, Coli y el prototipo, en la Línea A («Nivel examen»; el
   curso instalado con `sin-paa.sh`). **Solo queda la descripción para Google**, que se dejó con PAA mientras Chris decide.
   Lo de antes:
   - los quizzes «Quiz de … · Nivel PAA» y la descripción del curso en Moodle, que dice «(PAA)»
     (`metodo-cantu-dashboard/curso-paa/mapa.json`), y el «Examen Simulador PAA» del banco;
   - las lecciones de español, que dicen «como en el PAA» o «el PAA real» (unos 27 archivos en `cantu-espanol`);
   - la descripción de la landing para Google, que sí dice PAA porque así lo buscan los papás.
   **Recomendación:** cambiar los tres primeros a «examen de admisión» (por ejemplo «Nivel examen»), y dejar PAA solo en
   la descripción de Google, que no es parte del curso y sí ayuda a que encuentren la página.

3. **Los ejemplos guiados en el modelo de tarjeta B1: hechos (13-dic).** Revisados a mano los 219: Aritmética
   (cantu-lessons #235), Álgebra (#236 a #238), Geometría (#239), Estadística (#240) y Funciones (#241), con sus webs en
   cantu-revisiones #171 a #177. Cada planteamiento trae la pregunta, cada tarjeta muestra la cuenta antes de su paso y
   el guion va con ella. `reglas.cjs --todas` solo marca ARI-16 (la lleva otra tarea) y `feedback.cjs --todo` ya no da
   avisos de planteamiento. Quedan dos cosas: ALG-69 no publica su web por un color de diseño que ya estaba en rojo
   («No todo frío», sección 2), y Chris confirmó (13-dic) que una tarjeta puede hacer la cuenta completa si la
   operación va escrita (B1). Se graba una sola vez al final; antes de
   grabar se le dice a Chris el gasto estimado.
4. **«Ahora» como conector.** La H19 (10-dic) dio ejemplos con «Ahora que…», y la revisión de muletillas (K16) marca hoy 56
   lecciones. Este documento deja K16 como manda (sin «Ahora»); se corrige en la misma tanda que el punto 3, para grabar una
   sola vez.
5. **El cuadro de dos columnas (C31) y la fórmula en la retro de los quizzes.** *Resueltos el 13-dic:* Chris aprobó las dos
   recomendaciones («sí»): el cuadro en todas las lecciones (C31) y la fórmula solo en retros nuevas o corregidas (sección 8).
6. **El «nunca se encoge» de C32 y la escalera de C33 (17-dic).** C32 dice que una cuenta de la web que no cabe «se parte
   por el «=» o se reacomoda, nunca se encoge». La escalera de C33 primero parte y reacomoda, pero sí achica un poco
   cuando eso basta, sin bajar nunca de 24,3 px. Así está hoy en las 438 páginas.
   **Recomendación:** leer «nunca se encoge» como «nunca debajo de 24,3 px», porque así una cuenta que casi cabe no se
   parte en tres renglones por un pelo, y el piso que protege al alumno se respeta igual. Si Chris prefiere que nunca se
   achique, se quita ese escalón en un solo lugar (`casa.js`) y unas 85 cuentas más se parten o se deslizan.

---

## 13. Contradicciones que ya se resolvieron

Ganó la regla más reciente, salvo donde se dice otra razón. Los documentos viejos se quedan como historia.

| Tema | Lo viejo | Lo que vale | Por qué |
|---|---|---|---|
| Dónde viven las reglas | DISEÑO, TALLER-COMUN, guías de área, INVENTARIO | Este documento; el GUION como detalle de lecciones | Decisión 1 de la auditoría (5-dic) y el pedido de Chris del 8-dic |
| Color en la cuenta | 356, 372, 159 y 41.12 del DISEÑO; guarda `foco-356-color` | Sin color, en web y slide | G.2 (5-dic) |
| Negrita | La 21.7 («nunca») y la negrita en el planteamiento o el paso | Solo en el resultado final | G.2 (5-dic) |
| Cuentas largas | 21.6 del DISEÑO: repetir el sujeto | La cadena; repetir solo al despejar | G.3 (5-dic) |
| Título del paso | 2 a 4 palabras (27.3) | 2 a 5, en infinitivo | G.4 (5-dic) |
| Texto bajo el título del paso | Hasta 30 palabras (27.5); 3 a 6 en cada paso (E.7) | 6 o menos, solo si hace falta | G.4 corrige la E.7 (5-dic) |
| Nota del resultado | D.12: la comprobación en 12 palabras | La respuesta con sus unidades en la nota verde; «Comprobar» es paso propio | D.17 y G.4 son más específicas y posteriores |
| Pregunta del planteamiento | 25 palabras (27.2) | En la tarjeta del problema, no en el paso 0 | G.6 y ronda 2 (4 y 5-dic) |
| Tarjeta del problema | Una por área (`cfig-…`, `cdat-…`, la de Funciones) | Una sola para todas | G.6 (5-dic) |
| Slides | A.5: «ni una letra» | La slide sale de la web, con los mismos renglones | A.5 era solo para la revisión de las 219 |
| Notas del ejemplo | Hasta dos (27.6) | Pocas; una por lección como mucho para el error común | A.4 (3-dic) y Chris 8-dic |
| «Ver cálculo» | La 344: «Ver cálculo» abierto | Sin notas «Ver cálculo»; lo indispensable en la fórmula | Chris, 8-dic |
| Errores comunes | Uno por sección en muchas lecciones | Solo los claros, uno por lección como mucho | A.4 (3-dic) y Chris 8-dic |
| «tú» en pantalla | La 28: nunca | Solo en la frase de entrada | B.16 (3-dic) |
| Tono de Coli | GUIA-DE-ESTILO: «En esta parte vas a…», «Ojo», «fíjate bien», animar en el error común | Apertura directa, sin esas muletillas, tono tranquilo | GUION B.8, B.9 y B.14 (2 y 3-dic) |
| `[serious]` | Permitido antes | Nunca | Chris, 3-dic |
| El límite | «lím» con acento (4-dic) | «lim» sin acento | Chris, 5-dic |
| Velocidad de la voz | F.8e: ElevenLabs a 1,2 y siete velocidades | En Moodle, el modelo v4 turbo con `[fast]`; el alumno elige Normal, Rápida o Más rápida | Voz «Rápida mexicana» y tutor 0.10.5 (8-dic). La F.8e describe el prototipo |
| Quién aprueba grabar | «Hasta que Pato apruebe» (GUION C) | Chris | Desde el 3-dic todas las líneas las lleva la Cuenta Chris, y Chris aprueba la tanda 1 |
| Git en los hilos | «Sin git: la cabina commitea» (GUION C, contratos de Studio y Lecciones) | Los hilos administran git y fusionan sus PR | Instrucciones del proyecto (diciembre) |
| Qué muestra una tarjeta del ejemplo guiado | El paso ya hecho (EJEMPLO-GUIADO, la 27; ALG-72) | Lo que hay que hacer (B1) | Chris, 13-dic, decisión 1 |
| Qué explica Coli en el paso a paso | B.7 y F.8f: cada paso sobre su fórmula | Lo que hay que hacer, donde se hace (K1) | H23 y decisión 1 (13-dic) |
| El paso 0 | D.12 y D8 de densidad: una nota del primer movimiento sí puede ir | Solo el problema y la pregunta (E3) | Chris, 13-dic, decisión 2 |
| El énfasis | H3: «con color o negrita»; H15: gris #6b7588; H5: lo ya explicado en negro | Negro normal y gris claro #AEB6C3, sin negritas (B2, K29) | G.2 y H24 (13-dic) |
| `[slow]` | v2 de este documento: «en el resultado» | Nunca en el resultado (K21) | H12 (10-dic) |
| `[fast]` al inicio del paso | H26 (13-dic): nunca | El programa que graba lo pone en pasos de 60 letras o más; la transcripción de cada tanda cuida las palabras (K25, K26) | Chris, 13-dic, decisión 3 |
| Notas del paso en la slide | G.4: 6 palabras, una medida para web y slide | 8 palabras en la slide, en la mitad de los pasos como mucho (S7); 6 en la web (E5) | La ronda 2 de slides (D.12), votada por Chris, gana donde choque con la G |
| Subtítulo de la slide del problema | D.3: «Problema N de M» | Sin subtítulo (S2) | D.12 (4-dic, noche) |
| Retro de quizzes | Errores frecuentes (v1.5); descarte de opciones (v1.7) | Solo la respuesta correcta | Manuales v1.6 y v1.8 (27-nov) |
| Reglas de pantalla de español | §9 v2: «valen las secciones 2, 5, 7 y 10» de mate | Español tiene las suyas (ESP-L1); «Queda la …», «Aquí veremos» y el «tú» sí valen | Chris, 13-dic, decisión 2 de español |
| Dónde viven las reglas de español | `ESTRUCTURA-LECCION.md` y las cabeceras de `_estilo/` | La sección 9 | Chris, 13-dic, decisión 1 de español |
| Gris y tarjeta en español | Identidad del 25-nov: «tres tintas y nada más», «sin cajas ni tarjetas» | Gris en lo descartado (ESP-L4); tarjeta del ancho de mate (ESP-L28) | Chris, 13-dic, decisión 5 de español |
| Secciones de una lección de español | ESTR 3: cuatro | De cuatro a seis (ESP-L8) | ESTR 23 (10-dic) |
| Lección modelo de Coli en español | ESP-06 (`coli/ESP-06.html`) | Los guiones de `coli/guiones/` (ESP-L38) | `coli/LEEME.md` (10-dic) |
| Fórmula en la slide | C31 v3.5: nunca en el rótulo | En el ejemplo guiado, los mismos renglones que la web (E10); en la slide de una explicación, que resume, la fórmula en el rótulo | E10 es de la sección 4 (ejemplo guiado); la v3.5 la estiró de más (v3.6) |
| Cómo dice Coli la fórmula en la cuenta | C31 v3.4: «base por altura, doce por cinco» | Lee el renglón tal cual y dice de dónde sale el valor | K2; la pantalla ya trae la fórmula en recuadro (v3.5) |
| Siglas en voz | K2: leer tal cual | Se dicen completas (K18) | K18 es de Chris (13-dic) y más específica |
| La frase del dibujo | DISEÑO v152, regla 46.3 | T12, con el mismo texto | El DISEÑO es historial desde la v3 |
| Recuadro fijo | C10: ningún borde | Ningún borde salvo las excepciones, ahora con el de la fórmula (C31) | Chris, 13-dic («en recuadro o circulado: utilizamos esta fórmula») |
| Nota junto a la fórmula | C31 v3.5: «usamos esta fórmula» al margen del recuadro | La fórmula sola en su recuadro, sin nota | Chris, 14-dic («la fórmula sin la nota a la derecha»; tarjeta «Sí, en todas») |
| Notas al margen del procedimiento | C16: la leyenda de cada renglón al margen, con su raya | En los problemas con fórmulas (C31), sin notas | Chris, 14-dic (tarjeta «B: Sin notas», GEO-11) |
| Cómo se alinea un procedimiento | Cada bloque de los ejemplos de dos columnas en su propia orilla | Una sola orilla y el «=» de la cadena colgado (C14) | Chris, 14-dic (tarjeta «A: Una orilla, el = colgado») |
| Dónde va el resultado | El «Resultado» centrado aparte bajo la cuenta | En la misma orilla que los pasos (C31, E9) | Chris, 14-dic («no se ve alineado al resto del procedimiento») |
| Cómo se explica una figura | T2: «una figura se describe en una frase»; K35: «dice qué muestra» | Se dice qué se busca y qué hay que ver para sacarlo (T2, K35); la descripción solo en el `aria-label` | Chris, 14-dic, GEO-21 («no empezar a describir la figura como si no pudiera verla») |
| Nombre de la fórmula y datos repetidos | C31: «con su nombre» (se colaban apodos como «vuelta del círculo»); una medida que sirve dos veces, un dato | Nombre formal; cada papel de una medida es su propio dato («l = 8» y «d = 8») | Chris, 14-dic, GEO-21 («esos detalles importan») |
| El ejemplo paso a paso con fórmulas | E5 y E6: comentario a la derecha; E2: «dato: valor»; la cuenta suelta («16(20) = 320») | El mismo formato que las explicaciones de C31: dato con letra, sustitución con letra, sin comentario | Chris, 15-dic («Sí, mismo formato») |
| Estilo del cuadro de fórmulas y datos | C31 v3.9: tarjetas blancas con franja azul o arena | Recuadros estilo «Buscar el mcm», sin franja, a la misma altura | Chris, 14-dic («no me está gustando esta tarjeta blanca»; «en el buscar mcm se veía bien») |

---

## 14. Dónde está el detalle

| Tema | Archivo |
|---|---|
| Historial de las reglas de lecciones y de Coli, con las palabras de Chris (no se lee para trabajar) | `cantu-lessons/voz-coli/REGLAS-DEL-GUION.md` |
| Las 10 decisiones del 5-dic | `cantu-lessons/docs/referencias/AUDITORIA-DE-REGLAS-2026-12-04.md` |
| Medidas de densidad de la slide (historial; las reglas, en S8 a S12) | `cantu-lessons/docs/referencias/REGLAS-DE-DENSIDAD-SLIDE.md` |
| Escritura de Cálculo | `cantu-lessons/docs/referencias/TABLA-DE-ESCRITURA-CALCULO.md` |
| Procedimientos largos por partes | `cantu-lessons/docs/referencias/REGLA-PROCEDIMIENTOS-POR-PARTES.md` |
| El porqué de cada regla vieja (regla 29, sistema web y slide) | `cantu-lessons/docs/DISENO-DE-LECCIONES.md` |
| Guion por bloque y fórmulas en voz alta | `cantu-lessons/voz-coli/GUIA-DE-ESTILO.md` (donde choque, manda este documento) |
| Por qué se repetían los errores (13-dic) | `/mnt/project-files/reglas-mate/REPORTE-REGLAS-MATE-2026-12-13.md` |
| La revisión de fondo: candado, trampas, escalera y modelos (17-dic) | `/mnt/project-files/revision-de-fondo/` |
| Retro de Matemáticas | `cantu-quizzes-latex/PAA/Examen Simulador PAA (Aprende Libre)/manual-retroalimentacion.md` |
| Historial de las reglas de español, con las palabras de Chris (no se lee para trabajar) | `cantu-espanol/docs/ESTRUCTURA-LECCION.md` |
| Por qué se ordenaron las reglas de español (13-dic) | `/mnt/project-files/reglas-espanol/REPORTE-REGLAS-ESPANOL-2026-12-13.md` |
| Retro de Español | `cantu-quizzes-latex/PAA/MANUAL-RETRO-ESPANOL.md` |
| Contrato de los talleres de quizzes | `cantu-quizzes-latex/AGENTS.md` |
| La voz en Moodle | `metodo-cantu-dashboard/moodle/migracion/etapa-83.md` y `metodo-cantu-tutor/classes/voz.php` |
| Lo que se quitó el 8-dic | `/mnt/project-files/auditoria-formato/REPORTE-NOCHE-2026-12-08.md` |
