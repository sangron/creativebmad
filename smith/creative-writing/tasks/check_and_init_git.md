# Tarea: check_and_init_git

Esta tarea verifica si el directorio actual es un repositorio Git, lo inicializa si no lo es, crea/actualiza un `.gitignore`, realiza un commit inicial si es necesario, y crea/cambia a una rama basada en el nombre del archivo de visión.

## Objetivo
Asegurar que el proyecto esté bajo control de versiones Git, que se ignoren los archivos temporales, que haya un commit inicial y que se trabaje en una rama dedicada a la visión inicial de la historia.

## Instrucciones para el Agente

**Nota Importante sobre `.gitignore`:** Recuerda que, aunque este flujo de trabajo gestiona `.gitignore`, en otras tareas podrías necesitar acceder a archivos que normalmente están ignorados. Si no encuentras un archivo esperado, intenta buscarlo de nuevo desactivando temporalmente las reglas de `.gitignore` en tu herramienta de búsqueda de archivos.

1.  **Recibir Input:**
    *   `vision_file_path`: La ruta al archivo de visión inicial (ej. `vision_inicial.md`).

2.  **Verificar Estado de Git:**
    *   Ejecuta el comando de shell: `git status`
    *   Analiza la salida para determinar si el directorio actual es un repositorio Git.

3.  **Inicializar Git (si es necesario):**
    *   Si no es un repositorio Git, ejecuta: `git init`

4.  **Gestionar .gitignore:**
    *   Define el contenido deseado para `.gitignore`:
        ```
        .bmad*
        .gemini
        ```
    *   Crea o actualiza el archivo `.gitignore` en la raíz del proyecto con este contenido.

5.  **Realizar Commit Inicial (si no hay commits):**
    *   Verifica si existen commits previos. Puedes usar `git rev-parse --verify HEAD` (fallará si no hay commits).
    *   Si no hay commits:
        *   Añade solo el archivo `.gitignore`: `git add .gitignore`
        *   Realiza el commit con un mensaje simple y directo: `git commit -m "Initial commit with .gitignore"`
        *   **Importante:** No incluyas ningún otro archivo en este commit inicial.
        *   **Importante:** si no funciona el commit por un error es probable que tengas que crear un archivo temporal `WriteFile Writing to .git\COMMIT_EDITMSG_TEMP` y luego ejecutar el commit `Shell git commit -F .git/COMMIT_EDITMSG_TEMP`

6.  **Obtener Rama Principal:**
    *   Obtén el nombre de la rama actual/principal (ej. `main` o `master`) con `git rev-parse --abbrev-ref HEAD`.

7.  **Asegurate de estar en la Rama Principal:**
    *   Si HEAD no es master o main
    *   Ejecuta: `git checkout master` (o main).

8.  **Extraer Nombre de Rama para la Visión:**
    *   Del `vision_file_path`, extrae solo el nombre del archivo sin la extensión `.md`.
    *   Por ejemplo, si `vision_file_path` es `vision_inicial.md`, el nombre de la rama debe ser `vision_inicial`.

9.  **Crear y Cambiar a Rama de la Visión:**
    *   Crea una nueva rama con el nombre extraído en el paso anterior.
    *   Ejecuta: `git checkout -b vision_inicial` (o el nombre de rama derivado).
    *   **Importante:** No uses nombres de rama genéricos. El nombre debe reflejar la visión. 

10. **Realizar Commit de la Visión:**
    *   Añade todos los archivo: `git add .`
    *   Realiza el commit con un mensaje simple y directo: `git commit -m "feat: vision inicial."`

## Consideraciones:
*   Esta tarea debe ejecutarse en el directorio raíz del proyecto.
*   Asegúrate de que el nombre de la rama sea válido para Git.