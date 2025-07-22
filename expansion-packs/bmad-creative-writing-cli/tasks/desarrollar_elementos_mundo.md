# desarrollar_elementos_mundo

```yaml
task:
  name: Desarrollar Elementos del Mundo
  description: Creación de la geografía, cultura, historia del universo ficticio.
  implements: create-doc
  template: plantilla_biblia_mundo_ficcion.yaml
  elicit: true
  elicit-prompt: |
    Vamos a desarrollar el mundo de tu historia. Por favor, proporciona detalles para las siguientes secciones:
    *   Recuerda que los elementos del mundo se guardan en la estructura: `/mundos/[nombre_lugar]/[aspecto].md`.
    *   Por ejemplo: `create-doc plantilla_biblia_mundo_ficcion.yaml --output-path mundos/Nambu/geografia.md`
    1.  **Cosmología y Física:** ¿Cuáles son las leyes naturales? ¿Existe un sistema de magia o ciencia? ¿Cómo funciona?
    2.  **Geografía:** Describe el mapa del mundo, el clima, los ecosistemas y los lugares clave.
    3.  **Historia y Cronología:** ¿Cuáles son los eventos históricos más importantes? ¿Existen mitos o leyendas relevantes?
    4.  **Culturas y Sociedades:** Describe las facciones, grupos, costumbres, tradiciones y la estructura social y política.
    5.  **Especies y Criaturas:** ¿Qué razas inteligentes habitan este mundo? ¿Cómo es la flora y fauna?
```
