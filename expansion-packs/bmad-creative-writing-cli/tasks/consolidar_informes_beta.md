# Tarea: consolidar_informes_beta

Esta tarea guía al agente `story-director` en la consolidación de los informes generados por múltiples lectores beta.

## Objetivo

Recopilar los informes individuales de los lectores beta, extraer las puntuaciones y comentarios clave, calcular una puntuación media y generar un informe consolidado que resuma la retroalimentación general.

## Instrucciones para el Agente `story-director`

1.  **Recopilar Informes:**
    - Accede a los informes individuales de los lectores beta proporcionados en el `input` (`reports`). Estos informes estarán en formato Markdown y seguirán la estructura de `plantilla_informe_lector_beta.yaml`.

2.  **Extraer Puntuaciones y Comentarios:**
    - Para cada informe, identifica y extrae la puntuación numérica asignada por el lector beta.
    - Identifica y extrae los comentarios clave, tanto positivos como negativos, de cada informe.

3.  **Calcular Puntuación Media:**
    - Suma todas las puntuaciones extraídas y divídelas por el número total de informes para obtener una puntuación media.

4.  **Generar Informe Consolidado:**
    - Crea un nuevo documento Markdown (`consolidated_report_{{loop.iteration}}.md`) que incluya:
      - La puntuación media calculada.
      - Un resumen de los puntos fuertes recurrentes mencionados por los lectores.
      - Un resumen de las áreas de mejora recurrentes o críticas.
      - Cualquier comentario o sugerencia adicional que consideres relevante como `story-director`.
    - Asegúrate de que el informe consolidado sea claro, conciso y útil para el `writer`.

5.  **Formato de Salida:**
    - El resultado debe ser un archivo Markdown (`.md`) que contenga el informe consolidado.
    - La tarea debe devolver la `average_score` como una salida para que el workflow pueda utilizarla en la decisión de continuar el ciclo beta.
