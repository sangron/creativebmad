# Tarea: handle_continuation_merge

Esta tarea gestiona la lógica de `git merge` cuando la historia es una continuación de un capítulo anterior.

## Objetivo

Realizar un `git merge` desde la rama del capítulo de origen a la rama actual, asegurando la integración del historial de versiones.

## Instrucciones para el Agente

1.  **Recibir Inputs:**
    - `initial_brief_output`: El contenido completo del brief generado y re-interpretado por el `story-director`.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).

2.  **Extraer Información de Continuación:**
    - Analiza el `initial_brief_output` y extrae el texto bajo el encabezado `## Continuación de Narrativa`.
    - De este texto, identifica la ruta al capítulo/episodio anterior (el `previous_chapter_path`).
    - Si no se encuentra una ruta válida, la tarea debe terminar sin realizar ninguna acción de merge.

3.  **Determinar Nombre de Rama de Origen:**
    - Del `previous_chapter_path`, extrae el nombre del archivo sin la extensión `.md`.
    - Este nombre de archivo será el nombre de la rama de origen para el merge. Por ejemplo, si la ruta es `docs/final_products/capitulo_1.md`, la rama de origen será `capitulo_1`.

4.  **Realizar Git Merge:**
    - Ejecuta el comando de shell: `git merge {{nombre_rama_origen}}`
    - **Importante:** El agente debe estar preparado para manejar la salida de este comando. Si hay conflictos de merge, el agente debe:
      - Imprimir un mensaje claro al usuario indicando que hay conflictos y que se requiere intervención manual para resolverlos.
      - Instruir al usuario sobre cómo resolver los conflictos (ej. `git status`, editar archivos, `git add`, `git commit`).
      - La tarea no puede resolver conflictos automáticamente.

5.  **Realizar Commit de Merge (si no hay conflictos):**
    - Si el merge se completa sin conflictos, la tarea debe realizar un commit automático del merge.
    - Ejecuta el comando de shell: `git commit -m "[{{workflow_name}}] Merge de rama de continuación: {{nombre_rama_origen}}"`

## Consideraciones:

- Esta tarea asume que la rama de origen ya existe en el repositorio local.
- La convención de nombres de ramas para los capítulos de origen debe ser consistente (ej. el nombre del archivo final del capítulo sin extensión).
