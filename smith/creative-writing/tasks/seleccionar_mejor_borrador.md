```yaml
task:
  name: Seleccionar Mejor Borrador Beta
  description: Identifica el borrador que obtuvo la puntuación media más alta durante el ciclo de evaluación beta.
  elicit: false # Cambiado a false para uso en workflow automatizado
```

# Tarea: seleccionar_mejor_borrador

Esta tarea guía al agente `story-director` en la identificación del borrador que obtuvo la puntuación media más alta durante el ciclo de evaluación beta.

## Objetivo

Seleccionar el borrador con la mejor puntuación media de los informes consolidados y guardarlo como el borrador beta final.

## Instrucciones para el Agente `story-director`

1.  **Recibir Inputs:**
    - `consolidated_reports_and_drafts`: Una lista de objetos, donde cada objeto contiene la ruta a un informe consolidado (`report_path`) y la ruta al borrador correspondiente (`draft_path`).
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Leer Informes Consolidados y Borradores:**
    - Para cada objeto en `consolidated_reports_and_drafts`:
      - Lee el contenido del `report_path` para extraer la `average_score`.
      - Lee el contenido del `draft_path`.

3.  **Identificar Mejor Puntuación:**
    - Compara las `average_score` de todos los informes consolidados.
    - Identifica la puntuación media más alta.

4.  **Seleccionar Borrador:**
    - Identifica el `draft_path` correspondiente a la puntuación media más alta.
    - Si hay empates, selecciona el borrador de la iteración más reciente.

5.  **Guardar Borrador Seleccionado:**
    - Copia el contenido del borrador seleccionado a una nueva ruta de salida: `docs/obra/final_beta_draft.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

6.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/final_beta_draft.md`
        - `agent_name`: `story-director`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`
        - `commit_message`: "[{{agent_name}}] [{{workflow_name}}] Selecciona el mejor borrador beta (Iteración {{iteration}})"

7.  **Salida de la Tarea:**
    - La tarea debe devolver la ruta al borrador seleccionado (`docs/obra/final_beta_draft.md`) como su salida principal.