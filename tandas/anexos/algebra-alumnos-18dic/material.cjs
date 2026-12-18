// Lote algebra-alumnos-18dic (copia de claridad-17dic/material.cjs que además deja legibles los bloques hechos a mano: renglones », notas, fracciones [a]/[b], exponentes ^, tachados ~x~).
// Lote claridad-17dic · el material que leen los alumnos: la lección COMPLETA tal como se ve, sacada de las páginas
// compiladas. Se corre desde la raíz de tu worktree de cantu-lessons, después de compilar la lección:
//   node <ANEXOS>/material.cjs ../cantu-revisiones/lecciones/<carpeta>/web.html ../cantu-revisiones/lecciones/<carpeta>/slide-mazo.html voz-coli/pasos/<LEC>.json <salida>
// Deja <salida>/web.md (lo que lee el alumno de la web, sin audio) y <salida>/coli.md (las láminas y lo que dice Coli).
const { createRequire } = require('module'); const path = require('path'); const { pathToFileURL } = require('url');
let chromium = null;
try{chromium=require('/opt/node-tools/node_modules/playwright').chromium}catch(e){}
if(!chromium) for (const d of ['voz-coli/herramientas/x.cjs', 'x.cjs', 'tools/render/x.cjs']) { try { ({ chromium } = createRequire(path.resolve(d))('playwright')); break; } catch (e) { /* sigue */ } }
if (!chromium) { console.log('No encuentro playwright desde esta carpeta (¿corriste hermanos.cjs?).'); process.exit(1); }
const fs = require('fs');
const aURL = (f) => pathToFileURL(path.resolve(f)).href;
const [,, web, mazo, pasos, sal] = process.argv; fs.mkdirSync(sal, { recursive: true });
const PREP = () => {
  const sincolor = (m) => { let out = '', i = 0; while (i < m.length) { const j = m.indexOf('\\textcolor{', i); if (j < 0) { out += m.slice(i); break; } out += m.slice(i, j); const k = m.indexOf('}', j + 11) + 1; if (k <= 0 || m[k] !== '{') { out += m.slice(j, k); i = k; continue; } let d = 0, e = k; for (; e < m.length; e++) { if (m[e] === '{') d++; else if (m[e] === '}') { d--; if (d === 0) break; } } const col = m.slice(j + 11, k - 1); out += col.toUpperCase() === '#AEB6C3' ? '⟦' + m.slice(k + 1, e) + '⟧' : m.slice(k + 1, e); i = e + 1; } return out; };
  document.querySelectorAll('style,script,noscript,.katex-mathml .katex-mathml').forEach((x) => x.remove());
  document.querySelectorAll('details').forEach((x) => { x.open = true; });
  document.querySelectorAll('.pp-pend').forEach((x) => x.classList.remove('pp-pend'));
  [...document.querySelectorAll('button')].filter((x) => /Atrás|Siguiente/.test(x.textContent)).forEach((bt) => { let e = bt; while (e && e !== document.body) { const ps = getComputedStyle(e).position; if (ps === 'sticky' || ps === 'fixed') { e.remove(); return; } e = e.parentElement; } bt.remove(); });
  document.querySelectorAll('.pp-pista').forEach((x) => x.remove());
  document.querySelectorAll('.katex').forEach((k) => { const a = k.querySelector('annotation'); let t = a ? a.textContent : k.textContent; t = sincolor(t.replace(/\\def\\hl#1\{#1\}/g, '').replace(/\\hl\{/g, '{')).replace(/\s+/g, ' ').trim(); const s = document.createElement('span'); s.textContent = (k.closest('.katex-display') ? ' $$' : ' $') + t + (k.closest('.katex-display') ? '$$ ' : '$ '); (k.closest('.katex-display') || k).replaceWith(s); });
  document.querySelectorAll('sup').forEach((x)=>{if(!x.closest('.katex'))x.textContent='^'+x.textContent;});
  document.querySelectorAll('[data-html-block] *').forEach((e)=>{const d=getComputedStyle(e).display; if(/grid/.test(d)&&!e.classList.contains('fr')){[...e.children].forEach((c)=>{c.appendChild(document.createTextNode(' ¦ '));});}});
  document.querySelectorAll('.fr').forEach((f)=>{const k=[...f.children];if(k.length===2){const t=document.createElement('span');t.textContent='['+k[0].textContent.trim()+']/['+k[1].textContent.trim()+']';f.replaceWith(t);}});
  document.querySelectorAll('.tch').forEach((f)=>{f.querySelectorAll('svg').forEach(x=>x.remove());f.textContent='~'+f.textContent.trim()+'~';});
  document.querySelectorAll('.mg').forEach((m)=>{const t=document.createElement('div');t.textContent='      ‹nota: '+m.textContent.trim()+'›';m.replaceWith(t);});
  document.querySelectorAll('.eq').forEach((m)=>{const t=document.createElement('div');t.textContent='    » '+m.textContent.replace(/\s+/g,' ').trim();m.replaceWith(t);});
  document.querySelectorAll('svg').forEach((g) => { const ts = [...g.querySelectorAll('text')].map((t) => t.textContent.trim()).filter(Boolean); const lab = g.getAttribute('aria-label'); const s = document.createElement('span'); s.textContent = ts.length ? ' [figura: ' + ts.join(' ') + (lab ? ' — ' + lab : '') + '] ' : lab ? ' [figura: ' + lab + '] ' : ''; g.replaceWith(s); });
};
(async () => {
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 390, height: 900 } });
  p.goto(aURL(web), { waitUntil: 'load', timeout: 0 }).catch(() => {});
  await p.waitForSelector('.katex', { timeout: 60000, state: 'attached' }); await p.waitForTimeout(5000);
  await p.evaluate(PREP);
  const W = await p.evaluate(() => (document.querySelector('.cs-lesson-wrapper') || document.body).innerText.replace(/\n{3,}/g, '\n\n'));
  const AL = (t) => t.replace(/\$\$\\begin\{(aligned|array|gathered)\}(\{[^}]*\})?([\s\S]*?)\\end\{\1\}\$\$/g, (m, a, b2, c) => '\n' + c.split(/\\\\(?:\[[^\]]*\])?/).map((r) => '    $' + r.replace(/&/g, ' ').replace(/\s+/g, ' ').trim() + '$').join('\n') + '\n').split('\n').filter((l) => !/^A[-+]$/.test(l.trim())).join('\n');
  fs.writeFileSync(sal + '/web.md', '[Texto de la página web en el celular, en orden. Fórmulas en LaTeX entre $ $; lo que va entre ⟦ ⟧ se ve en gris claro; [figura: …] es el texto de un dibujo. Los «Para saber más» y las notas van abiertos.]\n\n' + AL(W) + '\n');
  const q = await b.newPage({ viewport: { width: 1600, height: 900 } });
  q.goto(aURL(mazo), { waitUntil: 'load', timeout: 0 }).catch(() => {});
  await q.waitForSelector('section.cs-slide-v3', { timeout: 60000, state: 'attached' }); await q.waitForTimeout(4000);
  await q.evaluate(PREP);
  const S = await q.evaluate(() => [...document.querySelectorAll('section.cs-slide-v3')].map((s, i) => { s.style.display = 'block'; s.style.position = 'static'; s.style.opacity = 1; s.style.visibility = 'visible'; s.querySelectorAll('*').forEach((e) => { if (getComputedStyle(e).opacity === '0') e.style.opacity = 1; if (getComputedStyle(e).visibility === 'hidden') e.style.visibility = 'visible'; }); return `## Lámina D${i + 1}\n` + s.innerText.replace(/\n{2,}/g, '\n').trim(); }));
  const P = JSON.parse(fs.readFileSync(pasos, 'utf8'));
  const C = ['# Las láminas, en orden (todo lo que llega a verse en cada una; en un procedimiento, los pasos aparecen uno por uno)\n', ...S, '\n# Lo que dice Coli, en orden\n'];
  for (const [parte, ps] of Object.entries(P.pasos)) { C.push(`\n## Parte ${parte}`); for (const x of ps) C.push(`- Coli: «${x.t || ''}»` + (x.trozo ? `   [en pantalla se resalta: ${x.trozo}]` : '')); }
  fs.writeFileSync(sal + '/coli.md', AL(C.join('\n')) + '\n');
  console.log(sal, W.length, C.join('\n').length);
  await b.close();
})();
