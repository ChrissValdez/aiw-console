# Línea A (Moodle) · Migrar el dashboard a Moodle · 2026-12-03 01:35 UTC
- **Hilo de origen:** «Migrar el dashboard a Moodle» (Cuenta Pato). Solo Moodle; el prototipo de Coli es otro hilo y
  deja su propia nota.
- **En qué punto está:** todas las etapas del plan dicen LISTO salvo la 36 y la 16, que esperan a Pato o a Chris (la 22
  dice DETENIDO, pero las siguientes ya rehicieron lo suyo). La última fue la 39, que llevó Coli hasta la v157 del
  prototipo. Instalado en https://nuevo.metodocantu.com: tutor 0.9.2, dashboard 0.5.38 y tema 0.6.46. El tutor sigue
  apagado en todas las categorías; Coli solo lo ven las cuentas de la vista previa. Nada corre ahora en la PC.
- **Siguiente paso:** cuando el hilo del prototipo avise que Pato cerró su ronda de arreglos de Coli (hoy va en la v175b),
  poner en «si» la primera línea de `moodle/migracion/etapa-40.md` (PR a `main`) y darle a Pato el bloque de la 40, que
  está en `moodle/migracion/LEEME.md`, después del de la 39. La 40 lleva lo del prototipo desde la v158 (sin lo que siga
  para votar ni la v159).
- **Espera a Pato o a Chris:**
  - la **36** (la meta con su plan de horas): que Pato apruebe en el prototipo «Tus horas de estudio» (v132). Su bloque, en
    el LEEME, también borra el `stash` «etapa-38 interrumpida» que quedó en la PC;
  - la **16** (el dominio) ya corrió: **LISTO** el 3 dic, 05:38 a 06:36 UTC (Cuenta Chris, antes de la revisión 2,
    por decisión de Chris). https://metodocantu.com es el sitio nuevo (164.92.64.47; `www` y `nuevo` llevan ahí con 301)
    y https://viejo.metodocantu.com el viejo (134.199.211.0, sin correos). Reporte: `reportes/etapa-16.md` en `migracion`.
    **El servidor viejo ya no existe:** Chris lo borró el 3 dic (06:57 UTC), con su copia completa en la PC
    (`respaldos-moodle/final-viejo`, 205 MB, sha256 comprobados). Nada se lee ni se copia de él (REGLAS §2, PR 287 del
    dashboard). Si todavía está, falta borrar el registro A `viejo` del dominio;
  - llenar la caché de la voz (~11 USD): cuando Pato elija la voz final de Coli;
  - la v159 (los pasos de «Explícame» de las 219): con la etapa que ponga las lecciones al día en Moodle;
  - el correo saliente (Brevo) y la revisión 2 de Chris.
- **Ramas y PR:** `metodo-cantu-dashboard` · `main` tiene las hojas del plan, todo fusionado (último PR 257) · `migracion`
  es la rama de Moodle, la empuja cada etapa desde la PC (último commit `19df991f`) · `claude/project-thread-656xic` sin
  nada pendiente. `metodo-cantu-tutor` · `migracion` (0.9.2).
- **Artefactos:** la guía de la revisión 2 de Chris, https://claude.ai/artifact/MvTkfQYypS2ja6hFEn7kBx (Cuenta Pato).
- **Votos congelados:** no aplica.
- **Pruebas que deben quedar en 0:** las de cada etapa (REGLAS §7); fuera de una etapa, no aplica.
- **Reglas y relevo:**
  - Todo el plan vive en `metodo-cantu-dashboard/moodle/migracion/`: `LEEME.md` (la tabla y los bloques), `REGLAS.md`,
    `etapa-N.md` y `reportes/etapa-N.md` (en la rama `migracion`).
  - Las etapas corren solo en la PC de Chris, en PowerShell, con `correr.ps1 -Etapa N -Suscripcion -SinPreguntar`.
    **Con Cuenta Chris, quita de cada bloque la línea `$env:CLAUDE_CONFIG_DIR = "$HOME\.claude-pato"`** (LEEME, arriba:
    la ventana de Cuenta Chris no lleva nada). `correr.ps1` dice al arrancar con qué cuenta entró. Una etapa a la vez.
  - Cada bloque espera a que la primera línea de su `etapa-N.md` en `main` diga «si». Esa cadena nunca se escribe en el
    cuerpo de una hoja. Las hojas del plan se escriben solo en `main` (REGLAS §1).
  - Si se cierra la ventana a media etapa: `correr.ps1 -Etapa N -Suscripcion -SinPreguntar -Continuar` sigue donde se
    quedó, con los cambios sin commit.
  - Pato dio permiso permanente de fusionar sin preguntarle.
