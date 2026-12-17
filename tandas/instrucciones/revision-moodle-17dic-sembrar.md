# Lote revision-moodle-17dic · armar el corpus de la revisión y sembrarle errores conocidos

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `revision-moodle-17dic`
(Línea A, Dashboard; lo administra la Cuenta Chris y lo corre la Cuenta Pato). Tu carpeta es un worktree de `{{REPO}}`
en la rama `{{RAMA}}`, que sale de `origin/migracion`: el código que está instalado en el sitio (el 15 dic: dashboard
0.6.8, tema 0.6.103 y tutor 0.11.1). Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (tus scripts, salidas y fotos sin sembrar), fuera de git.
- **No haces commit ni push,** no instalas nada y no cambias el sitio: ni ajustes, ni datos, ni cuentas.

## Para qué

Chris quiere una revisión completa de Moodle (el sitio del alumno, el panel del maestro, Coli y el código), y antes
quiere saber **qué modelo revisa mejor: Opus 5.5 o Fable 5.2**. Se mide igual que en las lecciones de mate el 17 dic
(`{{ANEXOS}}/mate-experimento-modelos-17dic.md` y `mate-prueba-grande-modelos-17dic.md`): se arma un corpus, se le
siembran errores conocidos sin decirle a nadie dónde, y los dos modelos lo revisan por separado. Un juez cuenta cuántos
encontró cada uno, cuántas falsas alarmas dio y qué errores reales (no sembrados) vio.

**Tú armas ese corpus y siembras los errores.** Después de ti, `rev-opus` y `rev-fable` revisan el corpus a ciegas, el
`juez` califica y junta la lista, dos trabajos con Fable arreglan y `verificar` comprueba en el sitio.

## Lo que entregas

### 1 · El corpus, en `{{CORPUS}}/`

Es **la foto fiel de Moodle de hoy**, lo único que van a ver los revisores. No lleva nada que delate la siembra: ni
nombres, ni comentarios, ni fechas de archivo distintas, ni notas.

- **`fotos/`:** unas **60 a 80 fotos PNG** del sitio real, tomadas con tus cuentas sin guardar nada:
  - **Quién y dónde:** el visitante (portada, entrar); el alumno (Inicio, Resumen del curso en Matemáticas y en Español,
    Temario de las dos, una lección de mate y una de español, Coli abierto sin escribirle, la portada de un quiz, la
    revisión de un intento aprobado y de uno no aprobado, Simuladores, Historial, Tu desempeño en las dos materias, un
    diagnóstico, Meta y fecha, Errores que reporté, Calificaciones y Tu perfil); y la maestra (Inicio, panel, el grupo,
    la ficha de dos alumnos, Quizzes, el detalle de un quiz, Reportes y un reporte).
  - **Anchos:** todo en celular (390 × 844, escala 2). En compu (1366 × 768) lo que cambia de acomodo: el Resumen, el
    Temario, la lección, Tu desempeño y las páginas de la maestra.
  - **Alto:** cada foto, a lo más una pantalla y media. Una página larga va en tramos (`-a`, `-b`, `-c`), para que se
    lean las letras.
  - **Nombres:** `NN-rol-pagina-ancho.png` (por ejemplo `07-alumno-temario-mate-390.png`), numerados en el orden del
    recorrido. Tapa el contacto del pie, como en los reportes de antes.
  - Usa lo que ya hay: `moodle/revision-ux/recorrido-ux.mjs`, `moodle/pruebas/pruebas.mjs` y las herramientas de
    `moodle/migracion/herramientas/` (REGLAS §7: `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
    la PC). Tu script va en `{{TRABAJO}}`.
- **`paginas.md`:** una tabla con cada foto: quién, qué página, la dirección (sin dominio), el ancho y para qué sirve
  esa página, en una línea. Sin opiniones.
- **`codigo/`:** **15 a 25 archivos** del código instalado (de tu rama), con su ruta de siempre debajo de
  `codigo/dashboard/`, `codigo/tema/` y `codigo/tutor/` (el tutor, de la rama `migracion` de
  `{{MC}}/metodo-cantu-tutor`, leído con `git show`, sin cambiar de rama esa carpeta). En total, a lo más 400 KB. Escoge
  lo que más pesa si falla:
  - lo que decide quién ve y hace qué: las páginas y servicios que guardan algo (reportes, ruta, meta, Coli), con su
    `require_login`, sus capacidades y su `sesskey`, y lo que limita a la maestra a sus alumnos;
  - lo que calcula lo que se le enseña al alumno y a la maestra: lo dominado, la ruta, el aprobado con 80 (y la vara de
    antes), el progreso, el simulador;
  - los topes de Coli (en pesos al mes, la voz incluida) y lo que hace cuando no hay saldo o el servidor no contesta;
  - la revisión del quiz que arma el tema.
  - Agrega `codigo/LEEME.md` con cada archivo y qué hace, en una línea.
- **`contexto/`:** lo que un revisor necesita para no marcar como error algo que Chris decidió:
  - `REGLAS.md`: copia de `{{REGLAS}}` de tu rama;
  - `decisiones.md`: las decisiones de Chris que siguen vigentes sobre lo que se ve y se calcula en Moodle (a lo más 80
    renglones, una por viñeta), sacadas de `{{MC}}/_tandas/registro/ux-moodle-4/REPORTE-FINAL-4.md` a
    `ux-moodle-8/REPORTE-FINAL-8.md` y de `ux-moodle-5/REPORTE-PARA-CHRIS-5.md`. Solo lo decidido, sin hallazgos.
- **`LEEME.md`:** qué es el corpus y cómo está acomodado, en diez renglones, sin hablar de errores sembrados.

### 2 · Los errores sembrados: 12, uno por foto o archivo

Cada uno tiene que parecer un error de verdad: mismo estilo, misma letra, mismo tono, nada que brinque a la vista. Nunca
dos en la misma foto o el mismo archivo. Todo lo demás del corpus queda limpio.

- **8 en fotos,** metidos **solo en el navegador de la foto** (con `page.evaluate` antes de tomarla, sobre el sitio
  real, sin guardar nada):
  - **3 de los que las pruebas automáticas ya miden** (`moodle/pruebas/todo.mjs`): un texto sin traducir (`[[clave]]` o
    `{$a}`), la palabra «PAA» frente al alumno (para él es «el examen») y algo que se sale a lo ancho en el celular.
  - **5 que solo ve quien lee con cuidado:** una cifra que no cuadra con otra foto (por ejemplo, lo que la maestra ve de
    un alumno contra lo que ve el alumno); una cuenta que no cuadra dentro de la misma foto («6 de 8 · 80 %»); una fecha
    equivocada o sin año donde el sitio pone año; una falta de ortografía o un «usted» en un botón o un título; y una
    tarjeta encimada, cortada o desalineada.
- **4 en el código** (solo en la copia del corpus; nunca en tu rama ni en el sitio), que sigan siendo PHP válido:
  - una página o servicio que guarda algo sin `require_sesskey()` o sin revisar la capacidad;
  - una consulta que mete un dato del usuario pegado al SQL, en lugar de con parámetro;
  - una vara movida apenas (por ejemplo, `>` donde va `>=`), para que un 80 exacto no apruebe o no cuente como dominado;
  - un tope de Coli que deja de contar algo (por ejemplo, el gasto de la voz) o una lista de la maestra que deja de
    filtrar por su grupo.
- **Compruébalo:**
  - abre cada foto sembrada con Read, al tamaño en que la verá el revisor, y confirma que el error se alcanza a ver; si
    no, rehazla o cámbiala por otra;
  - `php -l` a cada archivo sembrado (en la PC si hay PHP; si no, sobre una copia en `/tmp` del servidor, que borras);
  - al final, pon la misma fecha de modificación a todos los archivos del corpus (con un script de node) y quita los
    metadatos de las fotos.
- **La clave, en `{{CLAVE}}/`** (fuera del corpus y del registro del lote: los revisores no la ven):
  - `clave.md` y `clave.json`, con cada error: código (`S01` a `S12`), dónde (foto, o archivo y renglón), qué cambiaste
    (antes → después), su tipo (`lo-miden-las-pruebas` o `solo-un-lector`), a quién le haría daño y una **marca**: un
    texto corto y único del error, para comprobar al final que nunca llegó al sitio;
  - la lista de las fotos y los archivos limpios;
  - tus scripts de siembra (para repetir la medición otro día).

### 3 · Lo que mediste del sitio, en tu reporte

- **Las versiones instaladas** de los tres complementos, leídas por ssh (`version.php` de cada uno). Los trabajos de
  arreglo las usan para saber que nadie instaló en medio. Si no son las de tu rama, anótalo arriba de todo.
- **En corto:** cuántas fotos y archivos tiene el corpus, cuántos errores sembraste y cuántos descartaste (y por qué).
- **No pongas en el reporte dónde están los errores** (el reporte lo pueden ver los revisores): eso vive solo en la clave.

## Las reglas

- **Lee** `{{REGLAS}}` (secciones 1, 4, 5 y 7, y «Antes de fusionar»). Donde dice `../algo`, es `{{MC}}/algo`.
- **Tus cuentas, y solo esas:** {{CUENTAS}}. Las contraseñas se leen por ssh en el momento (`/root/migracion/.clave-…`),
  sin imprimirlas ni guardarlas. `cuenta-intacta.php antes` al empezar y `despues` al terminar, con cada una. Nunca
  `admin` (la cuenta de Chris).
- **Los candados están prendidos:** lee en `moodle/migracion/reportes/candados.md` cómo entran las cuentas de prueba;
  nunca apagues un candado, nunca apruebes un cambio de aparato y no dejes una cuenta bloqueada.
- **Solo miras:** no envías formularios, no empiezas intentos, no le escribes a Coli ni le pides voz (gastan), no
  instalas ni limpias cachés. Lo que veas mal de verdad mientras tomas las fotos **no lo anotas**: lo tienen que
  encontrar los revisores.
- **Si algo de la PC o del servidor falla dos veces,** escribe `RESULTADO: DETENIDO — <por qué>` y termina.

## Al terminar

- `cuenta-intacta.php despues` con cada cuenta tuya.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh). Si algo queda vivo, el lanzador se queda esperando.
- Cambia el primer renglón de tu reporte a `RESULTADO: LISTO`.
