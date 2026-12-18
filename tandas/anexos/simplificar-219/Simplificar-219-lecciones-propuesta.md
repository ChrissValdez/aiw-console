# Simplificar las 219 lecciones de mate para la PAA: propuesta para palomear

Para Chris · Línea B, Lecciones mate · 18 de diciembre de 2026 · Cuenta Chris · Solo análisis: no se cambió ninguna lección.

### La respuesta corta

- **Sí se puede simplificar mucho sin perder lo que pesa en la PAA.** Con el nivel 1 de esta propuesta, el curso pasa de **219 a 160 lecciones** y de **21.6 h a 15.4 h de Coli** (28 % menos).
- **Lo que cuesta es menos de una pregunta del examen.** Las partes que se van sostienen, en promedio, 0.9 de las 55 preguntas de matemáticas de un examen real (2.1 % del peso).
- **Si quieres ir más lejos, hay un nivel 2.** Quita 13 lecciones más: quedan **147 lecciones y 14.1 h**, pero ya se pierden 2.3 preguntas de 55. Mi recomendación es el nivel 1.
- **Álgebra sí tenía de más.** Pasa de 73 a 51 lecciones: se quitan 16, sobre todo de velocidad, trabajo y productos notables, que la PAA no preguntó en ninguna forma oficial, y se juntan varias, como las seis de desigualdades, que eran para una sola pregunta del examen.
- **El video entra donde explica mejor que Coli.** 40 partes de Coli (43 min) las sustituye un video: 17 de los 26 que ya estaban propuestos y 7 de 11 nuevos que propongo.

### Cómo se decidió

- **Qué pesa en la PAA.** Se usó cuántas veces salió cada tema en las 4 formas oficiales de la PAA que ya se transcribieron (`cantu-quizzes-latex/PAA/balance-temas.csv`, 220 preguntas), no el temario de prepa ni el de la UANL.
- **Qué parte enseña qué.** Cada una de las 3,460 preguntas del banco ya dice qué parte de qué lección la enseña (`PAA/moodle/alineacion-pregunta-leccion.csv`). Con eso se sabe cuánto del examen sostiene cada parte.
- **Cuánto dura.** Los minutos de Coli salen de lo que dice en «Explícame» (`voz-coli/pasos/`), a 15 letras por segundo, la misma cuenta del reporte de recortes de Álgebra.
- **La regla.** Una parte o lección se va cuando rinde menos de un tercio del promedio del curso (examen sostenido por minuto de Coli), o cuando su tema salió cero veces en la PAA. El nivel 2 sube ese corte a la mitad del promedio.
- **Lo que no se hizo.** No se leyeron de nuevo las 219 lecciones; los motivos salen de los datos y de los títulos. Por eso cada punto lleva su casilla: palomea lo que va y tacha lo que no.

### El resultado por área

| Área | Lecciones hoy | Coli hoy | Nivel 1 | Coli nivel 1 | Nivel 2 | Coli nivel 2 | Peso en la PAA |
|---|---|---|---|---|---|---|---|
| Aritmética | 29 | 3.3 h | 18 | 2.0 h | 18 | 2.0 h | 14 % |
| Álgebra | 73 | 7.2 h | 51 | 5.0 h | 47 | 4.5 h | 28 % |
| Geometría | 46 | 5.1 h | 42 | 4.1 h | 39 | 3.8 h | 32 % |
| Datos y probabilidad | 38 | 3.4 h | 28 | 2.6 h | 26 | 2.4 h | 18 % |
| Funciones | 33 | 2.6 h | 21 | 1.8 h | 17 | 1.5 h | 9 % |
| **Total** | **219** | **21.6 h** | **160** | **15.4 h** | **147** | **14.1 h** | |

De dónde sale el ahorro del nivel 1: quitar lecciones 227 min, recortar partes 70 min, sustituir con video 43 min y juntar (una portada y un ejemplo menos por cada par) 29 min.

### El balance entre video y Coli

- **El video explica el porqué y lo que se mueve:** de dónde sale una regla, una figura que se parte, una gráfica que se desliza. Lo ve el alumno una vez y lo repasa en varias lecciones.
- **Coli enseña el cómo con preguntas del examen:** el procedimiento, el ejemplo paso a paso y las trampas. Un video nunca sustituye un ejemplo resuelto.
- **Cada video sustituye una parte, no una lección.** La lección dice «mira el video» en ese lugar y sigue. Así, si un día cambia el video, la lección no se cae.
- **Con esta propuesta:** 24 de los 37 videos (26 de antes y 11 nuevos) sustituyen partes; los demás son apoyo o tips del examen.

### Los 11 videos nuevos que propongo

| ☐ | # | Video | Qué muestra | Va en | También sirve en | Por qué |
|---|---|---|---|---|---|---|
| ☐ | N01 | Leer cualquier tabla o gráfica | Barras sueltas, agrupadas y apiladas, líneas, circular, histograma, tallo y hoja y diagrama de puntos: dónde se lee el dato en cada una. | EST-05 (absorbe EST-06 y EST-07) | EST-09, EST-13, EST-32 | Sustituye 5 partes y deja tres lecciones en una. |
| ☐ | N02 | Mover una figura en el plano | Trasladar, reflejar en los ejes y girar 90° y 180°: la figura se mueve y las coordenadas cambian a la vista. | GEO-41 | GEO-42, GEO-43, GEO-46 | Sustituye 4 partes; el movimiento es justo lo que Coli no puede mostrar. |
| ☐ | N03 | Qué es una función: la máquina | Entra un número, sale uno solo; f(x) no es f por x. | FUN-02 (absorbe FUN-01) | FUN-04, FUN-21 | Sustituye la parte más larga de FUN-01. |
| ☐ | N04 | La solución de una desigualdad en la recta | El conjunto que se pinta en la recta, el hueco y el relleno, y por qué el signo se voltea al multiplicar por un negativo. | ALG-32 (absorbe ALG-33) | ALG-36, FUN-12 | Sustituye la recta numérica de ALG-32. |
| ☐ | N05 | El sólido que se abre | Cubo, prisma, cilindro y cono se desdoblan en sus piezas planas: de ahí salen el área total y el volumen. | GEO-24 | GEO-25, GEO-26, GEO-27 | Sustituye «las partes de un sólido» y «las tres piezas del cilindro». |
| ☐ | N06 | Factorizar es armar un rectángulo | Las fichas de x², x y 1 se acomodan en un rectángulo; sus lados son los factores. | ALG-55 | ALG-52, ALG-54, ALG-64 | Apoyo; no sustituye partes por ahora. |
| ☐ | N07 | Los ladrillos de un número | La factorización prima como ladrillos, y de ahí cuántos divisores tiene un número y por qué un cuadrado perfecto tiene exponentes pares. | ARI-11 | ARI-12, ALG-41 | Sustituye «contar los divisores» en la lección más larga y más importante de aritmética. |
| ☐ | N08 | Leer qué pide la pregunta en geometría | Antes de calcular: qué figura, qué dato, qué no se puede suponer del dibujo. | GEO-02 (absorbe GEO-01) | GEO-09, GEO-21 | Apoyo; deja que GEO-01 se reduzca a lo mínimo. |
| ☐ | N09 | La dispersión sin fórmulas | Puntos apretados o regados alrededor de la media; desviación cero; el más consistente. | EST-19 | EST-18, EST-20 | El temario oficial solo pide interpretar la dispersión, y eso se ve mejor en movimiento. |
| ☐ | N10 | Convertir unidades sin perderse | Multiplicar por fracciones que valen 1: horas a minutos, km/h a m/s, metros cuadrados. | ARI-08 | ARI-10, GEO-19, GEO-29 | Apoyo; convertir unidades sale en 15 preguntas. |
| ☐ | N11 | El ciclo y el residuo | Lo que se repite cada n: días de la semana, la última cifra de una potencia, patrones. | ARI-13 | FUN-27 | Apoyo; une dos lecciones que hoy explican lo mismo por separado. |

Costo aproximado, con la misma cuenta del análisis de videos del 15-dic (unos 18 USD por video): los 11 equivalen a unos 200 USD y 10 % de una semana si corren en la Cuenta Chris, o lo mismo de la semana de la Cuenta Pato si se hacen allá, como los demás videos.

De los 26 que ya estaban propuestos, cambia el lugar de algunos porque su lección se junta: el de despejar (V06) va en ALG-08, que absorbe ALG-07; el de la distributiva (V07) también sustituye S1 de ALG-52. Los 6 tips del examen no cambian.

## Aritmética

### Se quitan (8, 57:25 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **ARI-22** Interés simple | 6:35 | Interés simple: cero apariciones en las formas oficiales de la PAA. | — |
| ☐ | **ARI-23** Interés compuesto | 9:06 | Interés compuesto: cero apariciones en la PAA. | — |
| ☐ | **ARI-24** Decidir entre ofertas | 5:51 | Decidir entre ofertas: cero apariciones en la PAA. | — |
| ☐ | **ARI-25** Notación científica: escribir y comparar | 6:14 | Notación científica: cero apariciones en la PAA. | — |
| ☐ | **ARI-26** Operar en notación científica | 9:43 | Operar en notación científica: cero apariciones en la PAA (9:43). | — |
| ☐ | **ARI-27** Qué es un conjunto y cómo se escribe | 4:57 | Conjuntos: cero apariciones en la PAA. | — |
| ☐ | **ARI-28** Operaciones, Venn y leyes | 6:55 | Venn y leyes: cero apariciones; el diagrama de Venn que sí sale se enseña en EST-34. | — |
| ☐ | **ARI-29** Contar con conjuntos | 8:04 | Contar con conjuntos: cero apariciones; los dos conjuntos que se cuentan dos veces ya están en EST-30 S1 / EST-34. | — |

### Se juntan (3 lecciones se vuelven parte de otra)

| ☐ | Lección | Coli | Se junta en | Partes que se van | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **ARI-01** Qué es cada número | 4:11 | ARI-03 (7:32) | S2 «Pares e impares» (71 s) | — | Casi no la usa el examen (0.07); pares e impares ya está en ARI-14. Lo que queda (los conjuntos de números y el valor absoluto) abre la lección de signos. |
| ☐ | **ARI-05** Valor posicional, redondeo y estimación | 6:26 | ARI-06 (8:25) | S3 «Estimación» (73 s); S4 «Descartar opciones» (67 s) | — | Pesa poco (0.19). «Estimar» y «descartar opciones» pasan al video de tip T3; valor posicional y redondeo se juntan con los decimales. |
| ☐ | **ARI-07** Multiplicar y dividir con decimales | 6:02 | ARI-06 (8:25) | S3 «parte sin título» (106 s); S4 «parte sin título» (37 s) | — | Dos partes sin título y sin pregunta que las use; lo demás se junta con ARI-06. |

### Se quedan, con partes que se quitan o que sustituye un video (8)

| ☐ | Lección | Coli hoy | Coli después | Partes que se quitan | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **ARI-02** Las propiedades de las operaciones | 10:07 | 8:07 | — | S2 «Propiedad distributiva» → V07 | La lección más larga de la base (10 min). El video de la distributiva explica el porqué y Coli se queda con el uso. |
| ☐ | **ARI-09** Cómo se plantea un problema verbal | 4:51 | 3:51 | S2 «El reparto proporcional» (60 s) | — | El reparto proporcional se enseña completo en ALG-17. |
| ☐ | **ARI-11** Divisibilidad y factorización prima | 12:46 | 9:51 | S8 «parte sin título» (95 s) | S5 «Contar los divisores» → N07 | La lección más importante de aritmética (7.6 apariciones) y la más larga (12:46). Se quita la parte sin título y el video nuevo explica de dónde sale contar divisores. |
| ☐ | **ARI-15** La fracción: leer, simplificar y comparar | 9:06 | 5:14 | S1 «Qué es una fracción» (38 s); S7 «parte sin título» (76 s) | S4 «Simplificar una fracción» → V01 | 9 minutos; «Qué es una fracción» y la parte sin título no las usa ninguna pregunta, y el video de simplificar sustituye la explicación larga de S4. |
| ☐ | **ARI-16** Operar con fracciones y el orden de resolución | 9:38 | 7:52 | — | S1 «Sumar y restar fracciones» → V02 | El video de sumar fracciones explica por qué hace falta el mismo denominador; Coli se queda con el procedimiento. |
| ☐ | **ARI-18** Qué es un porcentaje y los tres cálculos | 6:45 | 4:45 | S1 «El porcentaje» (39 s) | S4 «El factor de aumento y de disminución» → V05 | «El porcentaje» (S1) lo repite S2; el video del porcentaje como factor sustituye S4. |
| ☐ | **ARI-19** Aplicar y deshacer un porcentaje | 5:57 | 5:24 | S4 «La reversión» (33 s) | — | «La reversión» repite S1. |
| ☐ | **ARI-21** Porcentaje ¿de qué? | 8:36 | 6:33 | S3 «Comisiones por tramos» (74 s); S5 «Dos grupos que se solapan» (49 s) | — | Comisiones por tramos y los dos grupos que se solapan casi no salen. |

### Se quedan igual (10)

ARI-03, ARI-04, ARI-06, ARI-08, ARI-10, ARI-12, ARI-13, ARI-14, ARI-17, ARI-20.

## Álgebra

### Se quitan (16, 98:40 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **ALG-06** La expresión de una figura y de una ganancia | 5:08 | Complementaria, pesa poco (0.33): la expresión de una figura ya sale en GEO, y la ganancia en ALG-01 S3. | — |
| ☐ | **ALG-22** Trabajo en equipo: la tasa 1/t | 6:01 | Trabajo en equipo: cero apariciones en la PAA. | — |
| ☐ | **ALG-23** Trabajo que cambia a mitad | 6:24 | Trabajo que cambia: cero apariciones en la PAA. | — |
| ☐ | **ALG-24** Distancia, velocidad y tiempo | 4:59 | Velocidad: cero apariciones; d = vt y sus despejes pasan a ALG-10 como fórmula que se despeja. | S1 «d = vt, y sus despejes» pasa a ALG-10 |
| ☐ | **ALG-25** Encuentro y alcance | 7:06 | Encuentro y alcance: cero apariciones en la PAA (7 min). | — |
| ☐ | **ALG-26** La velocidad media no es el promedio | 5:02 | Velocidad media: cero apariciones en la PAA. | — |
| ☐ | **ALG-42** Manipular potencias y el crecimiento exponencial | 8:43 | Complementaria de 8:43. Solo «en términos de una potencia conocida» se usa de verdad (va a ALG-41). En la tanda de hoy de Pato: decidir después de la tanda. ⚠️ En la tanda de hoy de la Cuenta Pato. | S2 «En términos de una potencia conocida» pasa a ALG-41 |
| ☐ | **ALG-47** Grado, identidad y coeficientes de un polinomio | 6:11 | Pesa poco (0.28). La identidad «para todo valor de x» pasa a ALG-03. | S3 «Iguales para todo valor de x» pasa a ALG-03 |
| ☐ | **ALG-48** El binomio al cubo, el trinomio al cuadrado y los cubos | 7:57 | Binomio al cubo y trinomio al cuadrado: cero apariciones en la PAA (8 min). | — |
| ☐ | **ALG-49** Agrupar y encadenar productos | 6:37 | Cero apariciones; en la tanda de hoy de Pato: decidir antes de gastar más. ⚠️ En la tanda de hoy de la Cuenta Pato. | — |
| ☐ | **ALG-50** De a + b y ab a a² + b² | 4:48 | Cero apariciones; la suma de los cuadrados desde a + b y ab (el truco que más sale) pasa a ALG-46. | S1 «La suma de los cuadrados» pasa a ALG-46 |
| ☐ | **ALG-51** Productos notables para calcular, comparar coeficientes y resolver | 5:37 | Cero apariciones; en la tanda de hoy de Pato. ⚠️ En la tanda de hoy de la Cuenta Pato. | — |
| ☐ | **ALG-56** Factorizar por agrupación | 5:04 | Agrupación: complementaria y casi no sale (0.1). | — |
| ☐ | **ALG-57** Cambio de variable y del área al lado | 6:07 | Complementaria (0.25); la cuadrática disfrazada pasa a ALG-64. | S1 «La cuadrática disfrazada» pasa a ALG-64 |
| ☐ | **ALG-58** Suma y diferencia de cubos | 6:12 | Suma y diferencia de cubos: una sola pregunta del banco y cero en la PAA. En la tanda de hoy de Pato. ⚠️ En la tanda de hoy de la Cuenta Pato. | — |
| ☐ | **ALG-62** Dos pasos de factorización y los opuestos (a − b) y (b − a) | 6:44 | Complementaria (0.21); los opuestos pasan a ALG-59. | S1 «Los opuestos» pasa a ALG-59 |

### Nivel 2: se quitan solo si quieres ir más lejos (4, 25:48 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **ALG-35** Promedio mínimo y el plan que conviene | 5:01 | Pesa poco (0.36); el promedio mínimo ya está en EST-14 y el plan que conviene casi no sale. | — |
| ☐ | **ALG-69** Desigualdades cuadráticas | 6:11 | Desigualdades cuadráticas: complementaria y pesa poco (0.39). En la tanda de hoy de Pato: decidir antes de gastar más. ⚠️ En la tanda de hoy de la Cuenta Pato. | — |
| ☐ | **ALG-70** Cambio de variable, valor absoluto y sistemas no lineales | 6:59 | Complementaria (0.44); suma y producto ya están en ALG-66. | — |
| ☐ | **ALG-72** Índices distintos y radicales anidados | 7:37 | Índices distintos y radicales anidados: complementaria y pesa poco (0.43), 7:37. | — |

### Se juntan (6 lecciones se vuelven parte de otra)

| ☐ | Lección | Coli | Se junta en | Partes que se van | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **ALG-02** Términos semejantes y la suma de polinomios | 5:05 | ALG-03 (8:00) | S1 «Las partes de una expresión» (67 s) | — | Polinomios casi no sale (2 apariciones). Términos semejantes y la suma se juntan con la resta en una sola lección. |
| ☐ | **ALG-07** Qué es una ecuación, cómo se despeja y cómo se comprueba | 4:43 | ALG-08 (7:01) | solo la portada y el ejemplo repetidos | S2 → V06 | El video «Despejar» sustituye la explicación de la operación contraria; lo que queda abre ALG-08. |
| ☐ | **ALG-33** Desigualdades con paréntesis, denominadores y dobles | 7:01 | ALG-32 (8:25) | S4 «Con la x en los tres: se parte en dos» (84 s); S5 «La incógnita abajo» (35 s) | — | Se junta con ALG-32: con paréntesis, con denominadores y la doble. |
| ☐ | **ALG-34** El entero del borde | 5:01 | ALG-36 (7:48) | S4 «Hacia abajo o hacia arriba» (84 s) | — | El entero del borde va con «razonar con desigualdades». |
| ☐ | **ALG-45** Multiplicar binomios | 5:08 | ALG-46 (8:21) | S3 «Con un número antes de la x» (48 s); S4 «Sin término común» (46 s) | — | Multiplicar binomios casi no sale por sí solo (0.02). Los cuatro productos y el atajo abren la lección de productos notables. |
| ☐ | **ALG-53** Diferencia de cuadrados | 4:33 | ALG-52 (7:29) | solo la portada y el ejemplo repetidos | — | Diferencia de cuadrados (4:33) se junta con factor común: la primera lección de factorizar. |

### Se quedan, con partes que se quitan o que sustituye un video (22)

| ☐ | Lección | Coli hoy | Coli después | Partes que se quitan | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **ALG-04** Sustituir y evaluar una expresión | 6:27 | 4:57 | S4 «Partir un segmento con expresiones» (90 s) | — | Partir un segmento con expresiones casi no sale (1 pregunta, 90 s). |
| ☐ | **ALG-09** Ecuaciones con denominadores | 5:19 | 4:25 | S2 «El valor excluido» (54 s) | — | «El valor excluido» no lo usa ninguna pregunta; ya se ve en ALG-59 S1. |
| ☐ | **ALG-11** Resolver lo que se pide, y las ecuaciones sin solución | 4:19 | 3:08 | S3 «El valor que la deja sin solución» (71 s) | — | «El valor que la deja sin solución» no lo usa ninguna pregunta. |
| ☐ | **ALG-15** Razón y proporción | 4:58 | 4:17 | — | S1 «Qué es una razón» → V09 | El video de razón y proporción sustituye «qué es una razón». |
| ☐ | **ALG-16** Regla de tres directa e inversa, y la variación | 4:49 | 3:50 | — | S1 «¿Directa o inversa?» → V09 | «¿Directa o inversa?» lo explica el video de razón y proporción; lo demás rinde mucho y se queda. |
| ☐ | **ALG-18** Parte-todo, razones encadenadas y la razón a/b | 4:52 | 4:52 | —nivel 2: S4 «De una razón a un porcentaje» (69 s) | — | De razón a porcentaje es ARI-18 otra vez. |
| ☐ | **ALG-27** Sistemas: sustitución e igualación | 6:11 | 5:01 | S4 «Por igualación» (70 s) | — | Igualación es la misma sustitución; casi no sale. |
| ☐ | **ALG-28** Sistemas por eliminación, y las dos rectas | 6:55 | 6:30 | — | S4 «La solución es el cruce» → V11 | El video de las dos rectas que se cruzan sustituye «la solución es el cruce». |
| ☐ | **ALG-29** Lo que pide la pregunta: combinaciones, parámetros y tres ecuaciones | 7:34 | 6:36 | S5 «La doble igualdad» (58 s) | — | La doble igualdad casi no sale. |
| ☐ | **ALG-30** Problemas de dos incógnitas | 7:59 | 6:40 | S3 «Los dígitos de un número» (79 s) | — | Los dígitos de un número ya están en ARI-14 S3. |
| ☐ | **ALG-32** Qué es resolver una desigualdad, y cómo se escribe la solución | 5:55 | 8:25 | — | S4 «En la recta numérica» → N04 | Desigualdades: 6 lecciones (33 min) para una sola pregunta por examen. Se quedan dos. Esta recibe ALG-33. |
| ☐ | **ALG-36** Razonar con desigualdades | 6:12 | 7:48 | S5 «Con valor absoluto» (37 s) | — | Recibe ALG-34; «con valor absoluto» no lo usa ninguna pregunta. |
| ☐ | **ALG-38** Las leyes de los exponentes | 6:23 | 4:40 | S5 «Área y volumen con monomios» (66 s) | S2 «De dónde salen» → V10 | «De dónde salen» lo explica el video de exponentes; área y volumen con monomios casi no sale. |
| ☐ | **ALG-39** Exponente cero y exponente negativo | 6:53 | 5:47 | — | S2 «De dónde salen» → V10 | «De dónde salen» el cero y el negativo: mismo video. |
| ☐ | **ALG-41** Ecuaciones exponenciales, y la desigualdad con potencias | 7:09 | 6:34 | S5 «Igualar bases desde la factorización prima» (53 s); S6 «La desigualdad con potencias» (45 s) | — | Igualar bases desde la factorización prima y la desigualdad con potencias casi no salen. Recibe ALG-42 S2. |
| ☐ | **ALG-46** El binomio al cuadrado y la suma por la diferencia | 7:03 | 8:21 | S5 «La suma por la diferencia» (49 s) | S2 «Por qué sale el doble» → V08 | Recibe ALG-45. El video del cuadrado que se parte sustituye «por qué sale el doble»; S5 se junta con S6. Recibe también la suma de los cuadrados (ALG-50 S1). |
| ☐ | **ALG-52** Factor común | 5:24 | 7:29 | — | S1 «La distributiva, al revés» → V07 | Factor común; el video de la distributiva al revés sustituye S1. Recibe ALG-53. |
| ☐ | **ALG-54** Trinomio cuadrado perfecto, y su raíz | 6:22 | 5:31 | S5 «La raíz de un trinomio cuadrado perfecto» (51 s) | — | La raíz de un trinomio cuadrado perfecto casi no sale. |
| ☐ | **ALG-61** Sumar, restar y simplificar fracciones algebraicas complejas | 8:41 | 6:14 | S1 «El mismo denominador» (63 s); S4 «Multiplicar y dividir» (84 s) | — | El banco no trae multiplicar ni dividir fracciones algebraicas; «el mismo denominador» se ve dentro de S2. |
| ☐ | **ALG-65** Completar el cuadrado y la fórmula general: dos, una o ninguna solución | 6:41 | 5:22 | S1 «Completar el cuadrado» (79 s) | — | Ninguna pregunta del banco pide completar el cuadrado; la fórmula general y el discriminante se quedan. |
| ☐ | **ALG-71** Ecuaciones con radicales | 7:36 | 7:02 | S2 «Una raíz igual a un negativo» (34 s) | — | Se queda; «una raíz igual a un negativo» va dentro de la solución extraña (S5). |
| ☐ | **ALG-73** Racionalizar y el conjugado | 7:10 | 5:32 | S3 «Con raíz cúbica» (40 s); S5 «Racionalizar el numerador» (58 s) | — | Con raíz cúbica y racionalizar el numerador casi no salen. |

### Se quedan igual (25)

ALG-01, ALG-03, ALG-05, ALG-08, ALG-10, ALG-12, ALG-13, ALG-14, ALG-17, ALG-19, ALG-20, ALG-21, ALG-31, ALG-37, ALG-40, ALG-43, ALG-44, ALG-55, ALG-59, ALG-60, ALG-63, ALG-64, ALG-66, ALG-67, ALG-68.

## Geometría

### Se quitan (3, 24:06 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **GEO-03** Complementarios y suplementarios con letra | 6:13 | Pesa poco (0.28) y repite GEO-02 con letra; la parte «con dos expresiones» pasa a GEO-02. | S1 «Con dos expresiones» pasa a GEO-02 |
| ☐ | **GEO-34** La ecuación de la circunferencia | 10:24 | La ecuación de la circunferencia: complementaria, pesa poco (0.4) y dura 10:24. | — |
| ☐ | **GEO-39** Dónde se cortan dos rectas | 7:29 | Complementaria (0.59); el punto donde se cortan dos rectas ya está en ALG-28. | — |

### Nivel 2: se quitan solo si quieres ir más lejos (3, 24:31 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **GEO-35** Puntos que equidistan y lugares geométricos | 10:05 | Lugares geométricos: complementaria de 10 min; la mediatriz ya está en GEO-38 S5 y el punto de un eje pasa a GEO-31. | S2 «El punto de un eje» pasa a GEO-31 |
| ☐ | **GEO-40** La recta en un problema: modelar, los ejes y la distancia | 8:24 | Complementaria (0.56), 8:24. | — |
| ☐ | **GEO-44** Mover la ecuación de una recta, una parábola o una circunferencia | 6:02 | Complementaria (0.5); mover una parábola ya está en FUN-15. | — |

### Se juntan (1 lecciones se vuelven parte de otra)

| ☐ | Lección | Coli | Se junta en | Partes que se van | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **GEO-01** Cómo se nombra y cómo se lee una figura | 5:06 | GEO-02 (7:09) | S3 «Lo que no se puede suponer» (32 s); S4 «Leer antes de calcular» (45 s) | — | Pesa poco (0.29). Cómo se nombra y lo que dicen las marcas abren la lección de ángulos. |

### Se quedan, con partes que se quitan o que sustituye un video (19)

| ☐ | Lección | Coli hoy | Coli después | Partes que se quitan | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **GEO-02** Clasificar un ángulo, el complementario y el suplementario | 4:55 | 7:09 | S3 «Los ángulos del reloj» (73 s) | — | Los ángulos del reloj no los usa ninguna pregunta. Recibe GEO-01 y GEO-03 S1. |
| ☐ | **GEO-05** Paralelas cortadas por una transversal | 7:26 | 4:33 | S5 «Cuando piden x + y» (47 s); S6 «Con dos expresiones» (80 s) | S2 «Iguales o suman 180°» → V13 | 7:26; «x + y» y «con dos expresiones» casi no salen. El video de las paralelas sustituye «iguales o suman 180°». |
| ☐ | **GEO-06** Los ángulos del triángulo y el ángulo exterior | 6:33 | 5:33 | — | S1 «Los tres suman 180°» → V13 | El video de las esquinas que se juntan sustituye «los tres suman 180°». |
| ☐ | **GEO-10** Pitágoras y las ternas que se reconocen de vista | 6:12 | 3:58 | — | S1 «Catetos e hipotenusa» → V12; S2 «De ida y de vuelta» → V12 | El video de Pitágoras sustituye catetos e hipotenusa y el ir y volver; Coli se queda con las ternas. |
| ☐ | **GEO-11** Pitágoras en un problema | 9:24 | 7:24 | S2 «El rectángulo y su diagonal» (120 s) | — | 9:24; «el rectángulo y su diagonal» (2 min) casi no sale. |
| ☐ | **GEO-13** Semejanza y Thales | 6:21 | 5:24 | S4 «Sombras y alturas» (57 s) | — | Sombras y alturas no las usa ninguna pregunta. |
| ☐ | **GEO-14** El factor de escala: perímetros con k, áreas con k² | 6:26 | 5:19 | — | S1 «Por k y por k²» → V15 | El video de la escala sustituye «por k y por k²». |
| ☐ | **GEO-15** Las rectas y los puntos notables del triángulo | 6:55 | 5:47 | S1 «Las cuatro rectas» (68 s) | — | Las cuatro rectas como lista no las usa ninguna pregunta; se nombran dentro de S2. |
| ☐ | **GEO-17** Las fórmulas de área | 6:46 | 5:20 | — | S1 «Las cinco fórmulas» → V14 | El video de dónde salen las fórmulas sustituye la presentación de las cinco. |
| ☐ | **GEO-18** Del área o el perímetro al lado | 5:55 | 5:02 | S1 «El cuadrado, al revés» (53 s) | — | El cuadrado al revés casi no sale. |
| ☐ | **GEO-22** Polígonos regulares, inscritos y circunscritos | 6:22 | 4:48 | S3 «Inscrito en el círculo» (94 s) | — | Inscrito en el círculo casi no sale. |
| ☐ | **GEO-24** El cubo y el prisma | 7:29 | 6:35 | — | S1 «Las partes de un sólido» → N05 | Las partes de un sólido las muestra el video nuevo N05 (el sólido que se abre). |
| ☐ | **GEO-25** El cilindro | 7:03 | 5:16 | S3 «Cuál pide el problema» (38 s) | S1 «Las tres piezas del cilindro» → N05 | Las tres piezas del cilindro las muestra N05; «cuál pide el problema» no lo usa ninguna pregunta. |
| ☐ | **GEO-28** Escalar un sólido: áreas con k², volúmenes con k³ | 6:19 | 2:41 | S2 «En porcentaje» (80 s); S3 «Al revés» (49 s) | S1 «Las medidas por 2» → V15 | El video de la escala sustituye S1; «en porcentaje» y «al revés» casi no salen. |
| ☐ | **GEO-30** Sólidos inscritos, de revolución y cortados | 6:15 | 4:28 | S3 «Igualar el volumen con el área» (107 s) | — | Igualar volumen con área casi no sale. |
| ☐ | **GEO-41** Trasladar y reflejar en los ejes | 5:04 | 3:28 | S1 «La imagen: P y P′» (24 s) | S2 «Trasladar: mover la x y la y» → N02; S4 «Reflejar en los ejes» → N02 | El video nuevo N02 (mover una figura en el plano) sustituye trasladar y reflejar en los ejes. |
| ☐ | **GEO-42** Rotar, y reflejar en el origen y en y = x | 4:42 | 2:51 | — | S1 «Girar 180° es reflejar en el origen» → N02; S2 «Girar 90°: el sentido decide» → N02 | El mismo video N02 muestra girar 180° y 90°. |
| ☐ | **GEO-43** Qué movimiento se aplicó, componer y deshacer | 7:08 | 5:41 | S4 «Dos que se juntan en uno» (87 s) | — | «Dos que se juntan en uno» casi no sale. |
| ☐ | **GEO-45** Seno, coseno y tangente en el triángulo rectángulo | 12:21 | 9:15 | S3 «Leer las razones en una figura» (73 s); S7 «Elevación y depresión» (113 s) | — | 12:21, la más larga. Su tema no salió en las formas oficiales transcritas, pero está en el temario; se quitan «leer las razones en una figura» y «elevación y depresión». |

### Se quedan igual (20)

GEO-04, GEO-07, GEO-08, GEO-09, GEO-12, GEO-16, GEO-19, GEO-20, GEO-21, GEO-23, GEO-26, GEO-27, GEO-29, GEO-31, GEO-32, GEO-33, GEO-36, GEO-37, GEO-38, GEO-46.

## Datos y probabilidad

### Se quitan (4, 21:29 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **EST-10** Comparar y juzgar: dos series, la variación y las razones por unidad | 4:57 | Complementaria y pesa poco (0.16). | — |
| ☐ | **EST-23** La dispersión en una gráfica y el valor atípico | 5:18 | Complementaria (0.27); el valor atípico pasa a EST-17 y «apretados o regados» lo muestra el video N09. | S3 «El valor atípico» pasa a EST-17 |
| ☐ | **EST-30** Contar con conjuntos, en figuras, en torneos y en páginas | 5:23 | Complementaria y pesa poco (0.29). | — |
| ☐ | **EST-37** La probabilidad condicional | 5:51 | Condicional: pesa poco (0.16) y la sostienen 1.5 preguntas; lo que sí sale (el grupo acotado de una tabla) ya está en EST-32 S2. | — |

### Nivel 2: se quitan solo si quieres ir más lejos (2, 12:32 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **EST-22** La distribución normal: la regla 68-95-99.7 y estandarizar | 7:18 | La distribución normal: complementaria y pesa poco (0.41), 7:18. | — |
| ☐ | **EST-38** La probabilidad geométrica | 5:14 | Probabilidad geométrica: complementaria y pesa poco (0.32). | — |

### Se juntan (6 lecciones se vuelven parte de otra)

| ☐ | Lección | Coli | Se junta en | Partes que se van | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **EST-02** Dato, variable, población y muestra en un mismo enunciado | 3:28 | EST-01 (6:08) | S3 «Un dato y un valor calculado» (44 s) | — | Dato, variable, población y muestra van juntos en una lección. |
| ☐ | **EST-06** Leer una gráfica de barras, de líneas o circular | 4:37 | EST-05 (5:34) | solo la portada y el ejemplo repetidos | S1 → N01; S3 → N01 | Leer cada tipo de gráfica lo explica el video N01; las barras apiladas y la circular quedan como práctica. |
| ☐ | **EST-07** Leer un histograma, un tallo y hoja y un diagrama de puntos | 4:34 | EST-05 (5:34) | solo la portada y el ejemplo repetidos | S1 → N01; S3 → N01 | Histograma y tallo y hoja: los explica el video N01; queda el diagrama de puntos. |
| ☐ | **EST-08** Leer un valor, sumar y comparar en una tabla o una gráfica | 3:27 | EST-09 (6:32) | S1 «Leer un valor» (33 s) | — | Leer un valor ya lo enseña el video N01; sumar y comparar van con los porcentajes en una gráfica. |
| ☐ | **EST-25** Ordenar: el factorial y las permutaciones | 6:25 | EST-24 (7:14) | S4 «Ordenar a todos con la fórmula: 0! = 1» (82 s) | — | El factorial y las permutaciones van con la regla del producto. |
| ☐ | **EST-29** Comités con condiciones | 5:36 | EST-28 (7:52) | S4 «Primero el cargo, luego el comité» (45 s) | — | «Al menos uno» y los comités con condiciones van juntos. |

### Se quedan, con partes que se quitan o que sustituye un video (10)

| ☐ | Lección | Coli hoy | Coli después | Partes que se quitan | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **EST-05** Leer una tabla: de frecuencias, acumulada y de doble entrada | 3:58 | 5:34 | — | S1 «La tabla de frecuencias» → N01 | Leer tablas y gráficas: tres lecciones se vuelven una con el video nuevo N01, que enseña a leer cada tipo de gráfica. |
| ☐ | **EST-16** Reconstruir los datos: con letras, consecutivos o con las tres medidas | 3:45 | 2:56 | S2 «Enteros consecutivos» (49 s) | — | Enteros consecutivos ya están en ARI-14. |
| ☐ | **EST-17** El valor extremo, la forma y el punto de equilibrio | 5:53 | 5:42 | — | S1 «El valor extremo» → V18 | El video del promedio («un dato muy grande jala») sustituye la explicación larga del valor extremo. Recibe el valor atípico de EST-23. |
| ☐ | **EST-19** Qué dice y qué no dice la desviación estándar | 5:22 | 4:29 | — | S1 «Lejos o cerca de la media» → N09 | La desviación se interpreta, no se calcula (el temario oficial lo dice); el video nuevo N09 la muestra. |
| ☐ | **EST-20** A cuántas desviaciones de la media | 5:38 | 4:29 | S4 «Quién destaca más» (69 s) | — | Se queda; «quién destaca más» casi no sale. |
| ☐ | **EST-24** Sumar o multiplicar las opciones | 4:19 | 7:14 | — | S1 «Una elección tras otra: se multiplica» → V19 | Recibe EST-25. El video del árbol de opciones sustituye «una elección tras otra». |
| ☐ | **EST-26** Combinaciones: cuándo el orden no importa | 5:57 | 4:55 | — | S2 «¿Se pueden intercambiar?» → V19 | Combinaciones: el video del comité sin orden sustituye «¿se pueden intercambiar?». |
| ☐ | **EST-28** «Al menos uno», juntos, separados y alternados | 5:55 | 7:52 | S3 «Separados: todos menos los juntos» (82 s) | — | Recibe EST-29; «separados» se resuelve con «juntos» (todos menos los juntos) y casi no sale. |
| ☐ | **EST-35** Eventos independientes, sin reemplazo y «al menos uno» | 6:24 | 4:49 | — | S3 «Al menos uno: 1 menos ninguno» → V20 | El video «al menos uno» sustituye S3. |
| ☐ | **EST-36** Probabilidad con combinaciones y permutaciones | 7:57 | 7:57 | —nivel 2: S4 «Juntos en una fila» (104 s) | — | «Juntos en una fila» ya está en EST-28. |

### Se quedan igual (16)

EST-01, EST-03, EST-04, EST-09, EST-11, EST-12, EST-13, EST-14, EST-15, EST-18, EST-21, EST-27, EST-31, EST-32, EST-33, EST-34.

## Funciones

### Se quitan (8, 35:54 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **FUN-03** Combinar evaluaciones, evaluar en una expresión y en un modelo | 5:22 | Complementaria y pesa poco (0.25). | — |
| ☐ | **FUN-19** El rango de una raíz y con el dominio recortado | 4:31 | Complementaria; «la raíz arranca en 0» pasa a FUN-18. | S1 «La raíz arranca en 0» pasa a FUN-18 |
| ☐ | **FUN-22** El cociente sin definir, las entradas incómodas y el dominio del resultado | 4:34 | Cero apariciones en la PAA. | — |
| ☐ | **FUN-23** Operar con expresiones | 4:32 | Cero apariciones en la PAA. | — |
| ☐ | **FUN-24** Componer dos veces y con expresiones | 4:21 | Complementaria y pesa poco (0.21). | — |
| ☐ | **FUN-25** La función que deshace y la compuesta al revés | 4:10 | Complementaria y pesa poco (0.1). | — |
| ☐ | **FUN-30** Otros patrones: potencias, letras, figuras y la fórmula | 4:08 | Complementaria y pesa poco (0.29). | — |
| ☐ | **FUN-32** Variación con potencias: el razonamiento del factor | 4:16 | Complementaria; el razonamiento del factor pasa a FUN-31. | S2 «El razonamiento del factor» pasa a FUN-31 |

### Nivel 2: se quitan solo si quieres ir más lejos (4, 18:29 de Coli)

| ☐ | Lección | Coli | Por qué | Qué se rescata |
|---|---|---|---|---|
| ☐ | **FUN-10** Modelar con una recta o una parábola, y el máximo | 5:50 | Complementaria; la cuota fija ya está en ALG-01 S3 y el máximo pasa a FUN-08. | S3 «El máximo está en el vértice» pasa a FUN-08 |
| ☐ | **FUN-14** El signo y dos gráficas: comparar y contar soluciones | 4:41 | Complementaria y pesa poco (0.39). | — |
| ☐ | **FUN-29** Sumar una progresión y el crecimiento geométrico | 4:50 | Complementaria (0.35); sumar una aritmética ya está en ARI-13 S4. | — |
| ☐ | **FUN-33** Variación en problemas: leyes físicas, encadenada y porcentajes | 3:08 | Complementaria y pesa poco (0.2). | — |

### Se juntan (4 lecciones se vuelven parte de otra)

| ☐ | Lección | Coli | Se junta en | Partes que se van | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **FUN-01** Qué es una función y cómo se escribe | 4:19 | FUN-02 (5:31) | S2 «f(x) no es f por x» (12 s); S5 «La variable que manda y la que obedece» (27 s) | S1 → N03 | Pesa poco (0.13). El video nuevo N03 (la máquina de entrada y salida) sustituye S1; lo que queda abre «evaluar». |
| ☐ | **FUN-13** Dónde crece y dónde decrece, máximos y mínimos | 3:46 | FUN-12 (5:45) | S3 «La gráfica de un problema» (39 s) | — | Crece, decrece, máximos y mínimos van con los cortes y el dominio en la gráfica. |
| ☐ | **FUN-17** El dominio de una fracción, y con dos condiciones | 6:08 | FUN-16 (7:50) | S5 «El dominio que pone el problema» (46 s) | — | El dominio de una raíz y el de una fracción van juntos. |
| ☐ | **FUN-20** Operar dos funciones en un punto | 3:10 | FUN-21 (4:55) | solo la portada y el ejemplo repetidos | — | Operar funciones en un punto: cero apariciones, pero es corta (3 min) y prepara componer. Se junta con FUN-21. |

### Se quedan, con partes que se quitan o que sustituye un video (4)

| ☐ | Lección | Coli hoy | Coli después | Partes que se quitan | Video que sustituye | Por qué |
|---|---|---|---|---|---|---|
| ☐ | **FUN-09** Los ceros, el signo y dónde se cortan dos gráficas | 7:35 | 6:09 | S2 «Con la fórmula, y en una cúbica» (86 s) | — | Ninguna pregunta pide la fórmula general (el banco lo dice); la cúbica casi no sale. |
| ☐ | **FUN-11** La exponencial: valor inicial, base, crecer y decaer | 6:13 | 5:30 | S5 «La vida media» (43 s) | — | La vida media casi no sale. |
| ☐ | **FUN-15** Mover, reflejar y la simetría de una gráfica | 4:23 | 3:05 | — | S1 «Arriba y abajo» → V17; S2 «Derecha e izquierda» → V17 | El video de mover y reflejar sustituye «arriba y abajo» y «derecha e izquierda». |
| ☐ | **FUN-18** El rango de una parábola y de un valor absoluto | 4:43 | 4:13 | S2 «Desde ax² + bx + c» (70 s) | — | Recibe la raíz que arranca en 0 (FUN-19 S1). «Desde ax² + bx + c» no lo usa ninguna pregunta. |

### Se quedan igual (13)

FUN-02, FUN-04, FUN-05, FUN-06, FUN-07, FUN-08, FUN-12, FUN-16, FUN-21, FUN-26, FUN-27, FUN-28, FUN-31.

## Lo que hay que cuidar

- **La tanda de hoy en la Cuenta Pato.** Corrige ALG-13, 42, 43, 49, 51, 58, 66, 68 y 69, y no se tocó nada de eso. Pero esta propuesta quita ALG-42, 49, 51 y 58 en el nivel 1 y ALG-69 en el nivel 2: si las palomeas, conviene avisarle a esa tanda para que no gaste en ellas.
- **Los quizzes (Línea E, Quizzes).** Siete temas se quedan sin lección porque la PAA no los pregunta (intereses, notación científica, conjuntos, trabajo, velocidad, álgebra de funciones y los productos notables complementarios). Sus quizzes tendrían que salir de la ruta o pasar a opcionales; se arreglaría en un hilo aparte.
- **Nada se borra.** Lo que se quita se archiva como ya se hace (`archivo/` en cantu-lessons), por si un día se arma otro curso, como el de la UANL.
- **Al aplicar.** Cada lección que se junta necesita una portada nueva y un renglón de Coli que conecte las dos mitades; el resto es quitar partes. Todo pasa por el candado antes de fusionar, y la numeración se rehace al final, una sola vez.
- **Lo que el dato no ve.** El banco dice qué parte enseña qué pregunta, pero no si una parte prepara otra. Por eso las partes de «qué es» o «de dónde sale» casi nunca se quitan solas: las sustituye un video.
