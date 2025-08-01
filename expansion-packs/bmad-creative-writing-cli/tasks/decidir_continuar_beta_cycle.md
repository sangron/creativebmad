```yaml
task:
  name: Decidir Continuar Ciclo Beta
  description: Evalúa la puntuación media de los informes beta y decide si el ciclo de revisión beta debe continuar.
  elicit: false # Cambiado a false para uso en workflow automatizado
```

# Tarea: decidir_continuar_beta_cycle

Esta tarea guía al agente `story-director` en la evaluación de la puntuación media de los informes beta y decide si el ciclo de revisión beta debe continuar.

## Objetivo

Determinar si el borrador ha alcanzado una calidad suficiente para avanzar a la siguiente fase o si requiere más iteraciones de revisión beta, basándose en la puntuación media y el número de iteración.

## Instrucciones para el Agente `story-director`

1.  **Recibir Inputs:**
    - `puntuacion_media`: La puntuación media calculada a partir de los informes beta consolidados.
    - `numero_iteracion`: El número de iteración actual del ciclo beta.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git (no se usa directamente en esta tarea, pero se propaga).
    - `workflow_name`: Nombre del workflow actual (no se usa directamente en esta tarea, pero se propaga).
    - `iteration`: El número de iteración actual del workflow (no se usa directamente en esta tarea, pero se propaga).

2.  **Evaluar Puntuación:**
    - Si la `puntuacion_media` es igual o superior a 4 (según tu criterio de 4 o 5 para avanzar), el borrador se considera aceptable para pasar a la siguiente fase.

3.  **Evaluar Iteraciones:**
    - Si el `numero_iteracion` es igual a 5 (el límite máximo de iteraciones), el ciclo debe detenerse independientemente de la puntuación.

4.  **Decisión:**
    - Inicializa `continue_loop` a `false`.
    - Si la `puntuacion_media` es menor que 4 Y el `numero_iteracion` es menor que 5: `continue_loop` debe ser `true` (el ciclo continúa).

5.  **Salida de la Tarea:**
    - La tarea debe devolver un booleano `continue_loop` que el workflow utilizará para controlar el bucle.