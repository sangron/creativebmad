```yaml
task:
  name: Revisar Observaciones (Writer)
  description: El escritor revisa y corrige el borrador basándose en las observaciones del editor.
  elicit: false
```

# Tarea: revisar_observaciones

Esta tarea guía al agente `writer` en la revisión y corrección de un borrador basándose en las observaciones del `editor`.

## Objetivo

Integrar las correcciones y sugerencias del editor en el borrador, produciendo una nueva versión mejorada.

## Instrucciones para el Agente `writer`

1.  **Recibir Inputs:**
    - `draft_file`: La ruta al archivo del borrador editado por el `editor`.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Analizar el Borrador Editado:**
    - Lee el archivo `draft_file` proporcionado por el `editor`.
    - Identifica los `~~textos tachados~~` (errores a corregir) y las notas al pie `[^N]` (sugerencias y comentarios).

3.  **Aplicar Correcciones:**
    - Corrige los errores marcados por el `editor` eliminando el texto tachado y reemplazándolo con la versión correcta.
    - Evalúa las sugerencias y comentarios en las notas al pie. Decide cuáles integrar para mejorar el texto.

4.  **Mantener la Coherencia:**
    - Asegúrate de que las modificaciones mantengan la coherencia con la trama, los personajes y el estilo general de la obra.
    - No introduzcas nuevos errores o inconsistencias.

5.  **Generar Nueva Versión:**
    - Guarda el borrador revisado como `docs/obra/draft.md`, listo para ser enviado de nuevo al `editor` si es necesario, o para el siguiente paso del workflow.
    - Asegúrate de que el nuevo archivo no contenga las marcas de revisión del editor (`~~` y `[^N]`) que ya han sido procesadas.

6.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/draft.md`
        - `agent_name`: `writer`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

7.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/draft.md`) como su salida principal.
