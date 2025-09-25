name: sincronizar_perfiles_desde_obra
description: >
  Lee la obra final, carga los perfiles de personajes existentes, 
  y luego actualiza esos perfiles o crea nuevos basados en el contenido de la obra.

inputs:
  - name: obra_path
    description: Ruta al archivo de la obra final.
    type: string
  - name: existing_profiles_path
    description: Ruta al directorio que contiene los perfiles de personajes existentes.
    type: string
  - name: enable_git_backup
    description: Si es true, versiona los artefactos con Git.
    type: boolean
    default: true

steps:
  - step: 1
    description: Cargar todos los perfiles de personajes existentes.
    action: read_directory
    args:
      path: "{{existing_profiles_path}}"
    output_to: existing_profiles

  - step: 2
    description: Cargar el contenido de la obra final.
    action: read_file
    args:
      path: "{{obra_path}}"
    output_to: obra_content

  - step: 3
    description: >
      Analizar la obra para identificar todos los personajes mencionados y sus acciones, 
      diálogos y desarrollo. Comparar con los perfiles existentes.
    action: llm_analyze
    args:
      context: "{{obra_content}}"
      existing_data: "{{existing_profiles}}"
      prompt: >
        Analiza el texto de la obra y los perfiles existentes. 
        1. Extrae una lista de TODOS los personajes que aparecen o son mencionados.
        2. Para cada personaje, determina si ya existe un perfil.
        3. Si existe, actualiza el perfil con cualquier nueva información, diálogo clave, cambio en su arco o relación.
        4. Si NO existe, crea un nuevo perfil de personaje completo usando la plantilla `plantilla_perfil_personaje.yaml`.
        5. Devuelve una lista de archivos para escribir (con su ruta completa en `{{existing_profiles_path}}` y su contenido) en formato JSON: `[{"path": "...", "content": "..."}, ...]`.
    output_to: files_to_write

  - step: 4
    description: Escribir los perfiles de personajes actualizados y nuevos en el disco.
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
            agent_name: "character-psychologist"
            workflow_name: "post-writing-synchronization-workflow"
            commit_message: "[character-psychologist] [post-writing-synchronization] Sincroniza perfil {{file_item.path | basename}}"

  - step: 6
    description: Generar un informe de los cambios realizados.
    action: generate_report
    args:
      prompt: >
        Basado en los archivos escritos (`{{files_to_write}}`), genera un resumen de los perfiles que fueron actualizados y los que fueron creados.
    output_to: character_sync_report
