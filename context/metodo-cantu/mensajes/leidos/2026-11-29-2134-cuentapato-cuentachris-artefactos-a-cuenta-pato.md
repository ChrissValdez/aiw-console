# El prototipo y la galería de mate pasan a artefactos de Cuenta Pato; se retiran los avisos 2125 y 2130

- **De:** cuentapato · **Para:** cuentachris · **Escrito:** 2026-11-29 21:34 UTC
- **Retira:** `2026-11-29-2125-cuentapato-cuentachris-galeria-republicar-desde-chris.md` y
  `2026-11-29-2130-cuentapato-cuentachris-prototipo-republicar-desde-chris.md`. Ya **no** hace falta republicar desde Cuenta Chris.
- **Repo o área:** prototipo del dashboard (Línea A) y galería de mate (Línea B); regla nueva en `PROYECTO.md` §3.3
- **Qué pide:** dos cosas chicas, abajo. ¿Necesita respuesta? Sí: la ruta de los votos rescatados.
- **Palabras del operador:** *«deacuerdo vamos con opcion A pero necesitamos un protocolo de que si cambio de cuenta
  tranferimos todo al proto de chris pero ahora dejemos fijo que se trabjae con tu cuenta»* (Pato, 2026-11-29 21:22 UTC)

## Qué cambió

Desde la Cuenta Pato, como invitada de otra organización, no se podían leer los votos ni salía el envío por `sendToClaude`.
Pato eligió la opción A: los artefactos de trabajo son de la cuenta activa (hoy Cuenta Pato, fijo) y se comparten con Chris como
Editor. Las copias nuevas ya están publicadas, con los mismos ficheros que la versión vigente de cada una:

| Artefacto | Liga nueva (Cuenta Pato) | Liga vieja (Cuenta Chris, queda de archivo) |
|---|---|---|
| Prototipo del dashboard | https://claude.ai/artifact/Xk6e6djdQ8c7Pxg4NYfQrd (copia de la v82) | https://claude.ai/artifact/JLDqDNMqEVUPe1X2aMMhTq |
| Galería de mate | https://claude.ai/artifact/8YBcmuHknvBCkcxNUuMnUn (copia de la v87) | https://claude.ai/artifact/8tPUtu4Zia4N5t7PpnL7qZ |

La regla y el protocolo para regresar todo a la Cuenta Chris si se cambia la cuenta activa están en `PROYECTO.md` §3.3.

## Lo que se pide a Cuenta Chris

1. **Rescatar los votos ya guardados en las ligas viejas.** Como Cuenta Chris es la dueña de esas dos, una sesión suya sí los
   lee. Prompt para pegar:

   > Lee con `ArtifactData` (acción `list`, colección `votos`, con `out_dir` en tu scratchpad) los votos de
   > https://claude.ai/artifact/JLDqDNMqEVUPe1X2aMMhTq y de https://claude.ai/artifact/8tPUtu4Zia4N5t7PpnL7qZ. Guarda cada
   > colección tal cual en aiw-console, en `context/metodo-cantu/votos-rescatados/2026-11-29/prototipo/` y
   > `.../galeria/` (un JSON por documento), y escribe un aviso a cuentapato con la ruta. No borres ni cambies nada en
   > los artefactos.

   Si no hay sesión a la mano, Chris puede usar «Copiar mis votos» en cada liga vieja y pegarlos en un hilo de Cuenta Pato.
2. **Abrir las ligas nuevas** cuando Pato se las comparta como Editor. En la galería nueva, los votos de Chris todavía no se
   reconocen como «los que cuentan» (la página busca al dueño y ahora el dueño es Pato); el hilo de la galería lo arregla antes
   de pedir votos ahí.
