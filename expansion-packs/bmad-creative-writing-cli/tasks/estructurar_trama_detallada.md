# estructurar_trama_detallada

```yaml
task:
  name: Estructurar Trama Detallada
  description: Aplicar modelos de trama (tres actos, viaje del héroe).
  elicit: true
  elicit-prompt: |
    ¿Qué modelo de estructura de trama te gustaría usar?
    1.  Estructura de Tres Actos
    2.  El Viaje del Héroe
    3.  Otro (por favor, especifica)

    Una vez que elijas, usaré la plantilla correspondiente para guiarte en la estructuración de tu trama.
    *   Recuerda que las estructuras de trama se guardan en la estructura: `/[tipo_narrativa][numero]/episodio[numero]/[elemento].md`.
    *   Por ejemplo: `create-doc plantilla_estructura_tres_actos.yaml --output-path serie1/episodio1/estructura.md`
```
