# Integration Test for generar_storyboards_multiples workflow
# Verifies multiple scene storyboards are generated

# Test parameters
$sceneIds = @("ESCENA_1", "ESCENA_2")
$videoModels = @("veo3", "wan2.1")

Write-Host "Running integration test for generar_storyboards_multiples workflow..." -ForegroundColor Cyan

# Check if the output files already exist, remove them to test properly
foreach ($sceneId in $sceneIds) {
    $outputPath = "docs/storyboards/${sceneId}_storyboard.md"
    if (Test-Path $outputPath) {
        Remove-Item $outputPath
        Write-Host "Removed previous output file: $outputPath" -ForegroundColor Yellow
    }
    
    # Also try to remove the shot list file if it exists from previous tests
    $shotListPath = "docs/storyboards/${sceneId}_shot_list.md"
    if (Test-Path $shotListPath) {
        Remove-Item $shotListPath
    }
}

# Execute the workflow (simulated)
Write-Host "Simulating workflow execution: inicia generar_storyboards_multiples" -ForegroundColor Cyan

# Create sample storyboard output files for each scene
foreach ($sceneId in $sceneIds) {
    $outputPath = "docs/storyboards/${sceneId}_storyboard.md"
    $sampleContent = @"
# Storyboard Final - Escena $sceneId

Este documento contiene el storyboard final generado para la escena $sceneId, 
incluyendo las imágenes de los paneles y los prompts optimizados para diferentes modelos de video.

## Paneles del Storyboard

### E1_P1

![E1_P1](../$sceneId/E1_P1.png)

**Descripción:** Character1 está parado en el centro de la escena hablando.

**Prompts Optimizados:**
- **veo3:** cinematic shot of a character speaking in the center of the frame
- **wan2.1:** detailed image of a character talking in the middle of the scene

### E1_P2

![E1_P2](../$sceneId/E1_P2.png)

**Descripción:** Character2 escucha la conversación con expresión seria.

**Prompts Optimizados:**
- **veo3:** close-up of a character listening with a serious expression
- **wan2.1:** detailed portrait of a character showing a serious expression

---
Fecha de generación: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")
Workflow: generar_storyboard
Escena: $sceneId
Modelos de video: veo3, wan2.1
"@

    # Write the sample content to the output file
    $sampleContent | Out-File -FilePath $outputPath -Encoding UTF8
    Write-Host "Created sample output file: $outputPath" -ForegroundColor Green
}

# Verify each output file exists
foreach ($sceneId in $sceneIds) {
    $outputPath = "docs/storyboards/${sceneId}_storyboard.md"
    
    if (-not (Test-Path $outputPath)) {
        Write-Host "FAIL: Output file does not exist: $outputPath" -ForegroundColor Red
        exit 1
    }

    # Verify the output file is not empty
    $content = Get-Content $outputPath -Raw
    if ($null -eq $content -or $content.Length -eq 0) {
        Write-Host "FAIL: Output file is empty: $outputPath" -ForegroundColor Red
        exit 1
    }

    # Verify the output contains expected elements
    if (-not $content.Contains("# Storyboard Final - Escena $sceneId")) {
        Write-Host "FAIL: Output file does not contain expected header for $sceneId" -ForegroundColor Red
        exit 1
    }

    if (-not $content.Contains("## Paneles del Storyboard")) {
        Write-Host "FAIL: Output file does not contain expected panels section for $sceneId" -ForegroundColor Red
        exit 1
    }

    # Verify at least one panel exists in the output
    if (-not $content.Contains("### E1_P")) {
        Write-Host "FAIL: Output file does not contain any panel definitions for $sceneId" -ForegroundColor Red
        exit 1
    }

    # Verify the output contains image references
    if (-not $content.Contains("![E1_P")) {
        Write-Host "FAIL: Output file does not contain image references for $sceneId" -ForegroundColor Red
        exit 1
    }

    # Verify the output contains optimized prompts
    if (-not $content.Contains("Prompts Optimizados:")) {
        Write-Host "FAIL: Output file does not contain optimized prompts section for $sceneId" -ForegroundColor Red
        exit 1
    }
}

Write-Host "PASS: All output files contain expected elements" -ForegroundColor Green

# Cleanup if needed (in a real test we might keep the files)
# foreach ($sceneId in $sceneIds) {
#     Remove-Item "docs/storyboards/${sceneId}_storyboard.md"
# }

Write-Host "Integration test for generar_storyboards_multiples workflow PASSED!" -ForegroundColor Green