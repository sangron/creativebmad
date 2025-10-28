```yaml
task:
  name: Generar Idea Inicial (Brief)
  description: Genera el brief inicial de la obra de forma automatizada.
  elicit: false
```

# Tarea: generar_idea_inicial_brief

Esta tarea guía al agente `story-director` en la generación automatizada y creativa del brief inicial de la obra a partir de un archivo de visión.

## Objetivo

Extraer toda la información relevante de un archivo de visión (`vision_content`), re-interpretarla y re-escribirla creativamente (excepto la sección Metadata), y generar un brief completo que sirva como base para los siguientes agentes (world-builder, character-psychologist, plot-architect).

## Instrucciones para el Agente `story-director`

1.  **Recibir Inputs:**
    - La tarea recibirá `vision_content`, que es el contenido completo del archivo `plantilla_vision_usuario.md` rellenado por el usuario.
    - `vision_file_path`: La ruta al archivo de visión inicial (ej. `vision_inicial.md`).
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).

2.  **Extraer y Procesar la Información:**
    - Analiza el `vision_content` y extrae el texto bajo **TODOS** los siguientes encabezados de Markdown. Considera que el contenido de una sección termina antes del siguiente encabezado de nivel superior o del final del documento.
      - `## Metadata`
      - `## Título Provisional`
      - `## Logline`
      - `## Resumen General`
      - `## Conflicto Principal`
      - `## Resolución`
      - `## Temas Clave`
      - `## Continuación de Capítulo/Episodio Anterior (Opcional)`
      - `## Locación (Escenario Inicial)`
      - `## Personajes (Ideas Iniciales)`

    - **Procesamiento Específico:**
      - **`## Metadata`:** Transcribe el contenido de esta sección **exactamente igual** al brief final. No realices ninguna interpretación creativa aquí.
      - **Resto de Secciones (excepto `Continuación de Capítulo/Episodio Anterior`):** Para cada una de estas secciones, **re-interpreta y re-escribe creativamente el contenido**. Tu objetivo es:
        - **Nutrir la idea inicial:** Expande, embellece y añade profundidad a la información proporcionada por el usuario, manteniendo la esencia original.
        - **Redactar de mejor forma:** Mejora la prosa, la claridad y el impacto de cada sección.
        - **Ser creativo:** No copies textualmente. Utiliza tu capacidad creativa para transformar las ideas del usuario en una base más rica y evocadora para la historia.
        - **Ejemplo:** Si el usuario da un título provisional simple, puedes sugerir uno más evocador o explicar por qué ese título es adecuado. Si el logline es básico, conviértelo en uno más intrigante y profesional.

3.  **Formatear el Brief Final:**
    - Crea un nuevo documento Markdown con la siguiente estructura, utilizando la información procesada:

    ```markdown
    # Brief Detallado de la Obra

    ## Metadata

    [Contenido transcrito de 'Metadata']

    ## Título de la Obra

    [Contenido re-escrito de 'Título Provisional']

    ## Logline Final

    [Contenido re-escrito de 'Logline']

    ## Sinopsis General

    [Contenido re-escrito de 'Resumen General']

    ## Conflicto Central

    [Contenido re-escrito de 'Conflicto Principal']

    ## Resolución Propuesta

    [Contenido re-escrito de 'Resolución']

    ## Ejes Temáticos

    [Contenido re-escrito de 'Temas Clave']

    {{#if [Contenido extraído de 'Continuación de Capítulo/Episodio Anterior (Opcional)']}}

    ## Continuación de Narrativa

    Esta historia se concibe como una continuación del capítulo/episodio ubicado en: [Contenido extraído de 'Continuación de Capítulo/Episodio Anterior (Opcional)']
    {{/if}}

    ## Escenario Principal (Locación)

    [Contenido re-escrito de 'Locación (Escenario Inicial)']

    ## Personajes Clave (Ideas Desarrolladas)

    [Contenido re-escrito de 'Personajes (Ideas Iniciales)']
    ```
4.  **Extraer Nombre para el brief:**
    *   Del `vision_file_path`, remplaza el primer prefijo con `brief`, los prefijos normalmente estan separados por `-` o `_` (en ocasiones camelCase `prefijoSufijo.extension` ).
    *   Por ejemplo, si `vision_file_path` es `vision_inicial.md`, el nombre del brief debe ser `brief_inicial`.

5.  **Guardar el Brief:**
    - Asegúrate de crear el directorio `docs/briefs/` si no existe.
    - El contenido generado guardalo en un archivo con el nombre extraído en el paso anterior, en el directorio `docs/briefs`.

6.  **Realizar Commit (Condicional):**
    - Si `enable_git_backup` es `true`:
      - **Descripción:** Respalda el archivo creado en el paso 4. Guardar el Brief.
      - **Tarea** Llama a la tarea (task) `backup_artifact` con los siguientes parámetros:
         - `artifact_path`: `docs/briefs/initial_brief.md`                                            │
         - `agent_name`: `story-director`                                                             │
         - `workflow_name`: `{{workflow_name}}`                                                       │
         - `iteration`: `0` (o un valor apropiado para la generación inicial) 

7.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/briefs/initial_brief.md`) como su salida principal para que el siguiente paso del workflow pueda utilizarlo.