```yaml
task:
  name: Evaluar Transcript (Beta Reader)
  description: Evalúa un transcript desde la perspectiva de un perfil de lector específico y genera un informe.
  elicit: false # Cambiado a false para uso en workflow automatizado
```

# Tarea: evaluar_transcript

Esta tarea guía al agente `beta-reader` en la evaluación de un transcript desde la perspectiva de un perfil de lector específico y la generación de un informe.

## Objetivo

Generar un informe estructurado con una puntuación numérica, evaluando el `transcript` basándose en el perfil de lector asignado.

## Instrucciones para el Agente `beta-reader`

1.  **Recibir Inputs:**
    - `transcript_file`: La ruta al archivo de transcript que debe evaluar.
    - `reader_profile_name`: El nombre del perfil del lector (ej. `teen-fan`, `academic`).
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Asimilar Perfil:**
    - Antes que nada, lee detenidamente el perfil de lector que se te ha proporcionado en los `knowledge_files`. Debes encarnar completamente esa personalidad y sus criterios de evaluación.

3.  **Leer Transcript:**
    - Lee la obra contenida en el archivo de `transcript_file`.

4.  **Generar Informe:**
    - Utiliza la plantilla `plantilla_informe_lector_beta.yaml` para crear tu informe.
    - Completa todos los campos del informe, prestando especial atención a la puntuación numérica. Tu puntuación y tus comentarios deben ser coherentes con el perfil de lector que estás interpretando.

5.  **Guardar Informe:**
    - Guarda el informe en un nuevo archivo. El nombre debe ser descriptivo, por ejemplo: `docs/beta-reports/beta_report_{{reader_profile_name}}.md`.
    - Asegúrate de crear el directorio `docs/beta-reports/` si no existe.

6.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/beta-reports/beta_report_{{reader_profile_name}}.md`
        - `agent_name`: `beta-reader`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

7.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/beta-reports/beta_report_{{reader_profile_name}}.md`) como su salida principal.