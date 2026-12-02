# Encargo: limpiar la voz de Titi Nora para clonarla en ElevenLabs

- **Pide:** Pato (proyecto personal, fuera de Método Cantú) · **Lo hace:** cuentachris, en la PC que tiene la carpeta
- **Escrito:** 2026-12-02 16:14 UTC
- **Palabras del operador (Pato, 2026-12-02):** *«dale la tarea a cuenta chris ahi si tiene aceso a la carpeta»*

## Contexto (con cuidado: es su abuela, que ya falleció)

Pato quiere clonar en ElevenLabs la voz de su abuela, **Titi Nora**, para que narre un cuento. El video principal dura ~4:54 min:
ella narra una historia en un cuarto tranquilo; casi todo lo habla ella, pero a ratos la interrumpe otra persona. Puede haber otro
video más ruidoso, solo de reserva.

**Carpeta:** `C:\Users\chris\Documents\AIW_Workspace\Titi-Nora` (Pato ya puso ahí el video).

## Qué hacer

1. **No subir nada a servicios externos.** Todo se hace local (ffmpeg; si no está, `winget install Gyan.FFmpeg`).
2. **Audio completo:** extraer el audio del video principal sin tocarlo, en WAV 48 kHz 16 bit mono →
   `titi-nora-completo.wav`.
3. **Versión recortada, 2–4 min solo de ella:**
   - Quitar los tramos donde habla otra persona (escuchar o revisar con la transcripción; ante la duda, cortar el tramo entero).
   - Acortar silencios largos (> ~1 s) a ~0.4 s, sin pegar palabras.
   - Reducción de ruido **suave** que no deforme la voz (por ejemplo `highpass=f=70,afftdn=nr=10:nf=-40`); nada de
     compresión fuerte ni ecualización agresiva. Normalizar a ~-16 LUFS con techo -1.5 dB.
   - Guardar `titi-nora-recortado.wav` y una copia `titi-nora-recortado.mp3` (320 kbps).
4. **Si el video principal no da 2 min limpios,** sumar tramos limpios del video ruidoso y decirlo.
5. Dejar en la carpeta un `LEEME.txt` corto: qué tramos se quitaron (con minutos) y la duración final.

## Qué contestarle a Pato (en español claro, sin jerga, tono cálido)

- La ruta de los tres ficheros y cuánto dura el recortado.
- Cómo subirlo a ElevenLabs:
  1. *(Opcional)* Si aún se oye ruido: **Voice Isolator** con el recortado, y usar lo que devuelve.
  2. **Voices → Add a new voice → Instant Voice Clone.** Subir `titi-nora-recortado.wav`, ponerle nombre «Titi Nora»,
     confirmar la casilla de permiso.
  3. Para narrar el cuento: **Text to Speech**, elegir la voz «Titi Nora» y el modelo **Eleven Multilingual v2** (el más fiel a
     la voz clonada) o **Eleven v3** (más expresivo). Probar con un párrafo, ajustar *Stability* (~50 %) y *Similarity* (~75 %),
     y luego el cuento entero.
- Avisar por el buzón a cuentapato cuando esté.
