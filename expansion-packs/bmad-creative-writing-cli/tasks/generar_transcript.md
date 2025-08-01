```yaml
task:
  name: Generar Transcript Limpio
  description: Crea una versión limpia de un borrador final, eliminando todas las marcas de revisión.
  elicit: false # Cambiado a false para uso en workflow automatizado
```

# Tarea: generar_transcript

Esta tarea guía al agente `editor` en la creación de una versión limpia de un borrador final, eliminando todas las marcas de revisión.

## Objetivo

Producir un `transcript.md` final sin marcas de edición, listo para la evaluación del lector beta o para la publicación.

## Instrucciones para el Agente `editor`

1.  **Recibir Inputs:**
    - `final_draft`: La ruta al archivo del borrador final (ej. `docs/obra/corrected_draft_X.md`) a partir del cual se debe generar el transcript.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Leer Contenido:**
    - Lee el contenido completo del archivo de borrador proporcionado en `final_draft`.

3.  **Eliminar Marcas de Revisión:**
    - **Eliminar Bloque de Idea:** Si existe un bloque de código ```idea ... ``` al principio, elimínalo por completo.
    - **Eliminar Texto Tachado:** Busca todo el texto que esté encerrado en `~~...~~` y elimínalo, conservando el texto circundante.
    - **Eliminar Notas al Pie:** Elimina todas las marcas de notas al pie (ej. `[^1]`, `[^2]`) del cuerpo del texto.
    - **Eliminar Definiciones de Notas:** Elimina todas las definiciones de notas al pie (ej. `[^1]: ...`) del final del documento.

4.  **Guardar Nuevo Archivo:**
    - Guarda el contenido limpio resultante en un nuevo archivo llamado `docs/transcripts/final_transcript.md`.
    - Asegúrate de crear el directorio `docs/transcripts/` si no existe.

5.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/transcripts/final_transcript.md`
        - `agent_name`: `editor`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

6.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/transcripts/final_transcript.md`) como su salida principal.