# Quickstart: Generación de Storyboard Interactivo

**Date**: September 25, 2025

This guide provides instructions on how to execute the new interactive storyboard generation workflow.

## Prerequisites

1.  **Smith Framework**: The `smith` agent framework must be installed and configured.
2.  **Project Structure**: Ensure the necessary input files and directories exist:
    *   `docs/guion/draft.md`: The main script file.
    *   `docs/guion/cast.md`: File containing character descriptions.
    *   `docs/guion/escenarios.md`: File containing scenario and location descriptions.
3.  **Web Composition Tool**: The web-based composition application must be running and accessible at `http://localhost:3000/compose`.
4.  **Required Directories**: The following directories must exist:
    *   `docs/storyboards/` (created by setup)
    *   `smith/workflows/` (for workflow files)

## Execution Steps

The storyboard generation is a two-stage process.

### Stage 1: Scene Analysis (Per-Scene)

First, you must run the analysis workflow for each scene you want to include in the storyboard. This step can analyze one or multiple scenes in a single execution, or all available scenes if no specific ones are provided.

**Command**:

```bash
inicia analizar_escena scene_ids=["ESCENA_1"] script_path="docs/guion/draft.md" cast_path="docs/guion/cast.md" scenarios_path="docs/guion/escenarios.md" cinematographer="Greig Fraser ASC ACS"
```

**Multiple Scenes Command**:

```bash
inicia analizar_escena scene_ids=["ESCENA_1", "ESCENA_2", "ESCENA_3"] script_path="docs/guion/draft.md" cast_path="docs/guion/cast.md" scenarios_path="docs/guion/escenarios.md" cinematographer="Hoyte van Hoytema"
```

**All Scenes Command** (using default empty array):

```bash
inicia analizar_escena
```

**Description**:

*   `inicia analizar_escena`: Invokes the scene analysis workflow.
*   `scene_ids=["ESCENA_1", ...]`: Specifies a list of unique identifiers of the scenes to be analyzed. If provided, always processes these scenes (replacing any existing artifacts). If empty (default), analyzes only scenes that don't have existing shot_list artifacts.
*   `script_path="docs/guion/draft.md"`: Path to the main script file (default: docs/guion/draft.md).
*   `cast_path="docs/guion/cast.md"`: Path to the cast descriptions file (default: docs/guion/cast.md).
*   `scenarios_path="docs/guion/escenarios.md"`: Path to the scenario descriptions file (default: docs/guion/escenarios.md).
*   `cinematographer`: Name of the cinematographer whose style to adopt for the scene analysis (default: "Greig Fraser ASC ACS").

**Expected Output**:

This command will generate new files: `docs/storyboards/ESCENA_1_shot_list.md`, `docs/storyboards/ESCENA_2_shot_list.md`, etc. Each file contains the detailed cinematographic breakdown of the respective scene.

**Selective Processing Behavior**:

*   When `scene_ids` is empty: Only processes scenes that don't already have a shot_list artifact (e.g., `ESCENA_X_shot_list.md` doesn't exist)
*   When `scene_ids` has values: Processes all specified scenes regardless of existing artifacts, potentially replacing them

### Stage 2: Storyboard Generation (Per-Scene)

Once the shot list for a scene has been generated, you can run the main storyboard generation workflow.

**Command**:

```bash
inicia generar_storyboard scene_id="ESCENA_1" video_models=["veo3", "wan2.1"]
```

**Description**:

*   `inicia generar_storyboard`: Invokes the main storyboard generation orchestrator.
*   `scene_id="ESCENA_1"`: Specifies which scene to process, based on the previously generated shot list.
*   `video_models=["veo3", "wan2.1"]`: Provides a list of target video models for which to create optimized prompts.

**Expected Output**:

This command will execute the full pipeline:

1.  It will read `docs/storyboards/ESCENA_1_shot_list.md`.
2.  For each shot, it will use `mcp playwright` to create a visual composition and save a screenshot.
3.  It will then use an image-to-image process to generate the final, high-quality storyboard panel.
4.  Finally, it will create the consolidated storyboard document at `docs/storyboards/ESCENA_1_storyboard.md`, which will contain the final images and the optimized video prompts.

## Verification Steps

After running the workflows, you can verify their success by:

### For Scene Analysis Workflow:
1.  Check for the existence of the shot list file: `docs/storyboards/ESCENA_1_shot_list.md`.
2.  Verify the file contains shot definitions with required fields (shot_id, type, angle, movement, description, characters).
3.  Run the test script: `powershell -ExecutionPolicy Bypass -File "smith/tests/test_analizar_escena.ps1"`

### For Storyboard Generation Workflow:
1.  Check for the existence of the final storyboard document: `docs/storyboards/ESCENA_1_storyboard.md`.
2.  Verify the document contains images for each shot.
3.  Confirm that each shot has a list of optimized prompts for the specified video models.
4.  Run the test script: `powershell -ExecutionPolicy Bypass -File "smith/tests/test_generar_storyboard.ps1"`

### System Verification:
1.  Validate input files: `powershell -ExecutionPolicy Bypass -File "smith/scripts/validate_guion_files.ps1"`
2.  Check model compatibility: Review `smith/docs/storyboards/model_compatibility_report.md`

## Troubleshooting

### Error: File does not exist
*   Verify all input files exist in `docs/guion/`
*   Check the validation script: `smith/scripts/validate_guion_files.ps1`

### Error: Missing model templates
*   Check `smith/docs/storyboards/model_compatibility_report.md` for missing models
*   Ensure required model-specific templates exist in `smith/templates/`

### Playwright execution fails
*   Verify the web composition tool is running at `http://localhost:3000/compose`
*   Check if the correct data is being passed in `temp/` directory files

## Example Complete Workflow

```bash
# Step 1: Validate prerequisites
powershell -ExecutionPolicy Bypass -File "smith/scripts/validate_guion_files.ps1"

# Step 2: Analyze scene
inicia analizar_escena scene_id="ESCENA_1" script_path="docs/guion/draft.md" cast_path="docs/guion/cast.md" scenarios_path="docs/guion/escenarios.md"

# Step 3: Generate storyboard
inicia generar_storyboard scene_id="ESCENA_1" video_models=["veo3", "wan2.1"]

# Step 4: Verify results
powershell -ExecutionPolicy Bypass -File "smith/tests/test_generar_storyboard.ps1"
```
