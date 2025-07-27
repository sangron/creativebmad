# generar_transcript

````yaml
task:
  name: Generar Transcript
  description: Crea una versión limpia de un borrador final, eliminando todas las marcas de revisión.
  elicit: true
  elicit-prompt: |
    Por favor, proporciona la ruta al archivo de borrador final (ej. draft_2.md) a partir del cual debo generar el transcript.

    **Instrucciones de Generación:**
    1.  **Leer Contenido:** Lee el contenido completo del archivo de borrador proporcionado.
    2.  **Eliminar Bloque de Idea:** Si existe un bloque de código ```idea ... ``` al principio, elimínalo por completo.
    3.  **Eliminar Texto Tachado:** Busca todo el texto que esté encerrado en `~~...~~` y elimínalo, conservando el texto circundante.
    4.  **Eliminar Notas al Pie:** Elimina todas las marcas de notas al pie (ej. `[^1]`, `[^2]`) del cuerpo del texto.
    5.  **Eliminar Definiciones de Notas:** Elimina todas las definiciones de notas al pie (ej. `[^1]: ...`) del final del documento.
    6.  **Guardar Nuevo Archivo:** Guarda el contenido limpio resultante en un nuevo archivo llamado `transcript.md` en la misma ubicación que el archivo de origen.
````
