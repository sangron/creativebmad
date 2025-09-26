# Implementation Plan: Storyboard Interactivo

**Branch**: `001-storyboard-interactivo-nuevo` | **Date**: September 25, 2025 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/001-storyboard-interactivo-nuevo/spec.md`

## Execution Flow (/plan command scope)
```
1. Load feature spec from Input path
2. Fill Technical Context
3. Fill the Constitution Check section
4. Evaluate Constitution Check section
5. Execute Phase 0 → research.md
6. Execute Phase 1 → contracts, data-model.md, quickstart.md, agent-specific template file
7. Re-evaluate Constitution Check section
8. Plan Phase 2 → Describe task generation approach
9. STOP - Ready for /tasks command
```

## Summary
This plan outlines the implementation of a new workflow, `generar_storyboard.yaml`, to create interactive storyboards from script analysis. The system will process data from the `docs/guion/` directory to generate a `storyboard.md` file containing "first frame" images for each scene and optimized video prompts for multiple target models (e.g., veo3, wan2.1). The technical approach is based on a detailed, three-phase plan found in `smith/TO-DO.md`, which involves scene analysis, a web-based visual composition step using Playwright, and a final image-to-image generation process.

## Technical Context
**Language/Version**: `YAML` (workflows), `PowerShell` (scripting)
**Primary Dependencies**: `smith` framework, `mcp playwright`
**Storage**: Filesystem (`.md`, `.yaml`, `.png`, `.json`)
**Testing**: Integration testing via shell scripts orchestrating workflow execution.
**Target Platform**: `smith` framework environment
**Project Type**: `single`
**Performance Goals**: N/A
**Constraints**: N/A
**Scale/Scope**: N/A

## Constitution Check
*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **[PASS]** The project constitution is a template; no specific rules are in place to be violated. The plan adheres to standard best practices of modularity and clear separation of concerns.

## Project Structure

### Documentation (this feature)
```
specs/001-storyboard-interactivo-nuevo/
├── plan.md              # This file (/plan command output)
├── research.md          # Phase 0 output (/plan command)
├── data-model.md        # Phase 1 output (/plan command)
├── quickstart.md        # Phase 1 output (/plan command)
└── contracts/           # Phase 1 output (/plan command)
    ├── analizar_escena.yaml
    └── generar_storyboard.yaml
```

### Source Code (repository root)
```
smith/
├── workflows/
│   ├── analizar_escena.yaml      # New workflow
│   └── generar_storyboard.yaml   # New workflow
├── docs/
│   └── storyboards/              # New directory for outputs
│       ├── ESCENA_1_shot_list.md
│       └── ESCENA_1_storyboard.md
└── creative-writing/
    └── tasks/                    # Potential new/updated tasks
        ├── plantilla_shot_list.yaml
        └── plantilla_storyboard_final.yaml
```

**Structure Decision**: The feature will be implemented as a `single` project within the existing `smith` repository. New workflows will be added to the central `smith/workflows` directory. All generated artifacts will be stored in a new `smith/docs/storyboards` directory to keep outputs organized and separate from the core script data.

## Phase 0: Outline & Research
Research is complete. The findings, which primarily rely on the detailed pre-existing plan in `smith/TO-DO.md`, are consolidated in `research.md`.

**Output**: [research.md](./research.md)

## Phase 1: Design & Contracts
Design and contracts are complete. The data model, workflow contracts, and quickstart guide have been generated.

**Outputs**:
- [data-model.md](./data-model.md)
- [contracts/analizar_escena.yaml](./contracts/analizar_escena.yaml)
- [contracts/generar_storyboard.yaml](./contracts/generar_storyboard.yaml)
- [quickstart.md](./quickstart.md)

## Phase 2: Task Planning Approach
*This section describes what the /tasks command will do - DO NOT execute during /plan*

**Task Generation Strategy**:
The `/tasks` command will load the design artifacts from Phase 1 and the technical plan from `smith/TO-DO.md` to generate a detailed `tasks.md` file. The tasks will be broken down according to the three main phases:

1.  **Scene Analysis**: Create tasks for the `analizar_escena.yaml` workflow, including file I/O, analysis, and artifact generation.
2.  **Visual Composition**: Create tasks for preparing composition data and executing the `mcp playwright` script for each shot.
3.  **Final Panel Generation**: Create tasks for the image-to-image prompt construction, prompt optimization, final image generation, and the consolidation of the final `storyboard.md` document.

**Ordering Strategy**: Tasks will be ordered to ensure dependencies are met: scene analysis must complete before composition, which must complete before final generation. Tasks within a phase that can be parallelized (e.g., processing multiple shots) will be marked as `[P]`.

**Estimated Output**: A `tasks.md` file with 15-20 ordered tasks.

## Progress Tracking
*This checklist is updated during execution flow*

**Phase Status**:
- [x] Phase 0: Research complete (/plan command)
- [x] Phase 1: Design complete (/plan command)
- [x] Phase 2: Task planning complete (/plan command - describe approach only)
- [ ] Phase 3: Tasks generated (/tasks command)
- [ ] Phase 4: Implementation complete
- [ ] Phase 5: Validation passed

**Gate Status**:
- [x] Initial Constitution Check: PASS
- [x] Post-Design Constitution Check: PASS
- [x] All NEEDS CLARIFICATION resolved
- [x] Complexity deviations documented