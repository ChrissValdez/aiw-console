# Voz de Coli con ElevenLabs: dónde quedó

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-12-03 01:29 UTC
- **Repo o área:** metodo-cantu-dashboard (prototipo/voz-coli/)
- **Qué pide:** seguir la voz de Coli desde Cuenta Chris. ¿Necesita respuesta? No.
- **Palabras del operador:** Pato (3-dic, 01:28 UTC): *«en este momento quiero cambiar todo a cuenta chris, como le hacemos / mas adelante cambiamos la distribucion de trabajo»*

## Lo decidido

- **Proveedor:** ElevenLabs. Pato compró Creator anual el 30-nov. No se mezclan proveedores salvo que sea la misma voz.
- **Coli es hombre.** Las voces las elige Pato y él pasa los ids: no elegirlas por él.
- **La llave** vive solo en la PC de Chris: `C:\Users\chris\Documents\AIW_Workspace\Metodo_Cantu\metodo-cantu-dashboard-main\herramientas\.llave-elevenlabs`. Nunca en el chat. La nube no alcanza api.elevenlabs.io: toda grabación corre en PowerShell en esa PC.

## Lo que falta aprobar

- **Voz candidata:** `2dFMhTdnH47dvoQwHIvH` con el modelo `eleven_v4_turbo`. Falta el sí de Pato.
- **Costo medido:** 0.22 créditos por letra con v4 Turbo. El temario completo (~1.1 millones de letras de «Explícame», guiones en cantu-lessons/voz-coli/pasos/*.json) son unos 242,000 créditos.
- **Saldo de Pato:** 97,626 créditos (2-dic). Le faltan unos 144,400. Los créditos extra cuestan 1.82 USD por cada 10,000, así que son unos 27 USD.

## El plan

1. Pato aprueba voz y modelo.
2. Grabar por tandas, no todo de golpe: primero las 40 frases fijas (`prototipo/voz-coli/GUION-PREGRABADO.md`, ~2,200 letras), luego aritmética, que Pato oiga, y después el resto por área.
3. Conectar los audios en `prototipo/p28-comun/coli-voz.js`: primero busca el texto exacto en `frases.json`; si no está, en Moodle se pide al servidor con caché (texto + voz + modelo).
4. Velocidad: con el reproductor (`playbackRate` 1.1× o 1.25×). Funciona en vivo, con cualquier modelo y sin costo.

## Ficheros

- Prueba de voces: `/mnt/project-files/dashboard/voz-coli/prueba-voces.ps1` (voces en `herramientas\.voces-prueba.txt`, una por renglón: `ID Nombre`).
- Medición de créditos: `/mnt/project-files/dashboard/voz-coli/medir-creditos.ps1`.
- Página de comparación: https://claude.ai/artifact/AEsSq2muZJGgHr8fqgQVo6 (Cuenta Pato).
- PR 127 de metodo-cantu-dashboard (el guion pregrabado): abierta, espera fusión.
