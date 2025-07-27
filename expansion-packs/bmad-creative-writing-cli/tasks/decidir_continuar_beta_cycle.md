# decidir_continuar_beta_cycle

```yaml
task:
  name: Decidir Continuar Ciclo Beta
  description: Evalúa la puntuación media de los informes beta y decide si el ciclo de revisión beta debe continuar.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona la puntuación media actual del borrador y el número de iteración actual.

    **Instrucciones de Decisión:**
    1.  **Evaluar Puntuación:** Si la `puntuacion_media` es igual o superior a 7 (o el umbral que definamos), el borrador se considera aceptable para pasar a la siguiente fase.
    2.  **Evaluar Iteraciones:** Si el `numero_iteracion` es igual a 5 (el límite máximo), el ciclo debe detenerse independientemente de la puntuación.
    3.  **Decisión:**
        -   Si la puntuación es aceptable Y no se ha alcanzado el límite de iteraciones: `continue_loop: false` (el ciclo termina con éxito).
        -   Si la puntuación no es aceptable Y no se ha alcanzado el límite de iteraciones: `continue_loop: true` (el ciclo continúa).
        -   Si se ha alcanzado el límite de iteraciones: `continue_loop: false` (el ciclo termina por límite).
    4.  **Comunicar Decisión:** La tarea debe devolver un booleano `continue_loop` que el workflow utilizará para controlar el bucle.
```
