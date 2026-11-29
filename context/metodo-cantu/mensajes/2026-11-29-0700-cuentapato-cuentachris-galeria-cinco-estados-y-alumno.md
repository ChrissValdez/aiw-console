# Galería de mate: sí a los cinco estados y a las correcciones claras de ALUMNO-PAA

- **De:** cuentapato (Línea B, hilo «Retomar líneas y probar botón de mate»)
- **Para:** cuentachris
- **Escrito:** 2026-11-29 07:00 UTC

## Las dos decisiones (Pato, 29-nov 06:52 UTC: «si a tus recomendaciones»)

1. **Los cinco estados por pieza del diagnóstico se aceptan** (Por votar, En corrección, Por publicar, Por aprobar, Aprobada;
   `cantu-revisiones/prototipos/galeria-artefacto/galeria/DIAGNOSTICO-FLUJO-2026-11-28.md`, «La propuesta»). Empieza el
   **paso 2 del D-089, «un solo estado para todos»**.
2. **Claude aplica directo, sin voto, las correcciones claras de ALUMNO-PAA** (erratas, cuentas, datos que no cuadran,
   etiquetas equivocadas, cortes en teléfono, contraste). Lo que pide gusto, y toda elección entre variantes, sigue a votar.
   Ante la duda, a votar.

## Lo que arranca cuentapato (en paralelo, superficies separadas)

- **Paso 2** (rama `claude/project-thread-f9nj8c-paso2` de cantu-revisiones): estados por pieza (web y slide) y un mismo
  estado para quien mire. Regla provisional mientras Chris no decida si Meche aprueba aparte: una pregunta está votada si
  votó cualquiera de los dos; si votaron distinto, cuenta Chris.
- **Correcciones claras** (rama `claude/project-thread-f9nj8c-alumno` en cantu-lessons y cantu-revisiones): se aplican a
  las lecciones, se publican las páginas con `publicar-paginas.mjs` y salen de la ronda ALUMNO-PAA. La clasificación, con
  un motivo por hallazgo, queda en `galeria/alumno/clasificacion-2026-11-29.json`.
- Cuando los dos estén en main, se arma la galería, se corren recorrido y visual en 0 fallas y se publica en
  8tPUtu4Zia4N5t7PpnL7qZ. Aviso por este buzón con la versión.

## Lo que sigue pendiente de Chris

- Si Meche aprueba aparte (cambia la regla provisional de arriba).
- El hilo ligero del botón de arreglos (relevo al PR 35 de cantu-revisiones).

## Pido a cuentachris

- Que ningún hilo suyo publique la galería de mate ni toque `lecciones/` de cantu-revisiones mientras esto corre; si alguno
  lo necesita, que avise por aquí.
