# Tasks: Storyboard Interactivo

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
- [ ] T001 Create `smith/docs/storyboards/` directory.
- [ ] T002 Create `smith/workflows/analizar_escena.yaml` based on `specs/001-storyboard-interactivo-nuevo/contracts/analizar_escena.yaml`.
- [ ] T003 Create `smith/workflows/generar_storyboard.yaml` based on `specs/001-storyboard-interactivo-nuevo/contracts/generar_storyboard.yaml`.
- [ ] T003a Validate `docs/guion/` input files and schema (blocking): verify existence, accessibility, non-empty, and run line-level schema checks; fail early with detailed error.
- [ ] T003b Check model compatibility and per-model templates (blocking): detect which target video models are supported by the environment and which per-model prompt templates exist; produce a model-compatibility report saved to `smith/docs/storyboards/model_compatibility_report.md`.

## Phase 3.2: Core Implementation - Phase 1: Scene Analysis and Shot List Creation
- [ ] T004 Implement `analizar_escena` workflow logic in `smith/workflows/analizar_escena.yaml` (reading script, cast, scenarios, generating shot list).
- [ ] T005 Create `smith/creative-writing/templates/plantilla_shot_list.yaml` for `analizar_escena` workflow output.

## Phase 3.3: Core Implementation - Phase 2: Visual Composition Assisted by Web App
- [ ] T006 Implement "Preparar Composición" step in `smith/workflows/generar_storyboard.yaml` (identifying visual assets, generating composition sketch JSON).
- [ ] T007 Implement "Generar Screenshot de Composición" step in `smith/workflows/generar_storyboard.yaml` (calling `mcp playwright`).

## Phase 3.4: Core Implementation - Phase 3: Final Storyboard Panel Generation
- [ ] T008 Implement "Construir Prompt Image-to-Image" step in `smith/workflows/generar_storyboard.yaml`.
- [ ] T009 Implement "Optimizar Prompts para Modelos de Video" step in `smith/workflows/generar_storyboard.yaml` (calling `optimizar_prompt` workflow).
- [ ] T010 Implement "Generar Imagen Final del Panel" step in `smith/workflows/generar_storyboard.yaml` (calling `generar_imagen` workflow).
- [ ] T011 Implement "Consolidar Storyboard Final" step in `smith/workflows/generar_storyboard.yaml`.
- [ ] T012 Create `smith/creative-writing/templates/plantilla_storyboard_final.yaml` for `generar_storyboard` workflow output.

## Phase 3.5: Tests
- [ ] T013 [P] Create integration test for `analizar_escena` workflow (verify `docs/storyboards/ESCENA_1_shot_list.md` output).
- [ ] T014 [P] Create integration test for `generar_storyboard` workflow (verify `docs/storyboards/ESCENA_1_storyboard.md` output).

## Phase 3.6: Polish
- [ ] T015 Update `specs/001-storyboard-interactivo-nuevo/quickstart.md` with detailed usage instructions and verification steps.
- [ ] T016 Document new workflows in `smith/docs/workflows/`.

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

- [ ] All contracts have corresponding tests
- [ ] All entities have model tasks
- [ ] All tests come before implementation
- [ ] Parallel tasks truly independent
- [ ] Each task specifies exact file path
- [ ] No task modifies same file as another [P] task