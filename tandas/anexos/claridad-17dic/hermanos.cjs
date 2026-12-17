// Lote claridad-17dic · deja junto a tu worktree de cantu-lessons lo que los compiladores buscan en sus hermanos,
// sin tocar las carpetas de siempre. Se corre UNA vez, desde la raíz de tu worktree:
//   node <ANEXOS>/hermanos.cjs "<MC>"
// · cantu-studio, metodo-cantu-dashboard y aiw-console: un enlace (junction) a la carpeta de siempre; solo se leen.
// · cantu-revisiones: NO se enlaza (ahí publican los compiladores); se clona aparte con --reference (ver instrucciones).
// · node_modules y fuentes: cada carpeta node_modules o fuentes de la copia de siempre de cantu-lessons (hasta 3 niveles) se enlaza en el
//   mismo lugar de tu worktree, si ahí falta (git no las trae: están en .gitignore).
const fs = require('fs');
const path = require('path');

const MC = process.argv[2];
if (!MC || !fs.existsSync(MC)) { console.log('Uso: node hermanos.cjs "<carpeta Metodo_Cantu>"'); process.exit(64); }
const aqui = process.cwd();
const padre = path.dirname(aqui);
const enlaza = (destino, origen) => {
  if (fs.existsSync(destino)) { console.log(`ya está: ${destino}`); return; }
  if (!fs.existsSync(origen)) { console.log(`FALTA el original: ${origen}`); return; }
  fs.mkdirSync(path.dirname(destino), { recursive: true });
  fs.symlinkSync(origen, destino, 'junction');
  console.log(`enlazado: ${destino} -> ${origen}`);
};

for (const r of ['cantu-studio', 'metodo-cantu-dashboard', 'aiw-console']) {
  let origen = path.join(MC, r);
  if (!fs.existsSync(origen)) origen = path.join(path.dirname(MC), r); // aiw-console puede vivir junto a Metodo_Cantu
  enlaza(path.join(padre, r), origen);
}

const base = path.join(MC, 'cantu-lessons');
const busca = (dir, nivel) => {
  if (nivel > 3) return [];
  let out = [];
  for (const e of fs.readdirSync(dir, { withFileTypes: true })) {
    if (!e.isDirectory() || e.name === '.git') continue;
    const p = path.join(dir, e.name);
    if (e.name === 'node_modules' || e.name === 'fuentes') { out.push(p); continue; }
    out = out.concat(busca(p, nivel + 1));
  }
  return out;
};
for (const nm of busca(base, 0)) enlaza(path.join(aqui, path.relative(base, nm)), nm);
console.log('listo');
