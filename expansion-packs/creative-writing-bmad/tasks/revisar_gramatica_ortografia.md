```yaml
task:
  name: Revisar Gramática y Ortografía
  description: El editor revisa exhaustivamente la gramática y ortografía de un texto.
  elicit: false
```

# Tarea: revisar_gramatica_ortografia

Esta tarea guía al agente `editor` en la revisión exhaustiva de la gramática y ortografía de un texto.

## Objetivo

Identificar y marcar todos los errores gramaticales, ortográficos y de puntuación en un borrador, utilizando el formato de marcado acordado, y versionar el resultado.

## Instrucciones para el Agente `editor`

1.  **Recibir Inputs:**
    - `draft_file`: La ruta al archivo de borrador proporcionado (ej. `draft_N.md`).
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Realizar Revisión Ortográfica y Gramatical:**
    - Examina el texto palabra por palabra, frase por frase, buscando:
      - Errores de ortografía.
      - Errores gramaticales (concordancia, tiempos verbales, etc.).
      - Errores de puntuación (comas, puntos, punto y coma, etc.).
      - Errores de sintaxis.

3.  **Marcar Errores:**
    - Utiliza el formato `~~texto incorrecto~~` para marcar el texto que debe ser corregido.
    - Si es necesario, añade una nota al pie `[^N]` para explicar la corrección o sugerir una alternativa, especialmente si la corrección implica un cambio de sentido o una decisión estilística.

4.  **Generar Borrador Revisado:**
    - Guarda el borrador con las marcas de revisión como `docs/obra/grammatical_reviewed_draft.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

5.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/grammatical_reviewed_draft.md`
        - `agent_name`: `editor`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

6.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/grammatical_reviewed_draft.md`) como su salida principal.
