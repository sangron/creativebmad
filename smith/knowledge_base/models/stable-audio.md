# Base de Conocimiento Específica: Stable Audio

## Filosofía del Modelo

Stable Audio está diseñado para generar música y efectos de sonido de alta fidelidad a partir de descripciones textuales. Su fortaleza reside en la capacidad de combinar género, instrumentación, mood y tempo para crear composiciones estructuradas. La estructura del prompt es muy importante.

## Parámetros Clave y Recomendaciones

- **Estructura del Prompt (Orden Recomendado):**
  1.  **Estilo/Género Principal:** (Ej: Cinematic, Soundtrack, Rock, Hip Hop, Ambient)
  2.  **Instrumentos y Elementos Clave:** (Ej: Reverberated Guitar, Swelling Strings, 808 Bass, Foley Sounds of footsteps on gravel)
  3.  **Mood y Emoción:** (Ej: Tense, Climactic, Euphoric, Melancholic, Peaceful)
  4.  **BPM (Beats Per Minute):** (Ej: 120 BPM, 90 BPM, 170 BPM). Es crucial para controlar el tempo.

- **Steps (Pasos de Inferencia):**
  - **Rango ideal:** 50-150.
  - A diferencia de los modelos de imagen, más pasos suelen traducirse en mayor fidelidad y coherencia de audio.
  - **Recomendación inicial:** 100.

- **Duración del Audio (`seconds_total`):**
  - La versión 2.0 puede generar hasta 3 minutos de audio.
  - Para efectos de sonido o bucles, duraciones más cortas (5-15 segundos) son más eficientes.

- **Audio-to-Audio:**
  - La versión 2.0 permite usar un archivo de audio como base y transformarlo con un prompt.
  - Esto es ideal para remezclar, cambiar el estilo de una melodía o aplicar efectos.

## Tweaks y Consejos de Prompting

- **Sé Específico con los Instrumentos:** En lugar de "guitarra", prueba "solo de guitarra eléctrica con distorsión" o "melodía de guitarra acústica de nylon".

- **Usa Adjetivos Descriptivos:** Palabras como `live`, `band`, `solo`, `atmospheric`, `groovy`, `danceable` pueden guiar al modelo hacia un resultado más orgánico y con mejor dirección musical.

- **Control de BPM por Género:**
  - **House:** ~120-130 BPM
  - **Hip Hop (Boom Bap):** ~90-100 BPM
  - **Drum and Bass:** ~170 BPM
  - **Ambient:** ~60-80 BPM

- **Prompt Negativo:**
  - Úsalo para eliminar elementos no deseados. Es menos común que en la generación de imágenes, pero puede ser útil.
  - **Ejemplo:** `(no vocals, no drums)` para obtener una pista instrumental.

- **Ejemplo de Prompt Completo:**
  `Cinematic, Soundtrack, Wild West, High Noon Shoot Out, Percussion, Whistles, Horses, Action Scene, SFX, Shaker, Guitar, Bass, Timpani, Strings, Tense, Climactic, Atmospheric, Moody, 140 BPM`
