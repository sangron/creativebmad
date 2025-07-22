# generar_informe_lector_beta

```yaml
task:
  name: Generar Informe de Lector Beta
  description: Producir un documento con retroalimentación estructurada.
  implements: create-doc
  template: plantilla_informe_lector_beta.yaml
  elicit: true
  elicit-prompt: |
    Vamos a generar un informe de lector beta. Por favor, completa la plantilla de informe.
    *   Puedes usar el comando `create-doc plantilla_informe_lector_beta.yaml` para generar el documento.
```
