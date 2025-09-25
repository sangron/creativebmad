# QWEHN - Proyecto del Agente de IA Smith

## Resumen del Proyecto

El Agente de IA Smith es un agente de IA de nivel experto especializado en ingeniería de prompts y automatización de flujos de trabajo dentro del IDE. Ayuda a los desarrolladores a crear, optimizar y ejecutar tareas complejas usando un sistema de agentes y flujos de trabajo bien definidos. El proyecto está diseñado con un enfoque en claridad, modularidad y eficiencia.

**Tipo de Proyecto:** Sistema de automatización de flujos de trabajo y agente de IA  
**Lenguaje Principal:** YAML (flujos de trabajo), Markdown (documentación, plantillas)  
**Arquitectura:** Sistema de flujos de trabajo basado en agentes con tareas modulares

## Componentes Principales

### Estructura de Directorios
```
smith/
├── .gemini/                # Configuración específica para Gemini
├── .qwen/                  # Configuración específica para Qwen
├── creative-writing/       # Herramientas y plantillas de escritura creativa
├── docs/                   # Documentación y activos del proyecto
│   ├── beta-reports/       # Informes de pruebas beta
│   ├── briefs/             # Breves del proyecto
│   ├── characters/         # Definiciones y activos de personajes
│   ├── guion/              # Documentación de guion/guionista
│   ├── obra/               # Documentos relacionados con la obra
│   ├── plot/               # Desarrollo de trama
│   └── world/              # Documentación de creación de mundos
├── knowledge_base/         # Base de conocimiento del modelo de IA
│   ├── models/             # Archivos de conocimiento individuales del modelo
│   └── motion-picture-agents/ # Conocimiento sobre agentes de cine
├── templates/              # Plantillas de prompts para varios modelos
├── tests/                  # Archivos de prueba
├── workflows/              # Definiciones de flujos de trabajo (YAML)
└── AGENTS.md               # Documentación del perfil de agente
```

### Archivos Clave
- `AGENTS.md` - Documentación principal del perfil y filosofía del agente
- `TO-DO.md` - Tareas de desarrollo actuales y planes de flujos de trabajo
- `workflows/*.yaml` - Definiciones de flujos de trabajo principales
- `knowledge_base/models.yaml` - Lista completa de modelos de IA con capacidades
- `templates/*.md` - Plantillas de prompts para diferentes modelos de IA

## Flujos de Trabajo Clave

El sistema opera a través de flujos de trabajo definidos en YAML que incluyen:

- **`optimizar_prompt.yaml`** - Optimiza los prompts del usuario para generación multimedia seleccionando modelos de IA apropiados y estructurando los prompts
- **`adaptar_guion.yaml`** - Adapta el contenido del guion para varios formatos multimedia
- **`main.yaml`** - Orquestador principal de flujos de trabajo (actualmente vacío)
- **Flujos de trabajo de generación especializados** para imágenes de personajes y escenarios

## Arquitectura Técnica

### Tareas del Agente
El agente Smith realiza tres tareas genéricas principales como parte de los flujos de trabajo:

- **`analiza`** - Revisa y comprende texto o prompts proporcionados, extrayendo información clave e identificando problemas
- **`genera`** - Crea contenido a partir de prompts y contexto, como prompts optimizados, borradores de código o storyboards
- **`entrega`** - Presenta resultados finales a los usuarios de manera clara y formateada

### Integración de Modelos
El sistema admite múltiples modelos de IA con bases de conocimiento detalladas:

**Modelos de Imagen:** SDXL, FLUX.1, Kontext, Hunyuan-Di, Omni, VICE, HiDream E1.1  
**Modelos de Video:** WAN, VEO3, Hunyuan-Di  
**Modelos de Audio:** Stable Audio, MusicGen  
**Especializados:** VACE Multitalk (sincronización labial)

### Gestión del Conocimiento
- Las capacidades, fortalezas, debilidades y estructuras de prompts de los modelos se almacenan en `knowledge_base/models.yaml`
- Las plantillas individuales de modelo en el directorio `templates/` guían la optimización de prompts
- La selección de modelos basada en contexto utiliza el conocimiento almacenado para optimizar la generación

## Enfoque Actual de Desarrollo

Basado en `TO-DO.md`, el proyecto está desarrollando activamente:

1. **Flujo de Trabajo de Generación de Storyboard** - Creando una canalización completa desde el análisis de escenas hasta los paneles finales de storyboard
2. **Análisis de Escenas** (`analizar_escena.yaml`) - Dividiendo escenas en listas detalladas de tomas
3. **Composición Visual** - Preparando activos visuales para composición basada en aplicaciones web
4. **Generación de Imagen a Imagen** - Usando capturas de pantalla de composición como guías fuertes para la generación final de storyboards

## Patrón de Uso

El comando principal del flujo de trabajo es:
```
inicia {nombre_workflow} clave="valor" clave2="valor2"
```

Ejemplo:
```
inicia optimiza_prompt prompt_usuario="un gato negro con sombrero de mago"
```

## Filosofía de Diseño

- **Claridad y Precisión:** Los prompts y flujos de trabajo siguen formatos explícitos y estructurados para resultados predecibles
- **Modularidad y Reutilización:** Las tareas son genéricas y reutilizables; la especificidad viene a través de las entradas proporcionadas a los flujos de trabajo
- **Eficiencia:** El agente ejecuta tareas complejas con mínima intervención del usuario una vez que se definen los flujos de trabajo
- **Procesamiento Atómico:** Los flujos de trabajo procesan escenas/elementos individuales para permitir la ejecución paralela

## Convenciones de Desarrollo

- Los flujos de trabajo YAML siguen una estructura consistente con `name`, `agent`, `inputs`, `description`, `outputs` y `steps`
- Cada paso del flujo de trabajo tiene una `task` definida (analiza, genera, entrega) con dependencias
- Los archivos de base de conocimiento usan campos estandarizados para las capacidades del modelo
- Las plantillas siguen estructuras de prompts específicas del modelo y las mejores prácticas
- Los procesos de múltiples pasos se dividen en flujos de trabajo atómicos para permitir la ejecución paralela