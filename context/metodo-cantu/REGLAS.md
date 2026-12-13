# Reglas de formato y guion de Método Cantú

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
- **Para las lecciones de mate no hay otro documento vigente (v3, 13-dic).** El GUION (`REGLAS-DEL-GUION.md`), el
  DISEÑO, DENSIDAD, el sistema de diseño de la slide y las guías de área son historial: guardan las palabras de Chris y el
  porqué. Donde digan otra cosa, manda este documento, siempre. Solo siguen como detalle vigente las tablas que este
  documento nombra (la escritura de Cálculo y los procedimientos por partes).
- **Una regla nueva o corregida se escribe en su lugar,** no al final: se reescribe la regla con su clave, y la versión
  vieja se queda solo en el historial. Ninguna regla vieja que choque se deja escrita aquí.
- **Si la aplica un programa** (el presentador de Coli, el programa que graba, una herramienta), el programa se cambia en el
  mismo cambio que la regla. Si tiene revisión, la revisión también, y entra a `feedback.cjs --todo` el mismo día.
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
  - Hoy 203 de los 216 ejemplos siguen el modelo viejo; se pasan por tandas (ver la sección 12).
- **B2 · Resaltar no es poner negrita.** «Resaltar» es lo que hace Coli al explicar: lo que señala va en negro normal y todo
  lo demás de la cuenta en gris claro #AEB6C3. La «negrita» es solo del resultado final. El gris fijo de una fórmula (lo que
  no cambia en un paso) es parte de la pantalla y no depende de Coli.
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
- **T2 · Párrafos de 1 a 2 frases cortas;** una figura se describe en una frase.
  ↳ Vale en: web · Revisión: a mano · Origen: A.1.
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

---

## 3. Las cuentas y los procedimientos

Vale para la web, la slide y, donde se dice, la retroalimentación de los quizzes.

### Cómo se acomoda una cuenta
- **C1 · Texto y fórmula no van en el mismo renglón.** Toda operación con su resultado, comparación o comprobación va en su
  bloque centrado, debajo del texto, con los renglones desde el mismo borde izquierdo.
  ↳ Vale en: web y slide · Revisión: regla 29 (rojo en las cinco áreas) · Origen: regla 29.
- **C2 · Procedimientos completos (no negociable).** Cada transformación en su renglón; si entre dos renglones hay dos
  operaciones, va el renglón de en medio.
  ↳ Vale en: web, slide y quizzes · Revisión: `un-paso.cjs` (criba, a mano) · Origen: A.3.
- **C3 · Una sola cosa por paso,** también con una flecha: pasar a común denominador es un paso y restar es otro.
  - Bien: ¾ − ½ → ¾ − 2/4 → ¼. Mal: ¾ − ½ → ¼.
  ↳ Vale en: web, slide y quizzes · Revisión: `un-paso.cjs` · Origen: Chris 9-dic.
- **C4 · Primero el problema, después el procedimiento.** El primer renglón de un ejemplo es el problema tal cual; dos
  caminos van en dos columnas, cada una con su área gris que empieza con el mismo problema y su título con el concepto
  completo y su sigla.
  ↳ Revisión: `feedback.cjs` «dos-caminos» (rojo) · Origen: 9-dic, H7.
- **C5 · Un cálculo auxiliar va en un solo recuadro** dentro del procedimiento (el mcm y sus múltiplos), y Coli lo explica
  en un paso.
  ↳ Revisión: `feedback.cjs` «caja-paso» (rojo) · Origen: H8.
- **C6 · Las cuentas arrancan del mismo borde** y el «=» cuelga a su izquierda; un «=» no cuelga bajo un renglón que empieza
  con palabras.
  ↳ Revisión: `feedback.cjs` «etiqueta-igual» (amarillo) y la alineación de `compila-web.cjs` · Origen: H9.
- **C7 · Una cuenta por renglón.** Dos fórmulas con operación no van seguidas separadas por «:» o «,»; un dato y su cuenta
  tampoco («Con x = 2:» arriba, la cuenta abajo). Una lista de datos sueltos sí cabe en un renglón.
  ↳ Vale en: web y slide · Revisión: `cuentas-seguidas` (D9 de densidad) · Origen: D.14.
- **C8 · Simplificar se ve como operación:** la fracción que se simplifica lleva su renglón \(\dfrac{15 \div 3}{24 \div 3}\)
  antes del resultado. Sin notas al pie que expliquen un renglón intermedio.
  ↳ Revisión: a mano · Origen: H20.
- **C9 · Una fracción que se invierte se ve invertida,** dentro de la expresión completa (nunca sola en su renglón), con la
  flecha curva solo sobre la fracción que se voltea; luego la multiplicación por el recíproco escrito como fracción. Las
  flechas en cruz son solo del zigzag.
  ↳ Revisión: a mano · Origen: H21.
- **C10 · Ningún recuadro fijo además del de Coli.** El énfasis estático de la pantalla va en gris (lo que no cambia) y
  tinta (lo que cambia), nunca en un borde. Excepciones escritas en el detector (la casilla de ALG-05, los círculos de ALG-65).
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
  ↳ Vale en: web y slide · Revisión: regla 29 (rojo) y `cadena-partida-5` · Origen: G.3.
- **C15 · Se repite el lado izquierdo solo cuando cambia la ecuación entera** (despejar: «5b = 56», luego «b = 11.2»). En el
  ejemplo guiado, si a la izquierda está la incógnita, cada paso es la ecuación completa.
  ↳ Origen: G.3 y D.15 (dicen lo mismo).
- **C16 · La leyenda de un renglón va al margen,** con su raya, todas a la misma altura. ↳ Origen: regla 29.

### Color y negrita
- **C17 · Sin color en la cuenta.** Lo que cambia en el paso va en tinta y lo demás en gris claro #AEB6C3. Se acabaron los
  colores de bloque (las reglas viejas 356, 372, 159 y 41.12).
  ↳ Vale en: web y slide · Revisión: `foco-del-paso` (rojo: negrita fuera del resultado; ya no exige el color de bloque) ·
  Origen: G.2.
- **C18 · La negrita, solo en el resultado final** (el renglón del recuadro verde). Ni la pieza que se opera, ni el paso,
  ni el planteamiento, ni un número suelto.
  ↳ Revisión: `feedback.cjs` «negrita» (amarillo) y `foco-del-paso` · Origen: G.2.
- **C19 · Lo que se cancela** lleva una raya fina en gris oscuro solo sobre el número. ↳ Origen: 5-dic.
- **C20 · El zigzag** de la división de fracciones: el camino del numerador en azul y el del denominador en ámbar; es el
  único color permitido en una cuenta, porque es el tema. ↳ Origen: H21.

### Cómo se escribe la matemática
- **C21 · Multiplicar con paréntesis:** `2(3)(5)`, sin «·» ni «×» (salvo donde el signo es el tema).
- **C22 · Dividir con fracción** (`\dfrac`); «÷» solo en la división en columna o donde el signo es el tema (orden de
  operaciones, división de fracciones, notación científica).
  ↳ Revisión: `feedback.cjs` «division» (amarillo).
- **C23 · Números:** punto decimal, coma de miles y el menos «−».
- **C24 · Fracciones:** en una cuenta, con `\dfrac`; en una oración, en palabras («un medio») o como fórmula (`\tfrac`), nunca
  «1/2». Los exponentes (`x^{3/2}`) sí llevan diagonal.
  ↳ Revisión: `feedback.cjs` «fraccion» (rojo).
- **C25 · Raíz con índice:** `{}^{3}\!\sqrt{…}` con un solo `\!`. **El ±:** `\pm` normal (lo acomoda el motor). ↳ Origen: D.5, D.6.
- **C26 · El resultado con medida:** la cuenta sin unidad; el resultado exacto y luego «≈» con su unidad; si el problema no
  dice, a dos decimales.
- **C27 · Cálculo integral y Ecuaciones diferenciales:** la tabla T1 a T12 (`cantu-lessons/docs/referencias/
  TABLA-DE-ESCRITURA-CALCULO.md`), con su revisión `escritura-calculo`. En corto: `\operatorname{sen}`, `\ln`, `\log_b`,
  «lim» sin acento, `y'`, `\displaystyle\int … \,dx`, `+ C`, `[F(x)]_a^b`, intervalos con `\cup`, `\to` solo para «tiende a»
  y `\Rightarrow` para «entonces».

### Procedimientos largos y la gráfica
- **C28 · Un ejemplo de más de 6 pasos se parte** en partes con nombre (verbo en infinitivo), de 6 pasos o menos; la última
  es «Comprobar». Numeración 1.1, 1.2, 2.1…; el planteamiento es el 0 y el Resultado no lleva número. Hoy solo la slide
  lleva partes (`<lección>.partes.json`); el detalle, en `REGLA-PROCEDIMIENTOS-POR-PARTES.md`.
- **C29 · «Aparte»:** una cuenta al lado cuyo resultado entra en un paso, con título «Aparte: <qué se calcula>», contorno
  punteado e ícono de calculadora; siempre visible.
- **C30 · Un solo dibujador de gráficas** para web y slide (`plano.mjs`), con ejes con nombre y unidad, escala propia por eje,
  varias curvas con su nombre, punto hueco y relleno, y regiones sombreadas. ↳ Origen: decisión 8 del 5-dic.

---

## 4. El ejemplo guiado

- **E1 · Va al final de la lección,** con el modelo de tarjeta de B1.
- **E2 · La tarjeta del problema es una sola para todas las áreas:** título = el tema; la instrucción corta (S6); los datos en
  una losa gris «Los datos», uno por renglón, «dato: valor», sin negritas; la figura si la hay. Con figura: el problema a lo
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
- **E5 · Sin descripción del paso.** Solo si el paso no se entiende sin ella, un comentario de 6 palabras o menos que no
  repita la fórmula (en la slide, la nota del paso: S7). El de «Comprobar» empieza con «Si…» (C11).
  ↳ Origen: A.2 y G.4 (la E.7, «un comentario en cada paso», ya no vale).
- **E6 · En la web, columnas 61/39** en escritorio: la fórmula a la izquierda y el comentario a la derecha. ↳ Origen: E.7.
- **E7 · Un cambio por paso** y un solo «=» por renglón; si un renglón tendría dos, va un paso extra.
  ↳ Revisión: `un-igual-por-renglon` (D10 de densidad) · Origen: G.4, D.15.
- **E8 · «Comprobar» es paso propio en todas las áreas:** se sustituye el resultado en el problema; no se repite la cuenta.
  En Cálculo, se deriva lo que se integró.
- **E9 · El resultado, solo y en su forma más simple:** un paso «Resultado» con solo el valor final, en negrita, en el
  recuadro verde. En un problema con texto, abajo una nota verde sin etiqueta que responde con sus unidades («Quedan $32.»).
  ↳ Revisión: `resultado-simple` (D11 de densidad) · Origen: D.16, D.17.
- **E10 · La slide sale de la web:** los mismos renglones, el mismo modelo de tarjeta (B1) y el mismo error común. Puede
  partir un paso en dos tarjetas, nunca saltarse un renglón ni cambiar un número.
  ↳ Revisión: `web-slide` (amarillo) · Origen: G.5.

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
- **S3 · Problemas razonados** (enunciado con datos y pregunta): la tarjeta de E2 (`problema-slide`), sin P1.
- **S4 · No resolver dos veces:** una slide que ya resuelve el ejemplo va después del paso a paso, como cierre. ↳ Origen: D.7.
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
- **S12 · Cada renglón dice solo lo nuevo;** la frase que se repite va una vez. ↳ Origen: D2 de densidad.
- **S13 · Sin color en la cuenta** (C17), igual que en la web.

### Publicar
- **S14 · Se compila solo lo que cambió** (`compila-slide.cjs` con su huella); las vueltas grandes, de 3 en 3. ↳ Origen: D.9.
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
  palabra; después, solo si aporta, un comentario corto. Si hay que decirlo distinto, se corrige la pantalla.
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
- **K18 · De «tú», español mexicano,** sin «¡Hola!» ni «Soy Coli». Todo como se dice en voz alta: sin símbolos ni cifras.
  ↳ Revisión: `pasos.cjs`.
- **K19 · La duración de hoy es la base:** una parte no crece más de 15 % salvo por un paso de procedimiento que faltaba.
  ↳ Revisión: `reglas.cjs` (rojo desde 25 %) · Origen: B.6.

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

### Español (manual v1.8, Chris 27-nov)
- **Cuatro piezas, en orden:** Tipo de pregunta · Dónde lo dice el texto · Por qué (solo si hace falta) · Respuesta.
- **La cita lleva enlace a sus líneas** (`\lineas{5}{7}`), va sin comillas y con lo que contesta en negrita, en un solo
  renglón del pasaje.
- **Se retiró el «Descarte de las otras opciones».**
- **El tipo de pregunta se nombra con un sustantivo** («localizar un dato explícito»), nunca con una oración suelta.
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
  retro (v1.5 y v1.7) hasta que se sincronicen. Lo que se escriba nuevo ya sigue la v1.6 y la v1.8.

---

## 9. Lecciones de español (Línea C)

- **Valen las secciones 2, 5, 7 y 10** de este documento: texto ligero, pocos errores comunes y notas, las reglas de
  Coli y lo que ve el alumno.
- **El guion de Coli de español** sigue las mismas reglas de mate, con pasos de número fijo y un audio por paso.
  Lección modelo: ESP-06, Elisión (`cantu-espanol/coli/ESP-06.html`).
- **La evidencia en Redacción** es aquello contra lo que se juzga la opción, no el sitio donde está escrita
  (`cantu-quizzes-latex/PAA/ANEXO-REDACCION-FORMATO.md`).
- **Falta:** español no tiene todavía revisión automática de formato ni reglas propias de pantalla. Hasta que las
  tenga, se usan las de mate donde apliquen.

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
- **El nombre del curso** que ve el alumno es «Curso para el examen de admisión UDEM y Tec» (el de PIEZAS-28, versión 49,
  sin el «(PAA)» que llevó hasta el 10-dic; antes, PIEZAS-9 decía «Curso para Examen de admisión»).

---

## 11. Cómo se trabaja una lección o un banco

- **Siempre sobre la última versión** de `main`. Nada de copias aparte.
- **Lo que Chris corrige en una lección se vuelve regla aquí**, no solo un arreglo en esa lección, y vale para cualquier
  curso nuevo.
- **Una regla nueva entra con su guarda el mismo día,** y la guarda vieja que la contradiga se apaga en el mismo cambio.
- **Herramientas de la lección:** `feedback.cjs --todo` (todas las revisiones juntas), `pasos.cjs`, `por-grabar.cjs`,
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

3. **Los 203 ejemplos guiados que siguen el modelo viejo de tarjeta** (B1). Se pasan al modelo nuevo por tandas, con su
   guion, y se graba una sola vez al final; antes de grabar se le dice a Chris el gasto estimado. Plan:
   `/mnt/project-files/reglas-mate/` (reporte del 13-dic).
4. **«Ahora» como conector.** La H19 (10-dic) dio ejemplos con «Ahora que…», y la revisión de muletillas (K16) marca hoy 56
   lecciones. Este documento deja K16 como manda (sin «Ahora»); se corrige en la misma tanda que el punto 3, para grabar una
   sola vez.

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
| Retro de Matemáticas | `cantu-quizzes-latex/PAA/Examen Simulador PAA (Aprende Libre)/manual-retroalimentacion.md` |
| Retro de Español | `cantu-quizzes-latex/PAA/MANUAL-RETRO-ESPANOL.md` |
| Contrato de los talleres de quizzes | `cantu-quizzes-latex/AGENTS.md` |
| La voz en Moodle | `metodo-cantu-dashboard/moodle/migracion/etapa-83.md` y `metodo-cantu-tutor/classes/voz.php` |
| Lo que se quitó el 8-dic | `/mnt/project-files/auditoria-formato/REPORTE-NOCHE-2026-12-08.md` |
