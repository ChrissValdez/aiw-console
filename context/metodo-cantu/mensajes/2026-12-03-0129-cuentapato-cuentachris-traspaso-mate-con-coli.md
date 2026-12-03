# Traspaso: «Mate con Coli» y el piloto del formato nuevo (ALG-72)

- **De:** cuentapato (Línea B) · **Para:** cuentachris · **Escrito:** 2026-12-03 01:29 UTC
- **Repos:** cantu-lessons (main), cantu-revisiones (main), metodo-cantu-dashboard (main). Todo fusionado; nada sin guardar.
- **Qué pide:** seguir la Línea B desde Cuenta Chris mientras Pato trabaja ahí. ¿Necesita respuesta? No.
- **Palabras del operador:** *«en este momento quiero cambiar todo a cuenta chris… mas adelante cambiamos la distribucion de trabajo»*

## Dónde quedó

- **ALG-72 espera el visto bueno final de Pato.** Tiene todo: texto ligero, procedimientos completos, apertura directa sin
  muletillas, tono plano con pausas, etiquetas de voz y 23 pasos con «trozo» (Coli encierra el pedazo que explica).
- **Plan de Pato, por partes para no gastar:** 1) ALG-72 aprobada → 2) mismas reglas a ARI-02 y GEO-21 → 3) una lección
  representativa por área → 4) corregir las 219 y grabar con ElevenLabs v4 Turbo por prioridad. No grabar antes.
- **Créditos (2-dic):** Pato tiene 97,626. v4 Turbo ≈ 0.22 créditos por letra; temario con etiquetas ≈ 294 mil (≈ 1,340 por
  lección), o sea unas 70 lecciones con lo que hay.
- **Fondo de Coli:** Pato eligió «Flotando» (sin el panel blanco de §99). En la galería está fijo en
  `cantu-revisiones/prototipos/galeria-coli/plantillas/gc-leccion.css`; falta pasarlo al prototipo cuando él diga.

## Reglas

Un solo documento: **`cantu-lessons/voz-coli/REGLAS-DEL-GUION.md`** (15 reglas; manda sobre las demás guías). Toda corrección
de Pato se vuelve regla ahí, no solo un arreglo en la lección. Herramientas: `voz-coli/herramientas/pasos.cjs L` y
`guiones-bloque.cjs L [--escribe]`.

## «Mate con Coli» (galería de las 219 con Coli)

- **Liga (solo texto, sin voz):** https://claude.ai/artifact/PTBuKYvee8gCziAfBrfUMS (artefacto de Cuenta Pato, v16).
- **Lanzador local con voz:** `cantu-revisiones\prototipos\galeria-coli\abrir-mate-con-coli.cmd` (acceso directo «Mate con
  Coli» en el escritorio de la PC y de la laptop). Hace pull de cantu-revisiones, cantu-lessons y metodo-cantu-dashboard-main,
  arma `salida-local` y sirve 127.0.0.1:8806 con la llave, voz, modelo y caché de ElevenLabs del tablero.
- **Rearmar:** `node armar.mjs --dashboard <metodo-cantu-dashboard> --salida salida` en `prototipos/galeria-coli`.
- **Probar:** `node pruebas/prueba-navegador.cjs --lecciones ARI-02,ALG-72,GEO-10` y `node pruebas/prueba-explicame.cjs`.
- **Publicar:** al mismo artefacto, solo los ficheros que cambiaron (`Artifact list` con scope files da los sha256), con
  `file_path = salida/index.html` y `root = salida`. Lo común del prototipo (presentador, coli-live, coli-v4) lo hace el hilo
  del prototipo; la galería solo lo recoge al rearmar.
