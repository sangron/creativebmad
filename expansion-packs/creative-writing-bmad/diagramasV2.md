# Diagramas Actualizados del Expansion Pack de Escritura Creativa

Aquí tienes los diagramas que representan el framework del expansion pack en su estado actual, incluyendo las dependencias y flujos de trabajo.

### Diagrama 1: Flujos de Trabajo (Workflows)

Este diagrama muestra los flujos de trabajo definidos, incluyendo sus pasos, agentes involucrados y estructuras como bucles o ejecuciones paralelas.

```mermaid
graph LR

    subgraph "creative-writing-full-workflow.yaml"
        direction LR

        %% Input
        CWF_Input["Input: writing_style"]

        %% Knowledge Bases
        KB_WB["KB: World Building"]
        KB_WS["KB: Writing Styles"]

        %% Steps
        CWF1["Generar Idea Inicial (story-director)"] --> CWF2["Desarrollar Elementos del Mundo (world-builder)"]
        CWF2 --> CWF3["Crear Perfil de Personaje (character-psychologist)"] --> CWF4["Estructurar Trama Detallada (plot-architect)"]
        CWF4 --> CWF5["Validar Coherencia de la Trama (story-director)"] --> CWF6["Redactar y Revisar Escena/Capítulo (writing-cycle-workflow.yaml)"]

        %% Connections to KBs
        KB_WB --> CWF2
        KB_WS --> CWF6
        CWF_Input --> CWF6
    end

    subgraph "creative-writing-workflow.yaml (Básico)"
        direction LR
        CWB1["Generar Idea Inicial (story-director)"] --> CWB2["Crear Mundo y Personajes (world-builder)"]
        CWB2 --> CWB3["Definir Trama General (plot-architect)"]
    end

    subgraph "revision-editing-workflow.yaml"
        direction LR
        REW1["Revisar Gramática y Ortografía (editor)"] --> REW2["Mejorar Estilo y Fluidez (editor)"]
        REW2 --> REW3["Generar Informe de Lector Beta (beta-reader)"] --> REW4["Ajustar Visión Narrativa (story-director)"]
    end

    subgraph "creative-block-workflow.yaml"
        direction LR
        CBW1["Investigación Profunda (story-director)"] --> CBW2["Ajustar Visión Narrativa (story-director)"]
        CBW2 --> CBW3["Esbozar Trama General (plot-architect)"]
    end

    subgraph "writing-cycle-workflow.yaml"
        direction LR
        WCW1["Ciclo de Revisión con Editor (Loop)"]
        WCW1 --> WCW2["Generar Transcript Limpio (editor)"]
        WCW2 --> WCW3["Evaluación del Lector Beta (beta-reader)"]

        subgraph "Ciclo de Revisión con Editor"
            WCW_L1["Revisión del Editor (editor)"] --> WCW_L2["Revisión del Escritor (writer)"]
            WCW_L2 --Loop--> WCW_L1
        end
    end

    subgraph "beta-first-revision-workflow.yaml"
        direction LR
        BFRW1["Ciclo de Evaluación Beta (Loop)"]
        BFRW1 --> BFRW2["Seleccionar Mejor Borrador Beta (story-director)"]
        BFRW2 --> BFRW3["Ciclo de Edición Final (writing-cycle-workflow.yaml)"]
        BFRW3 --> BFRW4["Finalizar Obra (bmad-master)"]

        subgraph "Ciclo de Evaluación Beta"
            BFRW_L1["Generar Borrador para Beta (writer)"]
            BFRW_L1 --> BFRW_L2["Evaluación por Panel de Lectores Beta (Parallel)"]
            BFRW_L2 --> BFRW_L3["Consolidar Informes Beta (story-director)"]
            BFRW_L3 --> BFRW_L4["Decidir Continuar Ciclo Beta (story-director)"]
            BFRW_L4 --Loop--> BFRW_L1

            subgraph "Evaluación por Panel de Lectores Beta"
                BFRW_P1["Beta Reader - Teen Fan (beta-reader)"]
                BFRW_P2["Beta Reader - Academic (beta-reader)"]
                BFRW_P3["Beta Reader - Casual (beta-reader)"]
                BFRW_P4["Beta Reader - Genre Expert (beta-reader)"]
                BFRW_P5["Beta Reader - Critic (beta-reader)"]
            end
        end
    end

```

### Diagrama 2: Agentes y sus Dependencias

Este diagrama detalla cada agente y las tareas, plantillas y archivos de datos de los que depende.

```mermaid
graph LR

    subgraph "Agente Escritor"
        direction LR
        Writer["`✍️ Writer
            redactar {template}: Orquesta la tarea *create-doc* del core de BMad para redactar una escena o capítulo usando la plantilla especificada.
            revisar-personaje {nombre}: Consulta el perfil de un personaje.
            consultar-biblia-mundo: Consulta la biblia del mundo para responder preguntas o verificar la coherencia de una escena.
        `"]
        subgraph "tareas escritor"
            T1["`redactar_escena`"]
            T2["`revisar_observaciones`"]
            T23["preparar_borrador_beta"]
            subgraph "plantillas escritor"
                P1["plantilla_borrador_escena.yaml"]
                P2["plantilla_escena_clave.yaml"]
            end
        end
        subgraph "lista de comprobacion escritor"
            C1["writer-checklist"]
        end
        subgraph "conocimiento escritor"
            D14[writing-styles]
        end
    end

    subgraph "Agente Editor"
        direction LR
        Editor["`🧐 Editor
              revisar-borrador {path/to/draft.md}: Inicia el proceso de revisión de un borrador, generando una nueva versión con anotaciones.
              generar-transcript {path/to/final_draft.md}: Crea una versión limpia del borrador final, eliminando todas las marcas de revisión.
            `"]

        subgraph "tareas editor"
            T3["revisar_gramatica_ortografia"]
            T4["mejorar_estilo_fluidez"]
            T5["generar_transcript"]
            T6["limpiar_contenido_tachado"]
            T7["revisar_borrador"]
            subgraph "plantillas editor"
                P9["plantilla_guia_estilo_narrativo.yaml"]
            end
        end

        subgraph "lista de comprobacion editor"
            C2["editor-checklist"]
        end

        subgraph "conocimiento editor"
            D3["tecnicas-escritura.md"]
        end
    end

    subgraph "Lector Beta"
        direction LR
            BetaReader["`📖 Beta-Reader
                evaluar-transcript {path/to/transcript.md}: Evalúa un transcript y genera un informe de lector beta basado en el perfil de lector activo.
            `"]
        subgraph "tareas lector"
            T8["evaluar_transcript"]
            T9["generar_informe_lector_beta"]
            subgraph "plantilla lector"
                P3["plantilla_informe_lector_beta.yaml"]
            end
        end
        subgraph "lista comprobacion lector"
            C3["beta-reader-checklist"]
        end
        subgraph "conocimiento *pefiles*"
            D5["reader-profiles/academic.md"]
            D6["reader-profiles/casual.md"]
            D7["reader-profiles/critic.md"]
            D8["reader-profiles/genre-expert.md"]
            D9["reader-profiles/teen-fan.md"]
        end
    end

    subgraph "Director de Historia"
        direction LR
            StoryDirector["`🎬 Story-Director
                  supervisar-historia: Revisa la coherencia temática y el ritmo.
                  ajustar-vision: Ejecuta la tarea de ajustar la visión narrativa.
                  validar-trama: Valida la estructura de la trama propuesta por el Plot-Architect.
            `"]
        subgraph "tareas director"
            T10["generar_idea_inicial_brief"]
            T11["ajustar_vision_narrativa"]
            T12["validar_coherencia_trama"]
            T13["investigacion_profunda"]
            T14["consolidar_informes_beta"]
            T15["decidir_continuar_beta_cycle"]
            T16["seleccionar_mejor_borrador"]
            T22["finalizar_obra"]
            subgraph "plantillas director"
                P13["plantilla_sinopsis_historia.yaml"]
                P10["plantilla_conflicto_analisis.yaml"]
                P14["plantilla_temas_mensajes.yaml"]
            end
        end
        subgraph "checklist director"
            C4["story-director-checklist"]
        end
        subgraph "conocimiento director"
            D2["generos-literarios.md"]
        end
    end

    subgraph "Arquitecto de trama"
        direction LR
            PlotArchitect["`🏗️ Plot-Architect
              estructurar-trama {template}: Ejecuta la tarea de estructurar la trama.
              esbozar-trama: Ejecuta la tarea de esbozar la trama general.
            `"]
        subgraph "tareas arquitecto"
            T17["esbozar_trama_general"]
            T18["estructurar_trama_detallada"]
            subgraph "plantillas arquitecto"
                P4["plantilla_estructura_tres_actos.yaml"]
                P5["plantilla_viaje_heroe.yaml"]
            end
        end
        subgraph "checklist arquitecto"
            C5["plot-architect-checklist"]
        end
        subgraph "conocimiento arquitecto"
            D4["teorias-narrativas.md"]
        end
    end

    subgraph "Psicologo de personaje"
        direction LR
            CharPsychologist["`🧠 Character-Psychologist
                  desarrollar-personaje {template}: Ejecuta la tarea de crear un perfil de personaje.
                  analizar-dialogo: Analiza un diálogo para asegurar que revela la psicología del personaje.
            `"]
        subgraph "tareas psicologo"
            T19["crear_perfil_personaje"]
            subgraph "plantillas psicologo"
                P6["plantilla_perfil_personaje.yaml"]
                P15["plantilla_arquetipos_personaje.yaml"]
                P16["plantilla_dialogo_analisis.yaml"]
            end
        end
        subgraph "checklist psicologo"
            C6["character-psychologist-checklist"]
        end
        subgraph "conocimiento psicologo"
            D1["arquetipos-personaje.md"]
        end
    end

    subgraph "Creador de Mundos"
        direction LR
            WorldBuilder["`🗺️ World-Builder
                  desarrollar-mundo {template}: Ejecuta la tarea de desarrollar elementos del mundo.
                  definir-sistema: Ejecuta la tarea de definir un sistema de magia o ciencia.
                  consultar-biblia: Muestra la biblia del mundo.
            `"]
        subgraph "tareas creador"
            T20["desarrollar_elementos_mundo"]
            T21["definir_sistema_magia_ciencia"]
            subgraph "plantillas creador"
                P7["plantilla_biblia_mundo_ficcion.yaml"]
                P8["plantilla_sistema_magia_ciencia_avanzado.yaml"]
            end
        end
        subgraph "checklist creador"
            C7["world-builder-checklist"]
        end
        subgraph "conocimiento creador"
            D10["architecture.md"]
            D11["astronomy.md"]
            D12["geography.md"]
            D13["history.md"]
        end
    end

    %% Conexiones Agente -> Tarea
    Writer --> T1
    Writer --> T2
    Writer --> T23
    Editor --> T3
    Editor --> T4
    Editor --> T5
    Editor --> T6
    Editor --> T7
    BetaReader --> T8
    BetaReader --> T9
    StoryDirector --> T10
    StoryDirector --> T11
    StoryDirector --> T12
    StoryDirector --> T13
    StoryDirector --> T14
    StoryDirector --> T15
    StoryDirector --> T16
    StoryDirector --> T22
    PlotArchitect --> T17
    PlotArchitect --> T18
    CharPsychologist --> T19
    WorldBuilder --> T20
    WorldBuilder --> T21

    %% Conexiones Agente -> Checklist
    Writer --> C1
    Editor --> C2
    BetaReader --> C3
    StoryDirector --> C4
    PlotArchitect --> C5
    CharPsychologist --> C6
    WorldBuilder --> C7

    %% Conexiones Agente -> Datos (ejemplos, no exhaustivo)
    Writer --> D14
    CharPsychologist --> D1
    StoryDirector --> D2
    Editor --> D3
    PlotArchitect --> D4
    BetaReader --> D5
    BetaReader --> D6
    BetaReader --> D7
    BetaReader --> D8
    BetaReader --> D9
    WorldBuilder --> D10
    WorldBuilder --> D11
    WorldBuilder --> D12
    WorldBuilder --> D13

    %% Conexiones Tarea -> Plantilla (Usa/Produce)
    T1 --> P1
    T1 --> P2
    T3 --> P9
    T4 --> P9
    T5 --> P1
    T6 --> P1
    T7 --> P1
    T8 --> P3
    T9 --> P3
    T10 --> P13
    T11 --> P9
    T12 --> P10
    T13 --> P14
    T14 --> P3
    T15 --> P3
    T16 --> P3
    T17 --> P4
    T18 --> P5
    T19 --> P6
    T19 --> P15
    T20 --> P7
    T21 --> P8
```
