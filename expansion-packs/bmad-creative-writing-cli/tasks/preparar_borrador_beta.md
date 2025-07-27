# preparar_borrador_beta

```yaml
task:
  name: Preparar Borrador para Beta
  description: Prepara una versión del borrador para ser evaluada por los lectores beta.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona la ruta al archivo de borrador que deseas preparar para los lectores beta.

    **Instrucciones de Preparación:**
    1.  **Revisar:** Asegúrate de que el borrador esté en un estado que consideres listo para una primera evaluación externa.
    2.  **Copiar:** Crea una copia del borrador en la ruta de salida especificada por el workflow (ej. `docs/drafts/beta_round_X.md`).
    3.  **Confirmar:** Una vez copiado, confirma que el borrador está listo para ser distribuido a los lectores beta.
```
