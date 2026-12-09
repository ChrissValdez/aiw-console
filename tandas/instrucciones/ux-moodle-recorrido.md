# Lote ux-moodle · recorrido de UI/UX de Moodle: {{AREA}}

Trabajas solo y nadie te va a contestar: no hagas preguntas. Eres el trabajo `{{ID}}` del lote `ux-moodle` (Línea A,
Dashboard). Tu carpeta es un worktree propio de `{{REPO}}` en la rama `{{RAMA}}`, al día con `origin/migracion` (el
código que está instalado en el sitio). Hoy es {{HOY}} en la PC (hora de Monterrey; el servidor va en UTC).

- **Tu reporte:** `{{REPORTE}}`. Créalo en tus primeros minutos y actualízalo después de cada paso. Su primer renglón es
  `RESULTADO: EN CURSO` mientras trabajas, y al final `RESULTADO: LISTO` o `RESULTADO: DETENIDO — <por qué>`. Si ya
  existe, sigue desde donde se quedó.
- **Tu carpeta de trabajo:** `{{TRABAJO}}` (fotos, medidas y los scripts que escribas). Está fuera de git: no hagas
  commit ni push de nada en este trabajo.
- **Solo miras.** No instalas nada, no cambias ajustes, cursos, usuarios ni contraseñas, y no editas el código del repo.
  Los arreglos los hacen otros trabajos del lote, con lo que tú encuentres.

## Para qué

Chris pidió un recorrido completo de Moodle (https://metodocantu.com) como alumno y como maestro, con ojos de usuario:
que todo se entienda, se vea bien en cada tamaño, funcione y esté conectado, y que lo que ya se reportó antes de verdad
quedó arreglado. El recorrido se partió por áreas para correr en paralelo; **la tuya es: {{AREA}}.**

**Lo que te toca:** {{ALCANCE}}

**Fuera de tu alcance:** el contenido de las lecciones (sus textos, pasos, fórmulas y figuras: otro hilo los está
cambiando), el guion y la voz de Coli dentro de las lecciones, el banco de preguntas y el diseño de la landing de
metodocantu.com (Línea D). Si ves algo ahí, una línea en «Visto de paso» basta. Tampoco revisas las áreas de los otros
trabajos ({{OTRAS}}), salvo para seguir un camino que empieza en la tuya.

## Lee antes (en este orden, sin gastar de más: busca con grep antes de abrir lo grande)

1. `moodle/migracion/REGLAS.md` de tu carpeta: las secciones 3 (cómo se construye: el diseño lo manda el prototipo, Coli
   igual en todas las pantallas, tú, celular), 4 (lo que nunca se hace) y 7 (fotos y pruebas). Valen para ti.
2. Las auditorías anteriores, en `{{PREVIAS}}`: `alumno/REPORTE-ALUMNO.md`, `maestro/REPORTE.md`,
   `conexiones/REPORTE.md`, `revision-ux/REPORTE-REVISION-UX.md` y `recorrido-ux-2/RESUMEN.md` (este es grande: busca
   tus páginas). **Saca la lista de todo lo que reportaron de tu área.**
3. Qué se arregló después: los reportes de las etapas 67 a 84 en `moodle/migracion/reportes/` (empieza por la 84, que
   cerró lo técnico abierto el 8 dic, y busca tus páginas en las demás) y `moodle/migracion/reportes/pendientes.md`
   (busca tus páginas).
4. Las herramientas que ya existen, para no escribir otra igual: `moodle/revision-ux/LEEME.md` (`recorrido-ux.mjs`:
   fotos en 10 anchos, medidas de acomodo, toques y axe), `moodle/pruebas/LEEME.md` (`pruebas.mjs`), y en
   `moodle/migracion/herramientas/` sobre todo `fotos-etapa84.mjs`, `auditoria-alumno.mjs`,
   `auditoria-maestro-admin.mjs` y `cuenta-intacta.php`.

## Cómo entras al sitio

- **Tus cuentas, y solo esas:** {{CUENTAS}}. Otros trabajos del lote usan las demás cuentas al mismo tiempo; si entraras
  con una que no es tuya, le cerrarías la sesión o le cambiarías los datos a otro trabajo.
- **Las contraseñas** viven solo en el servidor, en `/root/migracion/.clave-<cuenta>` (por ejemplo `.clave-prueba2`,
  `.clave-maestro`, `.clave-admin-piloto`). Tu script las lee por ssh en el momento, sin imprimirlas ni guardarlas en un
  archivo, como lo hacen las herramientas de arriba. El servidor es `root@` + la IP de
  `moodle/migracion/servidor-nuevo.txt`; entra con `ssh -o BatchMode=yes`. Nunca entres con `admin` (la cuenta de
  Chris) ni con las de carga.
- **Antes de entrar y al terminar,** deja cada cuenta como estaba con `cuenta-intacta.php` (`antes` al empezar y
  `despues` al terminar, cada cuenta tuya; el uso está en su encabezado).
- **En el servidor solo lees:** consultas de solo lectura a la base (`mariadb moodle -e "SELECT …"`), los registros de
  nginx y PHP, y las páginas pintadas por `/opt/piloto/foto-*.php`. Nada que escriba, nada de `instalar.sh`, nada de
  `purge_caches`.
- **El navegador:** `puppeteer-core` de `{{MC}}/cantu-lessons/tools/render` y el Chrome de
  `C:/Program Files/Google/Chrome/Application/chrome.exe`, como las herramientas. Con las barras de desplazamiento a la
  vista (REGLAS §7). axe está en `{{MC}}/moodle-503/public/lib/behat/axe/axe.min.js`.
- **Coli no gasta:** nunca le escribas de verdad a Coli, ni le pidas voz, ni le preguntes al coach con IA. Si necesitas
  ver una respuesta, contéstala en el navegador sin ir al servidor, como hacen `recorrido-ux.mjs` y `fotos-etapa84.mjs`.
{{NOTA_CUENTAS}}

## Qué revisas

En cada página de tu área, al menos en **390 (celular), 768 táctil, 1024 táctil, 1180, 1366 y 1920**, y en 600 y 900
donde cambie el acomodo:

1. **Lo ya reportado:** para cada punto de la lista que sacaste de las auditorías anteriores, di si quedó **Arreglado**,
   si **Sigue** o si **Cambió** (se arregló a medias o salió otra cosa), con la evidencia (foto o medida).
2. **Como usuario:** al llegar, ¿se entiende qué es la página y qué hacer después? ¿Hay un solo siguiente paso claro?
   ¿Se puede regresar sin el botón del navegador? ¿Los nombres y las cifras dicen lo mismo que en las otras pantallas
   (por ejemplo, el mismo tema, el mismo avance o el mismo nombre de un botón)? ¿Cómo se ve vacío (sin intentos, sin
   simulador, sin lecciones) y con muchos datos? ¿Hay textos de usted, en inglés, sin traducir (`[[clave]]`, `{$a}`) o
   con faltas?
3. **El acomodo:** nada se sale a lo ancho, nada se corta, nada se encima, nada fijo tapa algo que se toca, los toques
   con el dedo miden al menos 44 px, la letra se lee, los tamaños intermedios (768 a 1180) se ven tan bien como el
   celular y la compu, y las barras de desplazamiento no quedan a media pantalla.
4. **Que funcione y esté conectado:** cada liga y cada botón de tu área llega a donde dice, lo que se despliega abre y
   cierra con un clic de verdad (con el dedo en 390, con el ratón en 1366), sin errores de JavaScript, de PHP ni archivos
   que fallen. Lo que hace el alumno llega a donde debe (por ejemplo, una lección vista aparece en su avance).
5. **Accesibilidad y velocidad:** axe a 390 y 1366, tiempo del servidor (mediana de 3 con la caché caliente) y si la
   página brinca al cargar (CLS).

Antes de dar algo por error, compruébalo dos veces (otra carga, otro ancho) y mira tu foto: el recorrido automático de
antes marcó cosas que no eran errores (la 84 trae la lista en «Lo que dijo el recorrido de hoy»). No las persigas.

## Qué entregas

**El reporte (`{{REPORTE}}`), para Chris, que no es técnico:** español claro, frases cortas, subtítulos pequeños, una
idea por viñeta. Sin contraseñas, correos, teléfonos ni nombres de personas.

1. `RESULTADO: …` (primer renglón) y un título.
2. **En corto:** cinco viñetas como máximo, lo más importante primero.
3. **Lo ya reportado:** una tabla con cada punto anterior de tu área: «Arreglado», «Sigue» o «Cambió», y la evidencia.
4. **Lo nuevo,** de lo más grave a lo menos. Cada punto con un código propio (`{{PREFIJO}}-01`, `{{PREFIJO}}-02`…) y:
   - **Qué pasa** y **dónde** (página, ancho, cuenta), con su foto o medida;
   - **Por qué importa** para el alumno o el maestro;
   - **De dónde viene:** el archivo y el renglón que lo causa, buscado en el código de tu carpeta (tema en
     `moodle/theme_metodocantu/`, dashboard en `moodle/metodocantu_dashboard/`, tutor en `{{MC}}/metodo-cantu-tutor/`);
   - **El arreglo que propones,** concreto;
   - **Complemento:** `tema`, `dashboard`, `tutor`, `landing`, `núcleo` (Moodle o Boost: no se modifica) o `servidor`;
   - **Tipo:** `arreglo` si está mal y ya hay una regla, un patrón del sitio o el prototipo que dice cómo debe quedar
     (eso se corrige sin preguntar), o `decisión` si para arreglarlo hay que escoger cómo se ve o qué dice (eso es de
     Chris: da dos o tres opciones y la que recomiendas);
   - **Prioridad:** alta (rompe, confunde o se ve roto), media (estorba) o baja (detalle).
5. **Lo que está bien** (corto: para que nadie lo toque).
6. **Visto de paso** (fuera de tu área) y **lo que no pudiste probar**, con el porqué.

**Las fotos** en `{{TRABAJO}}/fotos/`, a lo más 40, con nombres que digan el punto (`{{PREFIJO}}-03-1024t-temario.png`)
y con el contacto del pie tapado, como hacen las herramientas. Míralas antes de darlas por buenas.

## Al terminar

- Corre `cuenta-intacta.php despues` en cada cuenta tuya y anota en el reporte que quedaron como estaban.
- Detén todo lo que arrancaste (Chrome, servidores locales, ssh, tareas de fondo). Si algo queda vivo, el lanzador se
  queda esperando.
- Cambia el primer renglón a `RESULTADO: LISTO`.
