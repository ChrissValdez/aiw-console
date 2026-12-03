# Traspaso · Coli en el tutor (prototipo) · 3-dic-2026

Hilo de Cuenta Pato «Integrar a Coli en el tutor como Koji». Solo el prototipo: metodo-cantu-dashboard `prototipo/`
y `herramientas/` (nunca `moodle/` ni la rama `migracion`). Todo está en `main`; no queda nada sin guardar.

## Estado
- Liga del prototipo (Cuenta Pato): https://claude.ai/artifact/Xk6e6djdQ8c7Pxg4NYfQrd · **versión 98** = código v175
  (main 13b0feee). Historia por versión en `prototipo/p28-comun/NOTAS.md` (v166–v175).
- PR de hoy (todos fusionados): 263–269 (scroll cómodo, controles del «Explícame», trozos), 270 (v173), 271 (v174),
  272 + 273 (v175).
- Publicar: `node prototipo/panel/herramientas/empaquetar-unido.mjs <dir> --vendor`, comparar con el paquete anterior y
  subir a la liga solo los ficheros cambiados (claves `alumno/...`). Pruebas que deben dar `FALLOS []`:
  `prototipo/p28-comun/herramientas/coli-superficies.mjs` (deja una carpeta `undefined/`: borrarla).

## Aprobado por Pato hoy (2-dic)
1. **Señalar un pedazo de fórmula = opción 5**: el renglón encuadrado y, dentro, el pedazo normal con lo demás atenuado
   (opacidad .28, transición suave). Única forma; `?trozo=<modo>` solo para pruebas (presentador.js `modoTrozo`).
   Descartó recuadro en el pedazo, raya, atenuar sin recuadro, color y flechita.
2. **Más espacio para la lección**: plática de partida `clamp(420px, 24 % de (vw − barra), 460px)` (antes 480–640),
   aire 32 px. Coli mide igual en todas las superficies (no achicarlo solo en la lección).
3. **«Lección con Coli cerrado: Automática»** (de fábrica): Centrada bajo 1600 px, Junto a Coli arriba; Centrada y
   Junto a Coli siguen a mano en Ajustes de la página.
4. **Alas con «hombro»** (sin muñones): `prototipo/p28-comun/coli7-flota-cuerpo.webp` y `coli7-piensa-cuerpo.webp`.
   Exportes para Pato en `/mnt/project-files/dashboard/coli-alas/` (coli-aleteo.gif/.mp4/.png).
5. ALG-72 con tono llano y 19 pasos con `trozo` (cantu-lessons PR 47–50; cantu-revisiones PR 58).

## Pendiente
- Pato sigue revisando ALG-72 (el «Explícame» paso a paso). Plan suyo: ALG-72 → las otras 2 del prototipo → una
  lección por área → pedir la grabación. Ir por partes para no gastar créditos.
- Veredicto de la voz v4 Turbo (2dFMhTdnH47dvoQwHIvH) sin dar.
- La galería «Mate con Coli» (cantu-revisiones) reconstruye con los ficheros de este repo e importa
  `herramientas/coli-elevenlabs.mjs`: no cambiar `atenderColiVoz(req,res)` ni la ruta sin avisar. Ya recogió v174;
  se le avisó de v175.
- Código muerto opcional por quitar: `munones()` en coli-v4.js (`MUNONES_ACTIVOS = false`).

Llaves (ElevenLabs/OpenAI) solo en la PC de Pato, `herramientas/.llave-*` (gitignored). Nunca en la liga ni el repo.
