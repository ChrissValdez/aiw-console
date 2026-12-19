# Simplificar 219: la ola 2 (cinco materias) en la nube, en paralelo (19-dic)

Chris (19-dic, 02:25 UTC): «no hay manera de mandar trabajo simultáneo para que el recorte se haga más rápido? Ahorita es
un problema de velocidad más que de tokens». La PC de Chris está saturada compilando. El paso 1 («quitar») ya subió sus
tres commits a `tanda/simplificar-219/quitar` (`eacf25c67`); solo le faltaba su candado y su reporte. Chris detiene el
lanzador de su PC para que la ola 2 **no** arranque ahí.

Lanza **cinco sesiones a la vez** en la nube (Opus, esfuerzo high), una por materia, con el texto de abajo cambiando
solo `<ID>`, `<PREFIJO>` y `<AREA>`:

| ID | PREFIJO | AREA |
|---|---|---|
| alg | ALG | Álgebra |
| ari | ARI | Aritmética |
| geo | GEO | Geometría |
| est | EST | Datos y probabilidad |
| fun | FUN | Funciones |

Cuando las cinco digan LISTO, una sexta sesión hace el cierre con `tandas/instrucciones/simplificar-219-cierre.md` (mismo
arreglo de carpetas; sus dependencias son las cinco ramas de arriba y `quitar`). Nada se fusiona sin Chris.

```text
Trabajas para Método Cantú (Línea B, Lecciones mate). Chris no está mirando: no hagas preguntas y no fusiones nada.
Eres el trabajo <ID> del lote simplificar-219: recortar y juntar las lecciones <PREFIJO>- de <AREA> según el temario nuevo.

Arma las carpetas una junto a otra: clona ChrissValdez/cantu-lessons (tu carpeta de trabajo), ChrissValdez/aiw-console,
ChrissValdez/cantu-revisiones, ChrissValdez/cantu-studio y ChrissValdez/metodo-cantu-dashboard. En cantu-lessons crea la
rama tanda/simplificar-219/<ID> desde origin/tanda/simplificar-219/quitar (el paso 1 ya está ahí; no hace falta juntarlo).
Instala los paquetes de node que pidan los compiladores (npm install donde haga falta). Chromium ya está en la máquina.

Tus instrucciones son aiw-console/tandas/instrucciones/simplificar-219-area.md. Síguelas al pie de la letra, con esto:
- {{ID}} = <ID>, {{PREFIJO}} = <PREFIJO>, {{AREA_TXT}} = <AREA>, {{RAMA}} = tanda/simplificar-219/<ID>, {{TOPE}} = 45.
- {{ANEXOS}} = ../aiw-console/tandas/anexos/simplificar-219, {{CLARIDAD}} = ../aiw-console/tandas/anexos/claridad-17dic,
  {{REGLAS_CASA}} = ../aiw-console/context/metodo-cantu/REGLAS.md.
- {{DEPS_RAMAS}} = tanda/simplificar-219/quitar; su reporte no está en la nube: lee sus tres commits con git log y git show.
- El paso «hermanos.cjs» es para la PC: aquí ya clonaste las carpetas hermanas. Salta el --reference del clon.
- {{TRABAJO}} = una carpeta de trabajo fuera de los repos. {{REPORTE}} = docs/simplificar-219/<ID>.md dentro de tu rama
  (súbelo con tu último commit).
- Solo tus lecciones <PREFIJO>-. No toques las que corrigen hoy las tandas de Álgebra (ALG-01, 05, 13, 14, 17, 19, 20, 21,
  31, 37, 43, 44, 55, 60, 63, 66, 67 y 68): todas son "K" en decisiones.json, así que no deberías.

Al final, abre un PR en borrador de tu rama contra main con el reporte en la descripción. No lo fusiones.
```
