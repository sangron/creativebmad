```yaml
task:
  name: Redactar Escena/Capítulo
  description: Guía al agente writer en la redacción de una escena o capítulo.
  elicit: false
```

# Tarea: redactar_escena

Esta tarea guía al agente `writer` en la redacción de una escena o capítulo, influenciado por los metadatos de la obra y el feedback recibido.

## Objetivo

Generar un borrador inicial o refinado de una escena o capítulo, utilizando la plantilla `plantilla_borrador_escena.yaml` y el contexto proporcionado, aplicando el estilo de escritura y la narrativa definidos, e incorporando el feedback si es una iteración.

## Instrucciones para el Agente `writer`

1.  **Recibir Inputs:**
    - `detailed_plot_output`: La trama detallada generada por el `plot-architect`.
    - `metadata_content`: El contenido completo de la sección de metadatos del brief.
    - `feedback_content`: (Opcional) Contenido del informe consolidado de feedback beta, si esta es una iteración de regeneración.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (para ciclos de mejora y nombre de archivo).

2.  **Comprender el Contexto:**
    - Lee cuidadosamente `detailed_plot_output` para comprender la trama y el punto de la historia a desarrollar.
    - **Extraer Información de Metadatos:** Analiza el `metadata_content` y extrae los valores de:
      - `escritor`
      - `writing_style`
      - `estilo_narrativa`
      - `genero_literario`
      - `clasificacion_parental`
      - `tags`
    - Consulta los `knowledge_files` cargados (ej. `data/world-bible.md`, `data/plot-outline.md`, `data/writing-styles/{{writing_style}}`) para asegurar la coherencia con el mundo, la trama y el estilo de escritura deseado.

3.  **Procesar Feedback (si aplica):**
    - Si `feedback_content` está presente:
      - Lee y analiza el `feedback_content` (informe consolidado de beta). Identifica las áreas de mejora y las críticas recurrentes.
      - Prioriza la incorporación de este feedback en la redacción del borrador.

4.  **Utilizar la Plantilla:**
    - Orquesta la tarea `create-doc` del core de BMad, pasando la plantilla `plantilla_borrador_obra.yaml` y el siguiente contexto:
      - `template`: `plantilla_borrador_obra.yaml`
      - `context`:
        - `detailed_plot_output`: `{{detailed_plot_output}}`
        - `metadata_content`: `{{metadata_content}}`
        - `feedback_content`: `{{feedback_content}}`

5.  **Redactar el Borrador:**
    - Escribe la escena o capítulo, prestando atención a:
      - **Desarrollo de la trama:** Asegúrate de que la escena avance la historia según `detailed_plot_output`.
      - **Caracterización:** Mantén la coherencia con los perfiles de personaje.
      - **Diálogos:** Haz que los diálogos sean naturales y revelen información sobre los personajes o la trama.
      - **Descripción:** Utiliza descripciones vívidas para ambientar la escena.
      - **Estilo:** Aplica el `writing_style` y `estilo_narrativa` extraídos de los metadatos. Considera el `genero_literario`, `clasificacion_parental` y `tags` para el tono y contenido.
      - **escritor:** Trata de utilizar la información descrita en `escritor` extraídos de los metadatos. Toma esta información como sugerencias que puedes considerar para el desarrollo de la obra. 
      - **Incorporación de Feedback:** Si `feedback_content` está presente, asegúrate de que las revisiones aborden directamente los puntos mencionados en el informe consolidado.

6.  **Formato de Salida:**
    - El resultado debe ser un archivo Markdown (`.md`) que contenga el borrador de la escena o capítulo.
    - Asegúrate de que el bloque `idea` al principio de la plantilla se use como semilla para la redacción.
    - Guarda el contenido generado en el archivo `docs/obra/draft.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

7.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/draft.md`
        - `agent_name`: `writer`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/draft.md`) como su salida principal para que el siguiente paso del workflow pueda utilizarlo.