# TO-DO: Revisión y Mejora del Expansion Pack "Creative Writing"

Este documento describe las tareas pendientes para alinear el expansion pack con las guidelines de BMad y mejorar su usabilidad y potencia, basándose en el workflow de colaboración iterativa.

## Fase 1: Definición del Workflow y Agentes Base

- [X] **Definir Workflows en YAML:**
    - [X] Crear `writing-cycle-workflow.yaml` que modele la interacción entre `writer`, `editor` y `beta-reader` con la lógica de archivos pares/impares y los límites de iteración.
    - [X] Actualizar `creative-writing-full-workflow.yaml` para que use el nuevo `writing-cycle-workflow.yaml` como un sub-proceso para la redacción de cada escena o capítulo.

- [X] **Revisar y Alinear Agente `writer.md`:**
    - [ ] **Nombre:** Cambiar el nombre del agente a `diego`.
    - [X] **Customization:** Investigar y documentar el propósito del campo `customization`. Provisionalmente, definirlo como un espacio para que el usuario final agregue reglas de estilo personales (ej. "Escribir siempre en primera persona", "Evitar el uso de la palabra 'muy'").
    - [X] **Comandos:**
        - [X] **`redactar`**: Modificar la tarea para que actúe como un orquestador de la tarea `create-doc` del core de BMad. Debe ser responsable de pasar el template correcto (ej. `plantilla_borrador_escena.yaml`) y el contexto necesario (ej. `docs/world-bible.md`, `docs/plot-outline.md`).
        - [X] **`revisar-mundo`**: Renombrar a `consultar-biblia-mundo`. La tarea debe instruir al agente para que lea el archivo `docs/world-bible.md` y responda preguntas específicas sobre él, o verifique que una escena sea coherente con dicho documento.

- [X] **Crear/Alinear Agente `editor.md`:**
    - [X] Definir su persona como un "Editor profesional y meticuloso".
    - [X] Crear la tarea `revisar-borrador`, que contenga la lógica:
        - Recibe un archivo `draft_N.md` (par).
        - Marca errores gramaticales/ortográficos con `~~texto tachado~~`.
        - Agrega sugerencias de estilo/trama en notas al pie `[^N]`.
        - Guarda el resultado como `draft_N+1.md` (impar).
    - [X] Crear la tarea `generar-transcript`, que:
        - Se activa cuando no tiene más comentarios sobre un borrador par.
        - Elimina el bloque `idea`, los `~~tachados~~` y las notas `[^N]`.
        - Guarda el resultado en `transcript.md`.

- [X] **Crear/Alinear Agente `beta-reader.md`:**
    - [X] Definir su persona como un "Lector ávido del género X, que da feedback honesto y constructivo".
    - [X] Crear la tarea `evaluar-transcript` que:
        - Recibe `transcript.md`.
        - Utiliza la plantilla `plantilla_informe_lector_beta.yaml` para generar un informe.
        - El informe debe incluir una puntuación numérica (ej. 7/10).
        - Guarda el informe en `transcript_1.md`.

## Fase 2: Implementación de Tareas y Plantillas

- [X] **Revisar Tareas Existentes:**
    - [X] `redactar_escena.md`: Asegurarse de que siga la nueva lógica de `create-doc`.
    - [X] `revisar_gramatica_ortografia.md`: Integrar esta lógica dentro de la nueva tarea `revisar-borrador` del `editor`. (Ya se hizo)
    - [X] `generar_informe_lector_beta.md`: Alinear con la nueva tarea `evaluar-transcript` del `beta-reader`. (Ya se hizo)

- [X] **Revisar Plantillas Existentes:**
    - [X] `plantilla_borrador_escena.yaml`: Añadir un bloque `idea` al principio para que el escritor lo use como semilla.
    - [X] `plantilla_informe_lector_beta.yaml`: Asegurarse de que tenga una sección clara para una puntuación cuantificable.

## Fase 3: Documentación y Pruebas

- [X] **Actualizar `README.md`:**
    - [X] Añadir una sección "Cómo Funciona" explicando el workflow iterativo de escritura y revisión.
    - [X] Incluir los diagramas de Mermaid para visualizar el proceso.
    - [X] Dar un ejemplo práctico de cómo iniciar una historia y llevarla a través de los ciclos de revisión.
- [ ] **Prueba End-to-End:**
    - [ ] Ejecutar el `creative-writing-full-workflow.yaml` completo para escribir una escena corta, desde la idea hasta el `final.md`, pasando por al menos dos ciclos de revisión con el editor y uno con el lector beta.

## Fase 4: Refinamiento de Workflows y Contexto

- [X] **Asignar Agentes Específicos en Workflows:**
    - [X] Revisar todos los archivos en `workflows/`.
    - [X] Reemplazar `agent: bmad-orchestrator` con el agente más apropiado para cada tarea (ej. `writer`, `editor`, `plot-architect`, etc.).
    - [X] **Ejemplo (`creative-writing-full-workflow.yaml`):**
        - `generar_idea_inicial_brief` -> `agent: story-director`
        - `desarrollar_elementos_mundo` -> `agent: world-builder`
        - `crear_perfil_personaje` -> `agent: character-psychologist`
        - `redactar_escena_capitulo` -> `agent: writer`
        - `revisar_gramatica_ortografia` -> `agent: editor`
        - `generar_informe_lector_beta` -> `agent: beta-reader`

- [X] **Inyectar Base de Conocimiento (Knowledge Base) en Workflows:**
    - [X] Para cada paso en los workflows, añadir la sección `knowledge_files` cuando sea relevante.
    - [X] El objetivo es proporcionar a los agentes el contexto teórico necesario para realizar mejor su tarea.
    - [X] **Ejemplo (`creative-writing-full-workflow.yaml`):**
        - Para la tarea `estructurar_trama_detallada` del `plot-architect`:
          ```yaml
          knowledge_files:
            - data/teorias-narrativas.md
          ```
        - Para la tarea `redactar_escena_capitulo` del `writer`:
          ```yaml
          knowledge_files:
            - data/tecnicas-escritura.md
            - data/generos-literarios.md
          ```
        - Para la tarea `crear_perfil_personaje` del `character-psychologist`:
          ```yaml
          knowledge_files:
            - data/arquetipos-personaje.md
          ```

## Fase 5: Workflow Avanzado "Beta-Reader First" y Panel de Lectores

- [X] **Diseñar el Workflow "Beta-Reader First":**
    - [X] Crear un nuevo archivo `beta-first-revision-workflow.yaml`.
    - [X] Este workflow debe modelar el siguiente ciclo:
        1.  **Entrada:** Un `draft.md` generado por el `writer`.
        2.  **Ciclo de Lectura Beta (5 iteraciones):**
            - El `writer` produce `draft_v1.md`.
            - Un panel de 5 `beta-readers` (con diferentes perfiles definidos en sus archivos de agente) lee `draft_v1.md`.
            - Cada `beta-reader` genera un informe (`beta_report_N_v1.md`).
            - Un agente `story-director` o `bmad-master` recopila los 5 informes, calcula la puntuación media y genera un informe consolidado (`consolidated_report_v1.md`).
            - El `writer` revisa el informe consolidado y produce `draft_v2.md`.
            - El ciclo se repite 5 veces.
        3.  **Selección del Mejor Borrador:**
            - El `story-director` identifica la versión del borrador (`draft_vN.md`) que obtuvo la mayor puntuación media.
        4.  **Ciclo de Edición (5 iteraciones):**
            - El `editor` toma el borrador ganador y comienza el ciclo de revisión par/impar (ej. `edit_v1.md`, `edit_v2.md`) con el `writer` durante un máximo de 5 iteraciones.
        5.  **Salida:** El archivo `final.md` se genera a partir de la última versión aprobada por el editor.

- [X] **Crear Perfiles para el Panel de Lectores Beta:**
    - [X] Crear 5 archivos de agente para los lectores beta, cada uno con una `persona` y `customization` que refleje un perfil de lector diferente:
        - [X] `beta-reader-teen.md`: Lector adolescente, fan de la fantasía juvenil.
        - [X] `beta-reader-academic.md`: Lector académico, enfocado en la estructura y el simbolismo.
        - [X] `beta-reader-casual.md`: Lector casual, busca entretenimiento y ritmo rápido.
        - [X] `beta-reader-genre-expert.md`: Lector experto en un género específico (ej. ciencia ficción dura).
        - [X] `beta-reader-critic.md`: Lector con un enfoque más crítico y analítico, similar a un revisor profesional.

- [X] **Actualizar Tareas y Plantillas de Soporte:**
    - [X] Modificar la plantilla `plantilla_informe_lector_beta.yaml` para que sea más fácil de parsear y extraer la puntuación.
    - [X] Crear una nueva tarea `preparar_borrador_beta` para el `writer`.
    - [X] Crear una nueva tarea `consolidar-informes-beta` para el `story-director`.
    - [X] Crear una nueva tarea `decidir_continuar_beta_cycle` para el `story-director`.
    - [X] Crear una nueva tarea `seleccionar_mejor_borrador` para el `story-director`.
    - [X] Crear una nueva tarea `finalizar_obra` para el `bmad-master`.

## Fase 6: Base de Conocimiento para World-Builder

- [X] **Crear Base de Conocimiento para `world-builder`:**
    - [X] Crear el directorio `data/world-building/`.
    - [X] Crear el archivo `data/world-building/architecture.md` con información sobre estilos arquitectónicos.
    - [X] Crear el archivo `data/world-building/geography.md` con información sobre geografía y creación de mapas.
    - [X] Crear el archivo `data/world-building/history.md` con información sobre eventos históricos y su impacto.
    - [X] Crear el archivo `data/world-building/astronomy.md` con información sobre astronomía y creación de sistemas estelares.
- [X] **Actualizar Agente `world-builder.md`:**
    - [X] Añadir los nuevos archivos de conocimiento a la sección `dependencies` del agente.
- [X] **Actualizar Workflows:**
    - [X] En los workflows que utilizan al `world-builder`, añadir los nuevos archivos de conocimiento en la sección `knowledge_files` del paso correspondiente.

## Fase 7: Base de Conocimiento para Estilos de Escritura

- [X] **Crear Base de Conocimiento para Estilos de Escritura:**
    - [X] Crear el directorio `data/writing-styles/`.
    - [X] Crear archivos de ejemplo para diferentes autores, ej. `data/writing-styles/asimov.md`, `data/writing-styles/tolkien.md`.
- [X] **Actualizar Workflows:**
    - [X] En los workflows que utilizan al `writer`, permitir al usuario seleccionar un estilo de escritura y añadir el archivo de conocimiento correspondiente en la sección `knowledge_files` del paso de redacción.

## Fase 8: Automatización de la Generación de Artefactos Iniciales

- [X] **Crear Nuevo Workflow `initial-story-generation-workflow.yaml`:**
    - [X] Este workflow encapsula los pasos desde la idea inicial hasta la validación de la trama, ejecutándose de forma automatizada.
    - [X] **Modificar `initial-story-generation-workflow.yaml` para usar `vision_path`:**
        - [X] Cambiar los `inputs` para que solo reciba `vision_path`.
        - [X] Añadir un paso inicial para leer el contenido de `vision_path`.
        - [X] Ajustar las tareas `generar_idea_inicial_brief`, `desarrollar_elementos_mundo` y `crear_perfil_personaje` para que parseen el contenido de este archivo y extraigan la información de las secciones relevantes.
- [X] **Crear `plantilla_vision_usuario.md`:**
    - [X] Template que el usuario llenará con la visión de su historia, incluyendo secciones para brief, locación y personajes.
- [X] **Modificar Tarea `generar_idea_inicial_brief.md`:**
    - [X] Hacerla no interactiva, recibiendo `vision_content` y extrayendo la información del brief, **re-interpretándola y re-escribiéndola creativamente, incluyendo las secciones de Locación y Personajes**.
    - [X] **Añadir `elicit: false` en la cabecera YAML de la tarea.**
- [X] **Modificar Tarea `desarrollar_elementos_mundo.md`:**
    - [X] Hacerla no interactiva, recibiendo `initial_brief_output` y extrayendo la sección `Escenario Principal (Locación)`.
- [X] **Modificar Tarea `crear_perfil_personaje.md`:**
    - [X] Hacerla no interactiva, recibiendo `initial_brief_output` y extrayendo la sección `Personajes Clave (Ideas Desarrolladas)`.
- [X] **Modificar Tarea `estructurar_trama_detallada.md`:**
    - [X] Hacerla no interactiva, recibiendo el contexto y generando una estructura de trama detallada.
- [X] **Modificar Tarea `validar_coherencia_trama.md`:**
    - [X] Hacerla no interactiva, recibiendo la trama detallada y generando un informe de validación.
- [X] **Crear Tarea `read_file_content.md`:**
    - [X] Tarea genérica para leer el contenido de un archivo dado su path, utilizada en `initial-story-generation-workflow.yaml` y `world-building-from-brief-workflow.yaml`.

## Fase 9: Ciclo de Mejora de Trama Automatizado

- [X] **Modificar Tarea `validar_coherencia_trama.md`:**
    - [X] Además de generar el informe de validación, determinar si aún quedan "sugerencias de mejora" significativas.
    - [X] Emitir una salida booleana (`has_more_suggestions: true/false`).
    - [X] Si no hay más sugerencias, escribir un mensaje final indicando que la trama está optimizada.
- [X] **Crear `mejorar_plot_workflow.yaml` (Sub-Workflow de Mejora):**
    - [X] Orquestar la mejora de los artefactos.
    - [X] Recibir como inputs el `detailed_plot.md` actual, el `validation_report.md` y una lista de los agentes (`world-builder`, `character-psychologist`, `plot-architect`) que deben intervenir.
    - [X] Condicionalmente, llamar a tareas de mejora específicas para cada agente.
    - [X] Al final, llamar a `validar_coherencia_trama.md` de nuevo para generar un nuevo informe y la bandera de continuación.
- [X] **Modificar Tareas de Mejora de Agentes:**
    - [X] **`desarrollar_elementos_mundo.md`:** Capaz de leer el `validation_report.md` y el `detailed_plot.md` para refinar `world_elements.md` basándose en las sugerencias.
    - [X] **`crear_perfil_personaje.md`:** Capaz de leer los informes para refinar los perfiles de personajes.
    - [X] **`estructurar_trama_detallada.md`:** Capaz de leer los informes y, en lugar de sobrescribir, generar una *nueva versión* del `detailed_plot.md` (ej. `detailed_plot_1.md`, `detailed_plot_2.md`).
- [X] **Crear `plot-improvement-cycle-workflow.yaml` (Workflow Cíclico Principal):**
    - [X] Gestionar el ciclo de 3 iteraciones.
    - [X] Recibir el `detailed_plot.md` y el `validation_report.md` iniciales.
    - [X] Contener un bucle (`loop`) que llamará a `mejorar_plot_workflow.yaml`.
    - [X] El bucle se detendrá si `has_more_suggestions` es `false` o si se alcanzan las 3 iteraciones.
- [X] **Modificar `initial-story-generation-workflow.yaml`:**
    - [X] Al final de este workflow, después de `validar_coherencia_trama.md`, añadir una llamada condicional a `plot-improvement-cycle-workflow.yaml` si `has_more_suggestions` es `true`.

## Fase 10: Integración de Git para Versionado de Artefactos

- [X] **Crear `tasks/backup_artifact.md`:**
    - [X] Tarea para realizar `git add` y `git commit` de un artefacto.
- [X] **Crear `tasks/check_and_init_git.md`:**
    - [X] Tarea para verificar e inicializar un repositorio Git si no existe.
    - [X] **Añadir lógica para crear una rama con el nombre del archivo de visión.**
    - [X] **Añadir lógica para `.gitignore`**
    - [X] **Añadir lógica para commit inicial de `.gitignore` si no hay commits.**
- [X] **Modificar `initial-story-generation-workflow.yaml`:**
    - [X] Añadir input `enable_git_backup`.
    - [X] Añadir paso condicional para `check_and_init_git.md`.
    - [X] Pasar `enable_git_backup`, `workflow_name` e `iteration` a las tareas de los agentes.
- [X] **Modificar Tareas de Agentes para `backup_artifact`:**
    - [X] `generar_idea_inicial_brief.md`: Llamar a `backup_artifact` después de guardar el brief.
    - [X] `desarrollar_elementos_mundo.md`: Llamar a `backup_artifact` después de guardar los elementos del mundo.
    - [X] `crear_perfil_personaje.md`: Llamar a `backup_artifact` después de guardar cada perfil de personaje.
    - [X] `estructurar_trama_detallada.md`: Revertir lógica de sufijos `_N.md` (siempre escribe en `detailed_plot.md`), y llamar a `backup_artifact`.
    - [X] `validar_coherencia_trama.md`: Llamar a `backup_artifact` después de guardar el informe de validación.
- [X] **Modificar `mejorar_plot_workflow.yaml`:**
    - [X] Recibir `enable_git_backup` y `iteration`.
    - [X] Pasar estos a las tareas de los agentes.
- [X] **Modificar `plot-improvement-cycle-workflow.yaml`:**
    - [X] Recibir `enable_git_backup`.
    - [X] Pasar `enable_git_backup` y `loop.iteration` a `mejorar_plot_workflow.yaml`.

## Fase 11: Integración de Git Merge para Continuaciones

- [X] **Modificar `initial-story-generation-workflow.yaml`:**
    - [X] Añadir un paso condicional para llamar a una nueva tarea `handle_continuation_merge.md` si el brief indica que es una continuación.
- [X] **Crear `tasks/handle_continuation_merge.md`:**
    - [X] Tarea para parsear el brief, extraer `previous_chapter_path` y ejecutar `git merge`.
    - [X] Considerar la convención de nombres de ramas para el capítulo de origen.
    - [X] Informar al usuario sobre posibles conflictos de merge.

## Fase 12: Ciclo Completo de Escritura, Beta y Edición

- [X] **Crear `full-writing-and-revision-workflow.yaml`:**
    - [X] Orquesta la generación del borrador, el ciclo de evaluación beta y el ciclo de edición.
- [X] **Modificar Tareas de `writer` para `backup_artifact`:**
    - [X] `redactar_escena.md`: Modificada para aceptar `feedback_content`, `metadata_content`, generar `docs/obra/draft.md`, y llamar a `backup_artifact`.
    - [X] `revisar_observaciones.md`: Modificada para usar `backup_artifact` y generar `docs/obra/draft.md`.
- [X] **Modificar Tareas de `editor` para `backup_artifact`:**
    - [X] `revisar_gramatica_ortografia.md`: Modificada para usar `backup_artifact` y generar `docs/obra/grammatical_reviewed_draft.md`.
    - [X] `generar_transcript.md`: Modificada para usar `backup_artifact` y generar `docs/transcripts/final_transcript.md`.
- [X] **Modificar Tareas de `beta-reader` para `backup_artifact`:**
    - [X] `evaluar_transcript.md`: Modificada para usar `backup_artifact` y generar `docs/beta-reports/beta_report_{{reader_profile_name}}.md`.
- [X] **Modificar Tareas de `story-director` para `backup_artifact` (en el contexto del ciclo beta):**
    - [X] `consolidar_informes_beta.md`: Modificada para usar `backup_artifact` y devolver la puntuación media y la ruta del informe consolidado (`docs/beta-reports/consolidated_report.md`).
    - [X] `decidir_continuar_beta_cycle.md`: Modificada para ser no interactiva y devolver un booleano `continue_loop`.
    - [X] `seleccionar_mejor_borrador.md`: Modificada para usar `backup_artifact` y generar `docs/obra/final_beta_draft.md`.
- [X] **Modificar `finalizar_obra.md`:**
    - [X] Modificada para usar `backup_artifact`.
- [X] **Modificar `backup_artifact.md`:**
    - [X] Modificada para aceptar un mensaje de commit personalizado.
- [X] **Actualizar `initial-story-generation-workflow.yaml`:**
    - [X] Al final de este workflow, después de la validación de la trama, añadir una llamada al `full-writing-and-revision-workflow.yaml`.
    - [X] Modificada para incluir el parámetro `output_type` y la lógica condicional para ejecutar solo la generación del brief, solo el ciclo de escritura, o ambos.
    - [X] Añadida la tarea `extract_metadata_section_from_brief` para extraer la sección de metadatos del brief y pasarla al `full-writing-and-revision-workflow.yaml`.
- [X] **Crear `tasks/extract_metadata_section_from_brief.md`:**
    - [X] Tarea para extraer la sección de metadatos del brief.
- [X] **Eliminar `tasks/extract_metadata_from_brief.md`:**
    - [X] Tarea obsoleta tras la creación de `extract_metadata_section_from_brief.md`.
