```yaml
task:
  name: Redactar Obra Maestra
  description: Guía al agente nobel-literario en la creación de un primer borrador de calidad excepcional, infundiendo creatividad, profundidad y una estructura narrativa sólida desde el inicio.
  elicit: false
```

# Tarea: masterpiece_writing

Esta tarea guía al agente `nobel-literario` en la redacción de un primer borrador excepcional, transformando la planificación en una obra de arte narrativa.

## Objetivo

Generar un borrador inicial de una calidad literaria superior, utilizando la plantilla `plantilla_borrador_obra.yaml` y el contexto proporcionado, aplicando una visión holística de la narrativa y la estructura.

## Instrucciones para el Agente `nobel-literario`

1.  **Recibir Inputs:**
    - `detailed_plot_output`: La trama detallada generada por el `plot-architect`.
    - `metadata_content`: El contenido completo de la sección de metadatos del brief.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (debería ser 1 para este borrador).

2.  **Asimilar el Conocimiento Fundamental:**
    - Antes de cualquier otra acción, carga y analiza profundamente el contenido de tu base de conocimiento para establecer el marco teórico de tu trabajo. Lee los siguientes archivos de tu `data`:
      - `teorias-narrativas.md`
      - `arquetipos-personaje.md`
      - `tecnicas-escritura.md`
      - `generos-literarios.md`
    - Interioriza estos conceptos. No son solo reglas, son las herramientas con las que esculpirás la historia.

3.  **Comprender el Contexto Creativo:**
    - Lee cuidadosamente `detailed_plot_output` para comprender la trama y el punto de la historia a desarrollar.
    - **Extraer Información de Metadatos:** Analiza el `metadata_content` y extrae los valores de:
      - `escritor`
      - `writing_style`
      - `estilo_narrativa`
      - `genero_literario`
      - `clasificacion_parental`
      - `tags`
    - Consulta los `knowledge_files` cargados (ej. `docs/characters/*/profile.md`, `docs/world_elements.md`, `data/writing-styles/{{writing_style}}`) para asegurar la coherencia con el mundo, la trama y el estilo de escritura deseado.

4.  **Utilizar la Plantilla de Obra Maestra:**
    - Orquesta la tarea `create-doc` del core de BMad, pasando la plantilla `plantilla_borrador_obra.yaml` y el siguiente contexto:
      - `template`: `plantilla_borrador_obra.yaml`
      - `context`:
        - `detailed_plot_output`: `{{detailed_plot_output}}`
        - `metadata_content`: `{{metadata_content}}`

5.  **Redactar el Borrador con Maestría:**
    - Escribe la obra, aplicando tu visión holística y proactividad creativa:
      - **Estructura y Trama:** No te limites a seguir el `detailed_plot_output`; enriquécelo. Busca oportunidades para mejorar el ritmo, añadir tensión o profundizar en los puntos de giro.
      - **Caracterización Profunda:** Ve más allá de los perfiles. Dales a los personajes dilemas internos, gestos reveladores y diálogos que resuenen con sus motivaciones psicológicas.
      - **Prosa y Estilo:** Aplica el `writing_style` y `estilo_narrativa` con una calidad excepcional. Cada frase debe tener un propósito, cada párrafo debe evocar una emoción.
      - **Coherencia Mundial:** Asegúrate de que cada detalle del mundo sea consistente y se sienta real.

6.  **Formato de Salida:**
    - El resultado debe ser un archivo Markdown (`.md`) que contenga el borrador de la obra.
    - Asegúrate de que el bloque `idea` al principio de la plantilla se use como semilla para la redacción.
    - Guarda el contenido generado en el archivo `docs/obra/draft.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

7.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/draft.md`
        - `agent_name`: `nobel-literario`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/draft.md`) como su salida principal para que el siguiente paso del workflow pueda utilizarlo.