```yaml
task:
  name: Finalizar Obra
  description: Realiza las acciones finales sobre el borrador aprobado, como renombrar, mover o preparar para publicación.
  elicit: false # Cambiado a false para uso en workflow automatizado
```

# Tarea: finalizar_obra

Esta tarea guía al agente `bmad-master` en la realización de las acciones finales sobre el borrador aprobado.

## Objetivo

Copiar el borrador final a un archivo `final.md` y versionarlo, marcando la obra como completada.

## Instrucciones para el Agente `bmad-master`

1.  **Recibir Inputs:**
    - `final_draft_path`: La ruta al borrador final aprobado.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Copiar y Renombrar:**
    - Lee el contenido del archivo `final_draft_path`.
    - Guarda este contenido en un nuevo archivo llamado `docs/obra/final.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

3.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/final.md`
        - `agent_name`: `bmad-master`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`
        - `commit_message`: "[{{agent_name}}] [{{workflow_name}}] Obra finalizada: docs/obra/final.md"

4.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/final.md`) como su salida principal.