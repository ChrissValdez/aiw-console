#!/usr/bin/env python3
"""Lote algebra-alumnos-18dic: arma el material y el encargo de cada alumno para las 73 lecciones de Álgebra.
Uso, desde la raíz de tu worktree de cantu-lessons (después de hermanos.cjs, con ../cantu-revisiones a un lado):
    python <ANEXOS>/preparar.py <salida> ALG-10 ALG-11 ...      (sin lecciones: las 73)
Deja <salida>/ALG-xx/{web.md, coli.md, pide-web.md, pide-coli.md}. Cada alumno guarda alumno-web.md o alumno-oyente.md ahí mismo."""
import glob, os, re, subprocess, sys
sal = os.path.abspath(sys.argv[1]); raiz = os.getcwd(); solo = set(sys.argv[2:])
aqui = os.path.dirname(os.path.abspath(__file__))
os.makedirs(sal, exist_ok=True)
lecs = sorted(d for d in os.listdir(f'{raiz}/../cantu-revisiones/lecciones') if d.startswith('ALG-') and (not solo or '-'.join(d.split('-')[:2]) in solo))
pend = []
for d in lecs:
    c = '-'.join(d.split('-')[:2]); o = f'{sal}/{c}'
    if os.path.exists(o + '/coli.md'): continue
    pend.append(subprocess.Popen(['node', aqui + '/material.cjs', f'../cantu-revisiones/lecciones/{d}/web.html',
        f'../cantu-revisiones/lecciones/{d}/slide-mazo.html', f'voz-coli/pasos/{c}.json', o], cwd=raiz,
        stdout=subprocess.DEVNULL, shell=(os.name == 'nt')))
    if len(pend) >= 5:
        for p in pend: p.wait()
        pend = []
for p in pend: p.wait()
A = open(aqui + '/../claridad-17dic/alumno.md', encoding='utf8').read()
body = A.split('---8<--- el texto del alumno empieza aquí')[1].strip()
extra = (" Un renglón que empieza con » es un renglón de un procedimiento, y ‹nota: …› es la nota chica que queda debajo de ese renglón."
  " [a]/[b] es una fracción con a arriba y b abajo, ^ es un exponente, ~5~ es un 5 tachado y ¦ solo separa casillas."
  " En los «Paso a paso» de la página el mismo bloque se repite en cada paso: cuéntalo una sola vez.")
W = ("Estudias con la página web de la lección, en el celular y sin audio: solo tienes lo que está escrito. El archivo es el texto de la página en orden;"
  " las fórmulas vienen en LaTeX entre $ $, lo que va entre ⟦ ⟧ se ve en gris claro y [figura: …] es el texto de un dibujo. No cuentes como hallazgo los"
  " códigos como «ALG-72·S1», los números de sección sueltos ni restos de botones como «Para empezar», «Anterior», «Siguiente» o «Reiniciar»." + extra)
O = ("Estudias con las láminas y la voz de Coli: ves cada lámina en pantalla mientras Coli habla, y no tienes la página web. El archivo trae primero las"
  " láminas en orden (en un procedimiento, los pasos aparecen uno por uno) y después lo que dice Coli, parte por parte; imagina que lo oyes mientras ves"
  " la lámina que toca. Las fórmulas vienen en LaTeX entre $ $ y lo que va entre ⟦ ⟧ se ve en gris claro. No cuentes como hallazgo los códigos ni los"
  " números sueltos de la lámina." + extra + " Además de lo de abajo, marca cuando Coli diga un resultado que la lámina todavía no muestra, cuando no"
  " vaya renglón por renglón, o cuando lo que dice no cuadre con lo que se ve.")
n = 0
for d in sorted(glob.glob(sal + '/ALG-*')):
    if not os.path.exists(d + '/web.md'): print('FALTA material', d); continue
    w = open(d + '/web.md', encoding='utf8').read()
    w = '\n'.join(l for l in w.split('\n') if not re.search(r'AnteriorSiguiente|^Paso 1 de|Volver a empezar', l))
    open(d + '/web.md', 'w', encoding='utf8').write(w)
    for q, f, o in [(W, 'web.md', 'alumno-web.md'), (O, 'coli.md', 'alumno-oyente.md')]:
        t = body.replace('{{QUIEN}}', q).replace('{{ARCHIVO}}', d + '/' + f).replace('{{SALIDA}}', d + '/' + o)
        open(d + '/pide-' + f, 'w', encoding='utf8').write(t + "\n\nSé breve: cada hallazgo en sus tres renglones, sin introducciones.\n")
    n += 1
print('listas', n, 'de', len(lecs))
