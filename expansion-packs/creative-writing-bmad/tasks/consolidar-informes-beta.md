# consolidar-informes-beta

```yaml
task:
  name: Consolidar Informes Beta
  description: Recopila y consolida múltiples informes de lectores beta, calcula la puntuación media y genera un informe unificado.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona las rutas a los informes de lectores beta que deseas consolidar (separados por comas).

    **Instrucciones de Consolidación:**
    1.  **Leer Informes:** Lee el contenido de cada informe de lector beta proporcionado.
    2.  **Extraer Puntuaciones:** Para cada informe, extrae la `PUNTUACIÓN_FINAL` (el número después de "PUNTUACIÓN_FINAL: /10").
    3.  **Calcular Media:** Calcula la puntuación media de todos los informes.
    4.  **Generar Informe Consolidado:** Crea un nuevo informe que incluya:
        -   Un resumen de los comentarios clave de cada informe individual.
        -   La puntuación media calculada.
        -   Una recomendación sobre si el borrador está listo para la siguiente fase o necesita más revisión.
    5.  **Guardar Informe:** Guarda el informe consolidado en la ruta de salida especificada por el workflow (ej. `docs/beta-reports/consolidated_report_X.md`).
    6.  **Devolver Puntuación:** La tarea debe devolver la puntuación media calculada como un output numérico para que el workflow pueda usarla en la lógica de decisión.
```
