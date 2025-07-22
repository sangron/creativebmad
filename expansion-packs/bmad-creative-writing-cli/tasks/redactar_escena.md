# redactar_escena

```yaml
task:
  name: Redactar Escena/Capítulo
  description: Escribir el contenido narrativo, diálogos y descripciones.
  implements: create-doc
  template: plantilla_borrador_escena.yaml
  elicit: true
  elicit-prompt: |
    Vamos a redactar una escena o capítulo. Por favor, completa la plantilla de borrador de escena.
    *   Recuerda que los elementos narrativos se guardan en la estructura: `/[tipo_narrativa][numero]/episodio[numero]/[elemento].md`.
    *   Por ejemplo: `create-doc plantilla_borrador_escena.yaml --output-path serie1/episodio2/escenas.md`
```
