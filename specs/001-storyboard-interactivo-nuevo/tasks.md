# Tasks: Storyboard Interactivo - Updated

**Input**: Design documents from `/specs/001-storyboard-interactivo-nuevo/`
**Prerequisites**: plan.md (required), research.md, data-model.md, contracts/

## Execution Flow (main)
```
1. Load plan.md from feature directory
   → If not found: ERROR "No implementation plan found"
   → Extract: tech stack, libraries, structure
2. Load optional design documents:
   → data-model.md: Extract entities → model tasks
   → contracts/: Each file → contract test task
   → research.md: Extract decisions → setup tasks
3. Generate tasks by category:
   → Setup: project init, dependencies, linting
   → Tests: contract tests, integration tests
   → Core: models, services, CLI commands
   → Integration: DB, middleware, logging
   → Polish: unit tests, performance, docs
4. Apply task rules:
   → Different files = mark [P] for parallel
   → Same file = sequential (no [P])
   → Tests before implementation (TDD)
5. Number tasks sequentially (T001, T002...)
6. Generate dependency graph
7. Create parallel execution examples
8. Validate task completeness:
   → All contracts have tests?
   → All entities have models?
   → All endpoints implemented?
9. Return: SUCCESS (tasks ready for execution)
```

## Format: `[ID] [P?] Description`
- **[P]**: Can run in parallel (different files, no dependencies)
- Include exact file paths in descriptions

## Path Conventions
- Paths assume single project structure as defined in plan.md

## Phase 3.1: Setup
- [X] T001 Create `smith/docs/storyboards/` directory.
- [X] T002 Create `smith/workflows/analizar_escena.yaml` based on `specs/001-storyboard-interactivo-nuevo/contracts/analizar_escena.yaml`.
- [X] T003 Create `smith/workflows/generar_storyboard.yaml` based on `specs/001-storyboard-interactivo-nuevo/contracts/generar_storyboard.yaml`.
- [X] T003a Validate `docs/guion/` input files and schema (blocking): verify existence, accessibility, non-empty, and run line-level schema checks; fail early with detailed error.
- [X] T003b Check model compatibility and per-model templates (blocking): detect which target video models are supported by the environment and which per-model prompt templates exist; produce a model-compatibility report saved to `smith/docs/storyboards/model_compatibility_report.md`.

## Phase 3.2: Core Implementation - Phase 1: Scene Analysis and Shot List Creation
- [X] T004 Implement `analizar_escena` workflow logic in `smith/workflows/analizar_escena.yaml` (reading script, cast, scenarios, generating shot list) with support for multiple scenes.
- [X] T005 Create `smith/creative-writing/templates/plantilla_shot_list.yaml` for `analizar_escena` workflow output.

## Phase 3.3: Core Implementation - Phase 2: Visual Composition Assisted by Web App
- [X] T006 Implement "Preparar Composición" step in `smith/workflows/generar_storyboard.yaml` (identifying visual assets, generating composition sketch JSON).
- [X] T007 Implement "Generar Screenshot de Composición" step in `smith/workflows/generar_storyboard.yaml` (calling `mcp playwright`).

## Phase 3.4: Core Implementation - Phase 3: Final Storyboard Panel Generation
- [X] T008 Implement "Construir Prompt Image-to-Image" step in `smith/workflows/generar_storyboard.yaml`.
- [X] T009 Implement "Optimizar Prompts para Modelos de Video" step in `smith/workflows/generar_storyboard.yaml` (calling `optimizar_prompt` workflow).
- [X] T010 Implement "Generar Imagen Final del Panel" step in `smith/workflows/generar_storyboard.yaml` (calling `generar_imagen` workflow).
- [X] T011 Implement "Consolidar Storyboard Final" step in `smith/workflows/generar_storyboard.yaml`.
- [X] T012 Create `smith/creative-writing/templates/plantilla_storyboard_final.yaml` for `generar_storyboard` workflow output.

## Phase 3.5: Tests
- [X] T013 [P] Create integration test for `analizar_escena` workflow (verify `docs/storyboards/ESCENA_1_shot_list.md` output).
- [X] T014 [P] Create integration test for `generar_storyboard` workflow (verify `docs/storyboards/ESCENA_1_storyboard.md` output).

## Phase 3.6: Polish
- [X] T015 Update `specs/001-storyboard-interactivo-nuevo/quickstart.md` with detailed usage instructions and verification steps.
- [X] T016 Document new workflows in `smith/docs/workflows/`.

## NEW PHASE: Enhanced Functionality
- [X] T017 Update `analizar_escena.yaml` to support multiple scenes via `scene_ids` parameter.
- [X] T018 Create `generar_storyboards_multiples.yaml` workflow to coordinate analysis and generation for multiple scenes.
- [X] T019 Update test scripts to handle multiple scenes.
- [X] T020 Update documentation to reflect multiple scenes capability.

## NEW PHASE: Default Values and All-Scenes Functionality
- [X] T021 Add default values to workflow inputs in `analizar_escena.yaml`.
- [X] T022 Implement 'all scenes' functionality when `scene_ids` is empty.
- [X] T023 Update `generar_storyboards_multiples.yaml` to support default values and all-scenes functionality.
- [X] T024 Update documentation with default values information.
- [X] T025 Update quickstart guide with all-scenes usage examples.

## NEW PHASE: Selective Processing Based on Artifacts
- [X] T026 Update `analizar_escena.yaml` to only process scenes without existing shot_list artifacts when `scene_ids` is empty.
- [X] T027 Update `analizar_escena.yaml` to always process scenes in `scene_ids` regardless of existing artifacts.
- [X] T028 Update `generar_storyboards_multiples.yaml` to reflect the new processing logic.
- [X] T029 Update documentation to clarify the selective processing behavior.
- [X] T030 Update quickstart guide to explain the new behavior.

## NEW PHASE: Cinematographer Style Integration
- [X] T031 Add `cinematographer` input parameter to `analizar_escena.yaml` with default value "Greig Fraser ASC ACS".
- [X] T032 Include cinematographer profile reference in the instruction for scene analysis.
- [X] T033 Create `knowledge_base/motion-picture-agents/cinematographer.md` profile file.
- [X] T034 Update `generar_storyboards_multiples.yaml` to pass the cinematographer parameter.
- [X] T035 Update all documentation to include the new parameter.

## Dependencies
- T001, T002, T003 must complete before T004.
 - T003a must complete (PASS) before T004 (blocking validation).
 - T003b must complete (PASS) before T009 (prompt optimization) and before T008/T010 that rely on per-model templates.
- T004, T005 must complete before T006.
- T006 must complete before T007.
- T007 must complete before T008.
- T008, T009, T010 must complete before T011.
- T011, T012 must complete before T013, T014.
- T013, T014 must complete before T015, T016.
- T016 must complete before T017, T018, T019, T020.

## Parallel Example
```
# Launch T013-T014 together:
Task: "Create integration test for analizar_escena workflow"
Task: "Create integration test for generar_storyboard workflow"
```

## Notes
- [P] tasks = different files, no dependencies
- Verify tests fail before implementing
- Commit after each task
- Avoid: vague tasks, same file conflicts

## Task Generation Rules
*Applied during main() execution*

1. **From Contracts**:
   - Each contract file → contract test task [P]
   - Each endpoint → implementation task
   
2. **From Data Model**:
   - Each entity → model creation task [P]
   - Relationships → service layer tasks
   
3. **From User Stories**:
   - Each story → integration test [P]
   - Quickstart scenarios → validation tasks

4. **Ordering**:
   - Setup → Tests → Models → Services → Endpoints → Polish
   - Dependencies block parallel execution

## Validation Checklist
*GATE: Checked by main() before returning*

- [X] All contracts have corresponding tests
- [X] All entities have model tasks
- [X] All tests come before implementation
- [X] Parallel tasks truly independent
- [X] Each task specifies exact file path
- [X] No task modifies same file as another [P] task
- [X] Updated to support multiple scenes functionality