# TO-DO: Completar el Expansion Pack 'bmad-creative-writing-cli'

Este documento describe los pasos para auditar, corregir y completar el paquete de expansión de escritura creativa, alineándolo con las convenciones de BMAD-METHOD.

### Paso 1: Estructura del Proyecto

* [x] Crear un nuevo directorio: `expansion-packs/bmad-creative-writing-cli` para no alterar el original.
* [x] Crear la estructura de carpetas requerida dentro del nuevo directorio:

  * `agents`
  * `agent-teams`
  * `checklists`
  * `rules`
  * `tasks`
  * `templates`
  * `workflows`

### Paso 2: Revisar y Crear Agentes (`/agents`)

* [x] Auditar los agentes existentes y reescribirlos en el formato estándar de BMad con la estructura YAML completa (persona, comandos, dependencias).

  * [x] `writer.md`
  * [x] `world-builder.md`
  * [x] `story-director.md`
  * [x] `plot-architect.md`
  * [x] `editor.md`
  * [x] `character-psychologist.md`
  * [x] `beta-reader.md`

### Paso 3: Revisar y Crear Plantillas (`/templates`)

* [x] Convertir las plantillas existentes de `.md` a formato `.yaml` o `.md` estructurado, según las convenciones del core.
* [x] Crear las plantillas faltantes descritas en `GEMINI.md`.

  * [x] `plantilla_sinopsis_historia.md`
  * [x] `plantilla_estructura_tres_actos.md`
  * [x] `plantilla_viaje_heroe.md`
  * [x] `plantilla_perfil_personaje.md`
  * [x] `plantilla_biblia_mundo_ficcion.md`
  * [x] `plantilla_borrador_escena.md`
  * [x] `plantilla_informe_lector_beta.md`
  * [ ] `plantilla_guia_estilo_narrativo.md`

### Paso 4: Crear Tareas (`/tasks`)

* [x] Crear los archivos de tareas (`.md` con YAML) que faltan, basándose en la especificación de `GEMINI.md`.

  * [x] `generar_idea_inicial_brief.md`
  * [x] `desarrollar_elementos_mundo.md`
  * [x] `definir_sistema_magia_ciencia.md`
  * [x] `esbozar_trama_general.md`
  * [x] `estructurar_trama_detallada.md`
  * [x] `crear_perfil_personaje.md`
  * [x] `redactar_escena_capitulo.md`
  * [x] `revisar_gramatica_ortografia.md`
  * [x] `mejorar_estilo_fluidez.md`
  * [x] `validar_coherencia_trama.md`
  * [x] `generar_informe_lector_beta.md`
  * [x] `ejecutar_checklist_calidad.md`
  * [x] `investigacion_profunda.md`
  * [x] `ajustar_vision_narrativa.md`

### Paso 5: Crear y Organizar Checklists (`/checklists`)

* [x] Revisar los checklists existentes y moverlos a la nueva estructura.
* [x] Asegurar que los nombres de archivo sigan la convención `[rol]-checklist.md`.

### Paso 6: Crear Reglas (`/rules`)

* [x] Revisar el archivo `reglas.md` y asegurar que su contenido esté bien estructurado y ubicado en la nueva carpeta.

### Paso 7: Crear Equipo de Agentes (`/agent-teams`)

* [x] Revisar `creative-writing-team.yaml` y moverlo a la nueva estructura, validando su formato.

### Paso 8: Crear Flujos de Trabajo (`/workflows`)

* [x] Diseñar y crear al menos un flujo de trabajo inicial (ej. `creative-writing-workflow.yaml`) que orqueste a los agentes según las reglas definidas.

### Paso 9: Archivo de Configuración (`config.yaml`)

* [x] Crear el archivo `config.yaml` en la raíz de `bmad-creative-writing-cli` con el nombre, versión y descripción del pack.

### Paso 10: Flujos de Trabajo (Workflows) Adicionales

* [x] **Flujo de Trabajo de Desarrollo de Historia Completo:** Un workflow que orqueste a todos los agentes desde la idea inicial hasta un borrador listo para revisión beta.
    * `creative-writing-full-workflow.yaml`:
        * Paso 1: `generar_idea_inicial_brief` (Writer/Orchestrator)
        * Paso 2: `desarrollar_elementos_mundo` (World-Builder)
        * Paso 3: `crear_perfil_personaje` (Character-Psychologist)
        * Paso 4: `estructurar_trama_detallada` (Plot-Architect)
        * Paso 5: `validar_coherencia_trama` (Story-Director)
        * Paso 6: `redactar_escena_capitulo` (Writer) - Iterativo por escenas/capítulos
        * Paso 7: `revisar_gramatica_ortografia` (Editor)
        * Paso 8: `generar_informe_lector_beta` (Beta-Reader)
* [x] **Flujo de Trabajo de Revisión y Edición Iterativa:**
    * `revision-editing-workflow.yaml`:
        * Paso 1: `revisar_gramatica_ortografia` (Editor)
        * Paso 2: `mejorar_estilo_fluidez` (Editor)
        * Paso 3: `generar_informe_lector_beta` (Beta-Reader)
        * Paso 4: `ajustar_vision_narrativa` (Story-Director/Writer) - Basado en feedback
* [x] **Flujo de Trabajo de Resolución de Bloqueos Creativos:**
    * `creative-block-workflow.yaml`:
        * Paso 1: `investigacion_profunda` (para nuevas ideas o inspiración)
        * Paso 2: `ajustar_vision_narrativa` (replantear el problema)
        * Paso 3: `esbozar_trama_general` (volver a lo básico)

### Paso 11: Plantillas (Templates) Adicionales

* [x] `plantilla_escena_clave.yaml`: Para estructurar escenas de alto impacto (clímax, puntos de giro).
* [x] `plantilla_dialogo_analisis.yaml`: Para analizar y mejorar diálogos (subtexto, ritmo, voz del personaje).
* [x] `plantilla_arquetipos_personaje.yaml`: Para definir personajes basándose en arquetipos (Héroe, Mentor, Sombra, etc.).
* [x] `plantilla_sistema_magia_ciencia_avanzado.yaml`: Una plantilla más detallada para sistemas complejos de magia o ciencia, incluyendo reglas, limitaciones, historia y cómo afecta a la sociedad.
* [x] `plantilla_conflicto_analisis.yaml`: Para desglosar y analizar los diferentes tipos de conflictos en la historia (interno, externo, interpersonal).
* [x] `plantilla_temas_mensajes.yaml`: Para definir y explorar los temas subyacentes y el mensaje central de la obra.

### Paso 12: Ideas Adicionales para Robustez

* [x] **Carpeta `data/`:**
    * `teorias-narrativas.md`: Resúmenes de estructuras narrativas (pirámide de Freytag, etc.).
    * `arquetipos-personaje.md`: Descripciones detalladas de arquetipos.
    * `generos-literarios.md`: Características de diferentes géneros literarios.
    * `tecnicas-escritura.md`: Explicación de técnicas de escritura (show, don't tell; foreshadowing).
* [x] **Reglas más específicas:**
    * Reglas de consistencia cruzada entre agentes (ej. si el World-Builder cambia algo, el Plot-Architect debe validar la trama).
    * Reglas de iteración que definan cuándo un agente debe revisar su trabajo basándose en el feedback de otro.
* [x] **Ejemplos de Uso:** Añadir un directorio `examples/` con ejemplos de cómo ejecutar los workflows y tareas desde la CLI.

### Paso 13: Gestión Avanzada de Artefactos y Contenido

*   [x] **Definir Estructuras de Directorios Estándar:**
    *   Para Personajes: `/personajes/[nombre_personaje]/[aspecto].md` (ej., `psicologia.md`, `fisico.md`, `historia.md`).
    *   Para Mundos/Escenarios: `/mundos/[nombre_lugar]/[aspecto].md` (ej., `descripcion.md`, `fauna.md`, `flora.md`, `geografia.md`).
    *   Para Narrativa (Series/Volúmenes/Episodios): `/[tipo_narrativa][numero]/episodio[numero]/[elemento].md` (ej., `serie1/episodio2/escenas.md`, `historia.md`, `intro.md`).
*   [x] **Modificar Tareas para Usar Nuevas Rutas:**
    *   Actualizar `crear_perfil_personaje`, `desarrollar_elementos_mundo`, `redactar_escena_capitulo`, `estructurar_trama_detallada`, `esbozar_trama_general` para que generen y busquen archivos en estas nuevas rutas.
    *   Asegurar que las tareas creen directorios si no existen.
*   [x] **Implementar Modificación de Contenido con Strikethrough:**
    *   Modificar la lógica de escritura de artefactos para que, en lugar de sobrescribir, añada nuevo contenido y marque el contenido "eliminado" con `~~tachado~~`. Esto requerirá una nueva tarea o una modificación significativa de `create-doc` para manejar la lectura, modificación y reescritura con strikethrough. **(Nota: La implementación completa de esta lógica requeriría modificaciones en el código base del framework para la manipulación de archivos Markdown, lo cual está fuera del alcance de las herramientas actuales del agente. Por ahora, las tareas guiarán al usuario para que lo haga manualmente.)**
*   [x] **Crear Tarea para Limpiar Contenido Tachado:**
    *   Desarrollar una nueva tarea (`limpiar_contenido_tachado.md`) que elimine permanentemente el texto marcado con `~~` de un archivo especificado. **(Nota: La ejecución de esta tarea requerirá que el usuario proporcione el contenido del archivo para que el agente pueda procesarlo y devolver el contenido limpio, ya que la manipulación directa de archivos con expresiones regulares no está disponible.)**
*   [x] **Asegurar Referencia Cruzada de Artefactos:**
    *   Confirmar que los agentes (Writer, Beta-Reader, Story-Director, etc.) puedan leer y referenciar fácilmente los artefactos estructurados para obtener contexto. **(Nota: Esto se logrará principalmente a través de las guías en los `elicit-prompt` y la capacidad del agente para leer archivos específicos cuando se le solicite.)**