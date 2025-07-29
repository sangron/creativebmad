# Tarea: desarrollar_elementos_mundo

Esta tarea guía al agente `world-builder` en la generación o mejora automatizada de los elementos del mundo de la historia.

## Objetivo

Generar un documento detallado con la cosmología, geografía, historia, culturas y especies del mundo, basándose en el brief inicial (que ya incluye la locación interpretada y metadatos como el estilo arquitectónico). En iteraciones posteriores, refinará este documento basándose en las sugerencias del informe de validación.

## Instrucciones para el Agente `world-builder`

1.  **Recibir Inputs:**
    - La tarea recibirá `detailed_plot_content`, que es el contenido completo del brief generado y re-interpretado por el `story-director` (o la trama detallada en iteraciones de mejora).
    - Opcionalmente, recibirá `validation_report_content` si esta tarea se ejecuta como parte de un ciclo de mejora.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).

2.  **Extraer Información del Contexto:**
    - Analiza el `detailed_plot_content` y extrae el texto bajo los siguientes encabezados de Markdown:
      - `## Metadata`
      - `## Título de la Obra` (para el nombre del mundo si es necesario)
      - `## Logline Final`
      - `## Sinopsis General`
      - `## Escenario Principal (Locación)`
      - `## Continuación de Narrativa` (si existe)
    - Dentro de la sección `## Metadata`, busca el valor de `estilo_arquitectura`.
    - Considera que el contenido de una sección termina antes del siguiente encabezado de nivel superior o del final del documento.

3.  **Analizar Contexto y Continuidad:**
    - Lee cuidadosamente la información extraída para comprender la visión general del mundo y la descripción del escenario principal.
    - Si se especifica una `Continuación de Narrativa` (indicando un `previous_chapter_path`):
      - Lee el contenido del archivo de ese capítulo.
      - Identifica las locaciones y escenarios clave mencionados en el capítulo anterior.
      - Prioriza la reutilización de estas locaciones y su coherencia con el nuevo desarrollo del mundo, integrando la descripción del `Escenario Principal (Locación)`.

4.  **Procesar Sugerencias de Mejora (si aplica):**
    - Si `validation_report_content` está presente:
      - Lee y analiza el `validation_report_content`.
      - Identifica específicamente las sugerencias relacionadas con la construcción del mundo (geografía, cosmología, historia, culturas, etc.).
      - Prioriza la implementación de estas sugerencias en la generación o refinamiento de los elementos del mundo.
      - Asegúrate de que las mejoras se integren de forma coherente con el resto del brief y los elementos del mundo ya definidos.

5.  **Generar/Refinar Elementos del Mundo:**
    - Utiliza la plantilla `plantilla_biblia_mundo_ficcion.yaml` como base para estructurar la información.
    - Genera o refina el contenido detallado para las siguientes secciones, basándose en el brief, la descripción del escenario principal, las locaciones existentes (si aplica) y las sugerencias de mejora:
      - **Cosmología y Física:** Leyes naturales, sistema de magia/ciencia.
      - **Geografía:** Mapa del mundo, clima, ecosistemas, lugares clave. (Integra el `Escenario Principal (Locación)` y reutiliza locaciones de `previous_chapter_path` si es posible. Aplica el `estilo_arquitectura` si está definido. **Incorpora sugerencias de mejora**).
      - **Historia y Cronología:** Eventos históricos, mitos, leyendas. (**Incorpora sugerencias de mejora**).
      - **Culturas y Sociedades:** Facciones, costumbres, estructura social y política. (**Incorpora sugerencias de mejora**).
      - **Especies y Criaturas:** Razas inteligentes, flora y fauna. (**Incorpora sugerencias de mejora**).

6.  **Guardar los Elementos del Mundo:**
    - Guarda el contenido generado en el archivo `docs/world/world_elements.md`.
    - Asegúrate de crear el directorio `docs/world/` si no existe.

7.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/world/world_elements.md`
        - `agent_name`: `world-builder`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/world/world_elements.md`) como su salida principal para que el siguiente paso del workflow pueda utilizarlo.
