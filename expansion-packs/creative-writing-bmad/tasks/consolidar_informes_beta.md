```yaml
task:
  name: Consolidar Informes Beta
  description: Consolida los informes generados por múltiples lectores beta.
  elicit: false
```

# Tarea: consolidar_informes_beta

Esta tarea guía al agente `story-director` en la consolidación de los informes generados por múltiples lectores beta.

## Objetivo

Recopilar los informes individuales de los lectores beta, extraer las puntuaciones y comentarios clave, calcular una puntuación media y generar un informe consolidado que resuma la retroalimentación general.

## Instrucciones para el Agente `story-director`

1.  **Recibir Inputs:**
    - `reports`: Una lista de rutas a los informes individuales de los lectores beta.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Recopilar Informes:**
    - Accede a los informes individuales de los lectores beta proporcionados en el `reports`. Estos informes estarán en formato Markdown y seguirán la estructura de `plantilla_informe_lector_beta.yaml`.

3.  **Extraer Puntuaciones y Comentarios:**
    - Para cada informe, identifica y extrae la puntuación numérica asignada por el lector beta.
    - Identifica y extrae los comentarios clave, tanto positivos como negativos, de cada informe.

4.  **Calcular Puntuación Media:**
    - Suma todas las puntuaciones extraídas y divídelas por el número total de informes para obtener una puntuación media.

5.  **Generar Informe Consolidado:**
    - Crea un nuevo documento Markdown (`docs/beta-reports/consolidated_report.md`) que incluya:
      - La puntuación media calculada.
      - Un resumen de los puntos fuertes recurrentes mencionados por los lectores.
      - Un resumen de las áreas de mejora recurrentes o críticas.
      - Cualquier comentario o sugerencia adicional que consideres relevante como `story-director`.
    - Asegúrate de que el informe consolidado sea claro, conciso y útil para el `writer`.

6.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/beta-reports/consolidated_report.md`
        - `agent_name`: `story-director`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

7.  **Salida de la Tarea:**
    - La tarea debe devolver la `average_score` como una salida para que el workflow pueda utilizarla en la decisión de continuar el ciclo beta.
    - También debe devolver la ruta del informe consolidado (`docs/beta-reports/consolidated_report.md`).
