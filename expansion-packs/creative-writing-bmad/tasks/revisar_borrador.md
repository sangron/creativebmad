# revisar_borrador

```yaml
task:
  name: Revisar Borrador
  description: Revisa un archivo de borrador, marca errores y añade sugerencias.
  elicit: false
  inputs:
    - draft_file: La ruta al archivo de borrador (docs/obra/draft.md) que debe revisar.

  instructions:
    1.  **Leer Atentamente:** Lee el contenido completo del archivo `{{inputs.draft_file}}`.
    2.  **Marcar Errores:** Si encuentras errores gramaticales, ortográficos o de tipeo, enciérralos con el formato `~~texto con error~~`.
    3.  **Añadir Sugerencias:** Si tienes sugerencias de estilo, ritmo, trama o claridad, añade una nota al pie al final del párrafo correspondiente. Usa el formato `[^N]`, donde N es un número secuencial (1, 2, 3, etc.).
    4.  **Escribir Notas al Pie:** Al final del documento, escribe el contenido de cada nota al pie que hayas añadido. Usa el formato `[^N]: Tu sugerencia aquí.`.
    5.  **Guardar Resultado:** Guarda el resultado de tu revisión en el archivo `docs/obra/draft_final_edit.md`.
    6.  **Confirmar Finalización:** Si después de revisar el borrador no tienes absolutamente ninguna corrección o sugerencia que hacer, no crees un nuevo archivo y responde: "El borrador está limpio. No tengo sugerencias. Listo para generar el transcript."
```
