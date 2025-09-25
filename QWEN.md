# QWEHN - Smith AI Agent Project

## Project Overview

The Smith AI Agent is an expert-level AI agent specialized in prompt engineering and workflow automation within the IDE. It assists developers in creating, optimizing, and executing complex tasks using a system of agents and well-defined workflows. The project is designed with a focus on clarity, modularity, and efficiency.

**Project Type:** AI Agent & Workflow Automation System  
**Primary Language:** YAML (workflows), Markdown (documentation, templates)  
**Architecture:** Agent-based workflow system with modular tasks

## Core Components

### Directory Structure
```
smith/
├── .gemini/                # Gemini-specific configuration
├── .qwen/                  # Qwen-specific configuration
├── creative-writing/       # Creative writing tools and templates
├── docs/                   # Documentation and project assets
│   ├── beta-reports/       # Beta testing reports
│   ├── briefs/             # Project briefs
│   ├── characters/         # Character definitions and assets
│   ├── guion/              # Script/writer documentation
│   ├── obra/               # Work-related documents
│   ├── plot/               # Plot development
│   └── world/              # World building documentation
├── knowledge_base/         # AI model knowledge base
│   ├── models/             # Individual model knowledge files
│   └── motion-picture-agents/ # Motion picture agent knowledge
├── templates/              # Prompt templates for various models
├── tests/                  # Test files
├── workflows/              # Workflow definitions (YAML)
└── AGENTS.md               # Agent profile documentation
```

### Key Files
- `AGENTS.md` - Main agent profile and philosophy documentation
- `TO-DO.md` - Current development tasks and workflow plans
- `workflows/*.yaml` - Core workflow definitions
- `knowledge_base/models.yaml` - Comprehensive list of AI models with capabilities
- `templates/*.md` - Prompt templates for different AI models

## Key Workflows

The system operates through YAML-defined workflows that include:

- **`optimizar_prompt.yaml`** - Optimizes user prompts for multimedia generation by selecting appropriate AI models and structuring prompts
- **`adaptar_guion.yaml`** - Adapts script content for various media formats
- **`main.yaml`** - Primary workflow orchestrator (currently empty)
- **Specialized generation workflows** for images of characters and scenarios

## Technical Architecture

### Agent Tasks
The Smith agent performs three primary generic tasks as part of workflows:

- **`analiza`** - Reviews and understands provided text or prompts, extracting key information and identifying issues
- **`genera`** - Creates content from prompts and context, such as optimized prompts, code drafts, or storyboards
- **`entrega`** - Presents final results to users in a clear, formatted manner

### Model Integration
The system supports multiple AI models with detailed knowledge bases:

**Image Models:** SDXL, FLUX.1, Kontext, Hunyuan-Di, Omni, VICE, HiDream E1.1  
**Video Models:** WAN, VEO3, Hunyuan-Di  
**Audio Models:** Stable Audio, MusicGen  
**Specialized:** VACE Multitalk (lip-sync)

### Knowledge Management
- Model capabilities, strengths, weaknesses, and prompt structures are stored in `knowledge_base/models.yaml`
- Individual model templates in `templates/` directory guide prompt optimization
- Context-based model selection uses stored knowledge to optimize generation

## Current Development Focus

Based on `TO-DO.md`, the project is actively developing:

1. **Storyboard Generation Workflow** - Creating a complete pipeline from scene analysis to final storyboard panels
2. **Scene Analysis** (`analizar_escena.yaml`) - Breaking down scenes into detailed shot lists
3. **Visual Composition** - Preparing visual assets for web app-based composition
4. **Image-to-Image Generation** - Using composition screenshots as strong guides for final storyboard generation

## Usage Pattern

The primary workflow command is:
```
inicia {nombre_workflow} clave="valor" clave2="valor2"
```

Example:
```
inicia optimiza_prompt prompt_usuario="un gato negro con sombrero de mago"
```

## Design Philosophy

- **Clarity and Precision:** Prompts and workflows follow explicit, structured formats for predictable results
- **Modularity and Reuse:** Tasks are generic and reusable; specificity comes through inputs provided to workflows
- **Efficiency:** The agent executes complex tasks with minimal user intervention once workflows are defined
- **Atomic Processing:** Workflows process single scenes/elements to enable parallel execution

## Development Conventions

- YAML workflows follow a consistent structure with `name`, `agent`, `inputs`, `description`, `outputs`, and `steps`
- Each workflow step has a defined `task` (analiza, genera, entrega) with dependencies
- Knowledge base files use standardized fields for model capabilities
- Templates follow model-specific prompt structures and best practices
- Multi-step processes are broken into atomic workflows to enable parallel execution