# Tarea: crear_perfil_personaje

Esta tarea guía al agente `character-psychologist` en la generación o mejora automatizada de perfiles de personajes.

## Objetivo

Generar perfiles detallados para los personajes principales de la historia, basándose en el brief inicial (que ya incluye las ideas de personajes interpretadas y metadatos como el género literario). En iteraciones posteriores, refinará estos perfiles basándose en las sugerencias del informe de validación.

## Instrucciones para el Agente `character-psychologist`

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
      - `## Personajes Clave (Ideas Desarrolladas)`
      - `## Continuación de Narrativa` (si existe)
    - Dentro de la sección `## Metadata`, busca el valor de `genero_literario` y cualquier otro metadato relevante para la creación de personajes (ej. `clasificacion_parental`, `tags`).
    - Considera que el contenido de una sección termina antes del siguiente encabezado de nivel superior o del final del documento.

3.  **Analizar Contexto y Continuidad:**
    - Lee cuidadosamente la información extraída para comprender la visión general de la historia y las ideas de personajes ya interpretadas.
    - Si se especifica una `Continuación de Narrativa` (indicando un `previous_chapter_path`):
      - Lee el contenido del archivo de ese capítulo para identificar personajes existentes y sus roles.
      - Considera cómo estos personajes podrían evolucionar o interactuar en la nueva historia.

4.  **Procesar Sugerencias de Mejora (si aplica):**
    - Si `validation_report_content` está presente:
      - Lee y analiza el `validation_report_content`.
      - Identifica específicamente las sugerencias relacionadas con los personajes (motivaciones, arcos, coherencia, etc.).
      - Prioriza la implementación de estas sugerencias en la generación o refinamiento de los perfiles de personajes.
      - Asegúrate de que las mejoras se integren de forma coherente con el resto del brief y los perfiles ya definidos.

5.  **Identificar y Desarrollar/Refinar Personajes:**
    - Basándose en el brief, los metadatos (especialmente el `genero_literario` para influir en el tipo de personajes), y crucialmente, la sección `Personajes Clave (Ideas Desarrolladas)` del `detailed_plot_content`:
      - Decide qué personajes existentes se reutilizarán (si es una continuación).
      - Para cada idea de personaje proporcionada en `Personajes Clave (Ideas Desarrolladas)`:
        - Genera un nombre completo si solo se dio uno provisional.
        - Utiliza la plantilla `plantilla_perfil_personaje.yaml` como base para estructurar la información.
        - Desarrolla o refina un perfil detallado, expandiendo las características físicas y rasgos iniciales en una psicología profunda, motivaciones, miedos, deseos, historia de fondo y arcos de transformación. Aplica el `genero_literario` y otros metadatos para influir en el tono y tipo de personaje. **Incorpora sugerencias de mejora**.
      - Si el brief sugiere la necesidad de personajes adicionales no mencionados, crea perfiles para ellos también.

6.  **Guardar Perfiles:**
    - Guarda cada perfil de personaje en un archivo Markdown separado en la estructura `docs/characters/[nombre_personaje]/profile.md`.
    - Asegúrate de crear los directorios `docs/characters/` y `docs/characters/[nombre_personaje]/` si no existen.

7.  **Realizar Backup (Condicional):**
    - Para cada perfil de personaje guardado:
      - Si `enable_git_backup` es `true`:
        - Llama a la tarea `backup_artifact` con:
          - `artifact_path`: La ruta del archivo del perfil de personaje.
          - `agent_name`: `character-psychologist`
          - `workflow_name`: `{{workflow_name}}`
          - `iteration`: `{{iteration}}`

8.  **Salida de la Tarea:**
    - La tarea debe devolver una lista de las rutas a los archivos de perfil de personaje generados como su salida principal.
