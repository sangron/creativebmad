name: sincronizar_mundo_desde_obra
description: >
  Lee la obra final, carga la documentación del mundo existente, 
  y luego actualiza o crea nuevos artefactos del mundo basados en el contenido de la obra.

inputs:
  - name: obra_path
    description: Ruta al archivo de la obra final.
    type: string
  - name: existing_world_path
    description: Ruta al directorio que contiene la documentación del mundo existente.
    type: string
  - name: enable_git_backup
    description: Si es true, versiona los artefactos con Git.
    type: boolean
    default: true

steps:
  - step: 1
    description: Cargar toda la documentación del mundo existente.
    action: read_directory
    args:
      path: "{{existing_world_path}}"
    output_to: existing_world_docs

  - step: 2
    description: Cargar el contenido de la obra final.
    action: read_file
    args:
      path: "{{obra_path}}"
    output_to: obra_content

  - step: 3
    description: >
      Analizar la obra para identificar todos los elementos del mundo (lugares, objetos, historia, etc.).
      Comparar con la documentación existente.
    action: llm_analyze
    args:
      context: "{{obra_content}}"
      existing_data: "{{existing_world_docs}}"
      prompt: >
        Analiza el texto de la obra y la documentación del mundo existente. 
        1. Extrae una lista de TODOS los elementos del mundo (lugares, objetos, lore, etc.) que aparecen o son mencionados.
        2. Para cada elemento, determina si ya existe un documento que lo describa.
        3. Si existe, actualiza el documento con cualquier nueva información o detalle revelado en la obra.
        4. Si NO existe, crea un nuevo documento para ese elemento.
        5. Devuelve una lista de archivos para escribir (con su ruta completa en `{{existing_world_path}}` y su contenido) en formato JSON: `[{"path": "...", "content": "..."}, ...]`.
    output_to: files_to_write

  - step: 4
    description: Escribir los documentos del mundo actualizados y nuevos en el disco.
    action: write_files
    args:
      files: "{{files_to_write}}"

  - step: 5
    description: Versionar cada artefacto modificado o creado si el backup está habilitado.
    condition: "{{enable_git_backup}} == true"
    action: loop
    args:
      items: "{{files_to_write}}"
      as: file_item
      do:
        - task: backup_artifact
          args:
            artifact_path: "{{file_item.path}}"
            agent_name: "world-builder"
            workflow_name: "post-writing-synchronization-workflow"
            commit_message: "[world-builder] [post-writing-synchronization] Sincroniza artefacto {{file_item.path | basename}}"

  - step: 6
    description: Generar un informe de los cambios realizados.
    action: generate_report
    args:
      prompt: >
        Basado en los archivos escritos (`{{files_to_write}}`), genera un resumen de los documentos del mundo que fueron actualizados y los que fueron creados.
    output_to: world_sync_report
