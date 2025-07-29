# Tarea: check_and_init_git

Esta tarea verifica si el directorio actual es un repositorio Git, lo inicializa si no lo es, crea/actualiza un `.gitignore`, y crea/cambia a una rama basada en el nombre del archivo de visión.

## Objetivo

Asegurar que el proyecto esté bajo control de versiones Git, que se ignoren los archivos temporales y que se trabaje en una rama dedicada a la visión inicial de la historia.

## Instrucciones para el Agente

1.  **Recibir Input:**
    - `vision_file_path`: La ruta al archivo de visión inicial (ej. `docs/my_story_vision.md`).

2.  **Verificar Estado de Git:**
    - Ejecuta el comando de shell: `git status`
    - Analiza la salida para determinar si el directorio actual es un repositorio Git.

3.  **Inicializar Git (si es necesario):**
    - Si la salida de `git status` indica que no es un repositorio Git:
      - Ejecuta el comando de shell: `git init`
      - Imprime un mensaje informativo indicando que Git ha sido inicializado.

4.  **Gestionar .gitignore:**
    - Verifica si el archivo `.gitignore` existe en la raíz del proyecto.
    - Si no existe:
      - Crea el archivo `.gitignore`.
      - Añade las siguientes líneas al `.gitignore`:
        ```
        .bmad*
        .gemini
        ```
      - Imprime un mensaje indicando que `.gitignore` ha sido creado.
    - Si existe:
      - Lee el contenido actual de `.gitignore`.
      - Si las líneas `.bmad*` o `.gemini` no están presentes, añádelas al final del archivo.
      - Imprime un mensaje indicando que `.gitignore` ha sido actualizado (o que ya contenía las entradas).

5.  **Obtener Rama Actual:**
    - Ejecuta el comando de shell: `git rev-parse --abbrev-ref HEAD` para obtener el nombre de la rama actual (ej. `main` o `master`).

6.  **Extraer Nombre de Rama para la Visión:**
    - Del `vision_file_path`, extrae solo el nombre del archivo sin la extensión `.md`.
    - Por ejemplo, si `vision_file_path` es `docs/vision_inicial.md`, el nombre de la rama será `vision_inicial`.

7.  **Crear y Cambiar a Rama Nueva:**
    - Ejecuta el comando de shell: `git checkout -b {{nombre_rama_vision}} {{nombre_rama_actual}}`
    - Imprime un mensaje confirmando que se ha creado y cambiado a la nueva rama.

## Consideraciones:

- Esta tarea debe ejecutarse en el directorio raíz del proyecto.
- Asegúrate de que el nombre de la rama sea válido para Git (sin espacios, caracteres especiales, etc.). Si el nombre del archivo de visión contiene caracteres no válidos, deberás adaptarlo.
