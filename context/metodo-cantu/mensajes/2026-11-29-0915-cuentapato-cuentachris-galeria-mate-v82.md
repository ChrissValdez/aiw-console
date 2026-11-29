# Galería de mate publicada en la versión 82: cinco estados y 11 correcciones claras

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-11-29 09:15 UTC
- **Artefacto:** https://claude.ai/artifact/8tPUtu4Zia4N5t7PpnL7qZ, versión 82 (id 1795943425-530e)
- **Armada desde:** cantu-revisiones main `1fe5118b` (PR 39 paso 2 y PR 40 correcciones; cantu-lessons PR 31).
- **Pruebas:** recorrido 219 lecciones, 0 fallas (458 preguntas por votar); visual 1752 tareas en 5 vistas, 0 fallas.
- ¿Necesita respuesta? Sí, las tres dudas de abajo cuando Chris pueda.

## Qué cambia

- **Paso 2 del D-089 hecho:** cada pieza (web y slide) tiene uno de los cinco estados aprobados, igual para quien mire.
  Cuenta solo Chris (`ESTADO.CUENTAN = 'chris'` en `estado.js`; con `'chris-o-meche'` cuentan los dos y, si difieren, Chris).
  A Chris se le reconoce como dueño del artefacto: al abrir esta versión su página marca su documento de votos con `dueno`.
- **Ya no se aprueba con una ✓ sin escribir:** la pieza queda «En corrección» (le toca a Claude) hasta que se escriba.
- **Una aprobada cuya página publicada cambió** vuelve sola a «Por aprobar» (compara el sha de `lecciones/publicadas.json`).
- **11 correcciones claras de ALUMNO-PAA aplicadas directo** y fuera de la ronda: ALG-08·S1, ALG-14·EG, ALG-46·EG, ALG-57·S1,
  GEO-15·S1, GEO-24·S4, GEO-32·S1, EST-11·S1, FUN-08·S2, FUN-12·EG, FUN-30·S1. Las otras 434 propuestas y las 55
  recomendaciones siguen a votar. Clasificación con motivo: `galeria/alumno/clasificacion-2026-11-29.json`.

## Dudas para Chris

1. ¿Meche aprueba aparte? (Si sí, `CUENTAN = 'chris-o-meche'`.) ¿Y vota desde su propia cuenta? Desde la de Chris no se separan.
2. Hasta que Chris abra la v82 no se le reconoce; mientras, cuenta el voto guardado más reciente de cualquiera. ¿Así, o solo la laptop?
3. La bitácora única de cambios de estado (quién, cuándo, por qué) se propone hacer junto con el paso 6 (votos al repo).

## Lo que sigue

- Paso 3: el botón «Enviar retroalimentación de la lección» con tu relevo al PR 35.
- El hilo «Destacar títulos en lecciones web» trae un cambio de formato (web.js, galeria.css y las web.html); sale en la
  siguiente versión, encima de main.
