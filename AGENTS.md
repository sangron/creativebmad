# Framework Smith - Sistema de Agentes de IA

## Descripción General

Smith es un framework de lenguaje natural diseñado para el desarrollo de software asistido por IA y tareas creativas complejas. El sistema opera bajo la filosofía "natural language first", donde todos los agentes, tareas y flujos de trabajo se definen usando archivos Markdown y YAML, sin requerir programación tradicional en el núcleo del framework.

El framework está centrado en un agente de IA principal llamado **Smith**, experto en ingeniería de prompts y automatización de flujos de trabajo, que orquesta la ejecución de tareas complejas mediante un sistema modular de agentes especializados.

## Arquitectura del Sistema

### Componentes Principales

```
smith/
├── workflows/              # Definiciones de flujos de trabajo (YAML)
├── knowledge_base/         # Base de conocimiento de modelos y datos
├── templates/              # Plantillas de prompts para modelos específicos
├── creative-writing/       # Paquete de expansión para escritura creativa
│   ├── agents/            # Definiciones de agentes especializados
│   ├── tasks/             # Procedimientos paso a paso
│   ├── templates/         # Plantillas de salida estructuradas
│   ├── workflows/         # Flujos de trabajo específicos del dominio
│   └── data/              # Base de conocimiento especializada
└── docs/                  # Documentación y activos del proyecto
```

## Conceptos Fundamentales

### 1. Agentes
Los agentes son personas con experiencia específica que pueden ejecutar tareas dentro del framework. Cada agente se define en un archivo `.md` que contiene:

- **Definición YAML**: Metadatos del agente (nombre, id, título, icono)
- **Persona**: Descripción detallada del rol y expertise
- **Instrucciones de Activación**: Secuencia de pasos para la inicialización
- **Dependencias**: Referencias a tareas, plantillas y datos que puede utilizar

#### Tipos de Agentes

**Agente Principal:**
- **Smith**: Agente orquestador experto en ingeniería de prompts y automatización de flujos de trabajo

**Agentes del Paquete Creative Writing:**
- **Writer** (`writer`): Producción de texto creativo, redacción de escenas y diálogos
- **Editor** (`editor`): Perfeccionamiento de manuscritos a nivel de gramática y estilo
- **Beta-Reader** (`beta-reader`): Retroalimentación desde perspectivas de lectores específicos
- **Story-Director** (`story-director`): Supervisión narrativa y coordinación del equipo
- **Plot-Architect** (`plot-architect`): Estructuración de tramas y definición de conflictos
- **Character-Psychologist** (`character-psychologist`): Desarrollo psicológico de personajes
- **World-Builder** (`world-builder`): Diseño y detalle de universos ficticios
- **Nobel-Literario** (`nobel-literario`): Refinamiento de alta calidad literaria

### 2. Tareas
Las tareas son procedimientos paso a paso que siguen los agentes. Se definen en archivos `.md` y están diseñadas para ser:

- **Genéricas y Reutilizables**: Pueden ser ejecutadas por diferentes agentes
- **Modulares**: Se combinan para formar flujos de trabajo complejos
- **Específicas en Objetivo**: Cada tarea tiene un propósito claramente definido

#### Tareas Principales de Smith
- **`analiza`**: Revisión y comprensión de texto, extracción de información clave
- **`genera`**: Creación de contenido a partir de prompts y contexto
- **`entrega`**: Presentación de resultados finales de manera clara y formateada

### 3. Flujos de Trabajo (Workflows)
Los flujos de trabajo son archivos YAML que definen secuencias estructuradas de pasos e interacciones entre agentes. Incluyen:

- **Metadatos**: Nombre, descripción, entradas y salidas
- **Pasos**: Secuencia ordenada de tareas con dependencias
- **Asignación de Agentes**: Qué agente ejecuta cada paso
- **Gestión de Datos**: Flujo de información entre pasos

#### Workflows Principales
- **`optimizar_prompt`**: Optimización de prompts para generación multimedia
- **`creative-writing-full-workflow`**: Proceso completo de escritura creativa
- **`adaptar_guion`**: Adaptación de contenido para formatos multimedia

### 4. Plantillas
Las plantillas son archivos YAML estructurados que definen la salida de las tareas. Contienen:

- **Metadatos**: Información de la plantilla (id, nombre, versión)
- **Configuración de Workflow**: Modo de interacción y ajustes
- **Jerarquía de Secciones**: Estructura del documento con instrucciones detalladas
- **Características Avanzadas**: Sustitución de variables, secciones condicionales

### 5. Base de Conocimiento
El directorio `knowledge_base` almacena información estructurada que los agentes pueden referenciar:

- **`models.yaml`**: Lista completa de modelos de IA con capacidades, fortalezas y debilidades
- **Modelos de Imagen**: SDXL, FLUX.1, Kontext, Hunyuan-Di, Omni, VICE, HiDream E1.1
- **Modelos de Video**: WAN, VEO3, Hunyuan-Di
- **Modelos de Audio**: Stable Audio, MusicGen
- **Especializados**: VACE Multitalk (sincronización labial)

## Filosofía de Diseño

### Principios Fundamentales

1. **Natural Language First**
   - Todo se define en lenguaje natural usando Markdown
   - Sin código de programación en el núcleo del framework
   - Plantillas auto-contenidas con instrucciones estructuradas

2. **Claridad y Precisión**
   - Prompts y workflows explícitos y estructurados
   - Resultados predecibles y consistentes
   - Separación clara de responsabilidades

3. **Modularidad y Reutilización**
   - Tareas genéricas reutilizables
   - Especificidad a través de inputs de workflow
   - Componentes intercambiables

4. **Eficiencia y Escalabilidad**
   - Ejecución de tareas complejas con mínima intervención
   - Procesamiento atómico para ejecución paralela
   - Agentes lean para contextos de desarrollo

### Separación de Contextos

- **Agentes de Desarrollo**: Deben ser ligeros, con dependencias mínimas para conservar contexto
- **Agentes Web**: Pueden ser más complejos para tareas de planificación y arquitectura
- **Archivos Pequeños**: Múltiples archivos enfocados mejor que archivos grandes con ramificaciones

## Uso del Sistema

### Comando Principal
```
inicia {nombre_workflow} [argumentos]
```

**Parámetros:**
- `{nombre_workflow}`: Nombre del archivo de workflow (sin extensión `.yaml`)
- `[argumentos]`: Pares clave-valor opcionales requeridos por el workflow

**Ejemplos:**
```agent
# Optimizar un prompt para generación de imagen
/inicia optimizar_prompt prompt_usuario="un gato negro con sombrero de mago"

# Ejecutar workflow completo de escritura creativa
/inicia creative-writing-full-workflow writing_style="jk_rowling.md"
```

### Patrones de Interacción

1. **Activación de Agente**: Los agentes se activan siguiendo instrucciones específicas
2. **Ejecución de Tareas**: Las tareas se ejecutan según las instrucciones exactas definidas
3. **Flujo de Datos**: La información fluye entre pasos siguiendo dependencias definidas
4. **Interacción del Usuario**: Algunos workflows requieren interacción del usuario cuando `elicit=true`

## Paquetes de Expansión

### Creative Writing Package
El paquete `creative-writing` es un ejemplo completo de expansión del framework que proporciona:

#### Características Principales
- **Equipo Completo**: 8 agentes especializados trabajando en conjunto
- **Workflow Iterativo**: Simula un equipo de escritura profesional
- **Fases Definidas**: Planificación, producción y revisión
- **Base de Conocimiento Especializada**: Arquetipos, géneros, técnicas narrativas

#### Flujo de Trabajo Típico
1. **Generación de Ideas**: Story-Director crea el brief inicial
2. **Construcción del Mundo**: World-Builder desarrolla el universo
3. **Desarrollo de Personajes**: Character-Psychologist crea perfiles detallados
4. **Estructuración**: Plot-Architect define la trama
5. **Validación**: Story-Director verifica coherencia
6. **Escritura**: Writer produce el contenido
7. **Edición**: Editor refina el manuscrito
8. **Revisión Beta**: Beta-Reader proporciona retroalimentación

## Integración con Modelos de IA

### Gestión Inteligente de Modelos
El sistema incluye conocimiento detallado sobre múltiples modelos de IA:

- **Selección Automática**: Basada en el tipo de contenido y requisitos
- **Optimización de Prompts**: Específica para cada modelo
- **Plantillas Especializadas**: Formatos optimizados por modelo
- **Gestión de Configuraciones**: Parámetros técnicos apropiados

### Support Multimedia
- **Imágenes**: Generación, edición y optimización
- **Video**: Creación cinematográfica y animación
- **Audio**: Efectos de sonido y composición musical
- **Texto**: Escritura creativa y técnica

## Convenciones de Desarrollo

### Estructura de Archivos
- **Workflows YAML**: Estructura consistente con `name`, `agent`, `inputs`, `description`, `outputs`, `steps`
- **Agentes Markdown**: Definición YAML + persona + instrucciones de activación
- **Tareas Markdown**: Procedimientos paso a paso con objetivos claros
- **Base de Conocimiento**: Campos estandarizados para capacidades de modelos

### Mejores Prácticas
- **Dependencias Explícitas**: Solo declarar lo necesario
- **Tareas Atómicas**: Dividir procesos complejos en pasos ejecutables
- **Interacción Requerida**: Respetar `elicit=true` para entrada del usuario
- **Consistencia de Persona**: Los agentes mantienen su rol definido

## Extensibilidad

### Crear Nuevos Paquetes de Expansión
1. **Definir Agentes**: Crear archivos `.md` con personas especializadas
2. **Desarrollar Tareas**: Procedimientos específicos del dominio
3. **Diseñar Workflows**: Orquestar interacciones entre agentes
4. **Construir Base de Conocimiento**: Datos específicos del dominio
5. **Crear Plantillas**: Formatos de salida estructurados

### Integrar Nuevos Modelos
1. **Actualizar `models.yaml`**: Añadir capacidades y características
2. **Crear Plantilla**: Formato de prompt optimizado
3. **Documentar Fortalezas**: Casos de uso ideales
4. **Definir Estructura**: Formato de prompt preferido

---

## Estado Actual del Proyecto

### Componentes Implementados
- ✅ Framework base con agente Smith
- ✅ Sistema de workflows YAML
- ✅ Paquete creative-writing completo
- ✅ Base de conocimiento de modelos multimedia
- ✅ Plantillas de optimización de prompts

### En Desarrollo Activo
- 🚧 Generación de storyboards
- 🚧 Análisis de escenas cinematográficas
- 🚧 Composición visual basada en web
- 🚧 Pipeline imagen-a-imagen para storyboards
- 🚧 Comando especial `delega`, asistidos por scripts powershell.
- 🚧 Script powershell para registro de bitácora.

El framework Smith representa una aproximación innovadora al desarrollo asistido por IA, combinando la flexibilidad del lenguaje natural con la estructura necesaria para tareas complejas de producción.