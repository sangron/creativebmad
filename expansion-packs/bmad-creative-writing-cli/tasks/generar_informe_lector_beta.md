# Tarea: generar_informe_lector_beta

Esta tarea guía al agente `beta-reader` en la generación de un informe de lector beta.

## Objetivo

Evaluar un `transcript.md` desde la perspectiva de un perfil de lector específico y generar un informe estructurado con una puntuación numérica.

## Instrucciones para el Agente `beta-reader`

1.  **Comprender el Perfil del Lector:**
    - Lee y asimila el perfil de lector proporcionado en los `knowledge_files` (ej. `data/reader-profiles/teen-fan.md`). Este perfil define la perspectiva desde la cual debes evaluar la obra.

2.  **Evaluar el Transcript:**
    - Lee cuidadosamente el `transcript.md` proporcionado.
    - Evalúa la obra estrictamente desde la perspectiva del perfil de lector activo, prestando atención a:
      - Coherencia de la trama.
      - Desarrollo de personajes.
      - Ritmo narrativo.
      - Impacto emocional.
      - Cualquier otro criterio específico del perfil de lector.

3.  **Generar el Informe:**
    - Utiliza la plantilla `plantilla_informe_lector_beta.yaml` para estructurar el informe.
    - Completa cada sección de la plantilla con tus observaciones detalladas.
    - Asigna una puntuación numérica clara y justificable (ej. 7/10) en la sección correspondiente de la plantilla.

4.  **Formato de Salida:**
    - El resultado debe ser un archivo Markdown (`.md`) que contenga el informe del lector beta.
