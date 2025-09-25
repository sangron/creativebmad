# Project Overview

This directory contains the "BMad Method," a natural language framework for AI-assisted software development and other creative endeavors. It is a highly structured system for orchestrating AI agents to perform complex tasks in a predictable and high-quality manner.

The framework is built on the following core principles:

*   **Natural Language First:** The entire framework is defined in Markdown and YAML files, using natural language to describe agents, tasks, and workflows.
*   **Modularity:** The system is composed of reusable components:
    *   **Agents:** Personas with specific expertise (e.g., `Writer`, `Editor`, `Developer`).
    *   **Tasks:** Step-by-step instructions for agents to follow.
    *   **Templates:** Structured documents with embedded instructions for generation.
    *   **Workflows:** Sequences of tasks performed by agents to achieve a specific goal.
*   **Lean Agents:** Development agents are designed to be lightweight and have minimal context overhead.

## Key Directories

*   `smith/`: The core of the BMad Method, containing the agents, tasks, templates, and workflows.
*   `smith/creative-writing/`: An expansion pack for creative writing, with a complete workflow for generating stories.
*   `smith/docs/`: A directory for storing documents related to the projects being worked on.
*   `smith/knowledge_base/`: Contains knowledge bases for the agents.

## Usage

The BMad Method can be used in two primary ways:

1.  **IDE Integration:** The framework can be installed in an IDE using `npx bmad-method install`. This allows you to interact with the agents directly in your development environment.
2.  **Web UI:** The framework can be bundled into a single file for use with web-based AI platforms like Gemini.

To start a workflow, you can use the `inicia` command, followed by the path to the workflow file. For example:

```
/inicia workflows/initial-story-generation-workflow.yaml vision_path="C:/path/to/your/docs/my_story_vision_with_suggestions.md"
```

This project is not a traditional codebase but a sophisticated framework for managing and orchestrating AI agents. For a deeper understanding of the BMad Method, please refer to the detailed documentation in `smith/creative-writing/GEMINI.md`.
