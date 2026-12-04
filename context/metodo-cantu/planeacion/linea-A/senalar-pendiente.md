# «Señalar»: lo que falta para terminarlo (para retomar)

> **Histórico (4 dic 2026, 12:05 UTC):** ya se terminó. Se fusionó en la rama `migracion` (PR 318 de
> `metodo-cantu-dashboard`) y la etapa 45 lo instala en el servidor. Lo de abajo queda como registro.

> **4 dic 2026, 06:45 UTC.** Se detuvo a la mitad porque a Chris le quedaba 1 % de uso. Retomar desde aquí, sin repetir.
> Rama: `claude/project-thread-tz1h3h` de `metodo-cantu-dashboard`, **sobre `migracion`** (el código vivo de Moodle 5.3;
> `main` tiene el complemento viejo 0.4.5c). El PR va contra `migracion`. Nada está fusionado ni instalado.

## Lo que Chris decidió (3 y 4 dic)

- **Opción 1:** los reportes se guardan en Moodle, en el propio dashboard, con estados y respuesta al alumno.
- **Quién los ve:** solo el maestro asignado al curso y el administrador (el gestor no).
- **El botón se llama «Señalar»**, en la barra de arriba de la lección, antes de la bolita (en Moodle no hay engrane ahí).
- **Estilo Recortes de Windows:** al tocarlo, toda la lección se pone gris; lo que el alumno encuadra queda a color (un
  hueco en el velo). Un toque encuadra una pieza (renglón, fórmula, dibujo o título); arrastrar dibuja el recorte y toma
  todo lo de adentro. Al soltar queda marcado y se abre junto a él la caja para escribir y enviar.
- **Muy amigable:** una indicación animada la primera vez («arrastra para encuadrar»), esquinas para ajustar el recorte
  antes de enviar, y en el celular un dedo dibuja y dos dedos mueven la lección, con «Cancelar» arriba.
- **Si no señala nada:** «Es sobre lo que decía Coli» guarda la última frase de Coli (evento `mc-coli-voz:suena` de
  `local_metodocantu_ai_chat/voz` y el último globo `.tp-m` de la plática); «Es de toda la lección» no encuadra nada.
- **En la caja:** botones rápidos (Coli dijo algo mal · No se entiende · Error en un número o fórmula · Se ve mal · Otra
  cosa) y el texto opcional.

## Lo que ya está en la rama (commit 952fd06c)

- `db/install.xml`: `metodocantu_dash_reporte` y `metodocantu_dash_reporte_msj`.
- `db/access.php`: `reportar` (estudiante) y `verreportes` (los dos profesores).
- `db/messages.php`: `reportenuevo` (al maestro y al admin) y `reporterespuesta` (al alumno).
- `db/services.php`: `local_metodocantu_dashboard_enviar_reporte` (falta su clase).
- `classes/local/reportes.php`: guardar, limpiar lo señalado, resumen, juntar iguales, listas, plática, estados, avisos,
  borrar.

## Lo que falta, en este orden

1. `version.php` 0.5.44 (2026120403) y su paso en `db/upgrade.php` (crear las dos tablas).
2. `classes/external/enviar_reporte.php` (courseid, cmid, tipo, texto, donde, celular).
3. Las cadenas en `lang/en` y `lang/es_mx` (las que usa `reportes.php`: `report_*`, `myreports`, `messageprovider:*`,
   los permisos, `privacy:metadata:*`).
4. El ícono en `lib.php` (`local_metodocantu_dashboard_get_fontawesome_icon_map`: `senalar` → `fa-crop-simple`).
5. **Tema:** `marco_del_alumno::poner_accion($html)` y que `marco::barra()` lo ponga en `acciones` (la plantilla ya
   tiene el lugar). Subir el tema a 0.6.52. En `hooks::marco()`, con `method_exists`.
6. `hooks.php`: en una lección, si `reportes::puede_reportar()`, el botón y `js_call_amd('…/reportar', 'init')`; en
   `antes_de_pintar()`, la hoja `vista/reportar.css` en `mod-resource-view` y, con `?mcreporte=N` y permiso, `mostrar`
   (encuadra lo señalado para el maestro o el alumno).
7. `amd/src/reportar.js` y su `amd/build` (con el Grunt de Moodle 5.3), y `vista/reportar.css`: el velo, el hueco, el
   recorte, las esquinas, la caja junto a lo señalado (abajo en el celular), la indicación de la primera vez, Esc,
   y volver a hallar las piezas por su ruta y su texto.
8. Las páginas: `p=reportes` (lista del maestro por estado, «×N iguales»), `p=reporte` (el detalle con «Ver en la
   lección», la plática, contestar y los estados) y `p=misreportes` (el alumno: los suyos, las respuestas y contestar),
   con sus plantillas; y en `panel::tarjeta()`, el botón «Reportes (N nuevos)».
9. Privacidad (`classes/privacy/provider.php`, en el contexto del alumno) y `observer`: borrar con la cuenta y con el curso.
10. Probarlo en un Moodle 5.3 de prueba (en la nube se armó uno: `MOODLE_503_STABLE` + `composer install --no-dev` +
    PostgreSQL 16; la instalación pide `php -d max_input_vars=5000`), con un alumno y un maestro, en computadora y
    celular.
11. PR contra `migracion`, fusionarlo, y escribir `moodle/migracion/etapa-45.md` (`LISTA-PARA-CORRER: no` hasta que
    Chris la nombre) para instalarlo en metodocantu.com.
