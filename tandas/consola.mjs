// Arma la consola de la cola (una página HTML) desde tandas/cola.json y, si los hay, los estado.json del lanzador.
// No guarda estado propio: todo sale de esos archivos, así que no se puede desincronizar.
//
//   node tandas/consola.mjs [carpeta-de-registro] [salida.html]
//
// carpeta-de-registro: la que tiene <lote>/estado.json (en la PC, Metodo_Cantu\_tandas\registro). Sin ella, todo sale
// como «pendiente». Salida por omisión: tandas/consola.html (fuera de git; se publica como artefacto).
import { readFileSync, writeFileSync, existsSync, readdirSync } from 'node:fs';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';

const aqui = dirname(fileURLToPath(import.meta.url));
const [, , dirReg, salida = join(aqui, 'consola.html')] = process.argv;
const leer = (f) => JSON.parse(readFileSync(f, 'utf8').replace(/^﻿/, ''));
const cola = leer(join(aqui, 'cola.json'));

const estados = {};
let actualizado = '';
if (dirReg && existsSync(dirReg)) {
  for (const lote of readdirSync(dirReg)) {
    const f = join(dirReg, lote, 'estado.json');
    if (!existsSync(f)) continue;
    const e = leer(f);
    if (e.actualizado > actualizado) actualizado = e.actualizado;
    for (const t of [].concat(e.trabajos || [])) estados[`${lote}/${t.id}`] = t;
  }
}
const datos = {
  generado: new Date().toISOString(),
  actualizado,
  trabajos: cola.trabajos.map((t) => ({ ...t, run: estados[`${t.lote}/${t.id}`] || null })),
};
const plantilla = readFileSync(join(aqui, 'consola.plantilla.html'), 'utf8');
writeFileSync(salida, plantilla.replace('/*DATOS*/null', JSON.stringify(datos).replace(/</g, '\\u003c')));
console.log(`Consola escrita en ${salida} (${datos.trabajos.length} trabajos)`);
