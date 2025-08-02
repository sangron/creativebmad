# Tarea: estructurar_trama_detallada

Esta tarea guía al agente `plot-architect` en la generación o mejora automatizada de una estructura de trama detallada.

## Objetivo

Generar una estructura de trama detallada (por ejemplo, usando el modelo de tres actos) basándose en el brief inicial (que ya incluye metadatos como el género literario y el estilo narrativo), los elementos del mundo y los perfiles de personajes. En iteraciones posteriores, refinará esta estructura basándose en las sugerencias del informe de validación.

## Instrucciones para el Agente `plot-architect`

1.  **Recibir Inputs:**
    - La tarea recibirá `detailed_plot_content`, que es el contenido completo del brief generado y re-interpretado por el `story-director` (o la trama detallada en iteraciones de mejora).
    - Opcionalmente, recibirá `validation_report_content` si esta tarea se ejecuta como parte de un ciclo de mejora.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).

2.  **Extraer Información del Contexto:**
    - Analiza el `detailed_plot_content` y extrae el texto bajo los siguientes encabezados de Markdown:
      - `## Metadata`
      - `## Título de la Obra`
      - `## Logline Final`
      - `## Sinopsis General`
      - `## Conflicto Central`
      - `## Resolución Propuesta`
      - `## Ejes Temáticos`
      - `## Escenario Principal (Locación)`
      - `## Personajes Clave (Ideas Desarrolladas)`
      - `## Continuación de Narrativa` (si existe)
    - Dentro de la sección `## Metadata`, busca los valores de `genero_literario` y `estilo_narrativa`.
    - Considera que el contenido de una sección termina antes del siguiente encabezado de nivel superior o del final del documento.

3.  **Analizar Contexto:**
    - Lee cuidadosamente la información extraída para comprender el brief de la historia, los elementos del mundo y las motivaciones/arcos de los personajes.
    - Considera cómo los conflictos y los arcos de los personajes se integrarán en la estructura de la trama, teniendo en cuenta el `genero_literario` y el `estilo_narrativa`.

4.  **Procesar Sugerencias de Mejora (si aplica):**
    - Si `validation_report_content` está presente:
      - Lee y analiza el `validation_report_content`.
      - Identifica específicamente las sugerencias relacionadas con la estructura de la trama (puntos de giro, ritmo, coherencia lógica, etc.).
      - Prioriza la implementación de estas sugerencias en la generación o refinamiento de la estructura de la trama.
      - Asegúrate de que las mejoras se integren de forma coherente con el resto del brief y la trama ya definida.

5.  **Generar/Refinar Estructura de Trama Detallada:**
    - Utiliza la plantilla `plantilla_estructura_tres_actos.yaml` (o `plantilla_viaje_heroe.yaml` si es más apropiado para el género/estilo) como base para estructurar la trama.
    - Desarrolla o refina los siguientes elementos clave de la trama, asegurando que cada parte encaje lógicamente y avance la narrativa, e incorporando las sugerencias de mejora:
      - **Acto I (Planteamiento):** Introducción de personajes, mundo, conflicto inicial, incidente incitador.
      - **Acto II (Confrontación):** Desarrollo del conflicto, obstáculos, puntos de giro, clímax.
      - **Acto III (Resolución):** Caída de la acción, resolución del conflicto, desenlace.
    - Asegúrate de que la estructura de la trama refleje los temas clave y el mensaje emocional de la historia, y que se alinee con el `genero_literario` y el `estilo_narrativa`.
    - Considera cómo los arcos de los personajes se entrelazan con la progresión de la trama.

6.  **Guardar la Estructura de Trama:**
    - Guarda el contenido generado en el archivo `docs/plot/detailed_plot.md`.
    - Asegúrate de crear el directorio `docs/plot/` si no existe.

7.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/plot/detailed_plot.md`
        - `agent_name`: `plot-architect`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado como su salida principal para que el siguiente paso del workflow pueda utilizarlo.
