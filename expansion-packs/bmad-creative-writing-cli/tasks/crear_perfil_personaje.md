# crear_perfil_personaje

```yaml
task:
  name: Crear Perfil de Personaje
  description: Detallar la psicología, motivaciones y arco de transformación de un personaje.
  implements: create-doc
  template: plantilla_perfil_personaje.yaml
  elicit: true
  elicit-prompt: |
    Vamos a crear un perfil de personaje. Por favor, completa la plantilla de perfil de personaje.
    *   Recuerda que los perfiles de personaje se guardan en la estructura: `/personajes/[nombre_personaje]/[aspecto].md`.
    *   Por ejemplo: `create-doc plantilla_perfil_personaje.yaml --output-path personajes/Erick/psicologia.md`
```
