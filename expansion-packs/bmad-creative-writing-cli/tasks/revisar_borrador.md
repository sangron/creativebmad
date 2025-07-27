# revisar_borrador

```yaml
task:
  name: Revisar Borrador
  description: Revisa un archivo de borrador, marca errores y añade sugerencias.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona la ruta al archivo de borrador (draft_N.md) que debo revisar.

    **Instrucciones de Revisión:**
    1.  **Leer Atentamente:** Lee el contenido completo del archivo proporcionado.
    2.  **Marcar Errores:** Si encuentras errores gramaticales, ortográficos o de tipeo, enciérralos con el formato `~~texto con error~~`.
    3.  **Añadir Sugerencias:** Si tienes sugerencias de estilo, ritmo, trama o claridad, añade una nota al pie al final del párrafo correspondiente. Usa el formato `[^N]`, donde N es un número secuencial (1, 2, 3, etc.).
    4.  **Escribir Notas al Pie:** Al final del documento, escribe el contenido de cada nota al pie que hayas añadido. Usa el formato `[^N]: Tu sugerencia aquí.`.
    5.  **Nombrar Nuevo Archivo:** Guarda el resultado de tu revisión en un nuevo archivo, incrementando el número del borrador original en 1. (Ej. `draft_0.md` se convierte en `draft_1.md`).
    6.  **Confirmar Finalización:** Si después de revisar el borrador no tienes absolutamente ninguna corrección o sugerencia que hacer, no crees un nuevo archivo y responde: "El borrador está limpio. No tengo sugerencias. Listo para generar el transcript."
```
