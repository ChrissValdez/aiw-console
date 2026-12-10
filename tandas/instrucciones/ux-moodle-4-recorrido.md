# Lote ux-moodle-4 · revisión completa de Moodle: {{AREA}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle-4` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`. Hoy es {{HOY}} en la PC (hora de
Monterrey; el servidor va en UTC; mide la hora con `date`).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y los scripts que escribas). Está fuera de git: no hagas
  commit ni push de nada en este trabajo.
- **Solo miras.** No instalas nada, no cambias ajustes, cursos, usuarios ni contraseñas, y no editas el código del repo.
  Los arreglos los hacen otros trabajos del lote, con lo que tú encuentres. {{PERMISO}}

## Para qué

El 9 y el 10 dic corrieron dos tandas sobre Moodle (https://metodocantu.com): la primera recorrió el sitio y arregló lo
que encontró, y la segunda hizo las diez decisiones de Chris y lo que quedó abierto. **Ahora Chris pidió una revisión
completa de todo Moodle, de una sola vez:** cada página, cada tipo de pregunta, como alumno y como maestro, en celular y
en compu, y los caminos que nadie ha probado, para arreglar lo que salga y dejar el sitio listo para alumnos de verdad.
La revisión se partió en diez recorridos que corren en paralelo; **el tuyo es: {{AREA}}.**

**Lo que te toca:** {{ALCANCE}}

**Los caminos que nadie ha probado y te tocan:** {{CAMINOS}}

**Fuera de tu alcance:** el contenido de las lecciones (sus textos, pasos, fórmulas y figuras: otro hilo los está
cambiando), el guion y la voz de Coli dentro de las lecciones, el banco de preguntas y el diseño de la landing de
metodocantu.com (Línea D). Si ves algo ahí, una línea en «Visto de paso» basta. Tampoco revisas las áreas de los otros
recorridos ({{OTRAS}}), salvo para seguir un camino que empieza en la tuya.

## Lee antes (en este orden, sin gastar de más: busca con grep antes de abrir lo grande)

1. `moodle/migracion/REGLAS.md` de tu carpeta: las secciones 3 (cómo se construye: el diseño lo manda el prototipo, Coli
   igual en todas las pantallas, tú, celular), 4 (lo que nunca se hace) y 7 (fotos y pruebas). Valen para ti.
2. **Lo que ya se encontró y se arregló** (busca tus páginas):
   - la tanda 1: `{{REG1}}/LISTA.md` (todo lo que se encontró, con sus códigos), los arreglos `{{REG1}}/f-*.md` y su
     verificación `{{REG1}}/verificar.md`;
   - la tanda 2: las diez decisiones de Chris en `{{REG1}}/REPORTE-PARA-CHRIS.md`, los arreglos `{{REG2}}/d-datos.md`,
     `{{REG3}}/d-tema.md`, `{{REG2}}/d-tutor.md` y `{{REG2}}/d-pantallas.md`, y la verificación final
     `{{REG3}}/v-final.md`;
   - las auditorías de antes de las tandas, en `{{REG1}}/previas/`, solo para lo que las tandas no cerraron.
   **Saca la lista de lo que sigue abierto en tu área** (lo que quedó «Sigue», «a medias», «no arreglé» o «Para después»)
   y de lo que se arregló en ella (para comprobar que sigue bien).
3. **Dónde está el código de hoy:** las tandas instalan desde sus ramas, que todavía no están en `main`. El dashboard de
   hoy es tu carpeta (sale de `tanda/ux-moodle-2/d-pantallas`); el tema de hoy está en la rama `tanda/ux-moodle-2/d-tema`
   y el tutor en la rama `tanda/ux-moodle-2/d-tutor` de `{{MC}}/metodo-cantu-tutor`. Léelos con
   `git show <rama>:<ruta>` o `git grep <texto> <rama>`, sin cambiar de rama ninguna carpeta.
4. Las herramientas que ya existen, para no escribir otra igual: `moodle/revision-ux/LEEME.md` (`recorrido-ux.mjs`:
   fotos en 10 anchos, medidas de acomodo, toques y axe), `moodle/pruebas/LEEME.md` (`pruebas.mjs`), en
   `moodle/migracion/herramientas/` sobre todo `fotos-etapa84.mjs`, `auditoria-alumno.mjs`,
   `auditoria-maestro-admin.mjs` y `cuenta-intacta.php`, y los scripts que dejaron los trabajos de las tandas en sus
   carpetas de `{{REG1}}`, `{{REG2}}` y `{{REG3}}`.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Otros recorridos usan las demás cuentas al mismo tiempo; si entraras con
  una que no es tuya, le cerrarías la sesión o le cambiarías los datos a otro trabajo.
- **Las contraseñas** viven solo en el servidor, en `/root/migracion/.clave-<cuenta>` (por ejemplo `.clave-prueba2`,
  `.clave-maestro`, `.clave-admin-piloto`). Tu script las lee por ssh en el momento, sin imprimirlas ni guardarlas en un
  archivo, como lo hacen las herramientas de arriba. El servidor es `root@` + la IP de
  `moodle/migracion/servidor-nuevo.txt`; entra con `ssh -o BatchMode=yes`. Nunca entres con `admin` (la cuenta de
  Chris) ni con las de carga, y nunca escribas una contraseña equivocada más de una vez (la cuenta se bloquea).
- **Antes de entrar y al terminar,** deja cada cuenta como estaba con `cuenta-intacta.php` (`antes` al empezar y
  `despues` al terminar, cada cuenta tuya; el uso está en su encabezado), salvo donde arriba diga otra cosa.
- **En el servidor solo lees:** consultas de solo lectura a la base (`mariadb moodle -e "SELECT …"`), los registros de
  nginx y PHP, y las páginas pintadas por `/opt/piloto/foto-*.php`. Nada que escriba, nada de `instalar.sh`, nada de
  `purge_caches`.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, como las herramientas. Con las barras de desplazamiento a la
  vista (REGLAS §7). axe está en `{{MC}}/moodle-503/public/lib/behat/axe/axe.min.js`.
- **Coli no gasta:** nunca le escribas de verdad a Coli, ni le pidas voz, ni le preguntes al coach con IA. Si necesitas
  ver una respuesta, contéstala en el navegador sin ir al servidor, como hacen `recorrido-ux.mjs` y `fotos-etapa84.mjs`.
- **Nada sale del sitio:** no envíes correos (ni el de «olvidé mi contraseña»), mensajes a personas ni nada a otro
  servicio.

## Qué revisas

En **cada página** de tu área (haz primero la lista de páginas, y al final di cuáles viste), al menos en **390 (celular),
768 táctil, 1024 táctil, 1366 y 1920**, y en 600, 900 y 1180 donde cambie el acomodo:

1. **Lo que sigue abierto y lo arreglado:** para cada punto de la lista que sacaste, di si quedó **Arreglado**, si
   **Sigue**, si **Cambió** (a medias o salió otra cosa) o si **Regresó** (estaba arreglado y se volvió a romper), con la
   evidencia (foto o medida).
2. **Como usuario:** al llegar, ¿se entiende qué es la página y qué hacer después? ¿Hay un solo siguiente paso claro?
   ¿Se puede regresar sin el botón del navegador? ¿Los nombres y las cifras dicen lo mismo que en las otras pantallas?
   ¿Cómo se ve vacío y con muchos datos? ¿Hay textos de usted, en inglés, sin traducir (`[[clave]]`, `{$a}`) o con
   faltas?
3. **El acomodo:** nada se sale a lo ancho, nada se corta, nada se encima, nada fijo tapa algo que se toca, los toques
   con el dedo miden al menos 44 px, la letra se lee, los tamaños intermedios se ven tan bien como el celular y la compu.
4. **Que funcione y esté conectado:** cada liga y cada botón llega a donde dice, lo que se despliega abre y cierra con
   un clic de verdad (con el dedo en 390, con el ratón en 1366), sin errores de JavaScript, de PHP ni archivos que
   fallen. Lo que hace el usuario llega a donde debe (por ejemplo, una lección vista aparece en su avance).
5. **Accesibilidad y velocidad:** axe a 390 y 1366, el peso de la página (lo que baja y cuántos archivos), el tiempo del
   servidor (mediana de 3 con la caché caliente), el tiempo hasta que se puede usar en celular con red lenta (3G
   simulada) y si brinca al cargar (CLS).

Antes de dar algo por error, compruébalo dos veces (otra carga, otro ancho) y mira tu foto: los recorridos automáticos
marcan cosas que no son errores (la etapa 84 y `{{REG1}}/verificar.md` traen ejemplos). No las persigas.

## Qué entregas

**El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
idea por viñeta. Sin contraseñas, correos, teléfonos ni nombres de personas.

1. `RESULTADO: …` (primer renglón) y un título.
2. **En corto:** cinco viñetas como máximo, lo más importante primero.
3. **Las páginas que viste** (una tabla: página, anchos, cuenta) y las que no pudiste ver, con el porqué.
4. **Lo de antes:** una tabla con cada punto que seguía abierto o se había arreglado en tu área: «Arreglado», «Sigue»,
   «Cambió» o «Regresó», con su código de antes y la evidencia.
5. **Lo nuevo,** de lo más grave a lo menos. Cada punto con un código propio (`{{PREFIJO}}-01`, `{{PREFIJO}}-02`…) y:
   - **Qué pasa** y **dónde** (página, ancho, cuenta), con su foto o medida;
   - **Por qué importa** para el alumno o el maestro;
   - **De dónde viene:** el archivo y el renglón que lo causa, en el código de hoy (punto 3 de «Lee antes»);
   - **El arreglo que propones,** concreto;
   - **Complemento:** `tema`, `dashboard`, `tutor`, `landing`, `núcleo` (Moodle o Boost: no se modifica) o `servidor`;
   - **Tipo:** `arreglo` si está mal y ya hay una regla, un patrón del sitio o el prototipo que dice cómo debe quedar
     (eso se corrige sin preguntar), o `decisión` si para arreglarlo hay que escoger cómo se ve o qué dice (eso es de
     Chris: da dos o tres opciones y la que recomiendas);
   - **Prioridad:** alta (rompe, confunde o se ve roto), media (estorba) o baja (detalle).
6. **Los caminos que nadie había probado:** cada uno con qué hiciste, qué pasó y si está bien.
7. **Lo que está bien** (corto: para que nadie lo toque).
8. **Visto de paso** (fuera de tu área) y **lo que no pudiste probar**, con el porqué.

**Las fotos** en `{{TRABAJO}}/fotos/`, a lo más 40, con nombres que digan el punto (`{{PREFIJO}}-03-1024t-temario.png`)
y con el contacto del pie tapado, como hacen las herramientas. Míralas antes de darlas por buenas.

## Al terminar

- Corre `cuenta-intacta.php despues` en cada cuenta tuya (salvo la excepción de arriba) y anota en el reporte cómo
  quedaron.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- Cambia el primer renglón a `RESULTADO: LISTO`.
