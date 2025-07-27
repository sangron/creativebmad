# seleccionar_mejor_borrador

```yaml
task:
  name: Seleccionar Mejor Borrador Beta
  description: Identifica el borrador que obtuvo la puntuación media más alta durante el ciclo de evaluación beta.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona una lista de todos los informes consolidados y las rutas a los borradores correspondientes.

    **Instrucciones de Selección:**
    1.  **Leer Informes Consolidados:** Lee todos los informes consolidados proporcionados.
    2.  **Extraer Puntuaciones y Versiones:** Para cada informe, extrae la puntuación media y la versión del borrador asociada.
    3.  **Identificar Mejor Puntuación:** Encuentra la puntuación media más alta.
    4.  **Seleccionar Borrador:** Identifica el borrador correspondiente a la puntuación más alta.
    5.  **Copiar Borrador:** Copia el contenido del borrador seleccionado a una nueva ruta de salida (ej. `docs/final_beta_draft.md`).
    6.  **Devolver Ruta:** La tarea debe devolver la ruta al borrador seleccionado.
```
