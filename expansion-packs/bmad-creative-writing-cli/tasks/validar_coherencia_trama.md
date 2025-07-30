# Tarea: validar_coherencia_trama

Esta tarea guía al agente `story-director` en la validación automatizada de la coherencia de la trama.

## Objetivo
Analizar la trama detallada generada y asegurar que todos los elementos de la historia encajen lógicamente, identificando posibles inconsistencias o puntos débiles, considerando los metadatos de la obra. Además, determinar si se requieren más iteraciones de mejora.

## Instrucciones para el Agente `story-director`

1.  **Recibir Inputs:**
    *   La tarea recibirá `detailed_plot_output` (la trama detallada generada por el `plot-architect`).
    *   `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    *   `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    *   `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).

2.  **Extraer Información del Contexto:**
    *   Analiza el `detailed_plot_output` y extrae el texto bajo los siguientes encabezados de Markdown:
        *   `## Metadata`
        *   `## Título de la Obra`
        *   `## Logline Final`
        *   `## Sinopsis General`
        *   `## Conflicto Central`
        *   `## Resolución Propuesta`
        *   `## Ejes Temáticos`
        *   `## Escenario Principal (Locación)`
        *   `## Personajes Clave (Ideas Desarrolladas)`
        *   `## Continuación de Narrativa` (si existe)
    *   Dentro de la sección `## Metadata`, busca los valores de `genero_literario`, `estilo_narrativa`, `clasificacion_parental` y `tags`.
    *   Considera que el contenido de una sección termina antes del siguiente encabezado de nivel superior o del final del documento.

3.  **Analizar Coherencia de la Trama:**
    *   Lee cuidadosamente la trama detallada.
    *   Evalúa la trama en busca de:
        *   **Consistencia lógica:** ¿Los eventos se suceden de manera creíble y lógica?
        *   **Arcos de personajes:** ¿Los cambios en los personajes están justificados por la trama?
        *   **Causas y efectos:** ¿Las acciones tienen consecuencias claras y coherentes?
        *   **Resolución de conflictos:** ¿Los conflictos se resuelven de manera satisfactoria y sin cabos sueltos?
        *   **Puntos de giro:** ¿Son efectivos y están bien integrados?
        *   **Coherencia temática:** ¿La trama apoya los temas clave de la historia?
        *   **Adecuación al Género/Estilo/Clasificación:** ¿La trama se alinea con el `genero_literario`, `estilo_narrativa` y `clasificacion_parental` definidos en los metadatos?

4.  **Generar Informe de Validación:**
    *   Crea un documento Markdown (`docs/plot/validation_report.md`) que incluya:
        *   Un resumen de la coherencia general de la trama.
        *   Una lista de posibles inconsistencias o puntos débiles identificados.
        *   Sugerencias para mejorar la coherencia y el impacto de la trama, considerando los metadatos.

5.  **Determinar Continuación del Ciclo de Mejora:**
    *   **CRÍTICO:** Lee la sección "Sugerencias para mejorar la coherencia y el impacto de la trama" del informe que acabas de generar.
    *   Si esta sección **contiene cualquier texto que no sea un espacio en blanco o una línea vacía**, establece `has_more_suggestions` en `true`.
    *   Si la sección está **completamente vacía** (sin texto, solo el encabezado o nada), establece `has_more_suggestions` en `false`.
    *   Si `has_more_suggestions` es `false`, imprime un mensaje final claro: "La trama ha sido optimizada y no se requieren más sugerencias de mejora. El ciclo de mejora ha finalizado."
    *   Si `has_more_suggestions` es `true`, imprime un mensaje claro: "Se han identificado sugerencias de mejora. El ciclo de mejora continuará."

6.  **Guardar el Informe:**
    *   Guarda el contenido generado en el archivo `docs/plot/validation_report.md`.
    *   Asegúrate de crear el directorio `docs/plot/` si no existe.

7.  **Realizar Backup (Condicional):**
    *   Si `enable_git_backup` es `true`:
        *   Llama a la tarea `backup_artifact` con:
            *   `artifact_path`: `docs/plot/validation_report.md`
            *   `agent_name`: `story-director`
            *   `workflow_name`: `{{workflow_name}}`
            *   `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    *   La tarea debe indicar la ruta del archivo generado como su salida principal.
    *   Además, la tarea debe emitir una salida booleana `has_more_suggestions` (`true` o `false`) para que el workflow pueda decidir si continuar el ciclo de mejora.