# preparar_borrador_beta

```yaml
task:
  name: Preparar Borrador para Beta
  description: Prepara una versión del borrador para ser evaluada por los lectores beta.
  elicit: false
  inputs:
    - source_draft: La ruta al archivo de borrador que deseas preparar para los lectores beta.
    - iteration: El número de iteración actual del workflow.

  instructions:
    1.  **Revisar y Modificar (si aplica):** Si `iteration` es mayor que 1, lee el informe consolidado de feedback beta de la iteración anterior (ubicado en `docs/beta-reports/consolidated_report_{{iteration - 1}}.md`). El `writer` debe revisar el `source_draft` y aplicar las mejoras sugeridas en ese informe para crear una nueva versión del borrador. Si `iteration` es 1, simplemente usa el `source_draft` tal cual.
    2.  **Copiar:** Crea una copia del borrador (modificado o no) en la ruta `docs/obra/draft.md`.
    3.  **Confirmar:** Una vez copiado, confirma que el borrador está listo para ser distribuido a los lectores beta.
```
