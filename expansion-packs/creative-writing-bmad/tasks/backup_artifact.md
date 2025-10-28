# Tarea: backup_artifact

Esta tarea realiza un `git add` y `git commit` de un artefacto específico.

## Objetivo

Versionar un artefacto generado o modificado por un agente, registrando el cambio en el repositorio Git.

## Instrucciones para el Agente

1.  **Recibir Inputs:**
    - `artifact_path`: La ruta absoluta al artefacto que se va a versionar.
    - `agent_name`: El nombre del agente que generó/modificó el artefacto (ej. `story-director`).
    - `workflow_name`: El nombre del workflow que está en ejecución (ej. `initial-story-generation-workflow`).
    - `iteration`: El número de iteración actual del workflow (opcional, para ciclos de mejora).
    - `commit_message`: (Opcional) Un mensaje de commit personalizado. Si se proporciona, anula la generación automática del mensaje.

2.  **Añadir al Staging Area:**
    - Ejecuta el comando de shell: `git add "{{artifact_path}}"`

3.  **Realizar Commit:**
    - Construye el mensaje de commit:
      - Si `commit_message` está presente: `"{{commit_message}}"`
      - Si `commit_message` no está presente:
        - Si `iteration` está presente: `"[{{agent_name}}] [{{workflow_name}}] Iteración {{iteration}}: Actualiza {{artifact_path | basename}}"`
        - Si `iteration` no está presente: `"[{{agent_name}}] [{{workflow_name}}]: Genera {{artifact_path | basename}}"`
    - Ejecuta el comando de shell: `git commit -m "[Mensaje de commit construido]"`

## Consideraciones:

- Esta tarea asume que Git ya está inicializado en el directorio raíz del proyecto.
- `basename` es un filtro de ejemplo para obtener solo el nombre del archivo. Asegúrate de que tu entorno de ejecución soporte este tipo de filtros o ajusta la lógica para extraer el nombre del archivo de la ruta.