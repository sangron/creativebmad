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

## Execution Steps

The storyboard generation is a two-stage process.

### Stage 1: Scene Analysis (Per-Scene)

First, you must run the analysis workflow for each scene you want to include in the storyboard. This step is atomic and can be run in parallel for multiple scenes.

**Command**:

```bash
inicia analizar_escena scene_id="ESCENA_1" script_path="docs/guion/draft.md" cast_path="docs/guion/cast.md" scenarios_path="docs/guion/escenarios.md"
```

**Description**:

*   `inicia analizar_escena`: Invokes the scene analysis workflow.
*   `scene_id="ESCENA_1"`: Specifies the unique identifier of the scene to be analyzed.

**Expected Output**:

This command will generate a new file: `docs/storyboards/ESCENA_1_shot_list.md`. This file contains the detailed cinematographic breakdown of the scene.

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

## Verification

After running the `generar_storyboard` workflow, you can verify its success by:

1.  Checking for the existence of the final storyboard document: `docs/storyboards/ESCENA_1_storyboard.md`.
2.  Opening the document to ensure it contains images for each shot.
3.  Confirming that each shot has a list of optimized prompts for the specified video models.
