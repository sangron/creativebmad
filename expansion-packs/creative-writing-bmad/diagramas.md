# Diagramas del Expansion Pack de Escritura Creativa

Aquí tienes los diagramas que representan el framework del expansion pack en su estado actual.

### Diagrama 1: Flujo de Trabajo General (Visión de Alto Nivel)

Este diagrama muestra el proceso completo, desde la concepción de la idea hasta la producción de una escena o capítulo, tal como está estructurado actualmente. Se divide en tres fases principales: Planificación, Producción y Revisión.

```mermaid
graph TD
    subgraph "Fase 1: Planificación y Creación del Mundo"
        A(["▶️ Inicia con una Idea"]) --> B("generar_idea_inicial_brief
        <i>story-director</i>");
        B --> C("desarrollar_elementos_mundo
        <i>world-builder</i>");
        C --> D("crear_perfil_personaje
        <i>character-psychologist</i>");
        D --> E("estructurar_trama_detallada
        <i>plot-architect</i>");
    end

    subgraph "Fase 2: Producción de la Escena"
        F(["▶️ Escribir una Escena"]) --> G("redactar_escena
        <i>writer</i>");
    end

    subgraph "Fase 3: Revisión y Edición"
        H["▶️ Revisar Borrador"] --> I("revisar_gramatica_ortografia
        <i>editor</i>");
        I --> J("mejorar_estilo_fluidez
        <i>editor</i>");
        J --> K("generar_informe_lector_beta
        <i>beta-reader</i>");
        K --> L["🏁 Borrador Revisado"];
    end

    E --> F;
    G --> H;

    %% Agentes Involucrados
    style B fill:#e1f5fe,stroke:#0288d1
    style C fill:#e1f5fe,stroke:#0288d1
    style D fill:#e1f5fe,stroke:#0288d1
    style E fill:#e1f5fe,stroke:#0288d1
    style G fill:#e8f5e9,stroke:#388e3c
    style I fill:#fff3e0,stroke:#f57c00
    style J fill:#fff3e0,stroke:#f57c00
    style K fill:#fce4ec,stroke:#d81b60

    classDef agent fill:#f5f5f5,stroke:#555,stroke-width:2px,color:#000
    class B,C,D,E,G,I,J,K agent
```

**Comentarios del Diagrama 1:**

- **Fase 1 (Azul):** Corresponde a las tareas de los agentes `Story-Director`, `World-Builder`, `Character-Psychologist` y `Plot-Architect`. Aquí se sientan las bases de la historia.
- **Fase 2 (Verde):** Es el trabajo principal del agente `Writer`, que produce el contenido narrativo.
- **Fase 3 (Naranja/Rosa):** Implica a los agentes `Editor` y `Beta-Reader`, quienes pulen y evalúan el borrador.
- El flujo actual es bastante lineal, como se ve en `creative-writing-full-workflow.yaml`.

---

### Diagrama 2: Capacidades y Dependencias de los Agentes

Este diagrama desglosa qué tareas, plantillas y datos utiliza cada agente. Ayuda a entender el rol y las herramientas de cada "especialista".

```mermaid
graph LR
    subgraph "Equipo de Escritura Creativa"
        Writer["`✍️ Writer
        commands (
            redactar {template},
            revisar-personaje {nombre},
            revisar-mundo)
        dependencies:
            **tasks**(redactar_escena,_crear_perfil_personaje_)
            **templates**(plantilla_borrador_escena,_plantilla_perfil_personaje_)
            **checklists**(writer-checklist)`"]
        Editor["`🧐 Editor
        commands (
            revisar-texto: Ejecuta la tarea de revisar gramática y ortografía.
            mejorar-estilo: Ejecuta la tarea de mejorar el estilo y la fluidez.
        dependencies:
            **tasks**(revisar_gramatica_ortografia,mejorar_estilo_fluidez.md
            **checklists**(editor-checklist)`"]
        BetaReader["`📖 Beta-Reader
            commands(
              leer-beta {template}: Ejecuta la tarea de generar un informe de lector beta.
              )
            dependencies:
              **tasks**(generar_informe_lector_beta)
              **templates**(plantilla_informe_lector_beta)
              **checklists**(beta-reader-checklist)`"]
        StoryDirector["`🎬 Story-Director
            commands(
                supervisar-historia: Revisa la coherencia temática y el ritmo.
                ajustar-vision: Ejecuta la tarea de ajustar la visión narrativa.
                validar-trama: Valida la estructura de la trama propuesta por el Plot-Architect
                )
            dependencies:
              **tasks**(ajustar_vision_narrativa,validar_coherencia_trama)
              **checklists**(story-director-checklist)`"]
        PlotArchitect["`🏗️ Plot-Architect
            commands:
              estructurar-trama {template}: Ejecuta la tarea de estructurar la trama.
              esbozar-trama: Ejecuta la tarea de esbozar la trama general.
            dependencies:
              **tasks**(estructurar_trama_detallada,esbozar_trama_general)
              **templates**(plantilla_estructura_tres_actos,plantilla_viaje_heroe)
              **checklists**(plot-architect-checklist)`"]
        CharPsychologist["`🧠 Character-Psychologist
            commands:
              desarrollar-personaje {template}: Ejecuta la tarea de crear un perfil de personaje.
              analizar-dialogo: Analiza un diálogo para asegurar que revela la psicología del personaje.
            dependencies:
              **tasks**(crear_perfil_personaje)
              **templates**(plantilla_perfil_personaje)
              **checklists**(character-psychologist-checklist)`"]
        WorldBuilder["`🗺️ World-Builder
            commands:
              desarrollar-mundo {template}: Ejecuta la tarea de desarrollar elementos del mundo.
              definir-sistema: Ejecuta la tarea de definir un sistema de magia o ciencia.
              consultar-biblia: Muestra la biblia del mundo.
            dependencies:
              **tasks**(desarrollar_elementos_mundo,definir_sistema_magia_ciencia)
              **templates**(plantilla_biblia_mundo_ficcion)
              **checklists**(world-builder-checklist)`"]
    end

    subgraph "Tareas (Actions)"
        T1["redactar_escena"]
        T2["revisar_gramatica_ortografia"]
        T3["mejorar_estilo_fluidez"]
        T4["generar_informe_lector_beta"]
        T5["validar_coherencia_trama"]
        T6["estructurar_trama_detallada"]
        T7["crear_perfil_personaje"]
        T8["desarrollar_elementos_mundo"]
    end

    subgraph "Plantillas (Outputs)"
        P1["plantilla_borrador_escena.yaml"]
        P2["plantilla_informe_lector_beta.yaml"]
        P3["plantilla_estructura_tres_actos.yaml"]
        P4["plantilla_perfil_personaje.yaml"]
        P5["plantilla_biblia_mundo_ficcion.yaml"]
    end

    subgraph "Datos (Knowledge)"
        D1["tecnicas-escritura.md"]
        D2["teorias-narrativas.md"]
        D3["arquetipos-personaje.md"]
        D4["generos-literarios.md"]
    end

    %% Conexiones
    Writer --> T1 --> P1
    Editor --> T2 & T3
    BetaReader --> T4 --> P2
    StoryDirector --> T5
    PlotArchitect --> T6 --> P3
    CharPsychologist --> T7 --> P4
    WorldBuilder --> T8 --> P5

    %% Conexiones a Datos
    Writer --> D1
    PlotArchitect --> D2
    CharPsychologist --> D3
    StoryDirector --> D4
```

### Faltan:

- tareas (ajustar_vision_narrativa, definir_sistema_magia_ciencia, ejecutar_checklist_calidad, esbozar_trama_general
  generar_idea_inicial_brief, investigacion_profunda, limpliar_contenidos_tachado, revisar_gramatica_ortografia)
- templates (plantilla_arquetipos_personaje, plantilla_conflicto_analisis, plantilla_dialogo_analisis, plantilla_escena_clave
- plantilla_guia_estolo_narrativo, plantilla_sinposis_historia, plantilla_sistema_magia_escena, plantilla_temas_mensajes, plantilla_viaje_heroe)

**Comentarios del Diagrama 2:**

- Muestra una clara separación de responsabilidades. Cada agente tiene un conjunto de tareas muy específico.
- Las plantillas (`.yaml`) son los artefactos de salida que estructuran el trabajo.
- Los archivos de datos (`.md`) actúan como la base de conocimiento que informa las decisiones de los agentes.

---

### Diagrama 3: Workflows Predefinidos

Este diagrama visualiza los cuatro flujos de trabajo que ya existen en la carpeta `workflows/`.

```mermaid
graph LR
    subgraph "creative-writing-full-workflow.yaml"
        direction LR
        FW1_1["`Idea Inicial
        _prompt_`"] --> FW1_2["`Desarrollar Mundo
                                _world-builder_`"] --> FW1_3["`Crear Personaje
                                                                _character-psychologist_`"] --> FW1_4["`Estructurar Trama
                                                                                                        _plot-architect_`"] --> FW1_5["`Validar Trama
                                                                                                                                        _plot-architect_`"] --> FW1_6["`Redactar Escena
                                                                                                                                                                        _writer_`"] --> FW1_7["`Revisar Gramática
                                                                                                                                                                                                _editor_`"] --> FW1_8["`Informe Beta
                                                                                                                                                                                                                        _beta-reader_`"]
    end

    subgraph "creative-writing-workflow.yaml (Básico)"
        direction LR
        CW1_1["`Idea Inicial
        _prompt_`"] --> CW1_2["`Crear Mundo y Personajes
                                   _world-builder/character-psychologist_`"] --> CW1_3["`Definir Trama
                                                                                        _plot-architect_`"]
    end

    subgraph "revision-editing-workflow.yaml"
        direction LR
        RW1_1["`Revisar Gramática
                _editor_`"] --> RW1_2["`Mejorar Estilo
                                        _editor_`"] --> RW1_3["`Informe Beta
                                                                _beta-reader_`"] --> RW1_4["`Ajustar Visión
                                                                                        _story-director_`"]
    end

    subgraph "creative-block-workflow.yaml"
        direction LR
        CB1_1["`Investigación
                _story-director_`"] --> CB1_2["`Ajustar Visión
                                                _sctory-director_`"] --> CB1_3["`Esbozar Trama
                                                                                _plot-architect_`"]
    end
```

**Comentarios del Diagrama 3:**

- Se puede ver que `creative-writing-full-workflow.yaml` es el más completo y lineal.
- Los otros tres son flujos más cortos y especializados para tareas concretas como empezar un proyecto, revisar un texto ya escrito o superar un bloqueo.
- Actualmente, no hay bucles ni iteraciones definidos en estos workflows; son secuencias directas. La idea de los ciclos de revisión que propusiste sería una excelente adición aquí.
