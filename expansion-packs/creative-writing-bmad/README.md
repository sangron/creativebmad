# BMAD Creative Writing

Este paquete de expansión proporciona un conjunto de agentes y herramientas para la escritura creativa, diseñados para funcionar dentro de un entorno de línea de comandos.

## Como se inicia con una Idea

Iniciar con el workflow inicial de generación de historia:

> @bmad-master run_workflow workflows/initial-story-generation-workflow.yaml vision_path="C:/ruta/a/tu
> /docs/my_story_vision_with_suggestions.md"

En caso de que se tengan ya el detailed_plot.md y el validation_report.md se puede invocar directamente el ciclo de mejora de esta forma:

```shell
   1 @bmad-master run_workflow workflows/plot-improvement-cycle-workflow.yaml initial_detailed_plot_path="C:/ruta
     /a/tu/docs/plot/detailed_plot.md" initial_validation_report_path="C:/ruta/a/tu/docs/plot/validation_report.md
     " initial_has_more_suggestions="true"
```

Hay una versión del workflow _world-building-from-brief-workflow.yaml_ que se salta el brief y comienza desde la creación
del mundo.

```
@bmad-master run_workflow workflows/world-building-from-brief-workflow.yaml initial_brief_path=
     "C:/ruta/a/tu/Reino_Brief_Initial.md"
```

## Cómo Funciona: El Workflow Iterativo

Este paquete de expansión se basa en un flujo de trabajo iterativo que simula un equipo de escritura profesional. El proceso se divide en fases claras, desde la planificación hasta la revisión final, utilizando un sistema de agentes especializados.

### Diagrama 1: Flujo de Trabajo General (Visión de Alto Nivel)

Este diagrama muestra el proceso completo, desde la concepción de la idea hasta la producción de una escena o capítulo.

```mermaid
graph TD
    subgraph "Fase 1: Planificación y Creación del Mundo"
        A["▶️ Inicia con una Idea"] --> B(generar_idea_inicial_brief);
        B --> C(desarrollar_elementos_mundo);
        C --> D(crear_perfil_personaje);
        D --> E(estructurar_trama_detallada);
    end

    subgraph "Fase 2: Producción de la Escena"
        F["▶️ Escribir una Escena"] --> G(redactar_escena);
    end

    subgraph "Fase 3: Revisión y Edición"
        H["▶️ Revisar Borrador"] --> I(revisar_gramatica_ortografia);
        I --> J(mejorar_estilo_fluidez);
        J --> K(generar_informe_lector_beta);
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

### Ejemplo Práctico del Ciclo de Revisión

El corazón del proceso es el ciclo de revisión entre el `Writer` y el `Editor`:

1.  **El `Writer`** crea un borrador inicial: `draft_0.md`.
2.  **El `Editor`** lo revisa, marca errores con `~~tachado~~` y añade notas `[^1]`. Guarda su trabajo como `draft_1.md`.
3.  **El `Writer`** revisa las notas, hace correcciones y guarda su trabajo como `draft_2.md`.
4.  Este ciclo continúa hasta que el `Editor` considera que el borrador está limpio.
5.  Finalmente, el `Editor` genera un `transcript.md`, una versión limpia sin marcas, lista para el `Beta-Reader`.

### Diagrama 2: Capacidades y Dependencias de los Agentes

Este diagrama desglosa qué tareas, plantillas y datos utiliza cada agente.

```mermaid
graph LR
    subgraph "Equipo de Escritura Creativa"
        Writer["✍️ Writer"]
        Editor["🧐 Editor"]
        BetaReader["📖 Beta-Reader"]
        StoryDirector["🎬 Story-Director"]
        PlotArchitect["🏗️ Plot-Architect"]
        CharPsychologist["🧠 Character-Psychologist"]
        WorldBuilder["🗺️ World-Builder"]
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
