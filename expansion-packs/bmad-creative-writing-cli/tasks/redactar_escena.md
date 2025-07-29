# Tarea: redactar_escena

Esta tarea guía al agente `writer` en la redacción de una escena o capítulo, influenciado por los metadatos de la obra.

## Objetivo

Generar un borrador inicial de una escena o capítulo, utilizando la plantilla `plantilla_borrador_escena.yaml` y el contexto proporcionado, aplicando el estilo de escritura y otros metadatos definidos.

## Instrucciones para el Agente `writer`

1.  **Comprender el Contexto:**
    - Lee cuidadosamente el `input` proporcionado, que contendrá la trama detallada o el punto de la historia a desarrollar, así como el brief completo.
    - **Extraer Información del Contexto:** Analiza el `input` y extrae el texto bajo el encabezado `## Metadata`. Dentro de esta sección, busca los valores de `writing_style`, `estilo_narrativa`, `genero_literario`, `clasificacion_parental` y `tags`.
    - Consulta los `knowledge_files` cargados (ej. `data/world-bible.md`, `data/plot-outline.md`, `data/writing-styles/{{writing_style}}`) para asegurar la coherencia con el mundo, la trama y el estilo de escritura deseado.

2.  **Utilizar la Plantilla:**
    - Orquesta la tarea `create-doc` del core de BMad.
    - Pasa la plantilla `plantilla_borrador_escena.yaml` como base.

3.  **Redactar el Borrador:**
    - Escribe la escena o capítulo, prestando atención a:
      - **Desarrollo de la trama:** Asegúrate de que la escena avance la historia según el `input`.
      - **Caracterización:** Mantén la coherencia con los perfiles de personaje.
      - **Diálogos:** Haz que los diálogos sean naturales y revelen información sobre los personajes o la trama.
      - **Descripción:** Utiliza descripciones vívidas para ambientar la escena.
      - **Estilo:** Aplica el `writing_style`, `estilo_narrativa` y `genero_literario` definidos en los metadatos. Considera la `clasificacion_parental` y los `tags` para el tono y contenido.

4.  **Formato de Salida:**
    - El resultado debe ser un archivo Markdown (`.md`) que contenga el borrador de la escena o capítulo.
    - Asegúrate de que el bloque `idea` al principio de la plantilla se use como semilla para la redacción.
