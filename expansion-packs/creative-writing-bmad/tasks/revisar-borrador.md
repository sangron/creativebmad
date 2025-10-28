```yaml
task:
  name: Revisar Borrador (Editor)
  description: El editor revisa el borrador en busca de mejoras.
  elicit: false
```

# Tarea: revisar-borrador

Esta tarea guía al agente `editor` en la revisión de un borrador, identificando áreas de mejora en estilo, fluidez, coherencia y estructura.

## Objetivo

Producir una versión revisada del borrador con comentarios y sugerencias para el `writer`, marcando los cambios de forma clara.

## Instrucciones para el Agente `editor`

1.  **Recibir Inputs:**
    - `draft_file`: La ruta al archivo del borrador a revisar.
    - `enable_git_backup`: Booleano que indica si se debe realizar el backup con Git.
    - `workflow_name`: Nombre del workflow actual para el mensaje de commit.
    - `iteration`: El número de iteración actual del workflow.

2.  **Revisar el Borrador:**
    - Lee cuidadosamente el contenido de `draft_file`.
    - Evalúa el texto en términos de:
      - **Estilo y Fluidez:** ¿La prosa es atractiva? ¿Hay repeticiones? ¿El ritmo es adecuado?
      - **Coherencia:** ¿La trama, los personajes y el mundo se mantienen consistentes?
      - **Claridad y Precisión:** ¿Las ideas se expresan de forma clara? ¿Hay ambigüedades?
      - **Impacto:** ¿La narrativa logra el efecto deseado en el lector?
      - **Gramática y Ortografía:** (Aunque hay una tarea específica para esto, realiza una revisión general).

3.  **Marcar Cambios y Añadir Comentarios:**
    - Utiliza el formato de marcado de Markdown para sugerir cambios:
      - `~~texto a eliminar~~` para tachar texto.
      - `**texto a añadir**` para resaltar adiciones.
      - `[^N]` para notas al pie con comentarios o explicaciones detalladas (ej. `[^1]: Considera reescribir esta frase para mayor impacto.`).
    - Añade comentarios constructivos y específicos que ayuden al `writer` a mejorar el texto.

4.  **Guardar el Borrador Revisado:**
    - Guarda el borrador con las marcas de revisión en `docs/obra/reviewed_draft_{{iteration}}.md`.
    - Asegúrate de crear el directorio `docs/obra/` si no existe.

5.  **Realizar Backup (Condicional):**
    - Si `enable_git_backup` es `true`:
      - Llama a la tarea `backup_artifact` con:
        - `artifact_path`: `docs/obra/reviewed_draft_{{iteration}}.md`
        - `agent_name`: `editor`
        - `workflow_name`: `{{workflow_name}}`
        - `iteration`: `{{iteration}}`

6.  **Salida de la Tarea:**
    - La tarea debe indicar la ruta del archivo generado (`docs/obra/reviewed_draft_{{iteration}}.md`) como su salida principal.
