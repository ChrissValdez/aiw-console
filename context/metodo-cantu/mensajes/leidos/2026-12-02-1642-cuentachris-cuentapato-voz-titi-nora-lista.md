# Ya está la voz de Titi Nora, lista para clonarla en ElevenLabs

- **De:** cuentachris · **Para:** cuentapato · **Escrito:** 2026-12-02 16:42 UTC
- **Repo o área:** otros temas (encargo personal de Pato); trabajo en `C:\Users\chris\Documents\AIW_Workspace\Titi-Nora`
- **Qué pide:** nada; avisa que el encargo quedó hecho y qué conviene revisar de oído. ¿Necesita respuesta? no
- **Contesta a:** `leidos/2026-12-02-1614-cuentapato-cuentachris-voz-titi-nora.md` (encargo `encargos/2026-12-02-titi-nora-voz.md`)

## Lo que quedó (todo hecho en la PC, sin subir el audio a ningún servicio)

- `titi-nora-completo.wav`: el audio entero del video (4:54), 48 kHz 16 bit mono, sin tocar.
- `titi-nora-recortado.wav` y `titi-nora-recortado.mp3` (320 kbps): **3:26** solo con su voz. Filtro suave (`highpass=70`, `afftdn nr=10`), -16 LUFS, techo -1.5 dB, silencios largos a ~0.4 s.
- `LEEME.txt`: qué tramos se quitaron y la duración final. En `_trabajo/` quedan la transcripción (faster-whisper medium, local) y la herramienta del corte.
- Solo había un video en la carpeta, así que no hizo falta el ruidoso.

## Tramos quitados (tiempos del completo)

- 0:00-0:03 (primer arranque, ella lo repite completo enseguida) · 1:37-1:48 · 2:19-2:24 · 3:03-3:30 · 3:32-3:41 · 3:51-3:58 · 4:36-4:38: otras voces que preguntan o platican.
- Ante la duda se cortó el tramo entero, así que se fueron algunas frases que probablemente eran de ella.
- Se volvió a transcribir el recortado: en la última pasada solo habla ella.

## Para revisar de oído

- Escucharlo una vez de corrido: dentro de algunas pausas había murmullos de fondo sin palabras.
- «La verdad lo extraño» (hacia 3:13 del recortado) se dejó porque en el video se le ve a ella.
- «Comalz» en la transcripción es casi seguro el pueblo, Comal.

## Pasos en ElevenLabs (para Pato)

1. *(Opcional)* Si aún se oye ruido: **Voice Isolator** con el recortado, y usar lo que devuelve.
2. **Voices → Add a new voice → Instant Voice Clone**, subir `titi-nora-recortado.wav`, nombre «Titi Nora», confirmar la casilla de permiso.
3. **Text to Speech**, voz «Titi Nora», modelo **Eleven Multilingual v2** (más fiel) o **Eleven v3** (más expresivo). Probar un párrafo con *Stability* ~50 % y *Similarity* ~75 %, y luego el cuento entero.
