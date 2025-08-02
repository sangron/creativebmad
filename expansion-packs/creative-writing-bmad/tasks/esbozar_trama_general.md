# esbozar_trama_general

```yaml
task:
  name: Esbozar Trama General
  description: Crear una sinopsis o un resumen de la historia.
  implements: create-doc
  template: plantilla_sinopsis_historia.yaml
  elicit: true
  elicit-prompt: |
    Vamos a esbozar la trama general de tu historia. Por favor, completa la plantilla de sinopsis.
    *   Recuerda que las sinopsis se guardan en la estructura: `/[tipo_narrativa][numero]/episodio[numero]/historia.md`.
    *   Por ejemplo: `create-doc plantilla_sinopsis_historia.yaml --output-path serie1/episodio1/historia.md`
```
