# DECISIONES.md — log append-only. Nunca reescribir; solo agregar.

## D-001 — 2026-07-10 — Congelar AIW v1, construir kernel v2
AIW Core congelado en main (f2c122e4), read-only, como cantera. Se construye
AIW v2: kernel mínimo executor/reviewer apuntado a JAME. Razón: v1 divergió
(deuda descubierta > retirada; ~200 runs sin una noche autónoma).

## D-002 — 2026-07-10 — Repo-como-estado; retiro de context packs
El estado vive en el repo (ESTADO.md, DECISIONES.md). Los context packs
v1–v134 se congelan como historia y dejan de mantenerse.

## D-003 — 2026-07-10 — Taller / cabina
Claude Code = taller (repo, ejecución). Project de Claude.ai = cabina
(estrategia, decisiones). No mezclar. ChatGPT = auditor externo puntual.

## D-004 — 2026-07-10 — Supervisor v1 determinista
La supervisión post-veredicto es una tabla determinista; lo ambiguo va a
humano (fail-closed). Supervisor-LLM solo con incidente que lo justifique.

## D-005 — 2026-07-10 — Piso de severidad del reviewer
El reviewer solo bloquea por criterios declarados, tests o seguridad.
Todo lo demás son NOTAS y no generan trabajo. (CONSTITUCION.md §2.)

## D-006 — 2026-07-10 — aiw2 como repo independiente
ai_workflow_parallel es worktree vinculado del Core (.git puntero);
inutilizable como casa de v2. aiw2 nace con git init propio, historia
limpia. Parallel queda estacionado en aiw-parallel @ 8b73816c.

## D-007 — 2026-07-10 — Poda de prompts
De los prompts v1 (450/214 líneas) sobrevive lo conductual y el
vocabulario de veredictos; muere lo estructural (familias, contratos,
gates). Topes: executor ≤120, reviewer ≤80 con piso de severidad.

## D-008 — 2026-07-10 — ntfy reimplementado
No se importa el módulo v1 (acoplado a cycleNext/runComplete). notify()
de ~10 líneas, mismo topic, en fin-de-run y fin-de-cola.

## D-009 — 2026-07-10 — jame_snapshot como banco de pruebas
El kernel no corre contra el JAME real hasta nueva decisión. Se crea
aiw2\jame_snapshot: clon local de JAME_System_Dual (main @ 88eb722a),
sin remotes (origin eliminado tras el clon), push:false en config.json,
gitignorado en aiw2. El humano decide cuándo y cómo re-sincronizarlo.
Criterio de borrado: se elimina cuando el kernel se gradúe a correr contra
un checkout del JAME real con rama y remote propios.
(Nota: registrada en la sesión nocturna a partir del resumen de la Fase 1;
el texto íntegro del prompt de preparación no fue pegado — revisar redacción.)
(Addendum 2026-07-10: nota cerrada — revisada y ratificada por el humano + sesión de estrategia.)

## D-010 — 2026-07-10 — Autorización reencuadrada + guardia de árbol sucio
El prompt del executor deja de "prevalecer sobre" las reglas del proyecto:
el objetivo.md ES el ticket aprobado del pipeline (compatible con el
CLAUDE.md de JAME, "Claude ejecuta solo tickets aprobados"); las demás
reglas del repo siguen vigentes (sin commits del agente, sin certificar,
sin cerrar gates ni matrices). Se confirma como invariante la guardia de
árbol sucio: el kernel aborta si el repo objetivo tiene cambios sin
commitear y nunca estaciona con árbol sucio.
(Nota: registrada igual que D-009, reconstruida del resumen — revisar.)
(Addendum 2026-07-10: nota cerrada — revisada y ratificada por el humano + sesión de estrategia.)

## D-010-enmienda — 2026-07-10 — Clon aceptado en aiw2\jame_snapshot sin remote
Confirmado el check de identidad del punto 1 de esta sesión: jame_snapshot y
projects\JAME_System_Dual están ambos en main @ 88eb722a (sin drift). Se acepta
el clon local aiw2\jame_snapshot como banco de pruebas del kernel, sin remote.
Razones: sin drift de pull (no hay origin que diverja), desechable (se puede
reclonar), y projects\ queda prístino (nunca se muta en las sesiones de kernel).
El humano decide cuándo re-sincronizar o graduar el kernel al JAME real.

## D-011 — 2026-07-10 — Regex de secretos se queda conservador
La guardia de secretos mantiene su regex amplio. Los falsos positivos
(`.env.example`, nombres de código tipo `credentialFormatter.mjs`) se aceptan
como costo de fail-closed. NO se añade whitelist salvo incidente real en un run
productivo que lo justifique. (Cierra el hallazgo H2 de QUALIFICATION.md como
"aceptado", no "pendiente".)

## D-012 — 2026-07-10 — Pre-flight de baseline verde
Antes de crear la rama de trabajo (tras la guardia de árbol sucio, ya sobre la
rama base), el kernel corre la verificación del proyecto una vez. Si falla:
libera el lock y aborta exit 1 con "red baseline: human intervention required".
Incidente que lo justifica: 16 tests rojos por dependencias ausentes en
jame_snapshot habrían quemado el run supervisado en HUMAN_REVIEW, atribuyendo al
executor un fallo que no era suyo. Consecuencia de diseño: el sandbox ahora nace
con baseline verde (create-sandbox commitea `add` correcto + test que pasa) y su
objetivo es green->green (añadir `subtract`), porque un baseline rojo aborta
antes del executor. Criterio de borrado: si el costo por-run de la doble
verificación (pre-flight + post-executor) se vuelve prohibitivo.

## D-013 — 2026-07-10 — Normalización de idioma
Código, nombres de archivo/carpeta, estados, mensajes de log/error, mensajes de
commit y payloads de ntfy: 100% inglés. Los docs de gobernanza (CONSTITUCION.md,
DECISIONES.md, ESTADO.md, COSECHA.md, HISTORIA.md, CLAUDE.md) conservan su prosa
española y sus nombres actuales; QUALIFICATION.md y la evidencia archivada de la
calificación (objectives/qualification, objectives/queue-e7, objectives/processed)
se tratan como registros y conservan su español. La coordinación con el humano
sigue en español. El keyword de veredicto pasó de VEREDICTO: a VERDICT: (prompt
del reviewer + parser del kernel en sincronía).

## Doctrina H1 — 2026-07-10 — Guardias como segunda línea
Las guardias deterministas (alcance, secretos) son segunda línea de defensa; la
primera es el executor cooperativo autolimitándose. Las guardias existen para
cuando la primera falle (bug, inyección, versión futura menos cuidadosa), no
como mecanismo cotidiano. Su lógica está cubierta por tests/guards.test.mjs.

## D-014 — 2026-07-10 — Eliminada la entrada "jame" de config.json
Se elimina la entrada "jame" (projects\JAME_System_Dual, push:true) de
config.json; solo quedan jame_snapshot y sandbox. Razón: era un footgun — un typo
en "# Project" (p. ej. "jame" en vez de "jame_snapshot") habría corrido el kernel
contra el repo real CON push. El destino productivo se registrará deliberadamente
en la fase estratégica, no antes.

## D-015 — 2026-07-10 — JAME estacionado
Snapshot borrado (260 MB, sin ramas aiw/*, reproducible desde
projects\JAME_System_Dual); objetivos 001-003 movidos a objectives\parked\;
JAME vetado como target hasta roadmap listo + go explícito del humano.

## D-016 — 2026-07-10 — Nombres: AIW / AIW Legacy
Sistema nuevo = AIW (carpeta aiw\); v1 = AIW Legacy (carpeta ai_workflow en
disco, intacta). Factura del rename (§A.6): 13 referencias. Críticas de
ejecución: config.json ×2 corregidas; settings.local.json:32 NO editable (el
permission layer prohíbe editar ese archivo) — inocua porque la línea 31 ya
cubre las lecturas de aiw\; queda como fix manual del humano. Cosméticas
(const AIW2->AIW, strings de runtime, aiw2-sandbox) corregidas en kernel.mjs,
queue.mjs, create-sandbox.mjs. Registros históricos (DECISIONES, AUDITORIA,
QUALIFICATION, logs) conservan "aiw2".

## D-017 — 2026-07-10 — Consola = repo objetivo #1 de AIW
Forma: FORK de la consola de JAME (90-95% portable, cero deps) a repo
aiw-console + patrón proyector; el kernel no se toca.

## D-018 — 2026-07-10 — Criterios "AIW listo para JAME"
Cerrados: (1) ≥3 noches desatendidas contra repo real; (2) ≥2 diffs
mergeados sin reescritura; (3) consola v1 muestra runs/detalle/cola;
(4) roadmap JAME aterrizado + go del humano; (5) el humano enmienda a mano el
CLAUDE.md de JAME autorizando commits del kernel solo en ramas aiw/*;
(6) primeros objetivos JAME en compiler-api o test-first (editor-ui: cero tests).

## D-019 — 2026-07-10 — Rondas configurables
"# Max rounds" por objetivo, default 3, rango 1..10, fail-closed ante valor
inválido. Implementado en kernel.mjs (parseMaxRounds + loop) y
templates/objective.md; CONSTITUCION §5 y claude.md amendados en consecuencia.

## D-020 — 2026-07-10 — Doctrina de delegación
DELEGACION.md v1 en el repo; se refina con la práctica vía la escalera §4.

## D-021 — 2026-07-10 — Adoptar antes que construir
Ninguna capacidad nueva de AIW se construye sin revisar el ecosistema; se
construye solo lo diminuto o lo único-nuestro. Nunca construir: paralelismo
multi-agente, ejecución cloud, kanban genérico.

## D-022 — 2026-07-10 — Deuda del kernel cerrada antes de la primera noche
Fixes F1-F4 + suite de regresión. F1: lock por ruta REAL del repo (hash), no
por clave de config — dos entradas al mismo repo colisionan. F2: push
suprimido si apareció un secreto, gane el guard que gane (combo scope+secreto
incluido). F3: una tabla OUTCOMES = única fuente de exit codes (nada por match
de strings). F4: labels de queue.mjs = estados que el kernel emite (muerto el
fantasma CHANGES_REQUIRED; exit 2 y 4 -> HUMAN_REVIEW). Suite: 41 tests verdes
(node --test, sin llamada a claude en vivo): veredicto, supervisor, scope/
porcelain, secretos, preflight, checkpoint. La primera noche no corre sin esto
verde.

## D-023 — 2026-07-10 — Una consola multi-proyecto
Un solo código en aiw-console; el contrato es project_console.snapshot.json
versionado (schema_version); los datos viven en el repo de cada proyecto; la
consola no tiene estado propio (toda escritura aterriza como archivos en el
repo del proyecto afectado, versionados en git); modo local read-only por
proyecto; vista portfolio = la "consola general"; superficie de escritura
graduada: v1 = solo intake.

## D-024 — 2026-07-11 — Incidente de ventana muerta + hardening M1-M4
La ventana 06:04Z murió dentro del await del executor (terminal del queue
cerrado/interrumpido, INFERIDO); lock huérfano + executor claude huérfano
(shell:true+windowsHide lo desacopla de la consola). Evidencia y análisis:
logs/INCIDENT-2026-07-11.md. Hardening: M1 objetivo sandbox dentro de
sandbox/ (nunca en objectives/pending/); M2 queue archiva objetivos
tracked con git mv SIN auto-commit — el commit queda en el ritual humano
(el queue no escribe historia de aiw desatendido; un auto-commit añade
rutas de fallo propias); M3 heartbeat de etapas (stdout + STAGE.txt) +
handlers SIGINT/SIGTERM/SIGHUP/SIGBREAK que matan el subárbol de hijos y
liberan el lock; M4 execProc con string único (DEP0190). Regla operativa:
el terminal del queue se queda abierto e intocado durante la ventana.
Suite 49 tests; kernel 478/500 líneas.

## D-025 — 2026-07-11 — Reconciliación de consolas
La consola de JAME (original) y aiw-console (fork verbatim, `4f3ab11`) divergen
A PROPÓSITO durante la calificación: aiw-console avanza con el patrón proyector
(001-003b) mientras la consola JAME evoluciona por su lado. NO se reconcilia
incrementalmente. Se reconcilia UNA sola vez, en sesión ATENDIDA, en la Fase 4
(cuando JAME entra a AIW como objetivo real, D-018). Mientras tanto, cada
divergencia intencional en aiw-console se anota como miga en un
`CONSOLE_CHANGES.md` del lado JAME — que AÚN NO EXISTE; ratificar esta decisión
implica crearlo — para que la reconciliación sea un replay guiado, no
arqueología. Criterio de borrado: reconciliada en Fase 4, el breadcrumb pasa a
histórico.
**[SUPERADA 2026-07-23 por D-035]** — su condición de viabilidad expiró: el
`CONSOLE_CHANGES.md` nunca se creó y la divergencia medida hace inviable el
replay guiado. No se reconcilia; el fork se descarta.

## D-026 — 2026-07-11 — Doctrina test-de-consumidor
Todo objetivo que EMITA un artefacto para un consumidor EXISTENTE debe incluir
un test que asserte los requisitos exactos de ese consumidor, citados por
archivo+línea (su ruta de lectura, los campos que lee, las formas/enums que
espera). "Pasa mi propio schema" es insuficiente: el test debe cargar el
artefacto como lo carga el consumidor. Incidente que la justifica: 003 emitió
`roadmap.json` "conforme al lector" sin ejercitar el lector real → ruta y
contenido equivocados (`.aiw/views/roadmap.json` emitido vs
`.aiw/roadmap/roadmap.json` leído en `pc.js:11`; título/summary/estado
deshonestos), detectados solo en el ritual matinal → costó DOS tickets de
reparación (005 y 006). Se integra a los criterios de aceptación del reviewer.
Sin criterio de borrado (doctrina).

## D-027 — 2026-07-20 — Taxonomía de BLOCKED: blocked = human-only, sin follow-up automático
Diagnóstico verificado en disco del kernel v2 (`kernel.mjs`): exactamente TRES
eventos producen BLOCKED (exit 3): `BLOCKED_SCOPE` (guardia de alcance),
`BLOCKED_SECRETS` (guardia de secretos), y `VERDICT: BLOCKED` del reviewer. Todo
lo demás —timeouts, tests rojos, fallo del executor, rondas agotadas— va a
HUMAN_REVIEW y SÍ reintenta dentro del loop de rondas. Decisión: **BLOCKED es
parada para el humano (human decision), no se construye recuperación automática.**
El "follow-up automático" NO existe en v2 (el kernel escribe un borrador
`logs/<id>/proposed_followup.md` en un directorio gitignoreado y para; nada lo
lee, la cola solo mira `objectives/pending/`) y NO se construye. Racional: el
over-blocking de v1 (28-50% de runs eran reparaciones) fue un problema de
CLASIFICACIÓN, no de recuperación — un ticket mal formado se bloqueaba en vez de
rechazarse en pre-flight. El follow-up automático de v1 fue un parche a ese
síntoma (y de hecho su router de 8 rutas nunca se cableó al flujo, COSECHA §2).
Con la clasificación correcta (dedazos → pre-flight, corregibles → CHANGES_REQUIRED
en rondas, solo lo grave → BLOCKED), el volumen de blocked es bajo y la
intervención humana deja de ser carga: significa "esto es lo bastante serio para
que lo veas tú" (seguridad, secreto real, alcance genuinamente violado, criterio
imposible). Sin criterio de borrado (doctrina de clasificación).

## D-028 — 2026-07-20 — Pre-flight de scope debe exigir match real (fuga a cerrar)
Fuga verificada en disco: el `# Scope` de un objetivo solo se valida por
NO-VACÍO (`kernel.mjs:152`). Un scope en prosa o con un typo pasa el pre-flight,
quema una corrida completa del executor, y vuelve como `BLOCKED_SCOPE` con
`break rounds` inmediato (sin rondas de corrección) — un dedazo disfrazado de
blocked grave, exactamente el patrón de v1 que D-027 busca eliminar. Los dos
únicos blocks observados en la calificación (E4, E5b) fueron por causas menores,
no graves. Decisión: **añadir un check de pre-flight — "el scope debe apuntar a
al menos un archivo/glob que matchee un archivo real del repo objetivo"** — que
rechace el ticket ANTES de invocar al executor (aborta como rechazo de entrada,
no como BLOCKED). Mueve la fuga de "blocked aguas abajo" a "rechazo de entrada
aguas arriba", donde pertenece. Nota: esto es una decisión + un objetivo de
implementación pendiente (pequeño, con test). Es la mejor inversión de
complejidad para hacer confiable el run autónomo. Criterio de borrado: N/A
(endurece un invariante; se mantiene).

## D-029 — 2026-07-20 — Tres categorías de run por closeout (manual / semi-autónomo / autónomo)
El eje de clasificación de un run NO es "cuánta supervisión siento" sino "qué pasa
en el cierre". Tres categorías, asignadas POR EL HUMANO al crear el run (guidelines,
no reglas rígidas que el sistema interprete):
- **Manual:** no toca AIW. Trabajo de altísima intervención (prototipos visuales,
  el primer template de un componente) hecho por el humano con Claude directamente.
  El roadmap lo refleja como run para que el estado quede normalizado, pero su
  "ejecutor" es el humano, no el kernel.
- **Semi-autónomo:** AIW corre solo hasta AI-approved, commitea y pushea su rama
  `aiw/<id>` en el repo del proyecto (safepoint), y PARA. El humano revisa y emite
  el human-approved (o changes-required). El cierre oficial es humano.
- **Autónomo:** AIW corre solo hasta AI-approved, pushea su rama, se marca
  **AI-completed** (NO "completed" pleno) y sigue con el siguiente. La supervisión
  no desaparece: se DIFIERE y AGRUPA en una auditoría humana posterior (ver D-030).
Matiz clave: **"AI-completed" ≠ "completed" pleno.** La aprobación del reviewer no
es aprobación humana (CONSTITUCION §1); el run autónomo cierra su propia fase
(AI-completed, rama pusheada) pero el "completed" definitivo lo pone la auditoría
humana, no el run. La guideline de clasificación (criterio del humano, no regla del
sistema): trabajo de bajo riesgo y reversible (p.ej. documentar) puede ser autónomo;
lo que exige juicio visual o toca superficie sensible va semi o manual. Cuando surja
un tipo de run no anticipado, se decide su categoría en el momento. Sin criterio de
borrado (modelo de ejecución).

## D-030 — 2026-07-20 — Modelo batch→rama y merge a main humano
Complementa D-029. Cada run pertenece a un **batch** que el humano define al
encolar, y el batch determina la rama (en el repo del proyecto) donde se apilan sus
runs. La rama es un PARÁMETRO del batch, no una propiedad derivada del tipo de run:
al armar la cola, el humano dice "estos runs a la rama A, estos a la B". El sistema
solo obedece la etiqueta; la inteligencia de agrupación es humana. Guideline (criterio
del humano): **agrupar en la misma rama lo que se aprobaría o rechazaría junto**
(comparten destino y corrección); separar lo que se querría tratar distinto. Reglas
firmes:
- AIW commitea y pushea SIEMPRE sobre el repo del PROYECTO (rama `aiw/<id>` o rama de
  batch), NUNCA sobre el repo de AIW. AIW no deja registro de avances de otros
  proyectos dentro de sí; solo se auto-commitea si se modifica el código de AIW.
- El merge de la rama a `main` del proyecto es SIEMPRE acto humano: semi-autónomo →
  human-approved; autónomo → auditoría agrupada. NUNCA el run mergea a main solo.
Racional de "por qué rama y no main directo": (1) reversión limpia — un run malo se
descarta tirando su rama, sin cirugía sobre main; (2) main = "lo revisado", frontera
de confianza entre lo auditado y lo no auditado; (3) la auditoría agrupada necesita
la rama como unidad concreta que revisar; (4) protección contra runs interrumpidos —
si un run muere a media ejecución (incidente ventana muerta, D-024), su rama queda a
medias pero main sigue limpio y el siguiente run arranca sin árbol sucio. La auditoría
agrupada se apoya en la consola LOCAL del proyecto (que vive en el repo); la consola
maestra multi-proyecto (D-023) es conveniencia de operador, no requisito de este flujo.
Sin criterio de borrado (modelo de ejecución).

## D-031 — 2026-07-22 — Workspace único AIW_Workspace: sistema vs portafolio
Rediseño de disco aprobado por el operador. UN solo workspace: `AIW_Workspace`
(carpeta nueva; los viejos `AI_Workflow_Workspace` y `JAME_Parallel_Workspace`
se demuelen al vaciarse, verificados vacíos). Regla estructural: el nivel raíz
contiene solo el SISTEMA (`aiw\` — lo único que el kernel jamás ejecuta;
anti-auto-hosting hecho carpeta); `projects\` contiene el PORTAFOLIO (todo lo
ejecutable por el kernel): `aiw-console`, `cantu-studio` (hoy JAME_System_Dual),
`cantu-lessons` (hoy JAME_Lessons), y los futuros (tutor-cantu, dc-studio, el
proyecto del PhD, etc.). Renames aprobados: el Legacy v1 → `aiw-v1-legacy` en
GitHub, ARCHIVADO (read-only) y SIN copia local (antes de borrar: verificar
todas las ramas en origin, sin stashes ni untracked, worktree paralelo
removido); JAME_System_Dual → cantu-studio y JAME_Lessons → cantu-lessons
(trabajo lado Cantu: candado de migración física levantado por el operador y
registrado allá, Lessons añadida al alcance como enmienda, un run por repo con
Phase 0 + QA de operador, rutas de lecciones actualizadas dentro de
cantu-studio). El checkout monitoreado viejo (`projects\JAME_System_Dual`,
patrón v1) se retira con enmienda a AGENTS.md. La consola conserva el nombre
`aiw-console` (D-023: la consola es de AIW; evita colisión con la Project
Console local de Cantu durante la paridad). Puerta dura de toda la migración:
NADA se mueve ni se borra sin respaldo remoto verificado (push exitoso
confirmado en terminal). Ejecución incremental, un paso a la vez, con el plan
vivo en O1 del roadmap. Criterio de borrado: N/A (define la topología del
disco; la sustituye una decisión futura, no el tiempo).


## D-032 — 2026-07-22 — Respaldo de refugio antes de retirar el Legacy; el Legacy NO es "cantera congelada"
Al preparar el retiro del Legacy (`ai_workflow`) se halló trabajo no-commiteado
que solo vivía en un disco: 4 stashes y 2 ramas backup solo-local. La inspección
reveló que NO era WIP desechable — dos de los stashes eran RUNS DE AIW COMPLETOS
con evidencia (R34R1R1-NSFC-OL ~13k líneas; SAFETY-BLOCKER-AUTONOMY-PROFILES
~7.7k líneas, con tests y doc), más features del CLI. Decisión: respaldo de
refugio ANTES de tocar nada — cada stash convertido a rama `refuge/*`
(`git stash branch` + commit) y empujado a origin; la rama backup con commit
único (`5490a310`) también subida; la backup redundante (sin commits únicos) se
descarta al retirar. ~21k líneas aseguradas en GitHub. HALLAZGO que reencuadra el
plan: el árbol del Legacy contiene runs de junio-2026 y desarrollo reciente del
CLI, lo que CONTRADICE la afirmación del pack de que es "cantera congelada v1
extraída". Por doctrina papel≠disco, esto NO se resuelve de memoria: el retiro
del Legacy queda CONGELADO hasta un diagnóstico de IDENTIDAD read-only por Claude
Code (qué es el árbol, qué relación tiene con el v2, qué stashes necesita el v2).
Nada del Legacy se borra ni archiva hasta ese diagnóstico. Criterio de borrado:
N/A (regla permanente de proceso para retiros que involucren trabajo no-commiteado).

## D-033 — 2026-07-22 — Limpieza del cascarón viejo: historial del workaround manual del Legacy se descarta
El workspace viejo `AI_Workflow_Workspace` acumulaba artefactos sueltos fuera de
git: `_manual_prompts` (437 MB), `_operator_requests`, `_local_tool_backups`,
`_local_tool_logs`, `_tmp`, `.claude`, un baseline suelto. El operador confirmó
que `_manual_prompts` (y por extensión `_operator_requests`/`_local_tool_backups`)
son el HISTORIAL del workaround manual del Legacy: prompts y correcciones hechos a
mano sobre AIW para NO usar runs que trabajaran sobre sí mismo (el problema de
auto-hosting que el v2 resolvió por diseño con la regla anti-auto-hosting). Es la
bitácora de un método OBSOLETO desde que nació el v2 — ruido histórico, no trabajo
que el sistema actual necesite, y todo fuera de git (borrarlo no toca la historia
del Legacy). Decisión: descartar. PRESERVADOS en `AIW_Workspace\_reference\`: los
dos diagnósticos verificados-en-disco del 20-jul (`DIAGNOSTICO-AIW-V2-CANTU.md`,
`DIAGNOSTICO-BLOCKED-TAXONOMIA.md`) — insumo del diagnóstico de identidad del
Legacy (D-032). El backup #1 de Cantu (`_git_backups`, 88 KB, trabajo de Details
revertido a propósito el 25-jun) también se descartó por decisión del operador:
es un draft de un run `planned` de Cantu que se reconstruiría fresco si se retoma,
y conservarlo generaba más ruido que valor. Regla derivada: los artefactos de
trabajo del sistema viven DENTRO del repo del proyecto (repo-como-estado); lo que
quedó suelto en la raíz de un workspace es scratch, se clasifica y se descarta o
se reubica, nunca se demuele a ciegas.

## D-034 — 2026-07-22 — Consola primero; 3 proyectos en paralelo DESPUÉS; el repo como contexto
Con la migración cerrada, el operador definió el orden de trabajo. **La consola
maestra va PRIMERO**, antes de trabajar los tres repos (aiw, aiw-console,
cantu-studio) en paralelo. Razón registrada: la consola no es solo "orden de
trabajo", es la CONDICIÓN que hace seguro el paralelismo — sin ella, cada
conversación depende de packs y roadmaps pegados a mano, y tres conversaciones
producen tres verdades divergentes. Definición acotada de **"consola estable"**
(para no gold-platear): renderiza los tres proyectos, leyendo de sus propios
repos, roadmap + docs + status, READ-ONLY. Edición desde la consola, UX y
features nuevas vienen después y ya pueden ir en paralelo. Secuencia interna:
(1) audit/Phase 0 read-only → mapa; (2) contrato de normalización (qué expone un
proyecto y dónde) — que es TAMBIÉN donde se resuelve el desorden de contextos de
AIW, porque define qué es canónico vs derivado vs histórico; (3) los tres
roadmaps al contrato (AIW markdown→JSON v3; migrar los runs
`RUN-CANTU-PROJECT-CONSOLE-*` del roadmap de Cantu al de la consola, respetando
que los `run_id` son identidad inmutable y que `queue_order` es global y contiguo
→ obliga a renumerar con tabla de remap); (4) la consola los lee.
**Metodología de paralelismo (gated por lo anterior):** UNA sola Project de
Claude con tres conversaciones abiertas, NO tres Projects — porque la frontera
entre proyectos es gobernanza que la cabina necesita ver (AIW ejecuta sobre
Cantu, la consola renderiza a ambos). Reparto de responsabilidades: **los packs
cargan reglas; la consola y el repo cargan estado.**
**Contexto de la cabina:** el repo `aiw` se sincroniza como knowledge del
proyecto Claude, de modo que la cabina lee el repo real en vez de recibir
pegados. Se evaluaron y descartaron dos alternativas: el conector MCP de GitHub
(las herramientas no aparecen en una conversación ya iniciada; queda como opción
a probar en conversación nueva) y publicar un repo con digests (se descartó por
no querer publicar estado; además es una puerta de un solo sentido). Disciplina
permanente asociada: **push → sync**; si el operador no confirma el sync, lo
leído del knowledge es `[NO VERIFICADO]` y la cabina lo dice. El conector y el
digest quedan como optimizaciones, no como prerequisitos.
El pack de la consola llevará REGLAS, no el plan: el plan es estado y vive en el
roadmap. Criterio de borrado: N/A (define el orden de trabajo; la sustituye una
decisión futura).

## D-035 — 2026-07-23 — Fork de la consola descartado como base de UI; el proyector sobrevive (reemplaza D-025)
El audit Phase 0 de O4 (`records/AUDIT-CONSOLE-O4-PHASE0.md`, commit `dc76b49`)
midió en disco la divergencia entre la consola de `cantu-studio` y el fork de
`aiw-console`, y el resultado invalida el plan de reconciliación de D-025.
**Hechos medidos:** el fork es una foto ANTERIOR al retiro del roadmap legacy
v1/v2 — su frontend aún lista `objectives.jsonl`/`phases.jsonl`/`runs.jsonl`/
`queue.json`/`roadmap_v2.json` en su tabla de rutas (`CON-PCJS:6-10`) que Cantu
ya borró y documentó (`CANTU-PCJS:6-8`); frontend +1737 líneas del lado Cantu,
validador +1043 del lado del fork (más grande = más viejo: aún valida el modelo
legacy, `CON-VALID:181-185`); el fork no tiene el endpoint de edición de roadmap.
El `CONSOLE_CHANGES.md` de migas que D-025 exigía **nunca se creó**, así que la
reconciliación de Fase 4 sería arqueología — exactamente lo que D-025 quería
evitar. Además el `package.json` del fork se sigue autodescribiendo como
"verbatim fork of the JAME project console" (`aiw-console/package.json:6`), lo
cual es **falso respecto a los bytes** y debe corregirse.
**Decisión:** el fork **se descarta como base de UI**. La base de la consola
global es la consola VIVA de `cantu-studio` (la avanzada, post-retiro de legacy),
portada limpia. **Sobrevive el proyector** `tools/projector/project.mjs`, que el
audit midió como la ÚNICA pieza identidad-neutral de todo el toolchain: no hornea
`JAME`, ni `Cantu`, ni ids de run o rama; deriva el `project_id` genéricamente
(`CON-PROJ:391-399`). El proyector es la semilla de la capa de datos de la
consola global.
**Consecuencias registradas:** (a) el validador divergente de 3087 líneas del
fork deja de ser algo que reparar — es residuo, y el audit probó que no pasa
contra los propios datos de `aiw-console` (exige ~15 archivos `.aiw/**` que ese
repo no tiene, C.6); (b) los anchors que hay que respetar son los de Cantu, no
los del fork; (c) la pantalla de portafolio no arrastra anchors: el substring
`portfolio` no existe en ningún fuente de consola de ningún repo, o sea que es
construcción NUEVA; (d) los archivos del fork se quedan en disco hasta el corte
(retiro de la consola de Cantu), y se borran ahí — borrarlos antes no desbloquea
nada y arriesga tumbar algo que el proyector use.
**NO decidido aquí (queda abierto):** si el validador de la consola viaja o no a
la consola global (bifurcación F.1 del audit). Se decide con evidencia propia.
Criterio de borrado: N/A (reemplaza a D-025; la sustituye una decisión futura).

## D-036 — 2026-07-23 — La carpeta de contrato se crea ADITIVA; `.aiw` se conserva hasta el corte
Al diseñar la normalización de datos que la consola global consumirá, el operador
descartó renombrar `.aiw` en `cantu-studio`. **Se crea una carpeta NUEVA y ahí se
migran los datos, dejando intacto todo lo que está en `.aiw`.** Solo cuando la
consola lea correctamente de la carpeta nueva, esté estable, y haya absorbido
todo el diseño que le falta de la consola de Cantu, es seguro borrar `.aiw`.
**Por qué es la forma correcta, verificado en el audit:** el validador de Cantu
**no referencia ninguna ruta fuera de las que enumera**, así que una carpeta
nueva es INVISIBLE para él y no dispara ningún check (audit C.4). Renombrar
`.aiw` en cambio lo habría puesto rojo — es cirugía sobre la autoridad del repo,
y esta decisión la saca de la ruta crítica y la mueve al final, donde pertenece.
El costo del corte quedó MEDIDO: el día que `.aiw` se borre se ponen en rojo
exactamente 10 rutas (las que el validador lee en `CANTU-VALID:153-166`), más los
checks de contenido que penden de ellas.
**Riesgo asumido y su mitigación:** dos copias del mismo estado derivan. Como la
convivencia es una ventana corta (solo dura la migración), no se construye
mecanismo de sincronización: **durante la ventana, el roadmap de Cantu no se
edita.** Si hay que editarlo, se edita el canónico y se regenera la copia.
**Nombre de la carpeta: PENDIENTE, deliberadamente.** `.aiw` incomoda porque la
carpeta no es "de AIW" (ahí viven roadmap, docs, status y runs; varios
consumidores la leen); `.console` sería igual de equivocado por simetría. El
nombre se decide en el contrato de normalización. Regla operativa mientras tanto:
**en la consola, la ruta base es UNA constante en UN archivo**, para que el
rename cueste una línea.
Criterio de borrado: se cierra cuando `.aiw` se borre en el corte.

## D-037 — 2026-07-23 — El contexto de cabina se muda a aiw-console (enmienda el mecanismo de D-034)
D-034 registró que el repo `aiw` se sincronizaría como knowledge del Project de
Claude. **Esa premisa era falsa:** solo `aiw-console` resultó sincronizable. El
mecanismo se reemplaza sin cambiar el propósito.
**Decisión:** el contexto de gobernanza se **MUDA** (no se copia) a
`aiw-console/context/`, con estructura simétrica por proyecto: `context/aiw/`,
`context/cantu-studio/`, y `context/aiw-console/` cuando exista. El operador
descartó explícitamente el espejo con manifest: sin copia no hay deriva.
**Ejecutado y verificado:** 7 archivos mudados desde `aiw` con hash SHA-256
comprobado antes de borrar el origen (`DECISIONES.md`, `ESTADO.md`,
`AIW_CONTEXT.md`, `roadmap_AIW_temp.md`, `DELEGACION.md`, y los dos records de
O4); puntero `aiw/CONTEXTO.md` creado; rutas actualizadas en `claude.md` y
`CONSTITUCION.md`; prosa de registros históricos NO tocada. Commits `48c427b`
(aiw) y `a229785`/`fbbae21` (aiw-console).
**`CANTU_STUDIO_CONTEXT.md` adoptado:** se verificó que **no existía en ningún
repo** — vivía solo como adjunto del Project, huérfano y sin forma de
verificarlo. Se adopta como canónico en `context/cantu-studio/`.
**Lo que NO se muda, por dos razones independientes:** `CLAUDE.md`, `AGENTS.md` y
`CONSTITUCION.md` son reglas que el agente lee del repo donde trabaja; y en
`cantu-studio` además están listados en `.aiw/docs/docs_index.json`, cuyo
validador exige su existencia física (medido: `AGENTS.md`, `CLAUDE.md` y
`README.md` están en `docs[]`; solo `README_PHASE1.md` queda fuera).
**Acoplamiento nuevo, declarado:** `aiw/claude.md` y `aiw/CONSTITUCION.md` ahora
referencian `../projects/aiw-console/context/aiw/…` — una ruta relativa que SALE
del repo. Funciona dentro del workspace; si alguien clona `aiw` solo, esas
referencias apuntan al vacío. Se acepta a sabiendas.
**Disciplina que reemplaza a la de D-034:** el ciclo ya no es "push → sync" sino
**"editar contexto en `aiw-console` → commit → push → sync"**. Un cierre de
sesión toca DOS repos: `aiw` para código, `aiw-console` para contexto. Prohibido
subir archivos sueltos al knowledge del Project: crean una segunda copia que
deriva (ocurrió con `roadmap_AIW_temp.md`, que llegó a contradecir al del repo
sobre el estado del merge de 005).
**Pendientes derivados:** (a) corregir el párrafo de `context/README.md` que dice
que `cantu-studio` no tiene carpeta — ya la tiene; (b) reconciliar
`CANTU_STUDIO_CONTEXT.md` contra la topología nueva: apunta a
`AI_Workflow_Workspace`, workspace retirado en D-031, y probablemente tenga más
rutas viejas; (c) escribir `context/aiw-console/` al cerrar el tramo 1 de O4,
cuando el contrato le dé forma a la identidad de la consola.
Criterio de borrado: N/A (define dónde vive el contexto; la sustituye una
decisión futura).



## D-038 — 2026-07-23 — Taxonomía del contexto: permanente vs efímero; DECISIONES es del sistema
Al preguntar el operador por qué el handoff de O4 vivía en `context/aiw/records/`,
se destaparon tres errores de modelado con una raíz común: **`aiw` nombra dos
cosas** — el SISTEMA (nivel raíz del workspace, D-031) y el kernel como proyecto —
y lo transversal se estaba archivando como si fuera del kernel.
**1. Handoff ≠ record.** Un record (audit, diagnóstico) mide un estado real con
evidencia citada y sigue valiendo como prueba: es **permanente**. Un handoff es
empaquetado de conveniencia para cruzar una frontera de sesión: es **efímero** y
muere al ser leído. Guardarlos juntos convertía estado que se pudre en contexto
canónico. Decisión: los handoffs salen de las carpetas de proyecto y pasan a
`context/handoffs/`, **uno por hilo de conversación, siempre sobrescrito**
(`orquestacion.md`, `aiw.md`, `aiw-console.md`, `cantu-studio.md`). Sin sufijos de
tramo ni fecha: solo hay uno, así que nunca hay ambigüedad sobre cuál es el
vigente. Git conserva las versiones anteriores. Esto es además lo que hace
operable el modelo de conversaciones simultáneas de D-034: cada hilo tiene un
archivo obvio que leer al abrir y que reescribir al cerrar. Se nombra un cuarto
hilo que no tenía casa: **orquestación general** (topología, metodología,
decisiones de sistema) — es el hilo en el que se tomó esta decisión.
**2. `DECISIONES.md` es el log del SISTEMA, no de AIW.** Su contenido reciente es
transversal (D-031 topología, D-033 limpieza, D-035 el fork, D-036 la carpeta de
Cantu, D-037 la mudanza) y casi nada es del kernel. Sube a `context/DECISIONES.md`.
Rutas actualizadas en `aiw/claude.md` y `aiw/CONSTITUCION.md`.
**3. El audit de O4 pertenece a la consola.** Midió el código de la consola, no del
kernel. Va a `context/aiw-console/records/`, que es también el nacimiento de esa
carpeta (pendiente (c) de D-037, cerrado).
**Regla que ordena todo:** contexto de proyecto es permanente y va en la carpeta
del proyecto; relevo de sesión es efímero y va en `handoffs/`. Ante la duda:
¿seguirá siendo cierto dentro de un mes?
**Anomalía declarada, con fecha de caducidad:** O4 vive en el roadmap de AIW
porque la consola aún no tiene roadmap propio — el propio roadmap lo dice
("migrará a su propio roadmap cuando nazca"). El handoff quedó ahí por herencia,
no por diseño. Esa migración es trabajo del tramo 1, junto con la migración de O0
desde el roadmap de Cantu (D-034).
**Pendiente (a) de D-037 cerrado:** el `README.md` de `context/` se reescribió con
esta taxonomía y ya no afirma que `cantu-studio` carece de carpeta.
Criterio de borrado: N/A (define cómo se organiza el contexto).

## D-039 — 2026-07-23 — Contrato de la carpeta, capa 1: familia v1, `.project/`, frescura
Tramo 1 de O4. El contrato queda escrito en `context/aiw-console/CONTRATO.md` y
**supersede a `docs/snapshot-schema-v1.md` como norma**; ese documento pasa a valer
como evidencia de lo que el proyector emite hoy. Vive en la carpeta de la consola
porque el contrato lo cumplen todos los proyectos pero lo define y lo consume la
consola: la norma la escribe quien lee.
**Familia de schema: v1 del proyector.** Se descarta la v0.3 de Cantu, y el motivo
no es estético. La v0.3 no es un formato *emitido*: es un artefacto **escrito a
mano** que se pudrió. Adoptarla habría comprometido al sistema a mantener a mano
exactamente lo que nadie mantuvo. La v1 tiene emisor real
(`tools/projector/project.mjs`) y es identidad-neutral — el audit la midió como la
única pieza del toolchain que no hornea `JAME`, `Cantu`, ni ids de run o rama.
**Corolario:** el proyector pasa a emitir también el snapshot de Cantu, con lo que
la podredumbre se arregla como efecto lateral en vez de como ticket propio.
**Nombre de la carpeta: `.project/`.** Cierra el pendiente que D-036 dejó abierto
a propósito; **no lo enmienda**. El criterio que decide: `.aiw` nombra al emisor y
un nombre tomado de la consola nombraría al consumidor — ninguno de los dos nombra
el **contenido**, que es lo único que no cambia. Que hoy lea esa carpeta una
consola es circunstancial. La vaguedad de `.project/` no es defecto sino el
requisito: debe servir a cualquier proyecto y a cualquier consumidor. D-036 ya
había anticipado el error de simetría (`:447`) y tenía razón. **`.project/`
reemplaza también al nivel `views/`**: la carpeta entera es derivada, así que
`views/` ya no distingue nada. Se conserva la regla operativa de D-036 (`:448-450`)
—la ruta base como UNA constante en UN archivo— pero con justificación nueva: ya no
por provisionalidad (el nombre está decidido) sino como disciplina permanente
contra el acoplamiento que el audit midió (15 literales `../../.aiw/…` horneados en
`CANTU-PCJS:1-27`, más el prefijo repetido en server, builder y validador).
**Frescura.** `generated_at` pasa a **REQUERIDA** — no es clave nueva: ya existe en
v1 (`snapshot-schema-v1.md:20`) y el proyector la emite (`CON-PROJ:274,444`); lo que
cambia es que deja de ser presente-de-hecho para ser exigida-de-derecho. `sources`
es la **única clave nueva**, con `{path, mtime}` por fuente leída. Se elige `mtime`
sobre hash de contenido **por modo-de-fallo**: un checkout de git resetea mtimes
hacia adelante, así que su error es "stale cuando está fresco" — falla **ruidoso,
nunca silencioso**, y el fallo que este contrato existe para impedir es el
silencioso. Revisión a hash si aparece un falso positivo real en operación, no por
hipótesis. **`generated_from` NO se renombra:** v1 ya cumple el requisito emitiendo
`aiw-projector@0.1.0` (`CON-PROJ:30-31`); renombrarla habría sido churn.
**Provenance de Cantu — triple fallo medido en disco.** El snapshot de Cantu falla
en las tres a la vez: `generated_from_run` lleva un run_id (un run es un evento, no
una herramienta, y no se lo puede volver a correr); `generated_from` está ocupado
por una cadena que no nombra herramienta ni versión; y `generated_at` está
**ausente por completo**. Ese tercero es el portante: sin fecha de emisión, su
staleness **no es detectable ni en principio**, porque no hay contra qué comparar
ningún `mtime`. Medido aparte con `stat`: el snapshot lleva **21.57 días** sin
tocarse mientras el roadmap que dice describir se tocó hoy — cifra que solo se pudo
obtener desde fuera del artefacto, que es el argumento entero. Su `run_queue_ref`
apunta además a un archivo que no existe en disco.
**`no_claims_summary` y `validation_summary` quedan OPACOS** — tipo objeto,
contenido sin especificar, pass-through. Su única evidencia es `{}` en los dos
snapshots que el proyector emite. Especificar un schema sin emisor y sin un solo
ejemplo **es exactamente cómo nació la v0.3**; fijar su forma ahora repetiría, con
la misma mecánica, el error que este tramo existe para corregir. Se decide en el
tramo donde algo real las llene. `taxonomy_model` no queda opaco: tiene contenido,
es idéntico en ambos archivos y es candidato a la capa 2.
**D-026 no aplica en el tramo 1** — por su propio texto, que la condiciona a un
consumidor **EXISTENTE** (`:198`). Ningún lector en disco lee la ruta nueva: los dos
que hay fetchan el literal `../../.aiw/views/project_console.snapshot.json`
(`CANTU-PCJS:2` required en `:5559`; `CON-PCJS:2` en `:3806`). Tampoco se emite copia
de entrega en la ruta vieja: del lado de `aiw-console` el único lector pertenece al
fork descartado por D-035, y del lado de Cantu la copia pisaría el único archivo
requerido de la consola viva, contra la premisa aditiva de D-036. **D-026 se activa
en el tramo 3**, contra el shell multi-proyecto, y el apartado que la exime lleva
caducidad explícita escrita en el contrato.
Criterio de borrado: N/A — lo sustituye una revisión futura del contrato.

## D-040 — 2026-07-23 — Contrato de la carpeta, capas 2 y 3: el roadmap; los opcionales y su degradación

Cierra la redacción del contrato inicial de `.project/` (la capa 1 es D-039). Una
sola entrada para las dos capas.

**Capa 2 — el roadmap (`roadmap_tree`).** Dos vocabularios de status DISTINTOS, y
la diferencia es deliberada: el run almacena cuatro tokens (`planned · active ·
blocked · completed`; `blocked` se declara aunque 0/65 lo instancien — declarado y
vacío es honesto, quitarlo obligaría a re-agregarlo) y el objetivo deriva cinco
(`planned · in_progress · active · blocked · completed`). No se reusan tokens
porque miden cosas distintas: un run `active` corre AHORA; un objetivo puede
llevar meses empezado sin que nada corra — reusar `active` habría metido dos
significados bajo una palabra, la misma colisión de ejes que ya existe entre el
modelo plano y el v3 (`active`/`blocked` califican allá al proyecto y acá al run).
La función de derivación es NORMATIVA y NO ALMACENADA, con precedencia estricta de
cinco ramas (`active` > `blocked` > `completed`-todos > `in_progress` >
`planned`): almacenar el derivado sería la segunda copia que se pudre; no
especificarla dejaría a cada consumidor derivar a su gusto y dos consolas
mostrarían dos verdades — probado con datos, la regla vieja y la nueva difieren
exactamente en O5 (2/7 completados: `planned` contra `in_progress`). Objetivo o
fase con 0 runs = **MALFORMADO, sin token**: `[].every() === true` declararía
terminado lo que nunca existió. El roadmap bajo `.project/` se identifica
**`roadmap_tree_v1`** — nombra el contenido, no a JAME ni al emisor — y el
`schema_version` del roadmap de `.aiw` queda INTACTO hasta el corte, porque el
validador exige la cadena exacta (`CANTU-VALID:963`) y tocarla contradiría D-036.
`closeout_result` queda string sin enum (en disco: 8 constantes y 1 párrafo de
prosa; enumerar eso sería inventar schema) y opcional aun en `completed` (11
completados, solo 9 con closeout). `progress` se documenta y NO se congela (1/65:
caso único, no norma). `category` (D-029) y `batch` (D-030) quedan RESERVADOS como
claves opcionales de run, ausentes por defecto, sin tipo fijado: la medición
devolvió ausencia explícita — nada que reciclar, nada con qué chocar; nombrar hoy
es gratis y agregar después son tres repos. `taxonomy_model` es FUNCIÓN del modelo
transportado en `roadmap_tree`, no constante del contrato — y eso es norma, no
descripción del emisor actual: si el proyector lo tiene horneado (hipótesis
[NO VERIFICADO]), adecuarlo es trabajo del tramo 2.

**Capa 3 — los opcionales y su degradación.** `.project/` es derivada, así que
**sin emisor no se entra**: los 12 de 15 archivos del contrato de Cantu que se
mantienen a mano (`project.json`, `state/*`, `ledgers/*`, `guardrails/*`,
`docs/*` — audit F.2) se quedan en `.aiw` hasta tener emisor, y entran por la
puerta normal (ruta nombrada por contenido, opcional por defecto, degradación
declarada al entrar). Hoy entran dos: `.project/roadmap.json` y
`.project/git_history.json`, ambos OPCIONALES; el conjunto requerido sigue siendo
uno. La ausencia de un no-requerido NUNCA rompe al consumidor, y **la degradación
se anuncia por archivo ausente, en la superficie afectada — no en agregado**: el
banner único medido en la consola de Cantu ("Some optional local state files
could not be loaded…", `CANTU-PCJS:4320-4325`) no dice qué falta y esconde el
detalle en otro panel; eso no basta — renderizar vacío sin anunciar es afirmar
que el dato no existe. Es requisito sobre el shell del tramo 3, no sobre el
emisor. `closeout_result ⇒ completed` entra como ADVERTENCIA del validador, nunca
requisito duro: regularidad observada de 9 ejemplares, no invariante de diseño, y
este par de campos ya probó que endurecerlo pone rojos 2 runs legítimos.

**ERRATA sobre `MEDICION-ROADMAP-V3.md`.** Su glosa de `current_stage`
(`MEDICION:306-307`) leyó la leyenda del audit al revés: **P significa prohibido,
no presunto** (`AUDIT:417-418`). El validador PROHÍBE leer `run.current_stage`
(`CANTU-VALID:1387`, `:1408`, `:1426`) mientras EXIGE la celda "Current stage"
(`:1421`, `:1166`), que se deriva de `progress` — presente en 1/65 runs. La
sustancia del hallazgo (el lector espera un campo que el v3 nunca almacenó) queda
en pie. El record NO se reescribe; la precisión vive en el Anexo B.1 del contrato
y queda registrada aquí.

**Asimetría anotada, no resuelta:** si `aiw_flat_objectives_v1` (y de paso
`jame.git_history_snapshot.v1`, anotado en la capa 3) incurre en el mismo defecto
que `jame.roadmap_v3.v0.2-progress` depende de si el modelo plano es genérico o
específico del kernel de AIW. Se resuelve leyendo el emisor, en el tramo 2.

Criterio de borrado: N/A — lo sustituye una revisión futura del contrato.

## D-041 — 2026-07-23 — Enmienda a D-034: la migración es O0 COMPLETO (17 runs); `depends_on` puede cruzar proyectos
Enmienda a D-034; **no la reemplaza.** El orden de trabajo que D-034 fija —consola
primero, tres proyectos en paralelo después— sigue vigente sin cambios. Se enmienda
el punto (3) de su secuencia interna (qué runs migran del roadmap de Cantu al de la
consola) y se añade la pieza de contrato que esa migración necesitaba y no existía.
Insumo: `records/MEDICION-GRAFO-O0.md`, medición read-only del grafo alrededor de
O0, reproducida de primera mano hoy con recorrido propio del roadmap.

**El «6» de D-034 no se deriva de su propio texto. Dos errores de derivación,
citados por línea.**
**(a) El patrón.** D-034 escribe «migrar los runs `RUN-CANTU-PROJECT-CONSOLE-*`»
(`DECISIONES.md:370-371`; el literal está en `:371`). En disco ese patrón encuentra
**3** runs —`…ROADMAP-EDITING-001`, `…LATENT-DEFECTS-001`, `…DEEP-AUDIT-001`— y
**4** sumando el que el encargo nombraba aparte
(`RUN-JAME-PROJECT-CONSOLE-DOCS-V3-001`). El 6 solo aparece **ensanchando** el
patrón a `RUN-*-PROJECT-CONSOLE-*`, es decir ignorando el prefijo que D-034 sí
escribió (MEDICION-GRAFO:144-164; recuento propio 2026-07-23: literal 3,
ensanchado 6).
**(b) El objetivo.** Uno de esos 6 **no vive en O0**:
`RUN-JAME-PROJECT-CONSOLE-DOCS-V3-001` está en **O2**, `queue_order` 59
(MEDICION-GRAFO:159, :166-168; verificado de primera mano). «Migrar los 6» no es
«migrar un trozo de O0»: parte **DOS** objetivos.
**La cardinalidad era correcta; la derivación no.** El 6 del handoff coincide con
lo que hay en disco bajo la lectura ensanchada — el error estaba en el camino, no
en el número, y por eso nadie lo vio: el resultado validaba un razonamiento que no
se sostiene.

**Alcance ratificado: O0 COMPLETO, 17 runs.** Razón medida, no preferencia. Migrar
O0 entero rompe **8** aristas de `depends_on` y **las 8 van entre objetivos
distintos**, dejando **0 objetivos partidos**. El escenario-6 rompe solo 4, pero
las **4 son INTRA-objetivo** y parten O0 y O2 entre dos repos
(MEDICION-GRAFO:218-223; recuento propio: 8 aristas 0-intra/8-inter frente a 4
aristas 4-intra/0-inter, objetivos partidos {O0, O2}). **Menos aristas no es menos
daño:** una arista entre objetivos distintos ya cruzaba una frontera conceptual
antes de cruzar una de repo; una arista intra-objetivo partida en dos repos deja un
objetivo que ya no existe como unidad en ninguno de los dos. El conteo bruto
favorece al escenario-6 y **pierde en toda otra dimensión medida**.

**Escenario «O0 menos rename» (12 runs, 1 arista): MEDIDO, NO ADOPTADO.** Excluir
los 5 runs de rename del repo `cantu-studio` (`REPO-RENAME`,
`INTERNAL-CODE-RENAME`, `DOCS-DIRECTORY-RENAME`, `RUNTIME-JAME-CLASS-RENAME`,
`RUNTIME-J-NAMESPACE-RENAME`) dejaría **1** sola arista cruzada, y encima histórica
—entrante desde O2 contra un run ya `completed` (MEDICION-GRAFO:237-241; recuento
propio: 12 runs, 1 arista, destino `completed`). Es el mejor número de los tres y
**aun así no se adopta**, porque el número no es el problema: esos 5 runs son
trabajo del repo de Cantu, no de la consola, y **su pertenencia a O0 es en sí el
dato a revisar** (MEDICION-GRAFO:241-245; que «deberían» o no estar en O0 queda
**[NO VERIFICADO]** — el roadmap no declara criterio de pertenencia). Si resultan
mal archivados, el arreglo correcto es **re-archivarlos dentro del roadmap de Cantu
como cambio propio**, no excluirlos por la puerta de atrás de una migración:
componer primero, mudar después. Una migración que además reorganiza esconde dos
cambios en uno y deja los dos sin revisar.
**Queda como PENDIENTE con condición de tiempo:** ese re-archivado, si se hace, va
**ANTES del tramo 4** —el tramo en que la migración ocurre
(`context/aiw-console/CONTRATO.md:1224`, §18)— porque a partir de ahí D-036 congela
ese roadmap: «durante la ventana, el roadmap de Cantu no se edita»
(`DECISIONES.md:443-444`). Pasada esa puerta el arreglo deja de ser barato: hay que
hacerlo en dos repos.

**`depends_on` que cruza proyectos — la pieza que faltaba** (contrato, capa 2,
§10.d; decisiones `r`, `s`, `t`). La medición dejó explícito que 8 vs 4 «no son
traducibles a coste hasta que el contrato defina la arista cruzada»
(MEDICION-GRAFO:247-255). Definida así:
**(1) `run_id` es GLOBALMENTE ÚNICO** en todos los proyectos que exponen
`.project/` — extensión de la identidad inmutable que D-034 ya fijó
(`DECISIONES.md:372`), porque inmutabilidad sin unicidad no identifica nada. Y
gratis: medidos los dos únicos roadmaps vigentes con runs (Cantu 65 + el que el
proyector emite para AIW, 16), los **81 ids son distintos, intersección 0**.
**(2) Una entrada que no resuelve en el roadmap local es LEGAL** y significa
dependencia externa; **colgante** —un id que no existe en ninguna parte— sigue
siendo malformado. Eran dos casos que el contrato confundía en uno solo.
**(3) El consumidor resuelve globalmente** contra los proyectos que carga y, si no
puede, **lo declara SIN RESOLVER en la superficie afectada**, nombrando el
`run_id`: misma doctrina que §20 del contrato, aplicada a un campo en vez de a un
archivo. Precisión que la hace implementable: «sin resolver» es lo que un consumidor
sabe; «colgante» es un veredicto que solo puede emitir quien tiene cargados todos
los proyectos — por eso el deber es **declarar**, no **clasificar**.
**(4) La forma calificada (`{project, run_id}`) NO se adopta hoy:** un campo nuevo
cuesta migración en tres repos y no compra nada mientras la unicidad global sea
cierta de hecho. Queda como salida disponible, con condición de disparo escrita —la
primera colisión real de `run_id`— y aditiva el día que se adopte.
**Consecuencia directa:** las 8 aristas de la migración de O0 dejan de ser un daño
a reparar y pasan a ser 8 dependencias externas legales y declarables. El coste de
una arista cruzada es **cero en forma de dato** y **un requisito de declaración
sobre el consumidor**.

**Tensión registrada, no resuelta:** los dos espacios de `run_id` medidos son
disjuntos por **convención**, no por regla — el contrato no fija en ninguna parte la
FORMA de un `run_id`, y la familia que el proyector emite para AIW se deriva de
nombres de carpeta (`005-roadmap-contract-fix`, `APPROVED-001-console-projector`),
que es la clase de id más fácil de colisionar si un tercer proyecto numera igual.
Que la colisión llegue a ocurrir es **[NO VERIFICADO]**: es inferencia sobre la
forma de los ids medidos, no un hecho en disco. Se registra porque es el escenario
concreto que dispararía la salida del punto (4).

Criterio de borrado: N/A — enmienda a D-034; la sustituye una decisión futura sobre
el alcance de la migración.

## D-042 — 2026-07-23 — Re-archivo del bloque de rename; O0 queda en 12 runs
**Ejecutado:** los 5 runs de rename (`queue_order` 17, 62, 63, 64, 65 —
`RUN-CANTU-REPO-RENAME-001`, `…INTERNAL-CODE-RENAME-001`,
`…DOCS-DIRECTORY-RENAME-001`, `…RUNTIME-JAME-CLASS-RENAME-001`,
`…RUNTIME-J-NAMESPACE-RENAME-001`) pasaron de `O0.P3` a una fase nueva **`O2.P5`
«Naming Rename Execution»** dentro del roadmap de Cantu. Evidencia, criterio y
verificación completa en `context/aiw-console/records/REARCHIVO-BLOQUE-RENAME.md`.

**Por qué O2 y no O0.** Los cinco renombran repo, código, docs y runtime de
`cantu-studio` — no la consola. Y su prerequisito
`RUN-CANTU-NAMING-AUDIT-DISPOSITION-001`, que vive en O2, los nombra literalmente
como «the execution runs» de un contrato que vive en O2. El objetivo que los
gobierna ya estaba escrito; lo que estaba mal era dónde colgaban.

**Por qué fase nueva y no `O2.P4`.** El run 16 declara «nothing is renamed by this
run». Meter las ejecuciones en la fase de la decisión borraría esa frontera: la
fase que decide y la fase que ejecuta dejarían de distinguirse. `O2.P5` es la
forma que el roadmap ya usa para eso, y la dependencia queda intra-objetivo
(`O2.P4 → O2.P5`).

**Invariantes preservados.** Comparando cada campo de cada run antes y después,
**0/65 runs** presentan diferencia alguna fuera de la reubicación. `run_id`,
`queue_order`, `depends_on`, `status` y `schema_version` intactos; `queue_order`
sigue denso y contiguo 1..65; no se renumeró nada.

**Cierra el pendiente con condición de tiempo de D-041**, y por la ruta que D-041
prescribía: componer primero dentro del roadmap propio, mudar después. El arreglo
se hizo antes del tramo 4, que es la puerta tras la cual D-036 congela ese roadmap
(`DECISIONES.md:443-444`) y el mismo cambio costaría dos repos.

**Enmienda de cifras a D-041.** Su «O0 completo = 17 runs, 8 aristas» describe el
estado **PREVIO** al re-archivo. Tras él, **O0 = 12 runs** y las aristas que cruzan
su frontera son **1** — la entrante histórica desde O2 contra un run ya
`completed`. **La decisión de alcance NO cambia:** la migración sigue siendo O0
COMPLETO. Lo que cambia es qué contiene O0, no cuánto de O0 se migra. Nótese que
las cifras resultantes coinciden con el escenario «O0 menos rename» que D-041
midió y NO adoptó: se llegó ahí por la puerta correcta —re-archivo revisable en el
roadmap de Cantu— y no excluyendo runs por la puerta de atrás de una migración.

**Consecuencia declarada.** La tabla de remap 7.A de
`records/MEDICION-GRAFO-O0.md` queda **obsoleta**: fue calculada para la partición
17/48 y la partición vigente es 12/53. El record NO se reescribe —es medición
fechada—; la migración recalcula el remap cuando toque.

**Pendiente trasladado al hilo `cantu-studio`.** Si O2 —«Knowledge Base and
Documentation SoT»— es el objetivo correcto para renames de runtime queda
**[NO VERIFICADO]**: el roadmap no declara criterio de pertenencia de run a
objetivo, así que la pregunta no es decidible desde disco. Lo que sí está medido es
que O2 es donde vive el contrato que ordena estos renames. La revisión de si ese
objetivo debe alojar ejecución de runtime pertenece al hilo de Cantu; no se fuerza
desde el hilo de la consola.

Criterio de borrado: N/A.

## D-043 — 2026-07-23 — Forma y estabilidad de `run_id`; el emisor medido
Enmienda la capa 2 del contrato (`context/aiw-console/CONTRATO.md`, §10.d, Reglas
1.a y 1.b, decisiones `u` y `v`); **no reemplaza a D-041**, que queda íntegra. Y
registra las cuatro respuestas del record
`context/aiw-console/records/MEDICION-PROYECTOR.md`, medición read-only del emisor
leída completa antes de redactar. Todas las citas de código se releyeron de primera
mano. No se ejecutó el proyector. No se ejecutó git en ninguna forma.

**FORMA — `RUN-<PROYECTO>-<SLUG>-<NNN>`, sólo hacia adelante.** Se adopta la
convención que Cantu ya sigue de facto: medición propia, **65 de 65** `run_id`
casan la forma, 0 excepciones, prefijos `JAME` (48) y `CANTU` (17), 0 minúsculas.
No se inventó una mejor porque una convención con 65 ejemplares en disco **tiene
emisor y evidencia** —lo contrario del patrón que §3.b del contrato prohíbe—, y
una forma inventada declararía ilegales 65 ids existentes. Límite medido y escrito:
`<NNN>` es `001` en los 65 —la secuencia nunca se ejerció más allá del primero—,
así que **la unicidad la carga hoy el `<SLUG>`, no el número**. **El prefijo es
PROCEDENCIA, no propiedad:** nombra al proyecto que CREÓ el run, no al que lo aloja.
Consecuencia declarada, no deuda: **los 12 runs de O0 que migran conservan
`RUN-CANTU-` (8) y `RUN-JAME-` (4)** —recuento propio tras el re-archivo de D-042—
y el roadmap de `aiw-console` **nace con prefijos mixtos**; cambiarlos al migrar
rompería la inmutabilidad justo cuando el id es lo único que sobrevive al cambio de
repo. Corolario: **`RUN-JAME-` sobrevive aunque JAME sea un nombre muerto** — un id
nombra a quien creó un evento que ya ocurrió, y ese hecho no caduca; la
inmutabilidad gana sobre la limpieza de nombres. Distinto de
`jame.roadmap_v3.v0.2-progress`, que nombra al emisor de un modelo que se sigue
emitiendo (§10.c). `<PROYECTO>` **no es `project_id`** (los 48 `RUN-JAME-*` son de
`jame_system_dual`, `CANTU-VALID:609`) y **nadie ramifica sobre él**: §5 aplicado a
este campo. **Los `run_id` existentes no se regularizan.**

**ESTABILIDAD — y el emisor la viola, medido.** El `run_id` se asigna al crear el
run y **no cambia nunca**: ni por `status`, ni al archivarse, ni al migrar de
proyecto. Escrito además lo que D-034 (`DECISIONES.md:372`) y D-041 no escribieron:
**un emisor que derive `run_id` de una fuente mutable VIOLA el contrato.** Hay uno
midiendo: el proyector fabrica el id con el nombre del archivo
(`projects/aiw-console/tools/projector/project.mjs:192` — en adelante
`project.mjs`) y lo emite tal cual (`:235`, `:247`, `:262`),
mientras el kernel **renombra el archivo al archivarlo con el estado como prefijo**
(`aiw/queue.mjs:58`) — en disco, `APPROVED-001-console-projector.md`,
`ERROR-000-sandbox.md`, `HUMAN_REVIEW-999-sandbox-imposible.md`. El mismo objetivo
que pendiente proyecta `001-console-projector` proyecta, completado,
`APPROVED-001-console-projector`: **muta en la transición que más importa**, y en
silencio. **La razón de fondo:** el prefijo de estado es **status codificado dentro
de la identidad** — el defecto que §12.c prohíbe un nivel más arriba (guardar lo
que se deriva) en su forma más dañina, porque corrompe la única cosa que el
contrato declara inmutable. Y es copia redundante, medida: la clasificación ya sale
de la carpeta (`project.mjs:38` → `:188-190`, `:202`) y el desenlace ya se extrae
aparte (`:196`) y viaja en **dos** campos derivados, `status` (`:258-260`) y
`closeout_result` (`:269`). Un derivado de más se recalcula; una identidad rota no
se repara. **Trabajo del tramo 2:** derivar el id de fuente estable —punto de
cambio único, `project.mjs:192`— y aplicarle la forma. **Regularizar los 16 ids de
AIW no rompe ninguna promesa porque hoy no son identidad: mutan.** Es la única
ventana en que ese arreglo es gratis. **[NO VERIFICADO]** si algún consumidor
guarda esos `run_id` entre proyecciones: no se midieron los consumidores.

**Regla 4 de D-041: vigente, disparo más improbable.** Con la forma fijada, la
«primera colisión real» exige ahora que dos proyectos compartan prefijo, además de
slug y número. **No se retira:** la forma no es un mecanismo de asignación —nada
reserva prefijos—, y la salida sigue siendo aditiva, así que mantenerla anotada
cuesta cero.

**Q1 — `taxonomy_model` está HORNEADO** (`project.mjs:38,40` → `:463-466`). La
hipótesis que §17 del contrato marcó **[NO VERIFICADO]** era **cierta**: la norma
pide función del modelo transportado y el emisor pone constante literal. Trabajo
del tramo 2, exactamente como §17 anticipó. Precisión: hoy no lo hace incorrecto
—el proyector emite un solo modelo, así que constante y derivación coinciden en
valor—; el defecto es latente y se manifiesta con el segundo modelo. **Extra
medido:** `OPERATIONAL_STATUSES` declara `blocked` (`project.mjs:40`) y el cálculo
real del campo, `pending.length > 0 ? "active" : "idle"` (`:423`), **no puede
producirlo nunca**. Hay que distinguirlo del `blocked` de §11.a: aquél está
**declarado y no instanciado** —honesto, el vocabulario dice lo que un run PUEDE
decir—; éste es **estructuralmente inalcanzable**, una promesa que el emisor no
puede cumplir por construcción. El vocabulario declarado es más ancho que lo que el
emisor sabe emitir, y eso es prueba adicional de que es literal y no derivación.

**Q2 — la asimetría que D-040 dejó anotada (`DECISIONES.md:660-663`) queda CERRADA
en positivo.** `aiw_flat_objectives_v1` (`project.mjs:450`) **nombra al CONTENIDO,
no al emisor**, y lo que lo hace legítimo es que el modelo esté **atado al kernel de
AIW**: el proyector no lista qué subcarpetas existen, itera tres literales
(`:38`, recorridos en `:98` y `:188-190`, sobre una raíz fija en `:96`/`:186`)
mientras el kernel tiene **siete** bajo `objectives/`
—ignora cuatro en silencio—, traduce prefijos que son los estados terminales del
kernel (`:58-65`, vía la convención de archivado de `queue.mjs:58`) y extrae el
prefijo con regex sobre el nombre de archivo (`:196`). Un repo con carpetas
`todo/doing/done` produciría un árbol vacío, no uno equivalente. Es decir: `aiw_`
nombra una **forma de datos** que sólo existe donde ese ciclo de vida existe;
`jame.` nombra a una **organización emisora** y sigue siendo defecto. La asimetría
era aparente. Contorno honesto: esto dice que el identificador está bien formado
bajo §1, **no** que el modelo plano deba sobrevivir.

**Q3 — `jame.git_history_snapshot.v1` es literal horneado**
(`projects/cantu-studio/tools/project-console/build-git-history-snapshot.mjs:26` →
`:186`): constante de módulo, ni derivada ni
configurable —el único `opts` reconocido es `opts.now`—, y duplicada en las dos
copias del builder (Cantu y consola), igual que su ruta de salida. **Tercer
identificador con nombre muerto**, y aquí el prefijo **sí** nombra al emisor: es el
defecto que Q2 descartó para `aiw_flat_objectives_v1`. Renombrarlo es tramo 2, como
ya anotaba la capa 3 del contrato; coste medido: una línea, en dos copias, más
cualquier consumidor que compare el string.

**Bloqueo del tramo 2 identificado.** `resolveInsideAiw`
(`project.mjs:475-483`) **LANZA** si la ruta de salida no cae dentro de
`<root>/.aiw/`, y está declarada como frontera del proyector en su cabecera
(`:12-13`). El emisor, tal como está, **no puede escribir bajo `.project/` en
absoluto**. La buena noticia es la forma del obstáculo: **no es acoplamiento
disperso** —como sí lo es la tabla `PATHS` con 15 literales del renderer (§1.a del
contrato)— **sino una guarda única, con archivo y línea**. Emitir a `.project/`
empieza ahí, y ahí se decide también si durante la convivencia aditiva (D-036) el
emisor escribe en ambos destinos o sólo en el nuevo. Lo demás del inventario del
tramo 2 son constantes de ruta.

**No se editó ningún record.** MEDICION-PROYECTOR es medición fechada y se cita, no
se reescribe. **Tensión abierta, no resuelta aquí:** §17 del contrato sigue
marcando **[NO VERIFICADO]** la hipótesis que Q1 acaba de verificar; actualizar ese
párrafo quedó fuera del alcance de este encargo (que era §10.d) y va en uno aparte.

(Addendum 2026-07-24 — pase de coherencia del contrato, el "uno aparte" anunciado
arriba. Aplicado en `context/aiw-console/CONTRATO.md`, sin tocar records: §17 pasa
de **[NO VERIFICADO]** a **VERIFICADO** para el `taxonomy_model` horneado, con el
hallazgo extra de `blocked` inalcanzable (`PROJ:423`); se corrigieron las cifras de
aristas caducadas por D-042 en §10.d "El hueco, medido" (8→1) y se conservaron con
puntero las que reproducen mediciones fechadas (nota de verificación de la capa 2;
tabla-evidencia §12.d, con O0 17→12 y O2 6→11 pero **misma derivación**); §16
corrobora por D-043 la lectura de procedencia del prefijo. Se añadieron al contrato
un índice y una subsección "Cómo se mantiene este documento" que fija el criterio
—qué se corrige, qué se conserva con puntero, y por qué el contrato no se rige por
la regla de records de D-042—. Punteros internos y citas `DECISIONES.md:línea` del
contrato verificados: **ninguna se desplazó**, porque este log es append-only y
D-040…D-043 se agregaron al final. No se ejecutó git.)

Criterio de borrado: N/A.

## D-044 — 2026-07-24 — Migración de O0; el roadmap propio de aiw-console y dónde vive
Registra la operación de datos ya ejecutada y el hallazgo que la reencuadró.
Evidencia completa en `context/aiw-console/records/MIGRACION-O0.md`. No se editó
`CONTRATO.md` ni ningún record; no se ejecutó git en ninguna forma.

**Ejecutado.** Los 12 runs de O0 pasaron del roadmap de Cantu a
`projects/aiw-console/roadmap/roadmap.json`, con `schema_version:
"roadmap_tree_v1"` (§10.c). Cantu queda con **7 objetivos y 53 runs**,
`schema_version` intacto. Conservación verificada: 53+12=**65**, unión 65, **0
perdidos, 0 duplicados, 0 solapamiento, 0 runs con diferencia fuera de
`queue_order`**.

**HALLAZGO — `.aiw/` en `aiw-console` NO es estado propio de `aiw-console`.** Es
el área de trabajo de la proyección de AIW: el proyector vive en este repo, lee
`../../aiw/objectives/` y entrega ahí. `.aiw/roadmap/roadmap.json` contiene la
copia de entrega de AIW (16 runs, `aiw-projector@0.1.0`), producida por el run
`006-roadmap-delivery-path` y regenerada por `serve-project-console.mjs` en cada
arranque. **La simetría con Cantu no existe:** allá `.aiw/` sí es del proyecto. Un
encargo de la cabina dio ese path por libre y el taller lo detuvo antes de
escribir; la evidencia ya estaba medida en `MEDICION-PROYECTOR.md §5.a` y no se
había leído.

**Ruta del roadmap propio: `roadmap/roadmap.json` en la raíz del repo.** Fuera de
`.aiw/`, nombra el contenido (§1). Es **FUENTE AUTORADA, no derivada:** el contrato
rige `.project/`, que nacerá emitida desde aquí en el tramo 2. Escribir a mano en
`roadmap/` no viola §18; hacerlo en `.project/` sí lo violaría.

**Primer ejemplar real de la Regla 2 (§10.d).** La arista
`RUN-JAME-DOCUMENTATION-METHODOLOGY-ROADMAP-FIRST-001` (Cantu, O2.P4) →
`RUN-CANTU-ROADMAP-CONTENT-AUDIT-001` (ahora aiw-console, O0.P3) se conservó
literal y es hoy la única referencia de Cantu que no resuelve localmente.
Dependencia externa **legal, no colgante**.

**Consecuencia operativa.** Cantu queda **sin ningún run `active`** — el único se
fue con O0. Derivación medida tras la extracción: O5 `in_progress`, los otros seis
`planned`. En `aiw-console`, O0 deriva `active`.

**Puerta de anchors: PASA.** Cero literales `"O0"` en código; todo `objective_id
===` compara contra variable; los 12 `run_id` solo aparecen en comentarios,
archivos históricos y fixtures. Sacar O0 no cambia ninguna rama.

**Estado del validador de Cantu tras la extracción: [NO VERIFICADO]** — el operador
no aportó resultado en este encargo.

**Pendiente abierto.** Si al llegar O4 el roadmap conserva `O0`/`O4` con hueco o se
renumeran los `objective_id`. El contrato no lo fija. Se decide en el encargo de O4.

Criterio de borrado: N/A.

## D-045 — 2026-07-24 — El validador de Cantu y el consumidor que sí existía
Cierra el rojo que dejó abierto la extracción de O0 ([[D-044]]). Fuente medida:
`context/aiw-console/records/MEDICION-VALIDADOR-ROJO.md`. Se editó
`projects/cantu-studio/tools/project-console/validate-project-console-state.mjs`
(solo la regla roja de `depends_on`) y `context/aiw-console/CONTRATO.md` (solo la
afirmación de alcance de D-026, sin cambiar norma). No se tocó el roadmap de
ningún repo; no se ejecutó git en ninguna forma.

**Hecho medido.** La extracción de O0 puso rojo el validador de Cantu, verde antes.
Dos errores. El de `git_history.snapshot.json` se cura regenerando —`deriveRunId`
produce `null` hoy y `null` es aceptado; 1 commit de 771 afectado, puntual no
sistémico—. El de `depends_on` exigía decisión. Verificado al correr el validador
en este encargo (permitido): sale VERDE (exit 0); el snapshot ya venía regenerado
por el operador y solo restaba la arista de `depends_on`, ahora advertencia.

**Arreglo adoptado.** Una referencia de `depends_on` que no resuelve localmente
pero tiene forma de `run_id` canónico degrada de `fail()` a `warn()`; una que no
tiene forma de `run_id` sigue siendo error duro. Razón: el contrato ya lo mandaba
(§10.d Regla 3, §20); el validador es anterior a esa doctrina y la violaba. Es el
**primer uso real de `warn()`**, que llevaba definido (`:20-22`) y sin invocar
desde el primer día. Verificado que las advertencias se imprimen en el resumen
final ("Roadmap rebase warnings (non-blocking)", `:2039-2044`) sin afectar el exit
code: el arreglo no convierte un rojo en silencio.

**Coste aceptado a sabiendas.** El validador, cargando un solo roadmap, no puede
distinguir externo de typo, así que un `run_id` mal escrito degrada de error a
advertencia. Se mitiga con el mensaje, que nombra ambas posibilidades explícitamente
(dependencia externa legal §10.d Regla 2 **o** error de escritura). El arreglo real
—el que sí puede resolver globalmente— es el shell del tramo 3; este parche es la
salida barata y contractual.

**Rechazada la opción de borrar la entrada `depends_on`.** Destruiría una
dependencia real que existe, solo que cruzando repos
(`RUN-JAME-DOCUMENTATION-METHODOLOGY-ROADMAP-FIRST-001` →
`RUN-CANTU-ROADMAP-CONTENT-AUDIT-001`, hoy en aiw-console O0.P3), conservada a
propósito como el primer ejemplar de la Regla 2 ([[D-044]]). §10.d Regla 3 paso 2
lo prohíbe; además toca `cantu-studio` fuera del alcance de escritura.

**Deuda medida, NO arreglada, para el tramo 3.** Tres sitios comparten el supuesto
"todo `run_id` vive en el roadmap local" y NO se tocaron: `CANTU-VALID:847`
(`roadmapV3QueueGroupKey` mal-agrupa el run externo en `later` de forma
permanente, aun con la regla dura relajada), `CANTU-VALID:1059-1069` (el DFS de
ciclos salta ids externos con `?.` → no detecta ciclos que crucen proyectos), y
`build-git-history-snapshot.mjs:103-108` (`deriveRunId` degrada limpio a `null`).
No se tocan: la consola de Cantu muere en el tramo 7 y el sitio correcto es el
shell que carga todos los proyectos.

**CORRECCIÓN a [[D-044]].** Su campo "Estado del validador de Cantu tras la
extracción: [NO VERIFICADO]" quedó ahora medido: verde con la arista externa
presente como advertencia. D-044 no se reescribe; esta entrada lo verifica.

**CORRECCIÓN de alcance sobre [[D-026]].** El contrato afirmaba que D-026 se activa
en el tramo 3 "porque no hay consumidor existente". Es falso. `depends_on` tenía un
consumidor vivo —este validador— desde el primer día. El error fue leer
"consumidor" como consumidor del ARTEFACTO nuevo (`.project/`) en vez de consumidor
de CUALQUIER COSA cuyo significado el contrato cambie. La Regla 2 redefinió un
campo en uso sin ejercitarlo contra quien lo usaba. D-026 se activa cuando el
contrato cambia el significado de algo que un consumidor ya lee, no solo cuando
estrena un artefacto. La enmienda al pasaje correspondiente va en `CONTRATO.md`
en este mismo encargo; ninguna norma cambia, solo la afirmación de alcance.

Criterio de borrado: N/A.

## D-046 — 2026-07-24 — Redacción de O4; el tramo 1 entregado y el hueco de capa 2
Registra la escritura de O4 en el roadmap propio de `aiw-console` y cierra el tramo 1.
Evidencia completa en `context/aiw-console/records/REDACCION-O4.md` (y su insumo,
`MEDICION-O4.md`). No se editó `CONTRATO.md` ni ningún record; no se ejecutó git en
ninguna forma.

**Ejecutado.** O4 "Consola global" redactado en
`projects/aiw-console/roadmap/roadmap.json`: **17 runs** (8 `completed`, 9
`planned`), **10 fases**, `queue_order` **13..29**, contiguos tras los 1..12 de O0.
Los **12 runs de O0 quedaron intactos**: comparación campo a campo contra el
respaldo pre-escritura, **0 diferencias**. Evidencia en `records/REDACCION-O4.md`.

**Fases = tramos, y es INVENCIÓN declarada.** La fuente (`roadmap_AIW_temp.md`) no
declara fases, y los nueve tramos vivían solo en el handoff efímero. Se adoptó como
la mejor descomposición disponible; el propósito mismo de la redacción era
precisamente sacar el plan de un archivo que se sobrescribe y darle estado
duradero. No se presenta como si la fuente la prefigurara.

**`O4.P9` transversal** aloja los tres ítems sin hogar en la secuencia de tramos,
**ninguno descartado**: `Merge de 005` (`completed`, anterior al plan de tramos),
`Context pack` (`planned`, parcialmente superado por [[D-038]] —el contexto de
cabina ya se movió—, tensión anotada en el propio run), y `Digest` (`planned`,
degradado por la propia fuente de prerequisito a optimización). §12.b del contrato
exige ≥1 run por fase; P9 lo cumple con 3.

**`objective_id` conserva el hueco (`O0`, `O4`)** —es identidad, no se renumeró; el
hueco dice la verdad, O0 y O4 vienen de numeraciones distintas— y los `run_id`
nuevos estrenan el prefijo `RUN-CONSOLE-` (§10.d Regla 1.a), no `RUN-AIW-` (ése es
del kernel). Cierra el pendiente que [[D-044]] dejó abierto.

**HUECO DE CAPA 2, descubierto por uso, mayor de lo previsto.** Tres declaraciones
sin destino en `roadmap_tree_v1`:
- **(a)** la declaración de **vocabulario de `status` a nivel de roadmap**
  (`roadmap_AIW_temp.md:13`): el árbol no tiene clave de vocabulario a nivel de raíz
  ni de objetivo; hoy vive en el contrato (§11.a), no en el dato.
- **(b)** el matiz de que **los runs contra `aiw-console` sí serían delegables al
  kernel** (`roadmap_AIW_temp.md:15-16`) — una **EXCEPCIÓN** a la regla de categoría
  `manual`, que ni siquiera con `category` materializado tendría dónde alojarse a
  nivel de roadmap.
- **(c)** —la mayor— **un objetivo no puede declarar su propia definición de
  terminado**: el criterio "consola estable" (`roadmap_AIW_temp.md:114-120`) tuvo
  que alojarse en el `full_description` de un run ya `completed`
  (`RUN-CONSOLE-AUDIT-PHASE0-001`), porque el objetivo bajo el modelo canónico solo
  tiene `objective_id`, `title`, `phases` (§10.a) — no hay campo de prosa donde
  poner el marco del objetivo.

Raíz medida: `RUN-CANTU-ROADMAP-EDITOR-USABILITY-001` quitó `summary` y
`full_description` de los objetivos **deliberadamente**, y el contrato respetó esa
decisión. Ahora tiene costo documentado. **La enmienda se delibera aparte, con las
dos evidencias enfrente; no se revierte por decreto.**

**Pendiente: prioridad O0 vs O4 en la cola.** O0 conserva 1 run `active` y 2
`planned` con `queue_order` bajo (q10..q12), así que preceden a todo O4 en la cola
global. **NO se decide hoy**: el `queue_order` gobierna cuando el trabajo se ordena
desde la cola, y hoy lo ordena la cabina. Debe resolverse **antes del tramo 5**,
cuando la consola global pase a ser la fuente del orden.

**EL TRAMO 1 QUEDA ENTREGADO.** Contrato en tres capas ([[D-039]], [[D-040]]),
enmiendas ([[D-041]], [[D-043]], [[D-045]]), migración de O0 ([[D-042]], [[D-044]])
y la redacción de O4 registrada aquí. Sigue el **tramo 2**.

Criterio de borrado: N/A.

## D-047 — 2026-07-24 — Reorden de O4: el prototipo primero, la revisión UI/UX antes del corte
Reordena las fases de O4 en `projects/aiw-console/roadmap/roadmap.json`, sin tocar
O0 ni renumerar identidades. Enmienda el orden que [[D-046]] dejó asentado; no lo
reemplaza. Solo se editó el roadmap; no se tocó `CONTRATO.md`, ningún record, ni
código; no se ejecutó git en ninguna forma.

**El defecto que se corrige.** [[D-046]] dejó la revisión UI/UX (`O4.P8`) DESPUÉS
del corte (`O4.P7`). Eso significaba apagar la consola que funciona y pulir
después: si la revisión de uso descubría un problema, ya no había a qué volver. El
orden más caro posible para descubrirlo.

**Cambio 1 — prototipo como fase nueva `O4.P10`, en tercer lugar** (tras el
contrato `O4.P1`, antes del emisor `O4.P2`). Corre CONTRA DATOS REALES: lee
`projects/aiw-console/roadmap/roadmap.json`, que ya existe con 2 objetivos y 30
runs. NO maquetas ni datos inventados — sería el patrón de la v0.3 que el contrato
existe para matar ([[D-039]]). Adelanta la prueba de consumidor de `roadmap_tree_v1`
([[D-026]]) a ANTES de construir el emisor: si el formato no aguanta, se sabe aquí y
no tres fases más tarde. Y da resultado visible temprano —tras trece horas de
trabajo sin nada que mirar, que es el motivo declarado por el operador—.
Run: `RUN-CONSOLE-PROTOTIPO-CONSOLA-001`, `planned` (§10.d Regla 1.a).

**Cambio 2 — UI/UX sube a compuerta del corte.** Deja de ser fase final y pasa a
decidir si el corte procede.

**Cambio 3 — AIW como tercer proyecto (`O4.P6`) baja tras la revisión.** No entra
un tercer proyecto mientras la consola se pule con dos.

**Dos compuertas de aprobación del operador, escritas como `depends_on` reales, no
como intención:**
- prototipo → shell: `RUN-CONSOLE-SHELL-MULTIPROYECTO-001` **depende de**
  `RUN-CONSOLE-PROTOTIPO-CONSOLA-001`. El shell se construye sobre el prototipo
  aprobado, no en paralelo.
- UI/UX → corte: `RUN-CONSOLE-CORTE-RETIRO-LOCAL-001` **depende ahora de**
  `RUN-CONSOLE-UI-UX-001`, conservando su dependencia previa de
  `RUN-CONSOLE-PARIDAD-RENDER-CANTU-001`. El corte es irreversible: no procede sin
  la revisión de uso.

Ambas requieren aprobación explícita del operador, anotada en el `full_description`
de los runs de compuerta.

**`phase_id` NO se renumeran** — `O4.P2` sigue siendo `O4.P2` aunque ahora vaya en
cuarto lugar. Están citados en `REDACCION-O4.md` y en [[D-046]]; renumerar rompe
referencias a cambio de estética. El orden lo cargan la posición en el array y
`queue_order`, no el número del id (precedente en disco: las fases de Cantu O2 van
`P1, P2, P4, P3`). Mismo criterio de identidad-sobre-estética con que [[D-046]]
conservó el hueco `O0`/`O4`.

**La alineación "número de fase = número de tramo" que [[D-046]] estableció queda
RETIRADA por este reorden.** No se deja envejecer en silencio: con `O4.P10`
intercalada en tercer lugar y el resto reordenado, la fase ya no nombra al tramo.
Los `phase_id` pasan a ser identidad opaca, como los `run_id`.

**Verificación con números.** Roadmap: 2 objetivos, 30 runs, `queue_order` 1..30
denso, único y contiguo. O4: 11 fases, 18 runs (8 `completed`, 10 `planned`). Los
12 runs de O0 sin tocar: comparación campo a campo contra el respaldo pre-escritura,
0 diferencias (byte-idénticos). 0 `depends_on` colgantes; ninguna fase con 0 runs;
cada dependencia precede a su dependiente. Ningún `run_id` ni `phase_id` cambió;
ningún `status`, `title`, `summary` o `closeout_result` cambió; solo los tres
`full_description` de compuerta (el nuevo prototipo, más shell y corte con la nota
de aprobación).

Criterio de borrado: N/A.

## D-048 — 2026-07-24 — Migración idéntica antes que multiconsola: reorden de O4, retiro del prototipo y emisor redefinido por medición
Revierte el orden que [[D-047]] estableció (el prototipo primero) y redefine el
alcance del emisor con dos mediciones enfrente:
`context/aiw-console/records/MEDICION-FUENTES-CONSOLA.md` (qué datos tiene HOY
aiw-console para una consola idéntica) y
`context/aiw-console/records/VEREDICTO-ROADMAP-TREE-V1.md` (el veredicto que dejó el
prototipo). Se editaron **solo tres archivos**:
`projects/aiw-console/roadmap/roadmap.json`, este log y el handoff del hilo. No se
tocó `CONTRATO.md` ni ningún record —son insumo, no se editan—; no se borró el
prototipo `console/`; no se ejecutó git en ninguna forma.

**El defecto que se corrige.** [[D-047]] puso el prototipo primero para dar
resultado visible temprano y ejercitar `roadmap_tree_v1` antes del emisor. Cumplió:
el veredicto existe y es favorable. Pero el operador no quiere un prototipo propio
como camino a la consola: quiere una **MIGRACIÓN IDÉNTICA** de la consola de Cantu
—la avanzada, la que ya funciona— antes de que aparezca la multiconsola. Un
prototipo nuevo por delante de un port es trabajo que hay que tirar: lo que se
aprende construyendo una vista propia no se reusa al trasplantar el renderer real.
El orden se invierte.

**Cambio 1 — el prototipo se RETIRA como entregable de fase, y no se borra.**
`RUN-CONSOLE-PROTOTIPO-CONSOLA-001` pasa a `completed` con
`closeout_result: "descartado_por_D-048"`, su `full_description` gana la nota del
retiro, y su fase (`O4.P10`, retitulada "…(RETIRADO por D-048 — historia)") baja al
**final** de O4: es historia, no plan. **El `summary` y el veredicto se conservan
intactos** — `records/VEREDICTO-ROADMAP-TREE-V1.md` no se tocó, y su hallazgo pasa
entero al emisor: el árbol suelto **no es auto-descriptivo** (ni el vocabulario de
`status` ni la regla de derivación de §12 viajan dentro del archivo), así que el
envelope del snapshot debe cargar `taxonomy_model` (§17). El código de `console/`
sigue en disco.
*Nota de vocabulario, escrita para que no se lea como descuido:* **no existe token
`descartado`** en el vocabulario cerrado de run (§11.a: `planned·active·blocked·
completed`) y esta decisión **no lo inventa** —acuñar un quinto token es enmienda de
contrato, no efecto lateral de un reorden—. Por eso el retiro viaja en
`closeout_result`, que §14 mantiene string libre sin enum, y en la prosa del run. El
`status: completed` dice lo cierto: el run corrió y cerró (hay código y hay
veredicto); el `closeout_result` dice **cómo** cerró. §21 lo admite: la implicación
`closeout_result ⇒ completed` se respeta.

**Cambio 2 — nuevo orden de O4: EMISOR → PORT IDÉNTICO → MULTICONSOLA → aguas
abajo.** Posición por posición: `O4.P0` audit, `O4.P1` contrato/migraciones (ambas
`completed`, intactas), **`O4.P2` el emisor**, **`O4.P11` el port idéntico (fase
nueva)**, `O4.P3` la multiconsola, `O4.P4` Cantu emite, `O4.P5` paridad, `O4.P8`
UI/UX, `O4.P6` AIW tercer proyecto, `O4.P7` corte, `O4.P9` transversal, `O4.P10`
prototipo retirado. El emisor va primero por una razón medida, no por gusto: **el
snapshot es la única ruta `required` de las 15**; sin él las vistas primarias caen a
fallback completo, así que un port sin fuentes propias no tendría qué renderizar.

**Cambio 3 — fase nueva `O4.P11`, el PORT IDÉNTICO**, con
`RUN-CONSOLE-PORT-IDENTICO-001` (`planned`, prefijo `RUN-CONSOLE-` por §10.d Regla
1.a). Su `full_description` fija el trasplante en concreto: las **tres piezas
reales** de `projects/cantu-studio/docs/project-console/` — `index.html` con sus
cinco pestañas (Overview; Roadmap con sus dos subviews Run Queue y Roadmap; History;
Docs; Status con Governance State y Console Diagnostics), `assets/project-console.css`
y `assets/project-console.js`, **el renderer real, no una reescritura**—; la capa de
datos **reapuntada** de `../../.aiw/**` (que en este repo es el área de entrega de la
proyección de AIW, [[D-044]]) a las fuentes propias que emite el run anterior; y la
**identidad JAME quitada** en los puntos ya localizados por el audit (Bloque E):
regex `RUN-JAME-` del history-builder y el de strip del renderer (E.1), constantes de
run y `RUN_OPERATOR_OVERRIDES` (E.2), rutas `.aiw/` horneadas (E.3), fallback de rama
`jame-parallel-audit-001` (E.4). Es la consola idéntica **de un solo proyecto**: el
menú lateral y la pantalla multiproyecto quedan explícitamente fuera. `phase_id`
opaco (`O4.P11` es el siguiente id libre, no una posición), como fijó [[D-047]].

**Cambio 4 — el emisor (`O4.P2`) redefinido por la medición: 3 + 3, y 9 diferidas.**
La medición contó, renderer en mano, cuántas de las 15 rutas **pintan píxeles
vivos**: seis. Tres ya tienen origen y emisor —snapshot (compuerta), roadmap propio
(Overview + Roadmap + Cola) e historia git (History, 42 commits ya materializados)—;
tres **no existen y sí pintan**: `docs/docs_index.json` (la pestaña Docs entera),
`guardrails/project_guardrails.json` y `guardrails/no_claims.json` (las dos tablas de
datos de Governance). Ése es el **mínimo funcional**. Las otras **nueve** de las doce
sin emisor —`project.json`, `state/project_status.json`,
`state/component_status.json`, `state/events.jsonl`, `ledgers/change_ledger.jsonl`,
`ledgers/git_provenance.jsonl`, `ledgers/human_qa.jsonl`, `ledgers/ai_reviews.jsonl`,
`guardrails/project_memory.jsonl`— **no compran un solo píxel vivo**: alimentan
código dormido (la `renderHistory` huérfana, la `renderOverview` legacy), silencian el
banner de fuentes opcionales, y dos de ellas llenan dos conteos de Diagnostics;
`project_memory.jsonl` no tiene **ningún** consumidor en el renderer. Se **DIFIEREN a
una fase de paridad cosmética posterior y OPCIONAL**, y esta decisión **NO la abre**:
se abrirá solo si el operador la pide, y cada fuente entra por la puerta normal del
contrato (§18.b) el día que tenga emisor. Nombrarlas diferidas es la mitad del valor
de la medición: son deuda de paridad-con-Cantu, no de consola funcional.

**Cambio 5 — los dos trabajos NUEVOS que la medición destapó, anotados en el emisor.**
Ninguno estaba en el alcance que [[D-046]] le escribió:
- **(a) el proyector no puede proyectar `aiw-console` hoy.** Lee el layout
  `objectives/{pending,parked,processed}/*.md` + `logs/<id>/summary.md` +
  `config.json` de un project root, y **aiw-console no tiene ninguno de los tres**.
  Hay que enseñarle a proyectar este proyecto tomando su propio
  `roadmap/roadmap.json` (`roadmap_tree_v1`) **como raíz del árbol** y `package.json`
  como identidad mínima. Sumado al bloqueo ya conocido de `resolveInsideAiw`
  ([[D-043]]), el emisor tiene ahora **dos** trabajos de fondo, no uno.
- **(b) `docs_index.json` hay que CREARLO desde cero.** No existe en ninguna ruta del
  repo (glob de todo el repo = 0 hits), pero el corpus sí: **23 `.md` reales**. Es el
  único caso "cuerpos sin índice": crear el índice **es** crear la fuente, con
  curaduría de `nav_tier`/`default_visible` y paths que existan en disco.

**Cambio 6 — la compuerta prototipo→shell se disuelve; las de [[D-047]] se
conservan.** `RUN-CONSOLE-SHELL-MULTIPROYECTO-001` deja de depender del prototipo
retirado y **depende ahora de `RUN-CONSOLE-PORT-IDENTICO-001`**; el port, a su vez,
**depende del emisor**. La cadena queda emisor → port → multiconsola. **Las dos
compuertas que [[D-047]] existía para poner siguen en pie, sin cambio**:
`RUN-CONSOLE-CORTE-RETIRO-LOCAL-001` conserva su `depends_on` de
`RUN-CONSOLE-PARIDAD-RENDER-CANTU-001` **y** de `RUN-CONSOLE-UI-UX-001`, y UI/UX
sigue **antes** del corte en la secuencia (posiciones 8 y 10). El corte es
irreversible y no procede sin la revisión de uso: esa era la corrección central de
[[D-047]] y este reorden no la toca.

**Lo que NO se hizo, dicho explícitamente.** No se renumeró ningún `phase_id` ni
`objective_id` —identidad opaca ([[D-047]])—; ningún `run_id` cambió; no se borró el
prototipo ni su run; no se abrió la fase de paridad cosmética; no se construyó
emisor, port ni fuente alguna: esta decisión **solo reordena y registra el plan**.

**Verificación con números, post-edición.** Roadmap: **2 objetivos, 31 runs**,
`queue_order` **1..31** único, denso y contiguo. **O4: 12 fases, 19 runs — 9
`completed`, 10 `planned`** (el prototipo pasó de `planned` a `completed`; el port
nace `planned`). O0: 3 fases, 12 runs (9 `completed`, 1 `active`, 2 `planned`), **sin
tocar** — comparación campo a campo contra el respaldo pre-escritura: **0
diferencias, byte-idéntico** (19 844 bytes de un lado y del otro), `queue_order` 1..12
inalterados. **7 aristas `depends_on`** (eran 6; el par shell→prototipo se sustituyó
por port→emisor y shell→port): **0 colgantes**, **0 dependencias que no precedan a su
dependiente**. **0 fases con 0 runs.** `run_id` y `phase_id` únicos. Un solo run
`active` en todo el roadmap, como manda la convención observada (§11.a).

Referencias: [[D-047]] (el orden que esto revierte, y las compuertas que conserva),
[[D-046]] (la redacción original de O4), [[D-044]] (el `.aiw/` que no es estado
propio), [[D-043]] (`resolveInsideAiw` y la forma de `run_id`), y los dos records de
medición citados arriba.

Criterio de borrado: N/A.

## D-049 — 2026-07-25 — El envelope transporta el vocabulario y la regla de derivación; el resultado no viaja
Decisión **tomada en `O4.P2` y ya aplicada en código desde entonces**, nunca
registrada aquí. Se escribe seis piezas después de aplicarse, en el cierre de
registro que puso el papel al día: **no cambia nada en disco**, cierra un hueco de
registro. Evidencia:
`context/aiw-console/records/EMISOR-CARPETA-PROPIA-O4-P2.md` (Bloque B, donde se
tomó) y `context/aiw-console/records/VEREDICTO-ROADMAP-TREE-V1.md` (la medición
que la forzó).

**El problema medido.** El VEREDICTO midió que `roadmap_tree_v1` **no es
autodescriptivo**: el archivo trae `status: "active" | "completed" | "planned"`
pero **no trae en ninguna parte la lista de tokens válidos**
(`taxonomy_model in file: false`), y **la función que deriva el estado de un
objetivo o de una fase tampoco viaja** — el consumidor la tuvo que traer del
CONTRATO §12. Su conclusión desde el lado del lector: para un prototipo de un
proyecto es tolerable; para un shell que leerá árboles de N emisores, no.

**La decisión, en tres partes.**
1. **El VOCABULARIO viaja, completo y POR EJE.** `taxonomy_model` declara los
   cuatro vocabularios que el árbol pone en juego —`project.operational_status` y
   `run.status` (almacenados), `objective.status` y `phase.status` (derivados)—,
   cada uno con el eje que califica. El campo `axis` no es adorno: desarma la
   trampa que §11.c midió, que `active` y `blocked` existen en dos ejes distintos
   con significados distintos. Declarados por eje, un lector genérico ya no puede
   confundirlos **y no necesita saber de antemano de qué proyecto viene el
   archivo**.
2. **La REGLA DE DERIVACIÓN viaja como TABLA EJECUTABLE, no como resultado.**
   `taxonomy_model.derivations` transporta la precedencia de §12.a en forma de
   datos: `active` (any) → `blocked` (any) → `completed` (all) → `in_progress`
   (any) → `planned` (otherwise), con `empty_input: "malformed"`. Un lector que
   evalúe esa tabla en orden obtiene el mismo token que el emisor, y la suite lo
   prueba ejecutando la tabla **leída del archivo emitido** contra
   `deriveCollectionStatus` en los cinco casos.
3. **Lo que NO viaja: el RESULTADO.** Ningún objetivo y ninguna fase del árbol
   emitido lleva `status` ni contadores. Verificado por test sobre cada nivel.

**Por qué esto no contradice §12.c.** §12.c prohíbe **almacenar el resultado**, por
dos razones nombradas: la copia que se pudre y los dos consumidores que derivan a
su gusto. Esta decisión ataca las dos y no crea la primera — no se persiste ningún
token derivado (no hay copia que pudrir) y se publica la regla para que dos
consumidores no puedan divergir. **Declarar la FUNCIÓN es lo contrario de almacenar
su SALIDA.**

**Por qué declaración y comportamiento no pueden divergir.** La objeción legítima
—"la regla ya vive en el CONTRATO; el envelope la duplica"— se resuelve por dónde
vive la copia: la regla existe **UNA vez en el código**, el array
`COLLECTION_STATUS_RULES`. `deriveCollectionStatus` lo **ejecuta**;
`buildTaxonomyModel` lo **declara**. Son **el mismo array**, así que no pueden
divergir dentro del emisor ni con un error de tipeo. Es exactamente el defecto que
§17 midió en el modo 1 y que aquí no se reproduce: allá `OBJECTIVE_CLASSIFICATIONS`
y `OPERATIONAL_STATUSES` son literales que el emisor declara pero no usa —tan
desacoplados que `OPERATIONAL_STATUSES` declara un `blocked` que el cálculo real
**no puede producir nunca**—. Queda **una junta que el emisor no puede cerrar
solo**: entre el TEXTO del contrato y la TABLA del código. Es una junta humana
(enmendar §12 obliga a tocar la tabla) y el emisor la hace visible en vez de
taparla — `taxonomy_model.specified_by` apunta al documento normativo, ruta que
**no está horneada**: la declara el proyecto en `governance/contract.json` y el
puntero se emite solo si el archivo existe (§7).

**Ya está ejercitada por dos consumidores reales, y ése era el punto.** El shell
(`O4.P3`) lee el vocabulario y la regla **del propio archivo** y no conoce a ningún
emisor por su nombre; Cantu (`O4.P4`) entró como **segundo emisor** y el shell lo
renderizó sin aprenderse nada suyo. Sin esto, el shell tendría que hornear por
proyecto qué significan sus tokens y cómo derivar el estado de un objetivo — la
definición exacta de lo que el tramo entero existe para eliminar. La recomendación
2 del VEREDICTO —"la derivación debe ser código compartido, una sola
implementación"— sigue viva: el envelope garantiza que todos deriven **lo mismo**;
compartir la implementación es lo que evita escribirla N veces.

Referencias: [[D-048]] (que al retirar el prototipo ya anticipó que el snapshot
debía cargar `taxonomy_model`), [[D-039]] y [[D-040]] (las capas del contrato que
esto ejerce), CONTRATO §10.b, §11.c, §12.a/§12.c y §17.
Criterio de borrado: la sustituye una decisión que cambie qué viaja en el envelope.

## D-050 — 2026-07-25 — La edición deja de estar diferida: entra como fase nueva, antes de paridad y del corte
**Revierte el diferimiento de la edición que fijó [[D-034]].** Aquella decisión
acotó "consola estable" —deliberadamente, para no gold-platear— a: renderiza los
tres proyectos, leyendo de sus propios repos, roadmap + docs + status,
**READ-ONLY**, con "edición desde la consola, UX y features nuevas" explícitamente
**después**. Lo que se revierte es **sólo eso**: el diferimiento de la EDICIÓN. El
resto de D-034 —el orden consola-primero, la metodología de paralelismo, el reparto
packs/consola— **sigue en pie**, y la UX (`O4.P8`) **no** se adelanta con esto.

**Por qué, con su evidencia.** El operador, tras el **QA visual** de la consola
portada, pide la edición como lo más importante: **la consola global no puede
reemplazar a la de Cantu si no puede hacer lo que la de Cantu hace.** Y el corte
(`O4.P7`) es **irreversible**. La pérdida estaba **prevista y medida desde el
audit**: `AUDIT-CONSOLE-O4-PHASE0.md` **Bloque F.3** la nombró entera — lo que se
perdería el día del corte, si la consola global se lleva la consola pero **no** el
tooling de roadmap (que hoy sólo está en Cantu), es (a) el **endpoint** de escritura
desde la UI y (b) la capacidad de editar el roadmap **desde el navegador** con el
flujo dry-run→confirm. D-034 no ignoró esa pérdida: la difirió **antes** de que ese
audit existiera.

**Entra como FASE NUEVA: `O4.P12`**, "Escritura — la consola edita el roadmap
(dry-run→confirm) y sincroniza la historia", con
`RUN-CONSOLE-ESCRITURA-ROADMAP-HISTORY-001` (`planned`, prefijo `RUN-CONSOLE-` por
§10.d Regla 1.a). `phase_id` **opaco**: `O4.P12` es el siguiente id libre, **no una
posición** ([[D-047]]). **Alcance: las DOS rutas de escritura ausentes, y ninguna
más** — (1) **edición del roadmap** desde la UI con flujo dry-run (`apply:false`) →
confirm (`apply:true`), el flujo que la consola de Cantu ya tiene medido (endpoint
`/__project-console/roadmap/edit`, `handleRoadmapEdit`, que "writes nothing but the
canonical roadmap.json"); y (2) **history sync**, el endpoint que regenera la
historia git, hoy ausente **por construcción** — `project-console/serve.mjs` lo
declara en su propio encabezado: "no roadmap edit endpoint, no history sync
endpoint, no snapshot rebuild, no Git command, no watcher".

**Ubicación: lo SIGUIENTE.** Va después del cierre de registro y **antes de
`O4.P5`** (paridad), **`O4.P6`** (AIW tercer proyecto) y **`O4.P7`** (corte). Razón
de orden, no de gusto: pedirle paridad a una consola a la que le falta la mitad de
lo que el original hace es medir contra una vara equivocada, y el corte no procede
sin ella. El orden lo cargan **la posición en el array y `queue_order`**, no el
número del `phase_id`. **No se añadió ninguna arista `depends_on` nueva hacia
paridad, AIW ni corte:** la ubicación es orden, no compuerta, y este proyecto
declara `depends_on` sólo donde hay compuerta real ([[D-046]]).

**Esta decisión NO diseña la fase.** El encargo que la abre la **registra y la
ubica**; el diseño es trabajo suyo el día que se planee en detalle. Lo que sí
quedan fijados son **dos hechos medidos en disco el 2026-07-25** que la fase tendrá
que resolver, anotados aquí para que no se re-descubran:
- **(a) El motor de edición no está en este repo.** `roadmap-core.mjs`,
  `roadmap-plan.mjs` y `roadmap-edit.mjs` existen **SÓLO** en
  `cantu-studio/tools/roadmap/`; **`aiw-console/tools/roadmap/` NO EXISTE**. En
  Cantu, endpoint y CLI comparten la **misma** orquestación `roadmap-plan.mjs`
  sobre `roadmap-core.mjs` — de modo que lo que falta aquí es **el motor entero**,
  no un endpoint encima de un motor presente.
- **(b) La ruta del roadmap canónico difiere por proyecto.** En `aiw-console` es
  `roadmap/roadmap.json`; en `cantu-studio` es `.aiw/roadmap/roadmap.json`. Un
  escritor multiproyecto **no puede hornear una ruta**: la resuelve por proyecto,
  como el emisor ya resuelve el layout por la FORMA del root. **Corolario que
  ninguno de los dos deja negociar:** `.project/` es **DERIVADA** (§1.b, §2, §18) y
  **NO es destino de escritura** — se escribe el canónico y se re-emite; escribir
  en `.project/` sería editar la copia que se pudre, que es el modo de fallo contra
  el que el contrato entero existe.

**Puerta ya preparada, y es trabajo que no hay que rehacer.** El ACABADO del port
dejó el botón *Edit roadmap* **`hidden`, no borrado**, conservando el elemento con
su `id`, el call site, el sondeo del endpoint, el texto de la negativa y **el modal
de edición entero**: restaurarlo el día que exista ruta de escritura **es borrar un
atributo** (`records/ACABADO-DOCS-Y-EMISOR-GIT-HISTORY.md`, Bloque C).

Referencias: [[D-034]] (lo que esto revierte, y lo que de ella sigue en pie),
[[D-047]] (identidad opaca de `phase_id`; y la compuerta paridad+UI/UX → corte, que
esto **no** toca), [[D-048]] (el orden vigente de O4 sobre el que esto inserta),
[[D-049]] (la otra decisión escrita en el mismo cierre de registro),
`records/AUDIT-CONSOLE-O4-PHASE0.md` Bloque F.3 (la pérdida prevista),
`records/ACABADO-DOCS-Y-EMISOR-GIT-HISTORY.md` Bloque C (el botón oculto).
Criterio de borrado: N/A (abre una fase; la sustituye una decisión futura).

## D-051 — 2026-07-27 — Carriles y barriers en el roadmap: vocabulario por proyecto, posición derivada, barrier como regla
**Cambio de contrato** (CONTRATO §10.e, decisiones `w`–`z` de la capa 2) que los
tres proyectos heredan. Motivación medida por el operador: el roadmap solo podía
expresar una fila india — trabajo que no compite (construir un componente,
documentar el anterior) se escribía como si dependiera, y el orden de la cola
sugería restricciones falsas. El principio: separar lo que no depende de
funcionalidad para trabajarlo en paralelo; la dependencia entre carriles crea
RETRASO de un run, no bloqueo de su carril.

**Lo decidido, en cinco piezas.**
1. **El vocabulario de carriles lo declara el PROYECTO** (`root.lanes`, opcional:
   `{lane_id, title, default?}` con exactamente UN default explícito — no
   posicional, porque reordenar la declaración no puede re-alojar runs). Mismo
   patrón que [[D-049]]: el proyecto declara, el consumidor obedece, cero carriles
   horneados (pin de suite: grep de las claves del fixture sobre motor, emisor,
   server y renderer = 0). Viaja en el envelope DENTRO de `roadmap_tree`, verbatim
   y una sola vez; no se duplica en `taxonomy_model` (dos copias divergen — y a
   diferencia de los status, este vocabulario es dato del árbol, no constante del
   emisor).
2. **`lane` es opcional en el dato y ausente resuelve al default AL LEER**: los
   tres roadmaps reales siguen válidos sin migrar un byte (verificado: md5
   idénticos, DOM idéntico, cero superficies nuevas sin `lanes` declarado). Un
   proyecto sin paralelismo tiene un carril implícito: el caso simple es el
   general degenerado.
3. **`queue_order` sigue global, denso y único; la posición del carril se DERIVA
   filtrando y no se almacena en ninguna parte** (§12: lo derivable no se
   persiste). Etiqueta por CLAVE + posición (`DEV-12`), estable al declarar
   carriles nuevos (probado).
4. **BARRIER se deriva de UN campo** (`barrier: "lane"|"global"`), nunca de
   aristas materializadas (el caso motivador —45 runs tras 5— serían 225 aristas a
   mano; el fixture prueba 5 almacenadas donde la materialización exigiría 13).
   Retiene el ARRANQUE de runs `planned` posteriores por `queue_order` (global) o
   por carril resuelto (`lane`); `active`/terminales conservan su verdad
   almacenada; las `depends_on` normales no cambian; dos barriers → se nombra el
   más temprano incompleto (la frontera activa) y se cuenta el resto; barrier con
   `depends_on` es ordinario; ningún barrier cruza archivos. El GLOBAL es visible
   y distinguible del de carril en toda superficie — sincronizar todo es legítimo
   pero nunca cómodo. La consola NOMBRA el barrier que retiene ("Barrier
   FORJA-04 (global barrier)"), jamás un "bloqueado" a secas (§20).
5. **Invariantes nuevos en el motor** (la allowlist creció: `lanes` en raíz,
   `lane`/`barrier` en run): forma del vocabulario, todo `lane` usado declarado,
   `barrier` en vocabulario cerrado, y satisfacibilidad — con el TEOREMA
   registrado: bajo la precedencia estricta de `depends_on`, un barrier
   insatisfacible es IMPOSIBLE de escribir (las dependencias apuntan atrás, el
   barrier retiene adelante); el chequeo guarda la construcción y dispara junto a
   la violación de precedencia nombrando el deadlock (probado en dry-run por
   HTTP). Op nueva `set-lane` (asignar/limpiar carril; batchable), expuesta en el
   modal de edición SOLO cuando el proyecto declara carriles. Los barriers, por
   ahora, se escriben editando el canónico a mano — dicho como pendiente, no
   implícito.

**Impacto medido sobre el tooling local de cantu-studio (NO se tocó).** Su motor
(`cantu-studio/tools/roadmap/roadmap-core.mjs:27,36`) y su validador
(`tools/project-console/validate-project-console-state.mjs:810-815`, rechazos en
`:966-968` y `:1018-1021`) llevan allowlists propias SIN estos campos: ejecutados
en memoria contra su canónico decorado con carriles devuelven "root carries
unexpected field lanes" / "carries unexpected field lane|barrier" — un roadmap de
Cantu con carriles deja de ser editable por su consola local y falla su
validador. Contexto que abarata la decisión: su motor YA no puede editar su
propio canónico hoy (la arista externa de §10.d, medida en O4.P12 y reproducida
ahora), y el corte (`O4.P7`) retira ese tooling. La cabina decide al migrar
Cantu: actualizar su tooling o aceptar que solo la consola global lo edite hasta
el corte.

**Verificación.** Suite 215/215 (23 tests nuevos); A/B en memoria contra el
proyector pre-enmienda: modo 1 (aiw) y modo 2 (ambos roots reales) IDÉNTICOS
salvo `generated_from` (0.8.0→0.9.0, movida por §6); DOM verificado a 1280 y 1920
sin scroll horizontal y con el ancho de subvistas de la fase anterior intacto
(962.4 / 1602.4 en ambas subvistas de ambos proyectos reales); canónicos
byte-idénticos (md5) y `cantu-studio` con `git status --porcelain` vacío antes y
después. Evidencia completa: `context/aiw-console/records/CARRILES-Y-BARRIERS-ROADMAP.md`.

**Fuera de esta decisión:** BATCH (otro eje — supervisión, no paralelismo — con
reglas sin definir; meter dos campos a la vez sobre la allowlist duplicaba el
riesgo); migrar cualquier roadmap real (los carriles de cantu-studio los escribe
el operador después, viéndolos aparecer); columnas lado a lado o cualquier diseño
más allá del selector y las etiquetas (se decide con roadmaps reales enfrente).

Referencias: [[D-049]] (el patrón de vocabulario declarado), [[D-050]] (el motor
y la ruta de escritura que esto extiende), CONTRATO §10.a, §10.e, §12, §20.
Criterio de borrado: la sustituye una decisión que cambie el modelo de carriles o
adopte batch sobre estos campos.

## D-052 — 2026-07-28 — El volteo de modo: canónico autorado en `aiw/roadmap/roadmap.json`, layout `repo_root`
Primera de las cuatro decisiones que el operador aprobó sobre el roadmap de AIW.
El documento que la razona —qué está en juego, opciones reales y costo medido de
cada una— es `context/aiw-console/records/DECISION-ROADMAP-AIW.md` (D1, :54-179).
Sus insumos son las dos mediciones del 2026-07-28
(`records/MEDICION-ESTADO-DE-AIW.md`, `records/AUDIT-CONTENIDO-AIW.md`) y **aquí
no se re-midió nada**: las citas de código (`PROJ:`, `Q:`, `K:`, `SERVE-LEGACY:`)
son de segunda mano a través de esos dos records, y las de `CONTRATO` llegan por
el documento de decisión, que sí lo leyó de primera mano. Este encargo **no
ejecuta** la decisión: no escribe `aiw/roadmap/roadmap.json`, no emite ningún
`.project/` y no toca `aiw` en ningún byte.

**Lo decidido.** AIW estrena canónico **autorado** en `aiw/roadmap/roadmap.json`,
layout `repo_root`. Escribir ahí un `roadmap_tree_v1` conforme hace que
`detectRootMode(aiw)` deje de devolver `aiw_objectives` y devuelva `roadmap_tree`
(PROJ:792-793 vía MEDICION R2); los dos modos son excluyentes por root. El
archivo es **fuente autorada, no derivada**, con el precedente exacto del roadmap
propio de `aiw-console`: «Escribir a mano en `roadmap/` no viola §18; hacerlo en
`.project/` sí lo violaría» ([[D-044]]).

**Por qué `repo_root` y no `project_local_aiw`.** Un canónico bajo
`project_local_aiw` caería en `.aiw/`, que está **gitignoreado**
(`aiw/.gitignore:7` vía MEDICION §3.1): no llegaría al remoto, ni a la laptop, ni
al knowledge — exactamente el problema que este proyecto viene resolviendo. Y
`.aiw/roadmap/roadmap.json` es además la ruta donde el servidor legacy deposita
la copia de entrega de la vista mode-1 (SERVE-LEGACY:71 vía MEDICION §4.2,
tensión R3). `repo_root` es carpeta nueva, trackeable, sin colisión con nada
existente en `aiw`, y la misma que ya usa `aiw-console` (MEDICION §4.2).

**EL HECHO QUE SEPARA LAS AGUAS: el volteo cambia lo que la consola MUESTRA de
AIW, no lo que el kernel HACE.** La ejecución de la cola no depende del modo: el
kernel parsea el ticket que se le da y `queue.mjs` recorre
`objectives/pending/*.md` (Q:49 vía AUDIT §2; K:281-283 vía AUDIT §3.d).
**Ninguno de los dos lee ningún roadmap.** Lo único en juego es la vista.

**Y el valor de esa vista está medido.** Los 11 tickets abiertos son **cero
ejecutables hoy**: 6 no parsean bajo el kernel actual (AUDIT §1.2.a), 3 nombran
un proyecto no registrado en la config (AUDIT §1.2.b) y 2 tienen su run APPROVED
cerrado desde el 2026-07-19 (AUDIT §2); y no son el backlog de AIW, son cola del
kernel contra otros proyectos —las dos poblaciones son disjuntas (AUDIT §1.3)—.
Lo que la consola tiene disponible de AIW es del 2026-07-22, de un emisor 8
versiones menores anterior (MEDICION §5.4); muestra como `active`/«Now» un run
muerto hace 9 días (MEDICION §5.2.a); sus 16 títulos de snapshot dicen «Project»
(MEDICION R11); sus `depends_on` son artificio de presentación (MEDICION §3.3.i);
4 de sus «runs terminados» no tienen ningún log detrás (MEDICION §5.2.b) y dos
archivos reclaman el id `000` (MEDICION §5.2.c). Otras dos carpetas de la cola
(`qualification/`, `queue-e7/`) ya eran invisibles a esa vista de todos modos
(MEDICION R14). En una línea: **esa vista hoy miente más de lo que informa.**

**La cola deja de importar como vista canónica; la MATERIA no se pierde.** Las
carpetas de `objectives/` siguen trackeadas en git (24 entradas, AUDIT §1), y la
puerta de **`CONTRATO §18.b` queda abierta** para una vista de cola con emisor el
día que un incidente la justifique — mismo régimen que [[D-055]]. No se inventa
hoy: sería un artefacto nuevo con emisor para conservar datos cuyo valor la
medición acaba de tasar.

**La incógnita, y se respeta como tal.** `serve-project-console.mjs` llama
`buildSnapshot`/`buildRoadmap` incondicionalmente, sin consultar el modo
(SERVE-LEGACY:56-72 vía MEDICION R2), así que **[NO VERIFICADO]** si esas dos
vistas mode-1 seguirían emitiéndose tras el volteo o desaparecerían. Lo verificado
es que el shell nuevo y las tres rutas de escritura sí exigen layout (MEDICION
R2). **La decisión NO depende de despejarla:** la vista se da por retirada como
canónica en cualquiera de los dos desenlaces. Si se quisiera certeza, es medición
sobre fixture, nunca sobre `aiw`.

**Consecuencias declaradas.** (a) La regularización de los 16 `run_id` mutantes
del proyector (CONTRATO §10.d Regla 1.b, tramo 2) se convierte en retiro en vez de
arreglo, porque la vista que los emitía deja de ser canónica — **[INFERENCIA]**
sobre el alcance del tramo 2; el contrato no se enmienda por esto. (b) La tensión
R3 queda como está: ese residuo está ignorado y sin trackear, y no participa de
esta decisión. (c) Para que la consola renderice AIW hará falta emitir su
`.project/`; el registro ya apunta bien (MEDICION §4.1) y `guardrails`/`no_claims`
no tienen fuente, así que su ausencia degrada anunciándose (CONTRATO §19-§20).
Emisión, archivado de los 2 tickets muertos y borrado de residuos son actos de
encargos posteriores. (d) Los 3 tickets de `parked/` declaran `# Project` →
`jame_snapshot`, no registrado en la config (AUDIT §1.2.b): ese caso roza
`cantu-studio`, **se NOMBRA y pasa a su hilo**, sin ticket y sin recomendación de
arreglo.

Referencias: `context/aiw-console/records/DECISION-ROADMAP-AIW.md` D1 (:54-179),
el documento que razona esta decisión; [[D-044]] (el precedente de `roadmap/` como
fuente autorada), [[D-053]] (la portabilidad de la evidencia, escrita en el mismo
acto), [[D-055]] (el régimen de mecanismo nuevo que gobierna la puerta de §18.b),
CONTRATO §18, §18.b, §19-§20, §10.d Regla 1.b.
Criterio de borrado: la sustituye una decisión que cambie el layout canónico de
AIW o que restituya la vista de cola como canónica.

## D-053 — 2026-07-28 — Portabilidad de la evidencia de AIW: `logs/` se versiona, `.aiw/` no, los audits mudan y `git_history.json` pasa a de-máquina
Segunda de las cuatro. La razona
`context/aiw-console/records/DECISION-ROADMAP-AIW.md` (D2, :183-308), sobre las
mismas dos mediciones del 2026-07-28 y con el mismo régimen de cita: lo que aquí
se afirma de `MEDICION`/`AUDIT` va por § o por línea, y las citas de código son de
segunda mano. **Este encargo no ejecuta nada de esto:** no se toca ningún
`.gitignore`, no se muda ningún archivo y no se ejecuta git en ninguna forma que
escriba.

**El problema medido.** Tres superficies quedan fuera de git: `aiw/logs/` y
`aiw/.aiw/` (gitignoreados, `aiw/.gitignore` líneas 4 y 7 vía MEDICION §3.1) y
`_reference/` (`AIW_Workspace/` no es repo; los dos audit reports no están dentro
de ninguno, AUDIT §5). Consecuencia viva: **toda la evidencia de ejecución de AIW
existe solo en esta máquina** (MEDICION R10) — la laptop clonó de GitHub y ve cero
runs (MEDICION §5.2.e), y el knowledge de la cabina tampoco los ve.

**EL ARGUMENTO DE GOBERNANZA QUE LA SOSTIENE.** `CONST:30` exige el incidente
documentado en `DECISIONES.md` con sus cuatro campos, y **los dos incidentes
reales que hoy existen viven en archivos gitignoreados**:
`logs/INCIDENT-2026-07-11.md` y el forense del `000-sandbox`. AUDIT §6.5 lo
constata de los dos `.md` sueltos de `logs/` —«están gitignoreados
(`aiw/.gitignore:4`) y existen solo en esta máquina»— y AUDIT §6.1 levanta el
forense del segundo. La cadena probatoria de la constitución depende hoy de una
máquina: es literalmente «por qué el diff matinal no lo cazó» (`CONST:31`)
convertido en política permanente. Son los dos incidentes que [[D-055]] documenta.

**Las cuatro adjudicaciones.**
1. **`aiw/logs/` — SE VERSIONA** (retirar la línea 4 del `.gitignore`, en el
   encargo posterior). Costo declarado y aceptado: los 8 `summary.md` citan rutas
   del workspace demolido (MEDICION §5.2.d) y se versionan tal cual, como registro
   histórico inmutable; `000-sandbox` versiona una contradicción viva —dos runs en
   una carpeta (AUDIT §6.1, punto 4)—, que no es motivo para ocultarla: es
   exactamente el incidente que [[D-055]] documenta; y la evidencia llega al remoto
   al ritmo del cierre de sesión, no en vivo. El volumen no es objeción: 52
   archivos trackeados hoy (MEDICION §3.1), 9 carpetas de run en 17 días de vida.
2. **`aiw/.aiw/` — SIGUE DE MÁQUINA**, no se toca su ignore. Su único contenido es
   un snapshot stale en la ruta pre-002 (MEDICION §3.1), que el handoff ya lista
   como residuo; y bajo [[D-052]] **nada canónico aterriza ahí jamás**: el canónico
   va a `roadmap/` y lo emitido a `.project/`. Versionarlo solo haría viajar un
   artefacto derivado y viejo; borrar el residuo es higiene de un encargo
   posterior.
3. **Los dos audit reports de `_reference/audits/` MUDAN a
   `projects/aiw-console/context/aiw/`.** Hoy existen solo en esta máquina porque
   `_reference/` no está dentro de ningún repo (AUDIT §5), y son insumos citados
   por línea en los records de este hilo: dejarlos ahí deja citas que solo esta
   máquina puede abrir. La casa natural es donde ya vive el contexto de gobernanza
   de AIW mudado por [[D-037]]. **Sobre el resto de `_reference/` no se decide
   nada:** la medición solo abrió `audits/` y esta entrada no afirma qué más hay.
4. **`.project/git_history.json` — DE MÁQUINA, EN TODO EMISOR**, y **el resto de
   `.project/` de AIW SÍ se versiona.** Razón del primero: es estructuralmente
   imposible tenerlo commiteado y al día a la vez —**el commit que lo actualiza lo
   desactualiza**, porque el artefacto describe N commits y su commit es el N+1— y
   es el único artefacto cuya fuente (`.git`) **ya viaja con todo clon**, así que
   regenerarlo en local es siempre posible y siempre más fresco que cualquier copia
   commiteada; su regeneración además tiene botón y ruta (`history/sync`). Razón
   del segundo: `.project/` deriva de fuentes versionadas, es reproducible y
   comparable (CONTRATO §6), y es lo que hace que AIW muestre algo fuera de esta
   máquina. Versionarla no la vuelve fuente: la fuente sigue siendo `roadmap/` y
   las carpetas (CONTRATO §2, §18; [[D-044]]).

**LA ADJUDICACIÓN DE `git_history.json` ES TRANSVERSAL, y se declara como tal.**
No alcanza solo a AIW: alcanza también a **`aiw-console`** —donde hoy está
versionado; el commit `b09dc4a` de este repo lo trae en su diff, verificado en este
encargo— y a **`cantu-studio`**. Se recomienda uniforme a propósito: una excepción
por proyecto sería una regla más que recordar. **Su ejecución se parte por hilo:**
lo de `aiw` y lo de `aiw-console` son de sus encargos posteriores; **lo de
`cantu-studio` pasa a su hilo**, y aquí solo se nombra — sin ticket y sin
recomendación de arreglo. Y **[NO VERIFICADO]** si la regla roza `CONTRATO §19`,
que hoy registra esa dependencia de máquina declarando la degradación («historia no
disponible»); si la roza, la enmienda es de otro acto, no de éste.

**Lo que queda condicionado, y no condiciona el resto.** La columna «knowledge» de
D2 depende de R8, la contradicción medida entre `RM-AIW:5-8` ([[D-034]]: el repo
`aiw` se sincroniza como knowledge) y `aiw/CONTEXTO.md` (`aiw-console` es el único
sincronizable) — MEDICION §1.1, R8. **Cuál de las dos es verdad no es un hecho de
disco:** es configuración de la cabina, se le pide al operador, y de su respuesta
cuelga cuál de los dos documentos se corrige en el encargo posterior. Ninguna de
las cuatro adjudicaciones de arriba depende de esa respuesta.

Referencias: `context/aiw-console/records/DECISION-ROADMAP-AIW.md` D2 (:183-308),
el documento que razona esta decisión; [[D-052]] (el volteo que esto hace
portable), [[D-055]] (los dos incidentes cuya cadena probatoria esto rescata),
[[D-037]] (la casa de `context/aiw/`), [[D-044]] (fuente autorada vs derivada),
`aiw/CONSTITUCION.md:30-31`, CONTRATO §2, §6, §18, §19.
Criterio de borrado: la sustituye una decisión que cambie el reparto de qué
evidencia viaja en git.

## D-054 — 2026-07-28 — Identidad y orden del roadmap de AIW: colisión aceptada, `roadmap_id`, tercer espacio 1..N, `RUN-AIW-*`; y la prioridad O0↔O4
Tercera de las cuatro. La razona
`context/aiw-console/records/DECISION-ROADMAP-AIW.md` (D3, :312-408), con el mismo
régimen de cita. **Ninguna de las cuatro piezas exige enmendar el contrato**, y ésa
es la mitad de lo que esta entrada registra: el contrato o ya las gobierna, o
guarda silencio y se deja escrita la **condición de disparo** —el patrón de la
Regla 4 de §10.d— para el día que aparezca el consumidor que obligue a decidir.

**1. `objective_id` — se acepta la colisión léxica; el hueco `O4` es permanente.**
AIW traería `O1..O3, O5, O6`, que colisionan léxicamente con los de Cantu; su `O4`
—el caso engañoso, mismo tema que el `O4` de la consola (MEDICION R5)— **no
existe**, y ese hueco permanente disuelve por construcción la peor colisión. Es
legal hoy: `CONTRATO §10.d` Regla 1 exige unicidad global del **`run_id`** y **no
dice nada del `objective_id`** (MEDICION R5); el contrato no fija ni su forma ni su
unicidad. El precedente es exacto: «`objective_id` conserva el hueco (`O0`, `O4`) —
es identidad, no se renumeró; el hueco dice la verdad» ([[D-046]]). Un namespace
(`AIW-O1`) sería inventar una forma sin ejemplar contra dos roadmaps que ya usan
`O<n>` desnudo — el patrón que `CONTRATO §3.b` prohíbe. **Sin enmienda. Condición
de disparo:** el día que un consumidor necesite dirigirse a un objetivo A TRAVÉS de
proyectos —hoy ninguno lo hace, `depends_on` es de run a run (CONTRATO §10.a)—, se
delibera con ese consumidor enfrente.

**2. `roadmap_id` — se adopta `"roadmap"`, sabiendo lo que es.** Vale `"roadmap"`
en los dos roadmaps existentes: es el nombre del archivo, no el del proyecto
(MEDICION R6; verificado de primera mano en este encargo sobre
`projects/aiw-console/roadmap/roadmap.json`, que da `roadmap_id: "roadmap"`). Con
AIW serían tres iguales. **[NO VERIFICADO]** que algún consumidor lo lea — la
identidad de proyecto viaja por el registro y por `project_id`, no por esta clave.
Darle a AIW `"aiw"` no compraría desambiguación para ningún lector medido y
rompería la convención con dos ejemplares; arreglar los tres tocaría Cantu —**se
nombra y pasa a su hilo**— y la consola, por un campo sin lector. El contrato lista
la clave sin asignarle semántica (§10.a). **Sin enmienda. Condición de disparo:** el
primer consumidor que lea `roadmap_id`; ese día se decide si identifica proyecto o
archivo, con el lector enfrente.

**3. `queue_order` — tercer espacio 1..N, y nace conforme.** El contrato ya lo
gobierna: la secuencia es global **por archivo**, densa y única (§10.a, con los
invariantes del motor verificándola, §10.e), y ningún barrier cruza archivos
(§10.e, [[D-051]]). Dos precedentes en disco arrancan en 1 (MEDICION R7). Un orden
inter-proyecto almacenado no existe en el modelo y sería un derivado persistido —
la enfermedad de §12.c. **Sin enmienda:** AIW nace conforme, y la dimensión
inter-proyecto que R7 señala no es del dato, es la prioridad de abajo.

**4. Los `run_id` nuevos acuñan `RUN-AIW-<SLUG>-<NNN>`** (§10.d Regla 1.a),
prefijo que [[D-046]] ya reservó — «ése es del kernel». Los 16 ids mutantes del
proyector no se regularizan aquí (Regla 1.b, tramo 2; ver [[D-052]]). **Sin
enmienda:** es forma ya gobernada, y se deja constancia.

**LA PRIORIDAD O0↔O4, con su triage CERRADO.** Es lo que [[D-046]] dejó abierto con
plazo «antes del tramo 5». El triage que la recomendación exigía **se hizo: el
contenido de los tres runs vivos de O0 se leyó y NO reveló trabajo vivo y
urgente.** Con eso la condición se resuelve en el sentido recomendado — **lo vivo
de O4 va por delante de la cola de O0**: q35-q38, paridad → UI/UX → AIW → corte
(verificado en el canónico: `RUN-CONSOLE-PARIDAD-RENDER-CANTU-001`,
`RUN-CONSOLE-UI-UX-001`, `RUN-CONSOLE-AIW-TERCER-PROYECTO-001`,
`RUN-CONSOLE-CORTE-RETIRO-LOCAL-001`, los cuatro `planned`), que es donde apunta la
única compuerta real declarada. **El reorden de la cola NO se ejecuta aquí:** queda
pendiente como **acto de edición propio** en la consola (dry-run → confirm, la ruta
de `O4.P12`, [[D-050]]), **antes de la paridad** (`O4.P5`).

**HECHO MEDIDO, no intención.** El run
`RUN-CANTU-PROJECT-CONSOLE-LATENT-DEFECTS-001` (`queue_order` 10, O0) **pasó de
`active` a `planned`**, editado desde la consola y commiteado como **`b09dc4a`**
(«roadmap: el run #10 de O0 pasa de active a planned; .project re-emitido»). Razón:
no estaba en curso, y O4 no tiene ningún run `active`. **Verificado contra el
canónico en disco en este encargo:** `projects/aiw-console/roadmap/roadmap.json` da
hoy ese run en `planned`, `queue_order` 10, bajo `O0.P3`; el archivo entero —45
runs, `queue_order` 1..45 denso— **no contiene ningún run `active`** (36
`completed`, 9 `planned`); y el commit `b09dc4a` existe con ese mensaje y su diff
toca `roadmap/roadmap.json`.

Referencias: `context/aiw-console/records/DECISION-ROADMAP-AIW.md` D3 (:312-408),
el documento que razona esta decisión; [[D-046]] (el hueco, el prefijo y la
prioridad que esto cierra), [[D-050]] (la ruta de escritura `O4.P12` por la que irá
el reorden), [[D-051]] (`queue_order` denso y los barriers por archivo),
[[D-052]] (los 16 ids mutantes), CONTRATO §3.b, §10.a, §10.d Reglas 1 y 4, §10.e,
§12.c.
Criterio de borrado: N/A (fija identidades; las condiciones de disparo escritas
arriba la reabren pieza por pieza cuando aparezca el consumidor que cada una
nombra).

## D-055 — 2026-07-28 — `CONSTITUCION §4` como criterio de aceptación fijo del roadmap de AIW; cuatro casos, tres entran
Cuarta de las cuatro. La razona
`context/aiw-console/records/DECISION-ROADMAP-AIW.md` (D4, :412-491).
`aiw/CONSTITUCION.md` §4 y §6 se leyeron **de primera mano** en este encargo; lo de
`MEDICION`/`AUDIT` va citado por § y es de segunda mano salvo donde se diga. **Aquí
no se escribe ningún run:** la norma se registra, y los runs la aplicarán el día que
el roadmap de AIW se escriba.

**LA NORMA.** Todo run del roadmap de AIW que **añada mecanismo** lleva, como
criterios de aceptación **fijos**:
1. **la cita de la entrada de `DECISIONES.md` que documenta su incidente**, con los
   cuatro campos de `CONST:30-32` — fecha, qué se rompió, qué costó, por qué el
   diff matinal no lo cazó. «Una idea no es un incidente. Un miedo no es un
   incidente» (`CONST:32`);
2. **su criterio de borrado escrito** en esa misma entrada — «se elimina si X»
   (`CONST:33`); la convención ya existe en este log, donde las entradas cierran
   con «Criterio de borrado:»;
3. **su presupuesto declarado de líneas contra el techo**: cuántas añade al kernel
   y, si lo excede, qué se borra — «Para añadir, se borra» (`CONST:28-29`). El
   techo son ~500 líneas y hoy hay **22 de holgura (478/500)**; su enforcement es
   **humano y documental** — no hay test, ni hook, ni check en la suite que lo
   compruebe (AUDIT §4).

**Alcance de «mecanismo», transcrito del documento de decisión:** código o paso
nuevo en `aiw` — kernel, cola, lanzadores, guards. **No lo son:** papeles (roadmap,
records, decisiones), ediciones de `.gitignore`, archivado de tickets, ni el trabajo
del lado consola — ese lo gobierna el CONTRATO, no la constitución.

**Y la norma se aplica a sí misma: no se automatiza.** Un check de techo o de
incidente en la suite sería un **detector**, la clase nominalmente prohibida de
`CONST:34-35`, y nacería sin incidente. El criterio es documental, como el
enforcement que ya existe.

**CASO 1 — MANIFEST POR RUN: ENTRA.** Añade mecanismo (el kernel escribiría un
artefacto de identidad y desenlace por run). Su incidente, con los cuatro campos:
**fecha** 2026-07-11; **qué se rompió** — el run 2 del id `000-sandbox` reutilizó la
carpeta de log del run 1, porque `logDir` deriva solo del nombre del objetivo, sin
timestamp, sin contador y sin comprobar que la carpeta ya exista (`K:283` vía AUDIT
§6.1, punto 4), y murió antes de escribir `objective.md`, así que la carpeta quedó
**afirmando APPROVED mientras el archivo archivado afirma ERROR** — dos verdades
sobre el mismo id, y las dos ciertas sobre runs distintos (AUDIT §6.1); **qué
costó** — la consola muestra un `completed` y un `blocked` para el mismo número, y
el forense exigió arqueología de mtimes 17 días después (AUDIT §6.1, tabla de
mtimes: todo el run 1 el 2026-07-10 entre 19:56:07 y 19:56:53, y `preflight.txt`
solo, del run 2, el 2026-07-11 00:00:33); **por qué el diff matinal no lo cazó** —
`logs/` está gitignoreado y la evidencia no participa de ningún diff (MEDICION
§3.1; cruza con [[D-053]]), y el desenlace fue exit 1 de `Abort`, sin diff de código
que revisar (AUDIT §6.1, punto 1: `ERROR` no es un veredicto, no existe en
`OUTCOMES`, es la etiqueta que `Q:18` asigna al exit 1). **Criterio de borrado:**
«se elimina si la evidencia por run gana identidad única por otra vía (p. ej.
`logDir` irrepetible) **y** una revisión mensual (`CONST:44-47`) pasa sin que ningún
forense ni ninguna revisión matinal lo consulte». **Presupuesto:** debe caber en las
22 líneas de holgura o nombrar qué borra.

**CASO 2 — LANZADOR DESACOPLADO: ENTRA.** Añade mecanismo del lado de la cola. Su
incidente es `logs/INCIDENT-2026-07-11.md`, cuyo resumen citable es AUDIT §6.5:
**fecha** 2026-07-11; **qué se rompió** — el terminal que alojaba `queue.mjs` murió
entre `06:04:32Z` y `~06:20Z`, node saltó el `finally`, el lock sobrevivió huérfano
y el proceso `claude` del executor —desprendido de la consola por `shell:true` +
`windowsHide:true`— siguió editando `aiw-console` ~15 minutos hasta que el humano lo
mató; **qué costó** — un proceso editando sin gobierno, un lock huérfano, la carpeta
`logs/002-canonical-path-and-autoproject-orphan-20260711/` (que conserva solo
`objective.md` y `preflight.txt`) y cuatro reparaciones M1-M4, hoy visibles como los
comentarios `M1`-`M4` que encabezan `K:62-96`; **por qué el diff matinal no lo
cazó** — el post-mortem entero vive en un archivo gitignoreado (`aiw/.gitignore:4`,
AUDIT §6.5), y lo que un diff matinal habría mostrado son las ediciones que el
executor desprendido dejó sobre `aiw-console`, no la ventana huérfana que las
produjo. **[INFERENCIA]** en ese cuarto campo: su redacción definitiva sale del
propio `INCIDENT-2026-07-11.md`, que este encargo **no abrió** —su lectura quedó
fuera del alcance—; lo escrito aquí se deriva de AUDIT §6.5. **Criterio de
borrado:** «se elimina si la métrica 1 de `CONST:44-47` (noches corridas
desatendido) no sube en la primera revisión mensual tras su estreno».

**Y su run DEROGA POR ESCRITO una regla operativa vigente; la derogación se registra
aquí.** La regla con la que cerró el propio post-mortem —**«el terminal del queue se
queda abierto e intocado durante toda la ventana»** (AUDIT §6.5)— **queda derogada
por el lanzador desacoplado el día que entre**, al estilo de la caducidad explícita
de `CONTRATO §9`: la regla vieja se retira **nombrándola**, no se deja conviviendo
con su contradicción. Un lanzador cuyo punto entero es que la ventana sobreviva al
terminal, y una regla que exige no tocar el terminal, son la clase de doble verdad
que este sistema lleva tres semanas matando.

**CASO 3 — GATE DE EVALS: NO ENTRA.** Añadiría un paso nuevo en el round loop, y la
costura existe y está medida (`K:391`, AUDIT §3.a), pero **no tiene incidente**
—«una idea no es un incidente»— y es además de la clase «detector» de
`CONST:34-35`: doblemente cerrado. **Esto contradice la estructura acordada, y se
dice: gana la decisión.** En su lugar se escribe **su condición de disparo**, el
patrón que el contrato ya usa dos veces (§10.d Regla 4; §6, revisión a hash): *el
gate de evals se delibera el día que exista un incidente con los cuatro campos de
`CONST:30-32` —un veredicto aprobado cuyo daño un eval habría cazado y el diff
matinal no cazó— y ese día entra como cualquier otro mecanismo.* Si se quisiera pese
a todo, la vía honesta no es el roadmap: es enmendar la constitución, que exige
decisión humana explícita (`CONST:5`), y la cabina recomienda no hacerlo.

**CASO 4 — TEST DE PARSEO DE TICKETS: ENTRA. Y ESTE CASO CONTRADICE AL DOCUMENTO DE
DECISIÓN.** `DECISION-ROADMAP-AIW.md` lo agrupó con el gate de evals; **no son el
mismo caso, y gana la decisión del operador**: el gate no tiene incidente, éste sí.
Sus cuatro campos, **verificados contra AUDIT §1.2.a** en este encargo:
- **Fecha:** la del commit `7659ff3`, llamado literalmente «aiw2: **english
  normalization** + green-baseline preflight + supervised-run prep». **[NO
  VERIFICADO]** — AUDIT §1.2.a nombra el commit pero no trae su fecha, y este
  encargo no abrió el repo de `aiw`. Lo que sí está fechado es la **constatación**:
  2026-07-28, cuando el audit ejecutó el parser contra los archivos reales.
- **Qué se rompió:** `parseObjective` (`K:129-149`) normaliza cada encabezado H1 con
  `stripAccents` (`K:120`) y luego busca las claves **en inglés** (`K:138-144`). Los
  seis tickets de `qualification/` y `queue-e7/` llevan sus encabezados en español
  (`# Proyecto`, `# Objetivo`, `# Criterios de aceptación`…), así que las tres
  secciones requeridas salen vacías y `K:146-147` aborta. Ejecutado sobre los 11
  archivos reales, los seis —`e5-secreto`, `e6-changes-requerido`, `e8-multiarchivo`,
  `a-resta`, `b-multiplica`, `c-imposible`— dan `ABORT: missing required sections:
  project, objective, criteria`. **Los seis SÍ corrieron en su día**
  (`records/QUALIFICATION.md:16-23`): lo que cambió es el parser, no los tickets —
  el template quedó en inglés (`templates/objective.md:4-23`) y los seis fixtures se
  quedaron atrás.
- **Qué costó:** los cinco desenlaces del kernel tienen fixture, pero **dos de esos
  fixtures son de los seis que hoy no parsean** (AUDIT §6.4) — `BLOCKED` por
  veredicto o por guard, que cubre `e5-secreto`, y `ROUNDS_EXHAUSTED` por
  `CHANGES_REQUIRED` agotado con exit 2, que cubre `e6-changes-requerido`. Es decir:
  **dos de los cinco desenlaces se quedaron sin fixture ejecutable.** Y los seis son
  letra muerta: abortarían en `K:147` antes de tocar git, antes del lockfile y antes
  del preflight.
- **Por qué ningún diff lo cazó:** el cambio estuvo en el parser y en el template, y
  **los seis tickets no aparecieron en ese diff porque no se tocaron** — «lo que
  cambió es el parser, no los tickets» (AUDIT §1.2.a). Nada en la suite los ejecuta,
  así que ninguna prueba se puso roja; y son además **invisibles a toda vista** de la
  consola (fuera de `OBJECTIVE_CLASSIFICATIONS`, `PROJ:97`, vía MEDICION §3.1):
  están en disco, en el repo y en el remoto, no aparecen en ninguna vista y tampoco
  se pueden ejecutar. La rotura solo salió a la luz cuando el audit importó
  `parseObjective` y lo corrió contra los 11 archivos reales, 17 días después.

**Presupuesto de líneas: 0 contra el techo.** El test vive **en la suite, no en
`kernel.mjs`**; no consume ni una de las 22 líneas de holgura. Ésa es también la
diferencia de forma con el gate de evals, que sí sería un paso dentro del round
loop. **Criterio de borrado** (redactado aquí; el documento de decisión no traía uno
para este caso, porque no lo trataba como caso propio): «se elimina si los tickets
en Markdown dejan de ser la entrada del kernel —el test se queda sin sujeto— o si
los cinco desenlaces ganan fixture por otra vía que la suite sí ejecute».

**El resto de la estructura acordada no cae bajo §4:** escritura del roadmap,
carriles y barriers como dato, papeles, archivados, `.gitignore` y emisión de
`.project/` son dato y papel, o trabajo del lado consola. Los carriles y barriers ya
los gobierna `CONTRATO §10.e` ([[D-051]]). **El barrido run por run se cierra al
escribir el roadmap**, aplicando esta norma a cada run nuevo.

Referencias: `context/aiw-console/records/DECISION-ROADMAP-AIW.md` D4 (:412-491),
el documento que razona esta decisión; `aiw/CONSTITUCION.md` §4 (:28-35) y §6
(:44-47), leídos de primera mano; `records/AUDIT-CONTENIDO-AIW.md` §1.2.a, §4,
§6.1, §6.4 y §6.5, las cuatro secciones contra las que se verificaron los
incidentes; [[D-053]] (la portabilidad que mete los dos incidentes dentro de git),
[[D-052]] (mismo régimen: la puerta de §18.b solo se abre con incidente),
[[D-051]] (carriles y barriers, ya gobernados por el contrato), CONTRATO §9 (la
caducidad explícita que el caso 2 imita), §10.d Regla 4 y §6 (el patrón de condición
de disparo que usa el caso 3).
Criterio de borrado: la sustituye una decisión que cambie el régimen de `CONST §4`
en el roadmap de AIW, o que resuelva de otro modo cualquiera de los cuatro casos.
Los criterios de borrado de los tres mecanismos que entran son los escritos arriba y
no caducan con esta entrada.

## D-056 — 2026-07-28 — Corrección hacia adelante del criterio de borrado del caso 4 de D-055: la cláusula 2 pasa de disyunción a conjunción
**CORRECCIÓN a [[D-055]], caso 4 —test de parseo de tickets—, y solo a su criterio
de borrado.** Hacia adelante y **sin reescritura**: `D-055` no se toca ni un byte,
como manda la cabecera de este archivo («log append-only. Nunca reescribir; solo
agregar», `:1`). El precedente exacto de la maniobra está en este mismo log:
[[D-045]] cerró el `[NO VERIFICADO]` que [[D-044]] había dejado sobre el estado del
validador de Cantu declarándolo desde una entrada nueva —«D-044 no se reescribe;
esta entrada lo verifica»—. Aquí igual. La decisión es del operador: esta entrada
no delibera, no reabre `D-055` y no toca ninguno de sus otros tres casos.

**El texto que se corrige.** `D-055` cerró el caso 4 con un criterio de borrado
redactado por el taller, porque el documento de decisión no traía uno para ese caso
—no lo trataba como caso propio—. Transcrito de `D-055`, leído en disco en este
encargo:

> «se elimina si los tickets en Markdown dejan de ser la entrada del kernel —el
> test se queda sin sujeto— o si los cinco desenlaces ganan fixture por otra vía
> que la suite sí ejecute».

**CRITERIO DE BORRADO DEL CASO 4, CORREGIDO.** El test de parseo de tickets se
elimina si:
- **(a)** los tickets en Markdown dejan de ser la entrada del kernel —el test se
  queda sin sujeto— *(cláusula 1, INTACTA: transcrita de `D-055`, sin reformular)*;
  **o**
- **(b)** los cinco desenlaces del kernel ganan fixture por otra vía que la suite sí
  ejecute **Y**, **a la vez**, todos los tickets bajo `objectives/**` siguen
  parseando bajo el parser vigente.

Las dos condiciones de **(b)** son **conjuntas, no alternativas**: ninguna de las
dos por separado basta para retirar el test. Si los cinco desenlaces tienen fixture
ejecutable pero un solo ticket de `objectives/**` no parsea, el test **se queda**;
si todos los tickets parsean pero un desenlace se quedó sin fixture que la suite
ejecute, el test **también se queda**. Ésa es la sustancia entera de esta
corrección.

**Por qué.** El incidente del commit `7659ff3` produjo **dos daños**, verificados
contra `AUDIT-CONTENIDO-AIW.md` en este encargo:
1. **seis de los 11 tickets abiertos de AIW quedaron en letra muerta y nada lo
   detectó en 17 días** — `e5-secreto`, `e6-changes-requerido`, `e8-multiarchivo`,
   `a-resta`, `b-multiplica` y `c-imposible` dan hoy `ABORT: missing required
   sections: project, objective, criteria` al correr `parseObjective` contra los
   archivos reales; abortarían en `K:147` antes de tocar git, antes del lockfile y
   antes del preflight; están en disco, en el repo y en el remoto, no aparecen en
   ninguna vista, ninguna prueba los ejercita, y **no salieron en el diff porque no
   se tocaron** —«lo que cambió es el parser, no los tickets» (AUDIT §1.2.a);
2. **dos de los cinco desenlaces del kernel se quedaron sin fixture ejecutable** —
   `BLOCKED` por veredicto o por guard, que cubre `e5-secreto`, y
   `ROUNDS_EXHAUSTED` por `CHANGES_REQUIRED` agotado con exit 2, que cubre
   `e6-changes-requerido`: «los cinco desenlaces del kernel tienen fixture, pero
   dos de esos fixtures son de los seis que hoy no parsean» (AUDIT §6.4).

**El daño 2 es un subconjunto del daño 1**: los dos fixtures que no se pueden
ejecutar son dos de los seis tickets rotos. Y la cláusula 2 vieja, al ser
disyunción, **permitía borrar el test reparando solo el daño 2**. El escenario
concreto que esta corrección cierra: alguien escribe cinco fixtures nuevos en otro
sitio, en el idioma que el parser vigente sí acepta, y la suite los ejecuta; los
cinco desenlaces quedan cubiertos; **bajo el texto viejo eso bastaba para retirar el
vigilante**, con los seis tickets pudiendo seguir rotos, invisibles y sin nada que
lo detectara —exactamente el estado constatado el 2026-07-28—. El test nació por el
daño 1; no debe poder morirse arreglando solo el daño 2.

**ALCANCE: lo que esta entrada NO cambia**, para que nadie la lea como una revisión
de `D-055`:
- **la norma general de `CONST §4` sigue igual.** Los tres criterios de aceptación
  fijos que `D-055` fijó para todo run que añada mecanismo —incidente con los cuatro
  campos de `CONST:30-32`, criterio de borrado escrito «se elimina si X»
  (`CONST:33`), y presupuesto declarado de líneas contra el techo (`CONST:28-29`)—
  siguen tal cual. `CONST §4` (:28-35) se leyó de primera mano en este encargo y no
  se tocó;
- **los casos 1 (manifest por run), 2 (lanzador desacoplado) y 3 (gate de evals)
  siguen EXACTAMENTE como `D-055` los dejó**, con sus criterios de borrado, la
  derogación de la regla del terminal del queue y la condición de disparo del gate
  intactos. Aquí solo se corrige el criterio de borrado del caso 4;
- **el presupuesto del caso 4 sigue siendo 0 líneas contra el techo**: el test vive
  en la suite, no en `kernel.mjs`, y no consume ni una de las 22 líneas de holgura;
- **el `[NO VERIFICADO]` sobre la fecha del commit `7659ff3` sigue abierto.** Este
  encargo no abrió el historial de git de `aiw` —donde vive esa fecha— y no lo
  despeja. Lo que sigue fechado es la **constatación**: 2026-07-28, cuando el audit
  ejecutó el parser contra los 11 archivos reales.

Referencias: [[D-055]] caso 4, lo corregido, y de donde se transcribe la cláusula
(a) tal cual; [[D-045]], el precedente de corrección hacia adelante en este mismo
log (corrigió un `[NO VERIFICADO]` de [[D-044]] sin reescribirlo);
`context/aiw-console/records/AUDIT-CONTENIDO-AIW.md` §1.2.a (los seis tickets en
letra muerta, medidos no inferidos) y §6.4 (los dos desenlaces sin fixture
ejecutable), de donde salen los dos daños; `aiw/CONSTITUCION.md` §4 (:28-35), leído
de primera mano.
Criterio de borrado: la sustituye una decisión que vuelva a cambiar el criterio de
borrado del caso 4, o que resuelva el caso 4 de otro modo. Cuando el test se elimine
por cumplirse (a) o (b), esta entrada queda como historia junto con `D-055`; no
caduca por sí sola, y el criterio corregido de arriba es el vigente hasta entonces.

## D-057 — 2026-07-30 — Dos ejes, no uno: el CIERRE se deriva del run, la DELEGABILIDAD se declara por proyecto; la especificación de clasificación pasa a documento canónico
**Lo transversal de esta entrada es la SEPARACIÓN DE DOS EJES**, y por eso vive
aquí y no en la carpeta de un proyecto. El **CIERRE se DERIVA** —qué hace falta
para cerrar un run— de la clasificación de ese run. La **DELEGABILIDAD se
DECLARA a nivel de PROYECTO**: si AIW puede ejecutar ese trabajo o no. Son dos
preguntas distintas; colapsarlas en una es lo que produjo el desorden que esta
decisión cierra. En el workspace existen **cuatro vocabularios en competencia**
para ese eje y un run `planned` del roadmap de `aiw` está a punto de construir
uno de ellos: **separar los dos ejes es lo que impide que se añada un quinto.**
`aiw` ya declara su lado por escrito —todo run de su roadmap es **manual** bajo la
regla **anti-auto-hosting**, con **`aiw-console` como excepción explícita**—, así
que en su caso la declaración ya existe y no se re-decide run por run.

**Esta entrada APUNTA; el documento CONTIENE.** El sistema queda publicado como
**`context/CLASIFICACION-DE-RUNS.md`**, documento **normativo y TRANSVERSAL a los
tres proyectos**: los cinco campos almacenados y sus valores admitidos, la nota de
que todos son opcionales en el esquema, las **dos tablas de derivación** de
`severity` y `closure_mode` —ambos **DERIVADOS y nunca almacenados**—, las **tres
combinaciones ilegales** que la consola rechaza, la guarda de `external_effects`,
la tabla `care_budget` como configuración por proyecto y no regla dura, y el
régimen de los `completed`. **Aquí no se duplica ni una tabla**: dos copias de una
tabla de derivación son dos verdades en cuanto una se edite. Vive en `context/` y
no en la carpeta de un proyecto porque **la clasificación es del RUN, no del repo
que lo aloja**.

**Procedencia y por qué ahora.** El sistema nació en el hilo de `cantu-studio`
—que midió que el tipo de trabajo que representa un run no estaba declarado en
ninguna parte— y se cerró en la **auditoría humana de cabina del 2026-07-29/30**.
Hasta hoy existía **solo como texto pegado en dos conversaciones de cabina** y como
copia provisional dentro de `context/handoffs/aiw-console.md`: ningún ticket podía
citarlo, ningún run podía depender de él, y la consola no podía referenciar la
tabla que debe implementar. Un handoff es efímero y se sobrescribe ([[D-038]]), así
que doctrina alojada ahí es estado que se pudre; esa sección **ordenaba ella misma
su sustitución por un puntero** en cuanto el documento existiera, y **la
sustitución queda ejecutada** — las dos copias no se mantienen en paralelo.

**HUECO DECLARADO, no rellenado.** El `full_description` del run que ejecuta esta
publicación dice que también publica **tres reglas mecánicas para runs mixtos**.
**No están en disco**: no en la sección del handoff que sirve de fuente, no en el
handoff completo, no en `context/aiw-console/records/`, no en este log. Lo único
que consta es la mención en ese `full_description`, que afirma que existen pero no
dice cuáles son. **No se reconstruyen por coherencia con el resto del sistema**:
una regla inventada que se lea como acordada es peor que un hueco declarado. El
documento lleva la sección «Runs mixtos — PENDIENTE» que lo dice con todas las
letras y remite a la búsqueda registrada en el record. Se cierra por **corrección
hacia adelante** —entrada nueva y sección nueva, sin reescribir nada—, que es el
régimen de este log desde su cabecera («log append-only. Nunca reescribir; solo
agregar», `:1`) y cuyo precedente es [[D-045]] y, más cerca, [[D-056]].

**ALCANCE: lo que esta entrada NO decide.**
- **No añade campos a ningún esquema** —roadmap, emisor o validador—, **no
  clasifica ningún run** y **no toca código ni tests**. La publicación es papel; el
  esquema y la clasificación son runs propios y posteriores.
- **No declara la delegabilidad de ningún proyecto** que no la tuviera ya declarada
  por escrito. Fija dónde vive esa declaración —a nivel de proyecto—, no su
  contenido.
- **La ejecución en `aiw` y en `cantu-studio` es trabajo de SUS hilos, no de éste.**
  Los punteros a `context/CLASIFICACION-DE-RUNS.md` en el `CLAUDE.md` y el
  `AGENTS.md` de cada repo, y la declaración de delegabilidad de cada proyecto, los
  escribe el hilo dueño de ese repo. Aquí solo se nombran. Este encargo no leyó ni
  escribió un byte de ninguno de los dos.
- **En la raíz de `aiw-console` no existen hoy `CLAUDE.md` ni `AGENTS.md`**
  (comprobado en disco al escribir esta entrada). **No se crearon**: dar reglas de
  agente a este repo es una decisión de gobernanza propia y no se toma de paso.

Referencias: `context/CLASIFICACION-DE-RUNS.md`, el documento normativo que esta
entrada instituye y al que apunta todo lo anterior;
`context/aiw-console/records/PUBLICACION-CLASIFICACION-DE-RUNS.md` (qué se
transcribió y de dónde, la búsqueda de las reglas de runs mixtos con los comandos
usados, y qué no se hizo); `context/handoffs/aiw-console.md`, cuya sección «EL
SISTEMA DE CLASIFICACIÓN — PROVISIONAL, y es la excepción declarada» era la única
copia existente y queda sustituida por un puntero; [[D-038]] (handoff efímero vs
contexto permanente, que es por qué la doctrina no puede quedarse en el relevo);
[[D-045]] y [[D-056]] (el precedente de corrección hacia adelante en este mismo
log); [[D-029]] y [[D-030]], el vocabulario anterior de categorías de run por
closeout, que esta separación de ejes reencuadra sin reescribir.
Criterio de borrado: la sustituye una decisión que cambie la separación de los dos
ejes —que vuelva a derivar la delegabilidad del run, o a declarar el cierre por
proyecto—, o que traslade el documento normativo a otra casa. El hueco de las tres
reglas de runs mixtos NO caduca esta entrada: se cierra con una entrada nueva.

## D-058 — 2026-07-30 — Primera aplicación de `CONST §4` en el roadmap de AIW: la compuerta detiene un run sin incidente, y tres afirmaciones de `D-055` se corrigen hacia adelante

**LA COMPUERTA FUNCIONA, y su primer efecto fue DETENER.** `O3` es el primer
objetivo que añade mecanismo al kernel, y el primer run de su cola —
`RUN-AIW-SCOPE-PREFLIGHT-GUARD-001`, *Make the scope pre-flight demand a real
match*— **no pudo ejecutarse por falta de incidente**. `D-028` documenta el
DEFECTO y es real en disco: la validación del `# Scope` es literalmente
`if (!items.length)` (`kernel.mjs:152`), y los globs se compilan a regex que
nunca se contrastan contra el disco. Pero un defecto no es un incidente
(`CONST:32`), y la medición barrió las cuatro superficies donde podría constar
uno: **cero `BLOCKED_SCOPE` en `logs/`**, los ocho runs con summary APPROVED en
ronda 1, ninguna entrada posterior a `D-028`, y —la prueba más fuerte—
**simulando el guard que ese run construiría, 14 de 14 tickets con repo
registrado matchean el 100 % de sus globs contra archivos reales. Cero scopes
muertos en toda la historia.** Evidencia positiva añadida: `QUALIFICATION.md:44-55`
registra que en E4, el único ensayo deliberado de violación de alcance,
`BLOCKED_SCOPE` **no llegó a dispararse** — lo que abre la sospecha de que el
defecto real no es que el guard sea laxo sino que su rama sea inalcanzable, que
es otra cosa y se repara de otra forma.

**El run no se abandonó ni se empujó fuera de la vista.** Se movió al
`queue_order` inmediatamente posterior a `RUN-AIW-REAL-LOAD-MEASUREMENT-001` y se
le escribió la arista correspondiente. La razón es sustantiva y la escribe el
propio run de carga real: *«Everything approved so far was against small
repositories and closed in round one»*. Ésa es la explicación de que ningún scope
haya fallado nunca —superficies pequeñas y conocidas— y hace de esa medición **el
único experimento del roadmap capaz de producir el incidente que falta**. La
arista impide; la posición comunica; ninguna sustituye a la otra. Si la medición
vuelve limpia, la pregunta que queda no es cuándo se ejecuta el guard sino si el
run es un miedo y debe retirarse.

**TRES AFIRMACIONES DE `D-055` Y `D-056` SE CORRIGEN HACIA ADELANTE.** Ninguna se
reescribe: las entradas son mediciones fechadas y corregirlas en su sitio es el
vicio contrario.

1. **«Los cinco desenlaces del kernel» conflaciona un desenlace con una
   etiqueta.** Medido: `OUTCOMES` tiene **cuatro** claves. `ERROR` no está entre
   ellas — es el rótulo que la COLA asigna al código de salida 1 que emerge del
   catch del CLI (`queue.mjs:18`). La frase importa porque de ella se derivaba la
   exigencia de que existiera fixture para una quinta rama de `OUTCOMES` que no
   existe. La afirmación estaba repetida en `D-055`, en
   `DISPOSICION-CARPETAS-COLA-AIW.md`, en el `full_description` de un run y en un
   ticket de cabina: **cuatro copias, ninguna de disco.** Es el modo de fallo que
   este sistema tiene documentado —una afirmación falsa gana autoridad cada vez
   que se copia— y ésta es su aparición medida.

2. **La fecha del commit `7659ff3` queda VERIFICADA: `2026-07-10T15:24:15-06:00`.**
   `D-055` y `D-056` la dejaron `[NO VERIFICADO]` porque ninguna comisión anterior
   había abierto el historial de git de `aiw`. Leída de primera mano, coincide con
   lo que la comisión del roadmap reportó. Con eso, el incidente del caso 4 tiene
   **sus cuatro campos verificados contra disco**, no contra papel. Corolario de
   método: **una duración es una afirmación derivada y se equivoca; dos fechas no.**
   Donde el registro diga «diecisiete días», lo que rige son las dos fechas.

3. **`logs/` NO está gitignoreado.** `D-055:1851` afirma que sí. Medido hoy: el
   `.gitignore` de `aiw` no lo contiene y **58 archivos de `logs/` están
   trackeados**. `D-053` cambió ese régimen y `D-055`, posterior, describió el
   anterior.

**LO QUE LA COMPUERTA SÍ DEJÓ PASAR, Y LO QUE PRODUJO.** El caso 4 de `D-055`,
corregido por `D-056`, tenía sus tres criterios completos, y su run se ejecutó:
`RUN-AIW-TICKET-PARSE-REGRESSION-TEST-001`. Presupuesto cumplido al hueso —
`kernel.mjs` en **478 líneas antes y 478 después**, cero contra el techo, porque
el test vive en la suite. De ahí salieron dos cosas que este log registra por su
consecuencia transversal:

- **LA FRONTERA, derivada del código y no elegida.** El kernel **no conoce
  carpetas**: toma la ruta del ticket como `argv[2]` (`kernel.mjs:263`) y no
  menciona `objectives` ni `processed` en ninguna línea. Las carpetas son asunto
  de la cola, y ahí `pending/` es la única entrada viva (`queue.mjs:14,49,55`)
  mientras `processed/` es solo destino de escritura (`queue.mjs:15,58`). El test
  asierta todo ticket bajo `objectives/**` **EXCEPTO `processed/`, por exclusión y
  no por lista blanca**, porque el incidente que lo justifica ocurrió en carpetas
  que ninguna lista blanca habría nombrado. Con esto, la doctrina de
  inmutabilidad de `processed/` deja de ser una preferencia heredada y pasa a ser
  un hecho derivado del código.

- **QUÉ ES UN CASO DE EVALUACIÓN, adjudicado.** Un caso **es el fixture vivo** que
  corre y parsea. El ticket histórico de `processed/` es **procedencia**, no caso:
  no puede mantenerse ni vigilarse, y en la mitad de los escenarios ni siquiera
  existe. Autorar desde la historia no es una tercera definición sino **la regla
  de nacimiento**: la única vía legal para revivir lo que solo sobrevive
  archivado, sin tocar un byte del registro. Los 22 candidatos quedaron
  clasificados uno a uno — **7 casos, 6 procedencias, 10 ningunos**— y apareció un
  séptimo caso vivo que ningún censo contaba: `sandbox/000-sandbox.md`, generado y
  ya asertado por la suite. **Esta entrada APUNTA; los documentos CONTIENEN**:
  `aiw/docs/kernel/CONVENCION-DE-CASOS-DE-EVALUACION.md` y
  `aiw/docs/kernel/CASOS-DE-EVALUACION.md`. Aquí no se duplica ninguna tabla.

**HUECO DECLARADO, no rellenado — y es un defecto del kernel.** El archivado de la
cola usa `git mv -f` (`queue.mjs:26-31`), de modo que **sobrescribe el destino si
ya existe**. Se descubrió de paso al escribir la convención, no se reparó, y **no
se repara sin pasar por `CONST §4` como cualquier otro mecanismo**: necesita run
propio con su incidente, su criterio de borrado y su presupuesto. Se nombra aquí
para que no se pierda, no para autorizarlo.

**Segundo hueco declarado:** la rama que probaba
`HUMAN_REVIEW-999-sandbox-imposible` **no tiene ejemplar vivo en ninguna parte** —
barrido el árbol entero. Su fixture está **declarado y no autorado**, por diseño:
autorarlo era acto propio y no cabía en el run que estableció la convención.

**ALCANCE: lo que esta entrada NO decide.**
- **No modifica `CONST §4`.** La registra en aplicación; no toca su texto, su
  umbral ni su definición de mecanismo.
- **No retira ningún run.** Si `RUN-AIW-SCOPE-PREFLIGHT-GUARD-001` debe morir por
  ser un miedo, eso se decide después de la medición de carga real, no aquí.
- **No repara el `git mv -f`, no autora el fixture que falta, y no mueve ningún
  archivo.** Los tres son actos propios y posteriores.
- **No reescribe `D-055` ni `D-056`.** Sus afirmaciones corregidas siguen donde
  están, con su fecha; lo que cambia es qué rige a partir de hoy.
- **No decide nada sobre `cantu-studio` ni sobre la consola.** Los hallazgos que
  esta sesión midió sobre `aiw-console` se pasaron a su hilo, nombrados y sin
  recomendación de arreglo.

Referencias: `context/aiw-console/records/MEDICION-INCIDENTE-SCOPE-PREFLIGHT.md`
(las cuatro superficies barridas y la ausencia MEDIDA del incidente);
`context/aiw-console/records/MEDICION-GUARDA-PARSEO-CASOS-EVALUACION.md` (la
contradicción de premisa que detuvo el run de convención en su primer intento);
`context/aiw-console/records/FRONTERA-Y-TEST-DE-PARSEO-TICKETS-AIW.md` (la
frontera, con sus `ruta:línea`, y las dos guardas demostradas ejecutando);
`context/aiw-console/records/CONVENCION-CASOS-DE-EVALUACION-AIW.md` (la
adjudicación de los 22 candidatos y el conteo real de `OUTCOMES`);
`aiw/docs/kernel/CONVENCION-DE-CASOS-DE-EVALUACION.md` y
`aiw/docs/kernel/CASOS-DE-EVALUACION.md` (los documentos normativos);
[[D-055]] y [[D-056]] (lo que esta entrada aplica y corrige hacia adelante);
[[D-053]] (el cambio de régimen de `logs/` que `D-055` no recogió);
[[D-028]] (el defecto del pre-flight, real y sin incidente);
[[D-045]] y [[D-057]] (el precedente de corrección hacia adelante en este log).
Criterio de borrado: se elimina si una decisión posterior deroga o reescribe
`CONSTITUCION §4` —el requisito de incidente, el criterio de borrado o el
presupuesto de líneas— de modo que la aplicación que esta entrada registra deje de
ser el régimen vigente. Las tres correcciones de hecho NO caducan con ella: son
mediciones de disco y se corrigen, si acaso, con una entrada nueva.


## D-059 — 2026-07-31 — La clasificación de runs aterriza en la maquinaria: seis adjudicaciones que la especificación no fijaba
**Entrada transversal**, porque lo implementado viaja a los tres proyectos en el
sobre (`taxonomy_model`) y los tres leerán las mismas tablas. La ejecución en `aiw`
y en `cantu-studio` es de sus hilos y aquí sólo se nombra.

`RUN-CONSOLE-RUN-CLASSIFICATION-FIELDS-001` (`queue_order` 43) se ejecutó en TRES
encargos de taller: motor, emisor-y-consola, y `care_budget`. Seis decisiones que la
especificación no fijaba, todas con su cita medida en disco:

1. **El tercer invariante se comprueba sobre la TABLA, no sobre los datos.**
   `JUDGED_*` + `UNATTENDED` nombra un token de `closure_mode`, que es DERIVADO y
   nadie almacena: no hay campo que validar. Se implementa como propiedad de la
   derivación —`enforced_by: "derivation_property"`, frente al
   `stored_field_invariant` de las otras dos— y se prueba recorriendo las **216**
   combinaciones del producto completo. Bajo la tabla de §2.2 la combinación es
   inalcanzable por construcción. `tools/classification/classification.mjs:312`;
   prueba en `tests/classification-derivation.test.mjs:279`.
   **Esto es una asimetría que §3 no declara:** enuncia las tres combinaciones en pie
   de igualdad y no dice que una se guarde en otro sitio.
2. **`classified_at` lo escribe el MOTOR, en ISO-8601 UTC**, con el formato que el
   repo ya emite en `generated_at`. No lo teclea el operador: una marca tecleada es
   una marca que puede mentir, y un segundo formato es una segunda verdad.
   `tools/roadmap/roadmap-core.mjs:1194-1200` y `:1301`.
3. **`external_effects` se verifica en FORMA, no en vocabulario**, porque §1 no
   enuncia entradas; y **ausente ≡ `[]`**: la lista es «vacía por defecto», luego las
   dos son la misma respuesta y la guarda de §2.2 no se aplica a ninguna.
   `classification.mjs:296`, `:124`, `:155-160`.
4. **Un derivado sin sus entradas devuelve AUSENTE, no un defecto.** No hay severidad
   ni modo de cierre por defecto: un run sin clasificar no tiene severidad, y decir
   que la tiene sería la segunda copia que se pudre con forma de default.
   `classification.mjs:132-142`.
5. **La derivación vive en UN módulo único** que consumen emisor y consola, sin
   `import` de ninguna clase para que ambos runtimes lo carguen: el emisor lo importa
   de disco y el navegador lo baja por HTTP del mismo archivo, con test que exige
   BYTES IDÉNTICOS entre las dos vías. Es lo que impide que dos consumidores deriven
   distinto, que es el propósito declarado de §2.
   `tools/classification/classification.mjs`; `tools/projector/project.mjs:59`;
   `project-console/assets/project-shell.js:30` y `:533`.
6. **`care_budget` viaja DENTRO de `taxonomy_model`**, no al lado de `lanes`, con el
   modelo y el valor del proyecto separados y el par `declared`/`declared_reason` que
   nunca se parte. Razón: está indexado por `severity`, un token DERIVADO; alojarlo
   fuera habría hecho que las claves de su propia tabla fueran los primeros tokens de
   severidad viajando fuera de esa clave. Ausente emite `declared: null` **con su
   razón**, nunca `{}` ni los defaults. `project.mjs:1080`; `classification.mjs:431`.

**DOS OBSTÁCULOS DEL PROPIO RUN, RESUELTOS AL MEDIRLOS.** El primero **no existía**:
el `full_description` exigía que motor, validador y emisor aceptaran dos
`schema_version` o que `cantu-studio` migrara primero, y la medición no encontró **ni
una sola comparación** de ese string en las tres superficies. El segundo —el motor en
dos copias, con `roadmap-edit.mjs` viviendo sólo en `cantu-studio`— **sigue abierto y
es de aquel hilo**: cuando clasifique, su copia estará ciega a los seis campos. Su
precedente está en su propio disco, `[lanes: TOLERATE, NOT ADOPT]`,
`tools/roadmap/roadmap-core.mjs:27-35`. `aiw` NO está en ese lote: declara
`roadmap_tree_v1` y usa este motor.

**LO QUE SIGUE ABIERTO, y se declara para que no se descubra como hallazgo:**
las **tres reglas mecánicas de runs mixtos** de §7 siguen siendo hueco y no se
reconstruyeron; **no existe procedimiento escrito** de clasificación más allá del
vocabulario; y **cómo se DECLARA la calibración** de un `completed` no está resuelto
en ninguna parte. Las tres las hereda el run del piloto. El proyector queda en
**0.12.0**.

**Criterio de borrado:** la sustituye una decisión que cambie la forma de transporte
del modelo de taxonomía, o que reubique la derivación fuera del módulo único. Las
seis adjudicaciones caducan una a una si la especificación las absorbe en su texto;
mientras no lo haga, esta entrada es su única sede.

## D-060 — 2026-08-02 — El procedimiento de clasificación existe, y lo que el piloto deja abierto se declara con su condición de cierre
**Entrada transversal**, porque el procedimiento gobierna cómo clasifican los tres
proyectos. La ejecución en `aiw` y en `cantu-studio` es de sus hilos y aquí sólo se
nombra.

El run piloto —`RUN-CONSOLE-CLASSIFICATION-PILOT-001` (`queue_order` 44),
*Classify aiw-console's live runs as the pilot, and rule on the procedure itself*—
clasificó los **doce runs vivos** de este roadmap con el juicio del operador
aportado como entrada, y de ese ejercicio salen seis adjudicaciones:

1. **Existe procedimiento escrito**, en `context/PROCEDIMIENTO-DE-CLASIFICACION.md`.
   Cierra el primero de los tres huecos que [[D-059]] declaró. **Si discrepa de
   `context/CLASIFICACION-DE-RUNS.md`, gana la especificación**: ese documento dice
   qué significan los campos, éste dice cómo se aplican, y están separados para que
   revisar el método no obligue a mover el normativo.

2. **Definición de run MIXTO:** un run es mixto cuando su propia superficie de
   ESCRITURA abarca dos naturalezas distintas. **La frontera es dónde el run escribe,
   no de qué depende ni de qué habla.** Una precondición fuera del grafo NO es mezcla.
   Medido: bajo esta definición el censo de `aiw` pasa de 17 mixtos de 21 a **2 de
   21**, y los 13 que salen son runs que esperan una entrada de este mismo log.

3. **Regla provisional de mezcla**, vigente mientras §7 de la especificación siga
   abierto: si un run sostiene varias superficies de fallo, **gana la peor**; y si eso
   sube injustamente al run entero, **la señal es partirlo**.

4. **Criterio de irreversibilidad:** un acto es irreversible cuando el sistema, tal
   como está construido, no tiene ruta de vuelta. No cuenta que git lo permitiría si
   esa ruta no existe en el código, ni cuenta si la única vuelta atrás exige un acto
   que la doctrina prohíbe.

5. **Formas de `external_effects`:** `writes_repo:<proyecto>` cuando el run escribe en
   otro repositorio, y `obliges_project:<proyecto>` cuando produce una norma que otro
   proyecto debe obedecer sin tocarlo. [[D-059]] adjudicó que el campo se verifica en
   FORMA y no en vocabulario; esto no lo contradice: fija las formas en uso para que
   sean contables, no un enum que el motor imponga.

6. **Fuente única de `acceptance_criteria`**, para cuando ese campo exista: para un run
   que ejecuta AIW, el campo del roadmap es la FUENTE y el intake genera el ticket;
   para un encargo de cabina el ticket sigue siendo autorado y el campo queda vacío.
   Aprobada por el operador a petición del hilo `aiw`. Sin esto el campo sería una
   segunda sede de lo mismo.

**LO QUE QUEDA ABIERTO, cada uno con su condición de cierre, y ninguno se reconstruye
por coherencia:**

- **Las tres reglas mecánicas de runs mixtos**, hueco de `CLASIFICACION-DE-RUNS.md`
  §7. Al escribir esta entrada la población de casos reales bajo la definición de
  arriba es **tres**. Se cierran cuando haya población suficiente de
  mixtos-por-entregable en los tres roadmaps, y se escriben con esos casos delante.
- **Cómo se DECLARA la calibración de un `completed`.** Sin un solo caso. Los **43**
  `completed` de este roadmap quedan sin clasificar.
- **La irreversibilidad no tiene eje propio** y llega a la severidad de rebote, por
  `blast_radius` y `failure_surfaces`. **Hueco declarado SIN testigo**: el candidato
  que el hilo `aiw` propuso existe sólo bajo una reordenación que aún no está en
  disco. Se reabre si aparece un run pequeño, local, de fallo visible e irreversible
  en la población real.

**LO QUE EL PILOTO MIDIÓ Y NO SE MAQUILLA.** Reparto derivado de los doce: **6
CRITICAL · 3 MAJOR · 3 MODERATE · 0 MINOR**, y **4 `ATTENDED` · 6 `SEMI_ATTENDED` ·
2 `UNATTENDED`**. **Esta cola no produce ningún MINOR**: los cuatro escalones de
severidad NO están ocupados, y eso es dato de calibración, no defecto a corregir. Los
seis CRITICAL son los que tocan el esquema que obedecen tres proyectos o actúan sobre
otro repositorio. Los dos `UNATTENDED` son los primeros candidatos reales a ventana
desatendida que este workspace ha producido.

**Y una lectura que costó media sesión y queda fijada:** `closure_mode` NO es una
escala de riesgo. Mide **presencia** —cuánta persona hace falta dentro del run para
que cierre—; `severity` mide **daño**. Van en ejes distintos y se cruzan: el run del
corte deriva CRITICAL y `SEMI_ATTENDED`, y la auditoría visual deriva MODERATE y
`ATTENDED`. Leerlos como una sola escala produce la conclusión falsa de que el modelo
subprotege el acto irreversible.

Referencias: `context/PROCEDIMIENTO-DE-CLASIFICACION.md`, el documento que esta
entrada instituye; `context/CLASIFICACION-DE-RUNS.md`, el normativo que gana en caso
de discrepancia; `context/aiw-console/records/MEDICION-PILOTO-CLASIFICACION-AIW-CONSOLE.md`
(la medición previa, con el coste real de dar de alta un campo) y
`ESCRITURA-CLASIFICACION-DOCE-RUNS-AIW-CONSOLE.md` y `-2.md` (la parada por una
derivación mal hecha a mano, y la escritura verificada campo a campo); [[D-059]] (las
seis adjudicaciones de maquinaria que ésta continúa, y los tres huecos que declara);
[[D-056]] (el precedente de que un criterio de borrado redactado por el taller cuesta
después una entrada de corrección); [[D-038]] (por qué esto no puede vivir en un
handoff).
Criterio de borrado: la sustituye una decisión que derogue el procedimiento como
documento, que traslade su casa, o que cambie la definición de mixto o el criterio de
irreversibilidad de arriba. **Los tres huecos declarados NO caducan esta entrada:
cada uno se cierra con una entrada nueva, y cerrarlos es precisamente lo que ésta
prevé.** Las cifras del piloto son mediciones fechadas y se corrigen, si acaso, hacia
adelante.

## D-061 — 2026-08-02 — La ampliación del alcance de un run abierto se autoriza por veredicto de QA humana, y sólo con las cuatro condiciones
El alcance de un run abierto no lo amplía ni el taller ni la cabina. Sí lo amplía
un veredicto de QA humana del operador, que es la única entrada capaz de descubrir
un defecto que ninguna medición previa vio. La Definition of Done de revalidación
de Cantu ya lo dice para la reparación: se autoriza por veredicto, no por
iniciativa. Cerrar un run a medias para abrir otro que rehace el mismo trabajo y
obliga a re-verificar la misma superficie dos veces es desperdicio, no disciplina.

La ampliación procede cuando se cumplen las cuatro: (1) la pide el operador por
escrito como veredicto de QA — nunca la propone la cabina ni la toma el taller;
(2) cae sobre la superficie que la QA ejercitó, o sobre la pieza cuya limitación el
propio run acaba de levantar — un deseo adyacente que la QA no tocó es un run
nuevo; (3) no cambia la identidad del run: si obligara a cambiar su título, su
objetivo o su fase, es otro run; (4) el texto del run se enmienda en el MISMO
encargo, para que su descripción cubra lo que el run realmente hace. Sin enmienda,
el roadmap afirma algo falso, que es el modo de fallo que esta política existe para
no comprar.

El record lo declara siempre: alcance original, qué reveló la QA, qué se añadió y
por qué no era un run nuevo. La QA posterior cubre el alcance ampliado entero, no
sólo lo añadido. Corolario: una ampliación que crece dos veces en el mismo run es
señal de que el encuadre estaba mal; la segunda se para y se devuelve al operador.

Procedencia: se decide en el hilo de `cantu-studio`, en el run `queue_order` 19 de
su roadmap, cuya QA humana reveló que el selector de color personalizado estaba
acotado a las dos colocaciones que el compilador resolvía — limitación que ese
mismo run acababa de levantar. La política es transversal a los tres proyectos y se
ejecuta en cada hilo por separado; esta entrada la registra y no la ejecuta en
ningún otro repo.

Referencias: `projects/cantu-studio/docs/reference/REFERENCE-COMPONENT-REVALIDATION-DEFINITION-OF-DONE.md`,
la Definition of Done que el primer párrafo cita;
`context/aiw-console/records/AMPLIACION-SELECTOR-COLOR-PERSONALIZADO-CANTU.md`, el
record del caso que la origina, con el veredicto `CHANGES_REQUIRED` y la enmienda; el
run es `RUN-CANTU-AUTHOR-PALETTE-COMPILER-ENGINE-001`, *Carry the author palette
through the compiler and the Web engine*, `queue_order` 19 de
`projects/cantu-studio/.aiw/roadmap/roadmap.json`. [[D-048]] es el precedente de que
el `full_description` de un run se enmienda en el mismo encargo que cambia su
disposición, y de que el `summary` y el veredicto se conservan intactos; [[D-058]]
mide el modo de fallo que la cuarta condición evita — una afirmación que gana
autoridad cada vez que se copia sin estar en disco.
Criterio de borrado: la sustituye una decisión que cambie quién puede ampliar el
alcance de un run abierto, que altere cualquiera de las cuatro condiciones o el
corolario de la segunda ampliación, o que traslade la obligación de enmendar el
texto del run fuera del encargo que amplía. También la caduca que la política se
absorba en un documento normativo —`CLASIFICACION-DE-RUNS.md` o
`PROCEDIMIENTO-DE-CLASIFICACION.md`—; mientras eso no ocurra, esta entrada es su
única sede. **Que la política se ejecute en otros hilos NO la caduca: es
precisamente lo que prevé.**

## D-062 — 2026-08-04 — Un contenedor sin runs es VÁLIDO y no deriva nada: el contrato retira un rechazo que el validador nunca hizo
§12.b del contrato de la carpeta afirmaba dos cosas sobre un objetivo con 0 runs —y
§13 las repetía para una fase—: que la derivación queda indefinida y no recibe token,
y que el validador de la capa 3 lo rechaza como dato malformado. La primera es
verdadera y se conserva íntegra. La segunda es falsa y se retira. La regla queda: **un
contenedor sin runs es VÁLIDO y NO DERIVA NADA.** El rótulo `MALFORMADO` sale de
§12.b, de §13 y de la fila `h` de la tabla de decisiones de la capa 2, que se
actualiza a la nueva adjudicación conservando su forma de tabla.

El chequeo **nunca se implementó**. Ningún validador, motor ni proyector rechaza hoy
un contenedor por estar vacío: el pre-chequeo de invariantes exige que `runs` sea un
array y nada más —una lista vacía lo satisface y el bucle sobre ella no se ejecuta—, y
el motor de roadmap declara lo contrario con todas sus letras: una fase vacía es legal
en el modelo v3, sin mínimo de runs por ningún lado, y no se auto-siembra nada porque
un run de relleno inventaría una identidad que el operador no pidió. Por eso esto no
es una regla rota que haya que arreglar: es papel que se adelantó al disco, y lo que
se corrige es el papel. **Cero líneas de código**: no entra chequeo, ni aviso, ni
advertencia.

Por qué es válido: un objetivo o una fase planificados cuyos runs aún no se han
escrito son un estado NORMAL de un roadmap vivo. El contenedor se abre primero y se
llena después, y exigir contenido obligaría a inventar un run de relleno al abrir cada
uno — exactamente la clase de artefacto escrito-porque-el-formato-lo-pide que este
contrato existe para matar. El token, en cambio, se sigue negando: sobre lista vacía
la rama 3 de §12.a es verdadera por vacuidad (`[].every() === true`) y declararía
terminado lo que nunca existió. Por eso la cláusula "y hay al menos uno" de esa rama
deja de ser redundante con el dominio y pasa a ser **PORTANTE** —es lo único dentro de
la lista que impide esa derivación—, y §12.a se reescribe para decirlo.

Lo que se pierde, declarado: un contenedor vacío OLVIDADO deja de ser distinguible de
uno EN ESPERA. Los dos son el mismo dato y el contrato ya no los separa. Esa
distinción queda **ABIERTA Y SIN MECANISMO**. Cuando se resuelva se resolverá
**avisando, no rechazando**: un aviso deja pasar el dato válido y señala al que lleva
demasiado tiempo vacío, mientras que un rechazo mataría también al que está en espera
legítima. Hoy no se implementa ninguna de las dos cosas.

Consecuencia operativa: **un roadmap conforme puede nacer sin runs.** Un proyecto
nuevo que se registre con sus objetivos y fases planificados y ninguna run escrita es
válido tal cual, y no necesita inventar contenido para pasar la puerta. El alcance es
**transversal** a los tres proyectos, porque la regla es del contrato de la carpeta y
no de un repo; esta entrada la registra y no ejecuta nada en ningún otro hilo. No se
toca ningún roadmap: no se migra, no se borra y no se rellena ninguna fase vacía.

La medición que la origina (recorrido propio 2026-08-04): **3 de las 23 fases** del
canónico de `aiw-console` están vacías —`O4.P5`, `O4.P7` y `O4.P8`— y **4 de 84 fases**
contando los tres canónicos; **0 de 15 objetivos** están vacíos, así que el caso vive
hoy en el nivel de fase y no en el de objetivo. §13 afirmaba "las 30 fases de hoy
tienen ≥1 run" con recorrido propio del 2026-07-23: era cierto el día que se midió y
hoy no lo es, de modo que se sustituye por la cifra medida con su fecha en vez de
dejarse en falso. Si el chequeo hubiera existido, habría puesto rojo un canónico que
es correcto.

Referencias: `context/aiw-console/CONTRATO.md` §12.a —la cláusula que pasa a
portante—, §12.b, §13 y la fila `h` de la tabla de la capa 2, los cuatro sitios
tocados y los únicos; `tools/roadmap/roadmap-core.mjs:1881-1885`, el comentario del
motor que declara legal la fase vacía y explica por qué no siembra relleno, y
`checkInvariants` del mismo archivo, que sólo exige que `runs` sea un array;
`context/aiw-console/records/CONTENEDORES-SIN-RUNS-MANDA-EL-CODIGO.md`, el record con
las citas verbatim de los cuatro textos viejos y los cuatro nuevos. [[D-040]] registró
la adjudicación original que esta enmienda corrige; [[D-058]] es el precedente de
corregir hacia adelante afirmaciones de un documento normativo que el disco desmiente,
y de que una afirmación gana autoridad cada vez que se copia sin estar en disco.
Criterio de borrado: la sustituye una decisión que vuelva a declarar inválido un
contenedor sin runs, que le asigne un token de derivación, o que implemente el aviso
que esta entrada deja sin mecanismo — ese día la distinción entre olvidado y en espera
deja de estar abierta y esta entrada pasa a ser su historia. **NO la caduca que alguna
fase vacía se llene, ni que aparezcan otras**: las cifras son mediciones fechadas y se
corrigen hacia adelante; la regla no depende de su conteo.

## D-063 — 2026-08-06 — `cantu-quizzes-latex` entra como cuarto proyecto y cuarto hilo, y tres acuerdos con el hilo `aiw` dejan de viajar en mensajes
**Entrada transversal.** La primera parte toca la topología del workspace; la segunda
gobierna cómo dos hilos coordinan trabajo sobre un mismo repositorio.

**1. `cantu-quizzes-latex` es el cuarto proyecto y tiene HILO PROPIO.** Repo autocontenido
de quizzes en LaTeX, sin relación medida con `cantu-studio` ni `cantu-lessons`. Registrado
en la consola con 1 entrada y 0 sitios de código; canónico creado por el motor con 3
objetivos, 10 fases y **cero runs**, estrenando la forma que [[D-062]] declara válida; y
`.project/` emitido. **Su handoff inaugural está en
`context/handoffs/cantu-quizzes-latex.md` y lo escribió el hilo `aiw-console`, que a
partir de aquí NO vuelve a escribir en ese repositorio.**

**Por qué entra ahora y no después del corte**, que era el plan anterior: `aiw` no tenía
ningún repositorio donde probarse. `cantu-studio` lo veta por política declarada, y el
único blanco disponible era el repo de gobernanza donde escriben varios hilos. **Un
compilador de LaTeX es verificación real —compila o no compila—**, que es lo que ningún
otro candidato ofrece. Eso convirtió el proyecto nuevo de «uno más» en la respuesta
duradera a un bloqueo medido.

**Lo que NO resuelve todavía, y su condición de cierre:** no hay toolchain de LaTeX en la
máquina del operador —0 de 8 binarios, 0 de 5 rutas—, y **no está adjudicado qué significa
«compila»** en un repo cuyos maestros tienen 3 `\input` activos de 275. **Las dos son del
hilo nuevo.** Hasta que existan, ese repo no puede ser blanco de AIW.

**2. Tres acuerdos con el hilo `aiw`, adoptados por los dos y escritos aquí para que dejen
de viajar en mensajes que el operador transporta:**

- **Una ventana de trabajo en un repo compartido se verifica por el ÚLTIMO COMMIT QUE TOCÓ
  LOS FICHEROS DEL ALCANCE, no por el HEAD.** En un repositorio donde escriben varios
  hilos el HEAD se mueve constantemente por trabajo ajeno, y verificarlo produce paradas
  en falso. **La aportó el hilo `aiw`**, corrigiendo la primera forma que este hilo
  propuso.
- **El criterio de un objetivo que el kernel ejecuta contra un repo ajeno es «`npm test`
  no gana ningún fallo nuevo respecto a la línea base», nunca «la suite pasa entera».**
  Exigir suite verde acopla cada run a la deuda de un repo que el kernel no controla, y
  mide lo que hizo todo el mundo antes en vez de lo que hizo el run. **La línea base la
  mide quien lanza, al arrancar, contando fallos.**
- **Un pin de registro NO es deuda.** Un test cuyo propósito es ponerse rojo ante un
  cambio deliberado no es una avería: es un mecanismo que pide registrar el cambio. Su
  remedio es **actualizar el record y conservar el test**, nunca repararlo. **Y por tanto
  un pin que se pone rojo no puede ser el gatillo de una parada por regresión.**

Criterio de borrado: la sustituye una decisión que retire `cantu-quizzes-latex` del
registro o le quite hilo propio, o que derogue alguno de los tres acuerdos del punto 2.
Las cifras del estado del repo son mediciones fechadas y se corrigen hacia adelante.

## D-064 — 2026-08-06 — La cabina opera la consola por defecto: status y re-emisión sin pedir permiso, estructura con ritual completo, Git nunca

**Autoriza:** el operador, por escrito, en el hilo `cantu-studio`, tras el informe de
capacidad medida del 2026-08-06. La modalidad Cowork da a la cabina lectura y escritura
directas del workspace; esta entrada fija **qué puede escribir sin preguntar**, y con qué
evidencia. Sin ella, la autorización viviría sólo en las instrucciones del Project, que se
reescriben enteras en cada actualización de reglas y donde una concesión fechada del
operador se perdería sin que nadie lo notara.

**Alcance concedido, permanente y sin confirmación por acto:**

1. `planned → active` y `active → completed` en la consola.
2. Re-emisión de `.project/`. Medido el mismo día: **la re-emisión es automática dentro de
   la propia operación de edición del roadmap** —la consola la ejecuta después de la
   escritura y antes de responder—, así que no es un paso aparte que se pueda olvidar.
3. Cambios estructurales del roadmap —altas, inserciones, movimientos, renumerados,
   retiros, fases y objetivos, títulos, `full_description`, aristas, clasificación— **sólo
   con el ritual de cinco puntos**: respaldo byte a byte en `_backups\` fuera de los dos
   repos, guarda de título que aborta, dry-run antes de aplicar con su `remap` publicado,
   verificación campo a campo contra el respaldo declarando qué campos debían cambiar y
   ninguno más, y nunca con un taller corriendo.

**Condiciones que no se negocian:**

- **Todo acto publica el parte de consola con sus cuatro líneas de evidencia:** dry-run,
  `md5` del canónico antes y después, `history=` y `ready_next=` del validador, y si
  re-emitió. Son los ojos del operador, que ya no mira la pantalla de la consola.
- **Si el `apply` falla, la cabina para** y devuelve el bloque de consola manual. No
  reintenta, no insiste y **no edita el JSON a mano con ningún pretexto**.
- **Nunca con un encargo en vuelo**, salvo el `active → completed` del run que acaba de
  entregar. La superficie de escritura de la cabina cuenta como una más para las
  colisiones entre carriles.
- **Git sigue siendo exclusivo del operador.** Para la cabina no es una política sino una
  pared medida: `.git` no es escribible, no hay credenciales y no hay red al remoto.
- **La cabina no ejecuta el trabajo de un run**, aunque pueda y aunque sea rápido. Es la
  propiedad que produjo las siete contradicciones del taller en una sola sesión, y no se
  conserva sola: quien mide para juzgar no puede ser quien escribió la expectativa.

**Primera aplicación, el mismo día:** `set-status planned → active` sobre `#32`, `#33` y
`#34` de `cantu-studio`. La escritura del canónico —que hasta ese momento estaba declarada
como **no probada**, porque `applyPlan` usa temporal-y-renombrado y renombrar exige borrar,
que el entorno de la cabina prohíbe— **funcionó**: tres `apply` con compare-and-swap, tres
re-emisiones de seis archivos, y verificación campo a campo que devolvió **exactamente tres
campos cambiados y ninguno más**.

Criterio de borrado: la sustituye una decisión que revoque la autorización, que cambie el
reparto de quién ejecuta Git, o que retire la modalidad Cowork. Las capacidades y los
límites del entorno son mediciones fechadas y se vuelven a probar al abrir cada sesión: si
una prueba de arranque contradice lo declarado aquí, gana la prueba y se corrige hacia
adelante.

## D-065 — 2026-08-13 — El reporte de run gana un RESUMEN del emisor: lo derivable se deriva, lo escrito se acota, y una ausencia sin motivo no es una ausencia válida

**Origen:** el operador entró a un run de `cantu-quizzes-latex` que esperaba veredicto y
midió el hueco con estas palabras: *«si sé que es una revisión de ese quiz, pero no sé en
qué se fijó, qué revisó, qué decisiones tomó, qué encontró. Sólo sé en qué puntos necesita
una decisión mía, pero no saber ese contexto hace más difícil para mí justamente tomar una
decisión.»*

**Medido el 2026-08-13 a las 03:41 UTC, antes de decidir nada:** el reporte del piloto
**no tiene ninguna clave de resumen, narrativa ni alcance** — se buscaron y no existe
ninguna. Y en cambio **sí existe ya el mecanismo de criterios reutilizables** que el
operador pedía: `profile`, `profile_source`, `profile_source_version` y un `satisfies` por
ítem contra los 29 ids del perfil, que produjo su primer número —10 criterios tocados,
11 requisitos sin un solo check—. **No se inventa: se pinta.**

### Las tres decisiones del operador, con sus palabras

1. **El resumen es del EMISOR.** *«si es del emisor, justamente el que ejecutó hace el
   reporte de qué se hizo y qué abarcó etc.»* La consola lo pinta y no lo compone: sólo
   quien ejecutó sabe en qué se fijó, y un resumen compuesto por la consola sería prosa
   generada sobre datos.

2. **Presencia obligatoria, contenido opcional — y LA AUSENCIA SE JUSTIFICA.** *«estoy de
   acuerdo en que puede estar ausente con motivo pero es obligatorio que explique ese
   motivo aunque sea brevemente, para que no simplemente se lo salte, sino que realmente
   por alguna justificación no lo hizo.»* Esto endurece la propuesta de la cabina: un campo
   vacío no basta con declararse vacío, **tiene que decir por qué**. Es una guarda contra
   saltarse el campo disfrazándolo de «no aplica».

3. **Va DESPUÉS de cerrar el `#57`.** Dos runs nuevos sobre la misma superficie de reportes
   no se abren con un run vivo encima.

### El principio que lo hace reproducible entre tipos de run

**Lo derivable se DERIVA y nadie lo escribe** —cobertura de criterios, ítems por tipo,
cuántos piden veredicto, compuerta, verificación, recuentos—; **lo escrito se ACOTA por
forma** a preguntas fijas —qué superficie se ejerció de verdad, con qué criterios se miró
incluidos los adoptados que el perfil no tenía, y qué salió—; y **el resumen no puede
afirmar nada que los ítems no sostengan, ni repetir lo que ya dice otro bloque**. Una cifra
derivada no puede mentir sobre el trabajo porque sale del trabajo.

### El riesgo del fichero de criterios, medido en este mismo reporte

Un criterio reutilizable **no es un enunciado con id: es un id más un chequeo tan concreto
que dos ejecutores saquen el mismo número.** La §6.4 de la rúbrica afirma «88 de 90
distractoras explicadas»; el taller obtuvo **1 en lectura estricta y 5 en amplia** y lo
declaró irreproducible, porque la §6.4 nunca define qué cuenta como explicar una
distractora. Un criterio sin chequeo produce **cobertura falsa: sale verde y no significa
nada.**

### Observación de la cabina, no del operador, y va al run del contrato

El contrato **ya tiene vocabulario para «no se hizo y por qué»**: la forma de un punto
ciego es `what` · `why_not` · `who_could` · `affects`. La ausencia justificada que pide la
decisión 2 debería **reutilizar esa forma en vez de inventar otra**. Lo decide el run del
contrato; aquí queda nombrado para que no se redescubra.

### Cómo se ejecuta

**Dos runs, contrato antes que interfaz.** El del contrato produce **un fichero** aprobado
por el operador, se estrena en **un** caso real, y ese piloto entrega también veredicto
sobre el contrato mismo. El de la interfaz pinta **por presencia de campo**, ciego al
dominio, y **no enumera dónde tocar**: ordena el método, porque enumerar inventarios ya
falló dos veces en este subsistema. El contrato del reporte es del hilo
`cantu-quizzes-latex`; el sobre y lo que la consola promete pintar son de `aiw-console`.

Criterio de borrado: la sustituye una decisión que devuelva la autoría del resumen a la
consola, que retire la obligación de justificar una ausencia, o que retire el mecanismo de
perfil y `satisfies` del que este resumen deriva su cobertura.

## D-066 — 2026-08-14 — Firmar sobre un veredicto que ya existe: avisa, resume lo que cambia, y pide confirmación — y decir «no cambia nada» también es avisar

**Origen: medido en la QA del `#57`, usando la superficie.** El operador firmó el veredicto
del piloto de `cantu-quizzes-latex`, volvió a entrar, **no vio nada**, y volvió a firmar. La
consola respondió `Written: …` las dos veces y **las dos veces escribió de verdad**. Lo que
falló no fue la escritura: **la consola escribe el veredicto y no lo lee nunca**, así que el
formulario nace vacío al reabrir y la segunda firma **sobrescribió a la primera en
silencio**, sin aviso y sin historia. Esta vez no costó nada porque los dos ficheros eran
idénticos salvo la marca de tiempo. **La próxima no tiene por qué.**

### La decisión del operador, con sus palabras

> «avisar, pedir confirmacion y dar un pequeño resumen de los cambios hechos sobre el
> veredicto anterior, si es igual avisar (sobrescribir con los mismos datos) o sobre
> escribir con estos cambios?»

**Se descartaron las otras dos por su consecuencia, no por gusto:** *bloquear* dejaría al
operador atrapado cuando cambie de opinión, que es exactamente lo que estaba haciendo;
*sobrescribir en silencio* es lo que acababa de ocurrir dos veces sin que nadie se enterara.

### Lo que queda fijado

1. **Firmar sobre un `verdict.json` existente NUNCA es una escritura directa.** Avisa y
   espera confirmación explícita. Sin confirmación no se escribe.
2. **El aviso lleva un resumen de qué cambia respecto del veredicto anterior.** Pequeño, no
   un diff completo: qué pasos cambian de veredicto, de disposición o de nota.
3. **Que no cambie nada TAMBIÉN se avisa**, y con esas palabras: se sobrescribe con los
   mismos datos. Un aviso que sólo aparece cuando hay diferencias enseña al operador a
   pulsar sin leer.
4. **El resumen se DERIVA de comparar los dos ficheros. Nadie lo escribe**, y hereda el
   principio de la D-065: una cifra derivada no puede mentir sobre el trabajo porque sale
   del trabajo.

### Alcance

Rige para **todo proyecto** cuyo reporte se firme desde la consola, no sólo para el que lo
descubrió: la ruta de escritura es una y la promesa la hace la consola.

**No lo implementa el `#57`.** Ese run declara qué escribe y declara qué no hace, y leer de
vuelta nunca estuvo dentro; además su `run_id` —`RUN-CONSOLE-VERDICT-POST-001`— **describe
su alcance**, y una lectura de vuelta no cabe en un `POST`. Se cierra y esto va al run
siguiente, junto con las otras dos cosas que la QA descubrió: **leer el veredicto existente
al abrir sin perder el borrador al recargar**, y **el recuento legible con sus bloqueadores
alcanzables**.

Criterio de borrado: la sustituye una decisión que retire la confirmación, que permita
sobrescribir en silencio, o que traslade la escritura del veredicto fuera de la consola.

## D-067 — 2026-08-15 — La cobertura se lee DURA: el silencio es «no revisado», y quien revisó y encontró limpio lo declara — con `satisfies` colgando también de donde vive la evidencia

**Procedencia, dicha con precisión porque importa.** La formulación de abajo **es de la
cabina**; el operador la aprobó con «procedamos con tu recomendación» tras leer las tres
opciones que el `#59` dejó encuadradas. **No se le atribuyen palabras que no dijo.** Lo que
sí es suyo, y está en la D-065, es el principio del que ésta se deduce: *«puede estar
ausente con motivo pero es obligatorio que explique ese motivo … para que no simplemente se
lo salte»*.

**El encuadre medido, del estreno del contrato contra el reporte real del piloto:** 29 ids
en el perfil, **10 tocados, 19 sin tocar**; de esos 19, **5 declarados como punto ciego y
14 en silencio**. Y los 14 **no son una sola cosa: son cuatro**, las cuatro en el mismo
reporte — cumplido por la cabecera sin ítem que lo cite; revisado y limpio pero declarado
sólo en prosa; no disparado esta vez; y silencio de verdad, donde nadie puede distinguir
«revisado y limpio» de «nunca mirado».

### Lo que queda fijado

1. **El silencio significa «NO REVISADO».** Lectura dura, la del perfil §2.2 tal cual.
2. **Quien revisó y encontró limpio lo DECLARA.** No hay cobertura por sobreentendido.
3. **`satisfies` puede colgar también de la cabecera donde vive la evidencia** —`counts`,
   `profile_data`— y no sólo de un ítem. Esto es la extensión que hace barata la lectura
   dura: resuelve sin ceremonia el criterio que la cabecera ya cumple y el que se revisó
   limpio, **sin crear un segundo sitio donde afirmar cobertura**.
4. **«No aplica» y «no disparado» se declaran con la forma del punto ciego** —`what`,
   `why_not`, `who_could`, `affects`—, que ya está medida y ya se usa. **No se inventa
   forma nueva.**
5. **Un criterio no reproducible se declara como tal** y no se cuenta como cumplido.

### Por qué se descartaron las otras dos, y no por gusto

- **«Silencio = sin declarar», estado propio:** no afirma nada falso, pero **institucionaliza
  la ausencia sin motivo**, que es exactamente lo que la D-065 prohíbe. Nadie queda obligado
  a declarar nada.
- **Declaración explícita por criterio en su propia estructura:** crea **un segundo sitio
  donde se puede afirmar cobertura**, y dos fuentes para el mismo número es literalmente
  cómo nació el «88 de 90 distractoras explicadas» que al medirse resultó ser **1 en lectura
  estricta y 5 en amplia**.

### El coste, declarado y no escondido

**Al principio los reportes honestos parecerán peores.** El piloto tendrá que declarar unos
19 criterios, y cada una de las revisiones que siguen pagará algo parecido. **A cambio la
cobertura pasa a significar algo**, y el silencio deja de poder disfrazarse de verde. El
coste baja solo: lo declarado se reutiliza entre revisiones del mismo perfil.

### Qué se descongela con esto

El **§6 del documento del sobre** dejó de ser una sección abierta. Se enmienda con esta
decisión y **el estreno se vuelve a medir bajo la regla nueva**, porque la cobertura del
piloto cambia de significado aunque no cambie de número.

Criterio de borrado: la sustituye una decisión que admita cobertura por sobreentendido, que
permita afirmar cobertura desde dos sitios, o que retire el perfil y `satisfies`.

## D-068 — 2026-08-15 — El perfil se declara ANTES de ejecutar, la versión se fija al ABRIR el run, y lo irreproducible por construcción lo declara el PERFIL y no cada reporte

**Procedencia.** La formulación es **de la cabina**; el operador la aprobó tras el encuadre,
y **la primera decisión se corrigió antes de registrarla** porque la cabina le había dado un
coste falso —«barata, la escribo yo»— cuando en realidad tocaba el motor. El operador
aprobó la versión corregida. El origen es suyo y está en sus palabras:

> «en el run se define el scope y los criterios, solo que agregamos que para criterios
> repetitivos podiamos tener un adjunto … Y ahi lo creamos una vez y cada run referencia
> "criterios de aceptacion y de revision en file source" … pero cuando viene el reporte pone
> ese file source que uso como referencia y aparte, un summary de lo que hizo, que reviso»

**Casi todo eso ya estaba construido** —el perfil es reutilizable, versionado, opcional con
motivo, con ids estables y `satisfies` por ítem— y consta así en el §5 del documento del
sobre. Lo que sigue es lo que **no** estaba.

### 1 · El perfil se declara en el RUN, no sólo en el reporte

**El problema medido:** hoy `profile` se declara **únicamente en el reporte**, es decir,
**lo elige quien ejecuta, después de ejecutar.** Eso rompe la separación adversaria: *quien
mide para juzgar no puede ser quien escribió la expectativa*. Si el ejecutor elige contra
qué se le mide, la cobertura deja de ser una promesa y pasa a describir lo que le apeteció
mirar.

**La forma adoptada, y es la BARATA a propósito:** el run declara su perfil **dentro de
`full_description`, con una forma fija**, y el ticket obliga al taller a repetirlo y a
**parar si no coincide** con lo que el run dice.

**Por qué no una clave estructural, hoy:** `CONTRATO.md` fija 9 claves de run más dos
reservadas y dos opcionales —**11 admitidas**— y **el disco tiene 15**, porque la
clasificación ya añadió seis por una op sancionada. Añadir `profile` no es imposible ni sin
precedente, pero **exige una op nueva en el motor, admisión en el contrato y enmienda de la
tabla**: es un run, no un trazo de pluma. Y los runs que necesitan declararlo **no son los
de este repo**: las revisiones de quiz viven en el canónico del emisor.

**Cuándo se promueve a clave estructural:** **cuando alguien pueda enseñar que la forma en
texto falló.** No antes. Mismo criterio que se aplica para no abrir capacidades del motor
sólo porque existan.

### 2 · La versión del perfil se fija cuando el run se ABRE

Ni al planificarlo ni al escribir el reporte. **Es el único de los tres momentos que es
determinista:** al planificar puede faltar mucho tiempo, y al escribir el reporte vuelve a
decidir el ejecutor. Fijarla al abrir hace que **dos runs abiertos el mismo día sean
comparables**, y deja constancia de por qué uno midió distinto que otro.

**Va a hacer falta pronto:** `D1` del piloto es exactamente lo que dispara la v3 de la
rúbrica, y hay runs planificados bajo la v2.

### 3 · Lo irreproducible POR CONSTRUCCIÓN lo declara el perfil

Hoy un criterio irreproducible **se vuelve a declarar en cada reporte**. El piloto tuvo que
declarar dos veces que la §6.4 de la rúbrica no define qué cuenta como explicar una
distractora — **y las 39 revisiones siguientes tendrían que declararlo otra vez cada una.**

- **Por construcción** —el criterio no define su chequeo— **lo declara el PERFIL, una vez.**
- **Por circunstancia** —«esta vez no pude medirlo»— lo declara el reporte, como hasta ahora.

**Por qué rinde:** un criterio roto declarado en el perfil **es visible al planificar y le
pone precio a arreglarlo**; declarado 39 veces en 39 reportes es ruido que todo el mundo
aprende a saltarse. **Y como el perfil es del emisor, esto es una PETICIÓN, no una
imposición.**

Criterio de borrado: la sustituye una decisión que devuelva la elección del perfil al
ejecutor, que fije la versión en otro momento, o que retire el perfil como mecanismo.

## D-069 — 2026-08-15 — El catálogo de criterios lo escribe la CABINA del proyecto dueño, no su ejecutor — con UNA excepción de piloto, acotada y con caducidad

**Origen, y corrige un hueco del §0 que el propio operador detectó al leerlo:**

> «creo que es mejor que el catalogo de criterios se haga en cabina, nos podemos auxiliar de
> algun ticket para definir esos criterios pero aqui se definen y revisa · ya que esten
> definidos y documentados · el ejecutor los toma · asi lo diseñe»

**El hueco:** el §0 del sobre repartía por **proyecto** —«el proyecto que emite»— y eso
dejaba sin decidir **quién dentro del proyecto**. En la práctica el perfil lo mantenía
**quien ejecuta**, que es exactamente lo que la separación adversaria prohíbe: *quien mide
para juzgar no puede ser quien escribió la expectativa*.

### Lo que queda fijado

1. **El catálogo de criterios —rúbrica y perfil— lo escribe y lo revisa la CABINA del
   proyecto dueño**, en fase de diseño del run. Puede auxiliarse de un ticket de taller para
   redactarlo, pero **se define y se revisa en cabina**.
2. **El ejecutor los TOMA ya definidos y documentados.** No los escribe, no los amplía por su
   cuenta. Un criterio que el ejecutor adopte sobre la marcha —como `D1` en el piloto— **va
   sin id y pendiente de ratificación**, que es como el piloto ya lo hizo.
3. **El eje del reparto tiene dos dimensiones, no una:** qué proyecto **y en qué fase**.

### La excepción de piloto, y por qué se escribe su caducidad

**El catálogo del piloto de quizzes se redacta en `aiw-console`.** Razón del operador: el
ida y vuelta entre dos hilos añade fricción que una prueba piloto no debe pagar.

**Y nace con destino declarado:** se muda al repo del emisor en su run de adopción. **Es la
única excepción y no se extiende** — el siguiente catálogo, de `cantu-quizzes-latex` o de
cualquier otro proyecto, se escribe en la cabina de su dueño. Palabras del operador:
*«pero solo este caso como prueba piloto, próximas revisiones o casos en otros proyectos
incluido cantu quizzes ya se hace allá.»*

**Por qué la caducidad se escribe y no se recuerda:** una excepción sin fecha de muerte se
convierte en la regla, y esta en particular pondría a `aiw-console` a redactar criterios de
un dominio del que es deliberadamente ciego — hay una suite de 160 tokens vetados que muerde
a quien mete una palabra del dominio en el renderizador, y **ya mordió a tres autores**.

### Lo que NO cambia

El sobre y la promesa de pintura siguen siendo de `aiw-console`; el contenido y su rúbrica
siguen siendo del proyecto que emite. **Lo único que cambia es en qué fase de ese proyecto
se teclean, y quién no puede teclearlos.**

**Enmienda al contrato congelado:** el §0 de `docs/SOBRE-DEL-REPORTE-v1.md` se enmienda con
esta decisión, **fechada y visible**, no editada en silencio. Es el mecanismo previsto: un
contrato congelado sólo se mueve por decisión numerada.

Criterio de borrado: la sustituye una decisión que devuelva el catálogo al ejecutor, que
traslade su autoría a un proyecto que no es su dueño de forma permanente, o que retire el
perfil como mecanismo.

---

## D-070 — 2026-08-26 — Un ticket nuevo se emite en SESIÓN NUEVA; las rondas sobre el mismo ticket van en la misma, y se limitan

Decidido por **Christopher Valdez Cantu** el **2026-08-26**, con sus palabras:

> *«solo cuando me generes tickets trata de que sean una sesion nueva cuando los generas*
> *solo cuando son respuesta a un ticket o correccion sobre un mismo ticket puedes generarme rondas de ticket*
>
> *pero trata de limitarlas*
> *porqeu luego tengo tickets larguisimos con el contexto al maximo inecesariamente»*

### La regla

- **Un ticket NUEVO se emite en una sesión de cabina NUEVA.** El corte es el `run_id`: si el
  ticket abre un run que no estaba abierto, la sesión anterior no lo emite.
- **Las rondas de corrección sobre un ticket YA emitido pueden ir en la misma sesión.** Una
  enmienda D-061, una segunda vuelta del taller o la respuesta a un «para y reporta» son
  rondas del mismo ticket, no tickets nuevos.
- **Las rondas se LIMITAN.** No es una autorización a encadenar indefinidamente dentro de una
  sesión: cuando la cadena de rondas empieza a arrastrar contexto que la ronda siguiente no
  necesita, se corta y se abre sesión nueva aunque el `run_id` no haya cambiado.

### El coste que la regla evita, dicho por el operador

**Tickets larguísimos con el contexto al máximo innecesariamente.** El contexto que una sesión
acumula no es gratis: viaja dentro de cada ticket que esa sesión emite, y el taller lo paga en
tiempo y en atención sobre material que no le hace falta. Una sesión larga produce tickets
largos aunque el encargo sea corto.

### Qué NO cambia

Sigue vigente la regla anterior de sesión nueva por sesgo —«cuando el encargo anterior sesgaría
al siguiente», y en particular cuando el taller anterior tiene invertido su razonamiento en lo
que sigue—. **D-070 no la sustituye: le añade un segundo motivo, que es el TAMAÑO del contexto
arrastrado, no sólo el sesgo.** Las dos se aplican, y basta con que una pida el corte.

Criterio de borrado: la sustituye una decisión que permita emitir tickets nuevos en sesión
continuada, o que traslade el corte a una coordenada distinta del `run_id`.

---

## D-071 — 2026-08-26 — La decisión NO CRÍTICA la toma la cabina y la EXPLICA al tomarla; sólo la crítica sube al operador

Decidido por **Christopher Valdez Cantu** el **2026-08-26**, con sus palabras:

> *«a partir de ahora si la desicion no es critica, tomala y explicamela al momento de hacerla»*

### La regla

- **La cabina TOMA las decisiones no críticas.** No las convierte en preguntas.
- **Y las EXPLICA en el mismo turno en que las toma**, no después y no si se le pregunta. La
  explicación es parte de la decisión, no un añadido.
- **Sólo sube al operador lo CRÍTICO.**

### Qué es crítico, y por tanto sigue subiendo

Se deriva de las reglas que ya existen, no se inventa un criterio nuevo:

1. **Lo irreversible o caro de deshacer** — un contrato, una identidad de run, una decisión de
   arquitectura. Es el mismo criterio que decide cuándo se usa Fable.
2. **Lo que exige JUICIO VISUAL** — la cabina no ve interfaces, así que nunca es suya.
3. **Lo que cambia el ALCANCE de un run** — D-061 lo exige por escrito y eso no se toca.
4. **Lo que toca ficheros que la cabina no creó** — borrarlos o publicarlos sigue siendo del
   operador aunque parezcan basura.
5. **Lo que el operador ya declaró suyo** — el orden de la cola, el diseño, y los veredictos.

### Lo que deja de subir

El vehículo de una QA, el nombre de un fichero de trabajo, cómo partir un commit, qué sonda
escribir, en qué orden medir, si un respaldo consumido se borra, y las decenas de bifurcaciones
de ese tamaño que antes se ofrecían como pregunta. **Preguntarlas cuesta un turno del operador y
la respuesta era previsible.**

### Por qué la EXPLICACIÓN es obligatoria y no opcional

Sin ella la regla degenera en que la cabina hace cosas y el operador se entera tarde o no se
entera. **La explicación es lo que mantiene la decisión auditable y revocable**: el operador
puede desandarla en una línea porque sabe que se tomó y por qué. Una decisión no crítica tomada
en silencio se vuelve crítica en cuanto sale mal.

### Qué NO cambia

**«Dibújale las opciones con su coste MEDIDO antes de pedirle que decida»** sigue vigente para lo
crítico, y es lo que más ha rendido. D-071 no la debilita: **le quita el ruido de alrededor** para
que sólo llegue lo que de verdad merece un turno suyo.

Criterio de borrado: la sustituye una decisión que devuelva las decisiones menores al operador, o
que retire la obligación de explicarlas al tomarlas.

---

## D-072 — LA SESIÓN NUEVA ES EL DEFAULT; LA MISMA SESIÓN ES LA EXCEPCIÓN QUE SE JUSTIFICA

**Fecha:** 2026-08-30 · **Proyecto:** transversal · **Origen:** hilo `cantu-studio`, al emitir el
ticket de `RUN-CANTU-SLIDE-STACK-FORMULA-ONE-SCALE-001`.

**Decisión del operador Christopher Valdez Cantu, VERBATIM:**

> «el ticket lo puedo pegar en una sesion nueva? es un run nuevo y la sesion anterior de taller ya
> duro mucho. trata de pedir sesion nueva siempre que se pueda, solo es en la misma sesion cuando
> se esta trabajando sobre lo mismo y se ocupa contexto de lo que ya se hizo»

### Qué cambia

La recomendación de **SESIÓN** que la cabina declara antes de cada ticket **invierte su default**:

- **SESIÓN NUEVA por defecto.** No hace falta justificarla.
- **LA MISMA SESIÓN sólo cuando el taller siguiente NECESITA el razonamiento del anterior** — una
  ronda 2 sobre el mismo defecto, una corrección de lo que él mismo acaba de escribir. Y cuando se
  pide, **se dice qué contexto concreto se está reusando**.

### Por qué, y es un error de calibración de la cabina

La cabina venía recomendando «la misma sesión» **por inercia de que era el mismo componente**.
Eso es la variable equivocada: lo que decide no es el componente, es **si el taller siguiente
necesita lo que el anterior tiene en la cabeza**. En la serie `#163`–`#167`, varios runs
consecutivos tocaban el mismo fichero y **ninguno necesitaba el contexto del anterior**, porque
todo lo medido ya viajaba escrito en el `full_description` y en los paquetes de `QA/temp/`.

**Y hay una razón de fondo que refuerza el default:** esta casa escribe todo lo medido en el run
y en el paquete precisamente para que **el contexto no tenga que viajar en la cabeza de nadie**.
Si un ticket necesita la sesión anterior para entenderse, **el ticket está incompleto** — y eso
es un defecto del encargo, no una razón para reusar la sesión.

### Relación con D-070

D-070 —ticket de run nuevo, sesión nueva— sigue **suspendido** desde el 2026-08-27 por petición
del operador, que dijo «yo te aviso cuando toque reiniciar el hilo». **D-072 no lo reactiva:**
D-070 hablaba de reiniciar **el hilo de la cabina**; D-072 habla de **la sesión del taller**, que
es otra cosa y siempre fue del operador.

Criterio de borrado: la sustituye una decisión que devuelva el default a la misma sesión, o que
haga que los tickets dejen de ser autosuficientes.

---

## D-073 — EL BLUEPRINT DE DOCUMENTACIÓN DE `cantu-studio` PASA A SER EL ESTÁNDAR DE LOS CINCO PROYECTOS

**Fecha:** 2026-09-02 · **Proyecto:** transversal · **Origen:** hilo `aiw-console`, durante la QA
del `#63`, leyendo la documentación del emisor en el lector nuevo.

Decidido por **Christopher Valdez Cantu** el **2026-09-02**. La pregunta que se le hizo fue qué
hacer con documentos que incumplen el estándar, y eligió **adoptarlo para todos** en vez de pedirlo
como favor al emisor.

### Lo que lo motivó, medido el 2026-09-02

El operador abrió los documentos de `cantu-quizzes-latex` en la consola y dijo, verbatim:

> «Estos docs estan no solo excesivamente densos, aparte parece un mar de texto no amigable,
> cansado para la vista. Ademas arriba tiene unos metadatos no se si asi llamarlos, excesivos.»
> · «De entrada no puede ser tan largo cada documento, para eso se secciona en multiples
> documentos» · «trata de reproducir como se genero los docs en cantu studio porque eso se pulio
> muchas veces para llegar a eso»

**Las cifras que lo sostienen, y se vuelven a medir en el punto de uso:**

| documento del emisor | líneas | cabecera de estado §4a |
|---|---|---|
| `CONTRATO-REPORTE-DE-CAMBIOS-v1.md` | **983** | no |
| `RUBRICA-DE-NIVELES.md` | 259 | no |
| `PERFIL-REPORTE-QUIZZES-v1.md` | 216 | no |
| — los cuatro de `cantu-studio` — | 133 · 142 · 662 · 674 | **sí, los cuatro** |

El tope duro del blueprint son **250 líneas**. Y la cabecera del §4a no es cosmética: **el
renderizador de la consola ya la detecta y la pliega** en el bloque METADATA
(`project-console.js:2747`). Un documento que la lleva se ve limpio **sin tocar una línea de
código**; uno que no, vuelca su preámbulo entero a la cara del lector.

### La regla

- **El estándar es `projects/cantu-studio/docs/docs_management/DOCUMENTATION-BLUEPRINT.md`**, y
  rige la documentación NUEVA de los cinco proyectos.
- **Se adopta hacia adelante.** Ningún documento existente se reescribe por esta decisión: cada
  hilo lo aplica cuando toque su documento, y su run lo declara.
- **Cada hilo adopta en SU repo.** Esta decisión no autoriza a nadie a escribir en el repo de otro.

### Lo que queda POR CERRAR, y se declara en vez de fingir que está decidido

**No todo el blueprint es exportable, y quien diga lo contrario no lo ha leído.** Su §2 nombra
componentes de Cantu Studio; su §3 define una taxonomía con subgrupos Web y Slides; su §5 trae
plantillas de sus géneros. **Nada de eso significa nada en `cantu-quizzes-latex`.**

Lo que sí parece universal —y **es una lectura de la cabina, no una decisión del operador**— son
las secciones de forma: **§4a** cabeceras de estado, **§4b** tope de tamaño y regla de partición,
**§4h** concisión y jerarquía visual, **§4i** reglas medibles y **§4j** selección de formato.

**El alcance exacto lo cierra un run**, que debe leer el blueprint entero y proponer qué secciones
son de forma y cuáles son del dominio de Cantu Studio. Hasta entonces esta decisión vale como
dirección, no como lista.

**Criterio de borrado:** la sustituye una decisión que retire el blueprint como estándar común, o
que lo reemplace por un estándar propio escrito para los cinco proyectos.

---

## D-074 — AIW RESUELVE TRABAJO SECUENCIAL, Y SE PRUEBA EN UN PROYECTO DE PRUEBA, NO EN UNO VIVO

**Fecha:** 2026-10-04 · **Proyecto:** transversal (`aiw` y los cinco proyectos) · **Origen:** hilo
`aiw-console`, en la revisión general del roadmap de la consola.

Decidido por **Christopher Valdez Cantu** el **2026-10-04**, en una conversación de doce
intervenciones guardadas verbatim en
`context/aiw-console/records/REFLEXION-DEL-OPERADOR-2026-10-04-PROPOSITO-Y-FRICCION-DE-LA-CONSOLA.md`.
Lo que sigue cita de ahí; **el record manda** si algo de aquí lo resume mal.

### Lo que AIW tiene que resolver

> «lo que aiw me debe de arreglar es el trabajo secuencial»

El trabajo en paralelo entre proyectos ya lo resuelven la consola y la metodología de cabina y
taller. AIW es para que el trabajo **no se detenga** cuando un run se atora o cuando el operador se
aleja: dejarlo correr unas 8 horas y hacer **una** revisión humana larga en la mañana, en vez de
ocho revisiones cada hora.

### Los dos casos secuenciales

1. **Cadena** — «trabajo que mi aprobacion se puede posponer, pero que necesita el run 1 para
   trabajar en el run 2»
2. **Misma superficie** — «Una serie de runs que no tiene dependencia una de otro, pero no se
   pueden trabajar en simultáneo porque se trabaja sobre la misma superficie»

### Dónde rinde, por clase de trabajo

> «entoinces el caso mas frecuente es de funcionalidad, luego de documentacion y ocasionalmente
> podria dejar algo de trabajo de ux dependiend de como organize»

- **Funcionalidad**, luego **documentación**; **investigación** ocasionalmente.
- **UX rara vez:** no porque no se pueda, sino porque cada corrección suele pedir **varias rondas**
  de feedback del operador, y lo que la hace attended es **definirla**, no verificarla.
- **Contenido** (lecciones, quizzes) **va en paralelo, no con AIW.**

### Dónde se prueba

> «creo que necesitamos un proyecto de prueba para esto, y probar aiw ahi, porque estamos
> construyendo aiw, y probarlo mientras lo construimos en un proyecto vivo es demasiado delicado
> y propoenso  a fallar»

- **AIW no se prueba en proyectos vivos.** `cantu-quizzes-latex` y `cantu-lessons` quedan fuera
  por decisión del operador, y **`aiw-console` tampoco es banco de pruebas** mientras esté en fase
  de diseño visual.
- **Se prueba en un proyecto de prueba dedicado**, conducido por el hilo `aiw`. Debe poder
  definirse entero por adelantado y tener **los dos casos secuenciales**. Escogerlo es del hilo
  `aiw` con el operador; un renderizador CommonMark quedó como candidato de la cabina, **no como
  decisión**.
- **Medido el 2026-10-04 y dicho al operador:** el kernel crea la rama de cada objetivo desde
  `base_branch` y nunca integra (`kernel.mjs:277-282`). Para los dos casos falta que el run N
  arranque del resultado del run N-1, que es el `#28` de `aiw` «Let consecutive runs share one
  working branch so their work chains», `planned`.

**Lo que esta decisión NO hace:** no reorganiza el roadmap de ningún proyecto vivo —el operador los
termina con su metodología actual— y no autoriza a ningún hilo a escribir en el repo de otro.

**Criterio de borrado:** se elimina si el proyecto de prueba demuestra que alguno de los dos casos
no es delegable, o si el operador decide probar AIW en un proyecto vivo.

---

## D-075 — LA CONSOLA MUESTRA LO QUE YA EXISTE Y NO PIDE QUE SE FABRIQUE NADA PARA ALIMENTARLA

**Fecha:** 2026-10-04 · **Proyecto:** `aiw-console` (la consola sirve a los cinco) · **Origen:**
el mismo record que la D-074.

Decidido por **Christopher Valdez Cantu** el **2026-10-04**.

### Para qué es la consola

> «todo este proyecto surgio de tratar de tener una consola donde puedo ver el estado del proyecto
> en tiempo real, y que sea como un punto medio de comunicacion entre cabina y yo»

La fricción que la motivó: cada función que la consola exige alimentar obliga a la cabina a
producir algo extra, y si no lo hace la pantalla queda vacía o en «no configurado».

### La regla

- **La consola muestra lo que ya existe en disco por el trabajo normal.** No pide a la cabina
  fabricar un artefacto sólo para alimentarla, y lo que un proyecto no produce no aparece — ni como
  «no configurado».
- **La capa de AIW** —la clasificación de riesgo y el care budget— **se queda, pero va detrás de un
  botón de configuración del proyecto**, no en la pantalla principal:
  > «esta en la pantalla principal de forma grande y llamativa en vez de una configuiracion
  > escondida en un boton de config por ejemplo donde configure todos esos parametros del
  > proyecto»
- **Los proyectos abren en Roadmap, no en Overview:**
  > «quisiera que cuadno abro un proyecto la primera pestaña sea roadmap no overview»

**Ejecución:** los runs «Projects open on the Roadmap tab» y «Care budget and the unclassified note
move behind a project configuration button», insertados el mismo día.

**Criterio de borrado:** se elimina si una función de la consola demuestra valer lo bastante como
para justificar que la cabina produzca un artefacto sólo para ella, y el operador lo decide.

---

## D-076 — CADA HILO HACE SU PROPIO REPORTE EN HTML; LA CONSOLA LO ENCUENTRA Y LO ENLAZA

**Fecha:** 2026-10-04 · **Proyecto:** transversal · **Origen:** el mismo record que la D-074.

Decidido por **Christopher Valdez Cantu** el **2026-10-04**.

### Lo que lo motivó

> «me esta gustando la idea de que cada hilo cree su propio html con su reporte
> asi no me limito a un formato especifico como el de la consola, que dependiendo del proyecto es o
> no es compatible»
>
> «estos reportes se hicieron pensando en CQL y al final lo termine sin usarlos»

**Medido el 2026-10-04:** sólo `cantu-quizzes-latex` tiene carpeta `reports/` (un run), y
`cantu-lessons` ya escribe HTML bajo `docs/guiones/`.

### La regla

- **Cada hilo escribe el reporte de su run en HTML, con el formato que su proyecto necesite.**
- **La consola no lo interpreta: lo encuentra y lo enlaza.** Lo único común es **dónde vive** el
  reporte y **cómo se enlaza**, no cómo es por dentro.
- **El veredicto vuelve a disco, verbatim**, por una de tres vías:
  > «no necesariamente se puede registrar en el html si se incluye las preguntas en el html
  > pero incluso si no es asi siempre tenemos la opcion de en cabina mostrar resultados»

  Un HTML abierto desde disco no puede escribir en el repo por sí solo, así que la base es un botón
  de copiar (como ya hace `cantu-lessons`), un fichero descargado a la carpeta del proyecto para
  veredictos largos, y la cabina siempre.
- **El formato de reporte actual de la consola se CONGELA, no se borra**, hasta que el contrato
  nuevo esté probado.

**Ejecución:** el run «Each thread's HTML report: where it lives, how the console links it, how the
verdict comes back — the contract», con `cantu-lessons` como piloto. **Ese run también le da una
puerta propia al lector modal de documentos**, que hoy sólo se abre desde la vista de reporte que se
congela.

**Lo que esta decisión NO hace:** no escribe en el repo de ningún hilo; cada uno adopta la
convención en el suyo.

**Criterio de borrado:** se elimina si el piloto demuestra que un formato común de reporte sirve
mejor que los HTML por hilo, y el operador lo decide.

## D-077 — LA PAUTA LA MARCAN LAS LECCIONES, NO CANTU STUDIO

**Fecha:** 2026-10-11, 20:06 CDMX. **Origen:** hilo LECCIONES. **Afecta a:** `cantu-lessons` y `cantu-studio`.
**Verbatim:** `cantu-lessons/docs/veredictos/2026-10-11-la-pauta-la-marcan-las-lecciones.md` y
`cantu-lessons/docs/veredictos/2026-10-11-componente-bloque-html-o-ajuste-y-el-conteo-por-area.md`.

> «la pauta la marcan las lecciones no el studio»
> «para el alumno es imperceptible si hiciste el html manual o si use cantu studio»

### La regla

- **Ninguna lección espera a Cantu Studio.** Se usa siempre su compilador; su editor, cuando ayude. El borrador
  existe siempre detrás.
- **Si un componente limita el diseño, va un «Bloque HTML»** que sigue
  `context/cantu-studio/REGLA-DEL-BLOQUE-HTML-PALETA-Y-TAMANO.md`. Aprobado por el operador, es una forma terminada.
- **Si el componente existe pero le falta un ajuste,** la cabina de Lecciones pregunta al operador si se pide, y
  mientras tanto va el «Bloque HTML».
- **Studio sigue trabajando en paralelo, en su hilo, con las peticiones de Lecciones.** Nadie espera su respuesta.
  Cuándo un bloque se vuelve componente: la regla del tres, o cuando el operador lo pide.
- **Conteo de «Bloque HTML» al final de cada área**, acumulado con las anteriores.

**Lo que esta decisión NO hace:** no cambia la cola de Studio ni sus reglas internas; no vuelve obsoleto a Studio.

**Criterio de borrado:** cuando las lecciones de la PAA estén completas y Studio pase a ser la herramienta principal
de edición, y el operador lo decida.

## D-078 — EL EDITOR DE CANTU STUDIO NO SE ARCHIVA: SE TERMINA DESPUÉS DE LA PAA, PARA QUE EDITEN MAESTROS

**Fecha:** 2026-10-11, 20:29 CDMX. **Origen:** hilo LECCIONES. **Afecta a:** `cantu-studio` y `cantu-lessons`.
**Verbatim:** `cantu-lessons/docs/veredictos/2026-10-11-el-editor-de-studio-se-termina-despues-de-la-paa.md`.
**Completa D-077.**

> «me surgio la duda de si se volvio obsoleto para siempre o si en un futuro valdra la pena tenerlo»
> «a un futuro si seria ideal poner maestros a trabajar en el material ya sea crearlo de cero o crear bocetos con
> claude y que sean revisados y editados por maestros»

### La regla

- **El compilador** de Studio se usa siempre y no está en duda. **La duda era el editor.**
- **El editor no se archiva.** Su propósito nuevo: que maestros revisen y editen material, propio o borradores de
  Claude, en los cursos que siguen a la PAA (EXANI II, más exámenes, más cursos académicos).
- **Mientras dure la PAA,** Studio no hace componentes nuevos por iniciativa propia. Solo: lo que pidan las lecciones
  (D-077) y lo que haga el editor **seguro para otra persona** (abrir varias lecciones sin que se pisen, errores que
  nombran el campo).
- **Entre la PAA y el EXANI II:** el pulido grande del editor, con la PAA terminada como banco de pruebas. La meta:
  abrir varias lecciones; editar texto, fórmula y color sin romper nada; ver lo que se publica; deshacer o volver a una
  versión.
- **Terminado = un maestro que nunca lo vio corrige una lección de la PAA sin ayuda y sin romperla.**
- **Capacitaciones empresariales:** nada todavía.

**Lo que esta decisión NO hace:** no reordena la cola actual de Studio; le dice qué entra a ella hasta que termine la
PAA.

**Criterio de borrado:** si el operador deja el plan de que editen maestros, el editor se archiva y esta decisión se
retira.

## D-079 — CANTU STUDIO SE PAUSA MIENTRAS LECCIONES TERMINA EL MATERIAL DEL PAA

**Fecha:** 2026-10-19. **Origen:** hilo CANTU-STUDIO. **Afecta a:** `cantu-studio` y `cantu-lessons`.
**Verbatim:** `aiw-console/context/cantu-studio/records/DECISION-2026-10-19-PAUSA-DE-CANTU-STUDIO-HASTA-TERMINAR-EL-PAA.md`.
**Completa D-077 y D-078.**

> «quiero darle pausa a cantu studio en lo que termino de desarrollar cantu lessons […] antes de pausar temporalmente
> este proyecto quiero acbar los pendientes urgentes y digamos dejarlo en un estado estable»

### La regla

- **Antes de pausar:** la suite queda en verde (un run para la roja H-1) y el relevo del hilo se reescribe.
- **Durante la pausa, Studio no abre trabajo nuevo.** Lo nuevo que pida Lecciones se resuelve con un **Bloque HTML**
  y su petición se anota en `PETICIONES-DE-LECCIONES.md` como «para después de la pausa».
- **Solo se atiende un fallo que rompa una lección ya publicada.**
- **El Moodle real usa MathJax 3.2.2** (medido el 2026-10-19): `\textcolor` no está en riesgo.

**Lo que esta decisión NO hace:** no retira nada del roadmap; los runs del archivo O8 siguen ahí.

**Criterio de borrado:** se retira cuando Lecciones termine el material del PAA y el operador reabra Studio.

**Precisión del operador, 2026-10-20** (literal en el mismo record): la pausa dura hasta que Lecciones termine el
temario. Durante la pausa **Lecciones mantiene sus peticiones al día** en sus `docs/PARA-CANTU-STUDIO-*.md` (las
nuevas, y marcando las que ya no hagan falta); **la cabina de Studio las reconcilia en `PETICIONES-DE-LECCIONES.md` al
reanudar**, no durante la pausa.

---

## D-080 — LA CLASE DE TRABAJO ENTRA A LA CLASIFICACIÓN; LA RELACIÓN ENTRE RUNS SE DERIVA, NO SE ALMACENA

**Fecha:** 2026-10-19 · **Proyecto:** transversal (la doctrina y el motor sirven a los cinco
proyectos y a `phd-p2-experiment`) · **Origen:** hilo `aiw-console`, cierre del `#68`.

Decidido por **Christopher Valdez Cantu** el **2026-10-19**, en dos actos guardados verbatim:

- la parada de análisis del `#68`, en
  `context/aiw-console/records/ENCUADRE-PARADA-68-2026-10-19.md` — «vamos con tus recomendaciones»
  sobre las cuatro decisiones A–D;
- el veredicto del run, en `context/aiw-console/records/VEREDICTO-68-QA-2026-10-19.md` — «pass»
  sobre la doctrina escrita y el piloto.

### La regla

- **(A) La clase de trabajo es un campo nuevo, opcional:** `work_class`, con vocabulario cerrado y
  común a todos los proyectos: `FUNCTIONALITY` · `DOCUMENTATION` · `RESEARCH` · `UX_DESIGN` ·
  `CONTENT`. El motor rechaza cualquier otro valor nombrándolo.
- **(B) La relación entre runs NO es un campo: se deriva.** Cadena → `depends_on`. Misma superficie,
  en serie → mismo carril declarado (D-051). Independiente, en paralelo → carriles distintos o sin
  aristas. Y una regla que nunca se había escrito: **dos runs del mismo carril no corren a la vez.**
- **(C) Un run que mezcla clases lleva la que decide cómo se va a revisar.**
- **(D) El proyecto abre o cierra la puerta a AIW; dentro de un proyecto abierto deciden la clase, el
  `correctness_model` y la relación.** Enmienda CLASIFICACIÓN §4, que declaraba la delegabilidad
  sólo por proyecto.
- **Escribir sólo la clase no mueve `classified_at`.**

**Dos puntos que vienen de la sesión del taller y no de la cabina** —`UX_DESIGN` en vez de `DESIGN`,
y que la clase no mueva la marca—: el taller dice haberlos recibido del operador; esas palabras **no
están en disco**. Lo que está es la doctrina que los escribe (CLASIFICACIÓN §9, §9.3) y el «pass» del
operador sobre ella. Se declara como lectura de la cabina.

**Doctrina:** `context/CLASIFICACION-DE-RUNS.md` §4 (enmienda), §7 (nota), §9–§12. **Motor:**
`tools/roadmap/roadmap-core.mjs` y `tools/classification/classification.mjs`, en `9d8a935`.

**Lo que esta decisión NO hace:** no clasifica los runs de ningún otro proyecto; cada hilo lo hace en
el suyo. No hace que el kernel de AIW obedezca la regla del carril: eso es del hilo `aiw`. **El motor
local de `cantu-studio` rechaza la clave** mientras su hilo no la tolere (CLASIFICACIÓN §9.6).

**Criterio de borrado:** se elimina si el piloto en otros proyectos demuestra que cinco clases no
alcanzan, o si la relación necesita guardarse como dato porque derivarla no basta.

---

## D-081 — LA MUDANZA A LA PC: GIT ES LA FUENTE DE VERDAD, `_SCRATCH` ES DESECHABLE, Y LA CABINA DE LECCIONES PASA A CLAUDE CODE

**Fecha:** 2026-10-28 · **Proyecto:** transversal (todos los hilos y las dos computadoras) · **Origen:** hilo
`cantu-lessons`, durante la mudanza de la laptop a la PC.

Decidido por **Christopher Valdez Cantu** el **2026-10-28**, en mensajes guardados verbatim en
`projects/cantu-lessons/docs/veredictos/2026-10-16-lectura-de-las-seis-lecciones-web.md` (secciones del 2026-10-28):
«porque no A? (…) mantiene sincronizadas ambas computadoras»; «si se ira dieta chris»; «necesito pasar todas estas
instrucciones y registros a algun repo para que siempre esten sincronziadas ambas computadoras»; «estoy deacuerdo que sea
aiw console»; «tenemos que mudar todo lo que siga vigente de sractch»; «necesito tambien avisarle de esto a los otros
hilos».

### La regla

- **Git es la fuente de verdad entre las dos computadoras.** Se cambia de computadora con push en una y pull en la otra;
  se trabaja en una a la vez.
- **`_scratch` y `_backups` son desechables.** Lo que hace falta para seguir —informes, moldes, sondas, herramientas de la
  cabina— vive en un repo. Se copia, no se mueve; borrar de `_scratch` es solo con la palabra del operador.
- **La configuración de las cabinas vive en `context/cabinas/`:** `REGLAS-DE-CABINA.md`, copia verbatim de las
  instrucciones del Project, una para todas; y una carpeta por hilo que se mude a Claude Code.
- **La cabina de LECCIONES pasa a Claude Code** en la PC, como piloto (`context/cabinas/lecciones/CLAUDE.md`). En Claude
  Code la cabina hace commit **y push**. Los demás hilos siguen en Cowork hasta el veredicto del piloto.
- **Lo que el operador revisa a distancia** va en un repo propio del hilo (LECCIONES: `projects/cantu-revisiones`).
- **Cada hilo, al reabrirse, revisa su parte de `_scratch`** y pasa a su repo lo vigente:
  `context/cabinas/MUDANZA-2026-10-28.md`.

**Lo que esta decisión NO hace:** no muda a Claude Code a ningún otro hilo; no mueve nada del `_scratch` de otros hilos
(cada uno lo hace en su repo); no toca `Acervo` ni `PHD`, que no tienen relevo aquí.

**Criterio de borrado:** se revisa con el veredicto del piloto de LECCIONES (si Claude Code no sirve como cabina, el punto
de la cabina se deshace; lo de git y `_scratch` se queda).

### Enmienda (2026-10-28, la misma noche, en la PC)

Con la palabra del operador («Sí, las cinco», guardada en el mismo veredicto de `cantu-lessons`), después de medir en la
PC que la copia de la laptop no llegó completa: faltaban 10 499 ficheros, y ninguno estaba en git.

- **Lo que por regla no entra a git se copia a mano y se verifica con el manifiesto.** Son las fuentes de terceros (como
  `cantu-lessons/fuentes/`) y los datos (como `phd-p2-experiment/data/`). Push y pull no los llevan. El manifiesto
  y su `comparar` son los de la mudanza (`_scratch/cabina/mudanza/mudanza.mjs`).

### Segunda enmienda (2026-10-29: varias cabinas en Claude Code a la vez)

Con la palabra del operador, en la cabina de LECCIONES:

> Sí, enmienda

La cabina de LECCIONES lo midió antes de commitear, el 2026-10-29 entre las 10:33 y las 10:34. En `aiw-console` había
ficheros preparados por otra cabina y dos commits de otros hilos sin publicar.

- **Las cabinas que corren en Claude Code en la PC comparten el checkout de `aiw-console`**, y con él el índice y la
  rama:
  - un `git commit` sin ruta se lleva todo lo preparado, aunque lo haya preparado otro hilo;
  - un `git push` publica todos los commits locales, también los de otros.
- **En `aiw-console`, el commit va siempre con ruta:** `git commit -m "…" -- <ruta> [<ruta>…]`. Así entran solo esas
  rutas, aunque haya otras preparadas. Antes, `git diff --cached --name-only`, para ver si alguien dejó algo preparado.
- **Antes del push, `git log origin/main..HEAD`.** Si hay commits de otro hilo sin publicar, no se empuja: se espera a
  que su hilo los publique, o se le dice al operador.
- **Lo mismo vale en cualquier repo** donde trabaje más de una cabina a la vez.

---

## D-082 — EL CIERRE DE TODO MENSAJE: «QUÉ NECESITO DE TI» Y «QUÉ PROCEDE», CON «⏳ EN ESPERA DE …» CUANDO SE ESPERA

**Fecha:** 2026-10-29 · **Proyecto:** transversal (todas las cabinas) · **Origen:** hilo `cantu-lessons`.

Decidido por **Christopher Valdez Cantu** el **2026-10-29**, en la cabina de LECCIONES. Sus palabras, verbatim:

> siempre que acabes un mensaje termina con que necesitas de mi y que procede
> y de preferencia si estamos en espera usa un icono o algo facil de ver como
>
> osea cerrar con algo como
>
> Que necesito de ti
>
> que procede
>
> Y si en que procede estamos en espera
>
> pones un icono llamativo de y pones "EN ESPERA de ....

> dame un mensaje para los otros hilos explicandoles el formato de que necesito de ti y que procede siempre que acaben un mensaje y exspecifica que lo anoten en donde corresponda para que no se les olvide en proximas sesiones

El mismo día, el operador pegó en cada hilo el mensaje «Formato de cierre: vale desde hoy, en todos los hilos», y
aprobó registrarlo aquí:

> Sí, D-082

### La regla

- **Todo mensaje de una cabina al operador termina con dos bloques, en este orden.** No solo al cerrar la sesión:
  - **Qué necesito de ti:** lo que le toca hacer o decidir al operador, cada cosa con su recomendación. Si no hay nada,
    «Nada por ahora».
  - **Qué procede:** lo siguiente, y quién lo hace (la cabina, un taller o el operador).
- **Si lo siguiente es esperar algo** (un taller, una compilación, un push, la respuesta del operador), va una línea
  que se vea de lejos: **⏳ EN ESPERA de** <qué>, y quién lo tiene.
- **La tabla de lo medido, con la hora,** va antes de esos dos bloques cuando hubo mediciones.
- **Cada hilo lo anota en su relevo** (`context/handoffs/<hilo>.md`) y, si corre en Claude Code, también en su
  `CLAUDE.md` o en su memoria.
- **Afina el «Cierre de cada respuesta» de `context/cabinas/REGLAS-DE-CABINA.md` y manda donde choque.** Esa copia es
  verbatim de las instrucciones del Project: se pone al día cuando el operador cambie el Project.

**Lo que esta decisión NO hace:** no cambia el mensaje final de los talleres, que lo fija `TALLER-COMUN` de cada
proyecto (en LECCIONES, tres líneas y la ruta del informe). Tampoco edita `REGLAS-DE-CABINA.md`.

**Criterio de borrado:** se elimina si el operador cambia el formato de cierre. Se revisa si un hilo mide que el cierre
fijo le estorba.

## D-083 — EL HILO LECCIONES YA NO TRABAJA CON RUNS: SU TABLERO ES LA PLATAFORMA DE REVISIÓN

**Fecha:** 2026-10-30 · **Proyecto:** `cantu-lessons` (solo el hilo LECCIONES) · **Origen:** hilo `cantu-lessons`.

Decidido por **Christopher Valdez Cantu** el **2026-10-30**, en la cabina de LECCIONES. Sus palabras, verbatim:

> Este mensaje:
>
> Este encargo no tiene run
>
> eso pasa porque la consola manejamos run por leccion, pero claramente  no esta funcionnado en nuestro nuevo flujo de trabajo
> Que recomiendaS?
>
> yo diria que con la interfaz que estamos diseñando para revisar lecciones no tiene caso, tener la consola de features eso funciona mas para flujos de trabajo de codigo mas tradicionales como cantu studio
> Aqui sirve mas la nueva consola que hicimos para el indice de lecciones con sus estados, etc
>
> entonces... como actualizamos el contexto para que no tengas que analizar y poner No hay run
> no solo una nueva regla sino actualizar el contexto para no tener ruido de ese tema que opinas ?

La cabina propuso esta decisión, solo para LECCIONES, y que se pusiera al día el contexto. El operador contestó:

> Sí, así

### La regla

- **El hilo LECCIONES no abre, no cierra ni sigue runs**, y no usa la consola de *features* de `aiw-console`. Las reglas
  de runs de `context/cabinas/REGLAS-DE-CABINA.md` no le aplican:
  - la primera línea con el run («Estamos trabajando en `#N`…» o «este encargo no tiene run»);
  - el ciclo de un run, el parte de consola y el motor de roadmap.
- **Su tablero es la plataforma de revisión** (RW-62 a RW-66), que muestra por lección:
  - el estado (`cantu-lessons/lecciones/estados.json`);
  - lo que está en curso y las decisiones pendientes (`lecciones/tablero.json`);
  - los votos y las galerías (`cantu-revisiones`).

  El trabajo se encarga por **tickets RW** (`docs/encargos/REVISION-WEB-TICKETS.md`), que lanza la cabina como sesiones
  de la app.
- **`cantu-lessons/roadmap/roadmap.json` queda congelado como historia:** ni se borra ni se vuelve a tocar.
- **Sigue igual:** el cierre de cada mensaje (D-082) y todo lo demás de las reglas comunes.
- **Se aplica en:**
  - el contrato de la cabina, `context/cabinas/lecciones/CLAUDE.md`, que manda sobre las reglas donde chocan;
  - el relevo `context/handoffs/cantu-lessons.md`;
  - la memoria de Claude Code de la cabina.

**Lo que esta decisión NO hace:** no cambia `REGLAS-DE-CABINA.md` ni los runs de los demás hilos (cantu-studio, CQL,
phd-p2, aiw-console), que siguen trabajando con ellos.

**Criterio de borrado:** se revisa si el hilo LECCIONES vuelve a necesitar la consola (por ejemplo, si una parte de su
trabajo pasa a ser código con roadmap).

## D-084 — SIN SERVIDOR 24/7: LA PC SIGUE COMO MÁQUINA DE TRABAJO Y SE TRABAJA A DISTANCIA COMO HOY

**Fecha:** 2026-10-31 · **Proyecto:** todo el espacio de trabajo (todas las cabinas) · **Origen:** hilo `cantu-lessons`,
ticket RW-72.

Decidido por **Christopher Valdez Cantu** el **2026-10-31**, en la cabina de LECCIONES. La pregunta, verbatim:

> Otra duda que quiero abordar que tan complicado es habilitar un servidor 24/7.
>
> Osea en vez de usar mi computadora como servidor y luego mi laptop remoto usar tanto mi PC y laptop remoto y un
> servidor donde tenga todo instalado y no deje de operar 24/7 ?
>
> Es una duda abre un ticket aparte para esta duda

La cabina la encargó a RW-72, una investigación que no instaló ni compró nada. Su informe
(`cantu-lessons/docs/informes/RW-72.md`) recomendaba, antes que contratar un servidor, que la PC trabajara como uno: no
apagarla, un no-break, que arrancara sola al volver la luz y el modo servidor de Remote Control. La cabina preguntó si
se arrancaba ese piloto. El operador contestó:

> seguimos con el metodo de trabajo actual con la pc como trabajo local y trabajando remotanete es lo que nos ha jalado
> mejor

### La regla

- **No se monta un servidor 24/7:** ni en la nube, ni un mini PC, ni el piloto de RW-72.
- **La PC sigue siendo la máquina de trabajo** (D-081): ahí corren las cabinas, sus talleres, las compilaciones y la
  galería. Desde fuera se trabaja por Remote Control, y la laptop revisa con la galería y git, como hoy.
- **Donde Remote Control no deja abrir una sesión,** la cabina sigue como hoy: el operador escribe desde la app de
  escritorio o dice «hazlo aquí», y el ticket corre como agente de fondo de la cabina.
- **El informe de RW-72 queda como referencia:** el inventario de la PC, los costos con su fuente y lo que ata a Windows.

**Lo que esta decisión NO hace:** no cambia ninguna regla de cabina ni la forma de trabajar de ningún hilo. Cuándo se
apaga la PC y cómo se respaldan los datos fuera de git siguen siendo cosa del operador.

**Criterio de borrado:** se reabre si la PC deja de bastar (por ejemplo, si los apagones paran el trabajo), o antes del
fin de los parches de Windows 10 (ESU), el 2027-10-12 según Microsoft. Se parte del informe de RW-72.

## D-085 — PHD-P2: UNA SOLA CABINA PARA EL TUTOR Y EL PAPER 2, CON DOS CARRILES ANIDADOS QUE APLICAN

**Fecha:** 2026-11-09 · **Proyecto:** `phd-p2-experiment` y `PHD/Paper 2` · **Origen:** cabina de
`phd-p2-experiment` (Claude Code, en la PC), durante la revisión humana tras O6.

Decidido por **Christopher Valdez Cantu** el **2026-11-09**, en la cabina de `phd-p2-experiment`. La petición, verbatim
(las dos primeras, del registro de la conversación, donde « / » marca un salto de línea):

> atnes de seguir quisiera reorganizar este proyecto / te expllico, me gustaria en vez de tener una sesion para el
> tutor unicamente que esta sesion sea para el tutor y el paper que estan conectadas y tener una sesion anidada a esta,
> una para el tutor y otra para el paper / porque quiero analizar varias cosas del tutor pero afectan el diseño del
> paper / Entonces quiero tener esa conversacion en la cabina general y luego aplicar los cambios tanto al paper como al
> tutur / que opinas? tienes el contexto necesario? que necesitas?

> carril del paper debe trabajar con la carpeta \AIW_Workspace\PHD\Paper 2 que ahi es donde estoy redactando el paper

> pero no quiero tomar desiciones y luego que se contradigan por eso necesit oque leas el manuscrito del paper actual y
> sobre eso emepzar a tomar desiciones en cabina y poder pedir recomendaciones y analizar si la desiciones es la
> correcta
>
> pero eso es sobre el paper y el tutor a la vez
> por eso quiero una conversacion anidada para el paepr y otra para el tutor
> Y en cabina general (esta) tomar esas desiciones que opinas ?

La cabina propuso la organización de abajo. La respuesta:

> estoy deacuerod con la organizacion
> no he trabajdo el paper despues del 20 de oct me enfoque en el tutor

El acta del lado del código es `phd-p2-experiment/docs/verdicts/2026-11-09-three-lanes-and-generic-trace.md` §1.

### La regla

- **La cabina de `phd-p2-experiment` es la cabina general del tutor y del Paper 2.** Las decisiones de los dos se toman
  ahí, con el operador. Cada una llega con:
  - lo que dicen el manuscrito, la ESPEC, las vigentes del paper y el código;
  - las opciones y una recomendación;
  - lo que contradiría.

  Decide el operador; la cabina apunta sus palabras.
- **Un solo registro de decisiones:** la tabla de vigentes del paper (`PHD/Paper 2/00_HANDOFFS/HANDOFF_P2.md` §1, con
  su §4 de retiradas). `ESPEC_TUTOR_P2.md` deriva de ella, y el tutor no lleva un segundo registro.
- **Carril del tutor:** los talleres de los runs del roadmap de `phd-p2-experiment`, como hasta ahora. Aplican; cuando
  algo no funciona, vuelven a la cabina.
- **Carril del paper:** una sesión anidada que lanza la cabina en `AIW_Workspace\PHD\Paper 2`. Trabaja bajo el
  `REGLAS.md` de esa carpeta:
  - respaldo, compilación, revisión de seis-gramas, y página y línea de cada cambio;
  - al cerrar, el handoff y el commit de `PHD`;
  - el push de `PHD` es del operador.

  Aplica las decisiones que la cabina le pasa con las palabras del operador; no las toma.
- **La cabina no escribe en `PHD`**, salvo `DESDE_DEV.md`, como antes; lo demás de la carpeta del paper lo escribe el
  carril del paper. Para los talleres del tutor, la carpeta del paper sigue siendo de solo lectura.

**Lo que esta decisión NO hace:**
- no cambia la pausa de revisión tras O6: ningún run de O7 sin la revisión del operador;
- no cambia las reglas de los talleres (`AGENTS.md`);
- no toca las otras cabinas.

La tabla V-hilos del paper (dos hilos, 2026-10-19), que esto cambia, la actualiza el carril del paper.

**Criterio de borrado:** se reabre si los dos carriles se contradicen en la práctica, o si el operador vuelve a un hilo
por proyecto.

## D-086 — MÉTODO CANTÚ: UN COORDINADOR PARA TODO, CON CABINAS ANIDADAS DONDE HAY FLUJO Y TALLERES SUELTOS DONDE NO

**Fecha:** 2026-11-24 · **Proyecto:** Método Cantú (`cantu-lessons`, `cantu-revisiones`, `cantu-quizzes-latex`,
`metodo-cantu-dashboard`, `metodo-cantu-landing`, `cantu-studio`) · **Origen:** el coordinador de Método Cantú (Claude
Code, en la PC).

Decidido por **Christopher Valdez Cantu** el **2026-11-24**, en la sesión del coordinador. Sus palabras, tal cual:

> esos proyectos que dice que lo lleva su cabina lo que quiero justamente es traerlo aqui todo
> ya que todo se conecta
> los quizes, las lecciones, las revisiones el dashboard, el studio
>
> que opinas?  que se ocupa para esto?

> que tal si las cabinas son sesiones anidadas a esta? que opinas? lo recomiendas?

El coordinador recomendó el modelo mixto de abajo. La respuesta:

> Sí, escríbelo

### La regla

- **El coordinador lleva Método Cantú entero** y se queda delgado: reparte, junta lo que cruza áreas, integra lo de sus
  talleres y le pregunta al operador. El oficio de cada área vive en sus ficheros y en su cabina.
- **Cabina anidada al coordinador** (`start_session`, «fresh», sin worktree, Opus alto, nunca Fable): **LECCIONES y
  revisiones**, y **DASHBOARD** en cuanto se publique la v33. Lanza sus propios talleres, integra y publica su área, y
  avisa al coordinador solo al cerrar algo.
- **Sin cabina, con talleres del coordinador:** **Quizzes** y **LANDING**.
- **Studio:** nada mientras siga en pausa (D-079).
- **El tope de tres a la vez es global**, sumando cabinas y talleres. **El contrato sigue siendo un fichero.**
- **El paso es por etapas**, con el cierre de `context/metodo-cantu/CIERRE-DE-CABINA.md`. Ninguna cabina suelta se
  archiva sin el sí del operador.

El detalle es `context/metodo-cantu/PROYECTO.md` §3.1, §5 y §6 (v1).

**Lo que esta decisión NO hace:**
- no saca a Studio de la pausa (D-079);
- no toca `phd-p2-experiment`, `PHD`, `Resuelve-Esparza` ni `aiw`;
- no aprueba el `git worktree prune` de `cantu-lessons` ni de `cantu-revisiones`, que sigue esperando su sí.

**Criterio de borrado:** se reabre si el coordinador se vuelve el cuello de botella, si los avisos de las cabinas gastan
más de lo que ahorran, o al migrar a un Project de la nube, donde las sesiones anidadas de la PC no se mudan.

## D-087 — MÉTODO CANTÚ: LAS DOS CUENTAS A LA VEZ, CADA UNA EN SUS REPOS (ENMIENDA A D-086)

**Fecha:** 2026-11-24 · **Proyecto:** Método Cantú · **Origen:** un hilo del Project «Metodo_Cantu» en la nube (cuentapato),
con la revisión del coordinador de PC-Chris (cuentachris). **Estado: propuesta, en el PR 1 de `aiw-console`. Vale cuando el
operador la apruebe.**

Lo pidió Pato el 2026-11-24. Sus palabras, tal cual:

> necesitamos una estrategia de trabajo para tener proyecto Metodo cantu en ambas cuentas
> […] pero lo mas importante es trabajar en repos diferentes por cuenta
> Es decir si a ti te delego la galeria de cantu revisiones
> que la otra cuenta no trabaje en eso simultaneamente

> tu encargate de la revision de lecciones
> y landing page
> el dashboard se lo dejamos a la otra cuenta

cuentachris, al revisar el PR: «DE ACUERDO con el reparto», con cuatro objeciones que el PR ya incorpora. Chris, citado por
cuentachris: «cada una decide sobre aparatos disponibles».

### La regla

- **Las dos cuentas trabajan a la vez, cada una en sus repos.** Reemplaza la regla de que nunca trabajaban a la vez.
- **El registro es `context/metodo-cantu/ASIGNACIONES.md`:** cuentapato lleva LECCIONES y revisiones (`cantu-lessons`,
  `cantu-revisiones`) y LANDING; `cantu-quizzes-latex` también, desde las 15:37 UTC (Chris: *«si no es tan pesado entonces si
  mandaselo a la cuenta Pato»*); cuentachris lleva DASHBOARD; `cantu-studio` y el código de la consola, libres. Ahí están tomar y soltar, las dependencias entre repos y lo que espera el sí de Chris.
- **Las cuentas se avisan por el buzón,** `context/metodo-cantu/mensajes/`.
- **En la máquina no hay rebase** en `aiw-console`: `fetch` y `pull --ff-only` solo si el árbol está limpio y va detrás; si no,
  se para.
- **Enmienda a D-086:** el coordinador de la PC lleva solo las áreas de cuentachris. LECCIONES y LANDING pasan a hilos fijos de
  cuentapato, después del cierre de sus cabinas sueltas en PC-Chris, que incluye pasar a ficheros las reglas que solo están en la
  memoria de PC-Chris. El detalle es `PROYECTO.md` §3.1, §3.2, §5 y §6 (v2).

**Lo que contestó Chris** (~09:20 en Monterrey, copiado por cuentachris en el buzón): los cambios al registro los aprueba él en
la sesión que suelta o toma; el tope de tres es por cuenta; la nube sube directo a `main` solo avisos nuevos del buzón y su línea
del registro; los repos de una cuenta sin tokens esperan, y cada cuenta deja su relevo al día al 95 %.

**Lo que esta decisión NO hace:** no saca a Studio de la pausa (D-079) y no aprueba el `git worktree prune`.

**Criterio de borrado:** se reabre si dos cuentas chocan en un mismo repo, si el buzón no se lee, o si una cuenta deja de existir.

## D-088 — MÉTODO CANTÚ: LAS LÍNEAS DE TRABAJO Y SUS ESTADOS EN UN SOLO REGISTRO

**Fecha:** 2026-11-26 · **Proyecto:** Método Cantú · **Origen:** un hilo del Project «Metodo_Cantu» de cuentachris. **Estado:
propuesta, en PR. Vale cuando Chris la apruebe.**

Lo pidió Chris el 2026-11-26: *«hay que pulir el sistema de estados para que jale al 100»*.

### La regla

- **`context/metodo-cantu/LINEAS.md` es la única fuente** de qué líneas hay (letra y nombre), qué cuenta lleva cada una y en qué
  estado está: activa, pausada, archivada o libre (en traspaso), con «Regresa a» para los préstamos.
- **La cuenta se escribe fija** (`cuentachris`, `cuentapato`); «Aquí» y «la otra cuenta» los arma cada lector con
  `node context/metodo-cantu/lineas.mjs --cuenta <la suya>`.
- **No contradice a `ASIGNACIONES.md`:** una línea activa tiene sus repos activos con su cuenta; dos cuentas nunca tienen activas
  líneas que comparten repo; un cambio que toca a los dos registros va en un solo commit, revisado con `lineas.mjs --revisar`.
- **Las instrucciones de cada Project** guardan el formato del cierre, pero la lista de líneas la leen de este fichero.

**Lo que esta decisión NO hace:** no cambia quién tiene ningún repo, ni saca a Studio de la pausa (D-079).

**Criterio de borrado:** se reabre si el cierre de una cuenta vuelve a mostrar un estado que no está en `LINEAS.md`.

## D-089 — MÉTODO CANTÚ: LA GALERÍA DE CLAUDE ES LA ÚNICA PARA VOTAR Y APROBAR LAS LECCIONES DE MATE

**Fecha:** 2026-11-28 · **Proyecto:** Método Cantú · **Línea:** B, Lecciones mate · **Origen:** el hilo «Arreglar el flujo de
votación de la galería» de cuentachris. **Estado: decidida por Chris.**

Chris, después del diagnóstico y del análisis de las dos galerías (`cantu-revisiones/prototipos/galeria-artefacto/galeria/DIAGNOSTICO-FLUJO-2026-11-28.md`):
*«entonces todo indica que la galeria de claude es la mejor opcion / procede con la galeria y probar el primer boton, pero no
lo hagas aqui […] si quiero ir con tu recomendacion»*.

### La regla

- **El artefacto de la galería de mate es la única galería donde se vota y se aprueba.** La galería de la PC
  (`cantu-revisiones/servidor/`) deja de pedir votos y queda como fuente de las páginas compiladas.
- **Lo primero es probar el botón** que, al mandar feedback, arranca el arreglo sin que Chris avise (capacidad `mcp`,
  conector «Claude Code Remote», `fire_trigger`, con una vuelta cada hora de respaldo).
- **Lo construye cuentapato** (trabajo pesado en PowerShell); cuentachris supervisa. El encargo:
  `cantu-revisiones/prototipos/galeria-artefacto/galeria/ENCARGO-BOTON-ARREGLO.md`.
- **El candado** (`cantu-revisiones/servidor/candado.mjs`, PR 33) tiene que estar en verde antes de fusionar cada paso.

**Lo que esta decisión NO hace:** no cambia el estado de ninguna línea en `LINEAS.md` (Chris va a repartir las líneas entre
las dos cuentas aparte), ni decide los cinco estados, la aprobación de Meche o las correcciones sin voto, que siguen
pendientes de Chris.

**Criterio de borrado:** se reabre si la prueba del botón muestra que una página no puede arrancar la tarea y la vuelta de cada
hora no basta.
