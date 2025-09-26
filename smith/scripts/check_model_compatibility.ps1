# Check model compatibility and per-model templates
# Detects which target video models are supported by the environment
# and which per-model prompt templates exist
# Produces a model-compatibility report saved to smith/docs/storyboards/model_compatibility_report.md

# Define the video models to check for
$videoModels = @("veo3", "wan2.1", "hunyuan-di")

# Define template file paths to check
$templatePaths = @()
foreach ($model in $videoModels) {
    $templatePaths += "smith/templates/prompt_templates/{$model}_template.yaml"
    $templatePaths += "smith/templates/prompt_templates/{$model}_template.txt"
    $templatePaths += "smith/templates/{$model}_template.yaml"
    $templatePaths += "smith/templates/{$model}_template.txt"
}

# Check which models have templates
$compatibleModels = @()
$missingModels = @()
$availableTemplates = @()

foreach ($model in $videoModels) {
    $modelHasTemplate = $false
    
    # Check for various possible template locations for this model
    foreach ($templatePath in $templatePaths) {
        $specificPath = $templatePath.Replace("{$model}", $model)
        if (Test-Path $specificPath) {
            $availableTemplates += $specificPath
            $compatibleModels += $model
            $modelHasTemplate = $true
            break
        }
    }
    
    if (-not $modelHasTemplate) {
        $missingModels += $model
    }
}

# Create the model compatibility report
$reportContent = @"
# Model Compatibility Report

**Date**: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

## Summary
- Total models checked: $($videoModels.Count)
- Compatible models: $($compatibleModels.Count)
- Missing model templates: $($missingModels.Count)

## Compatible Models
$(if ($compatibleModels.Count -gt 0) { $compatibleModels | ForEach-Object { "- $_" } | Out-String } else { "None" })

## Available Templates
$(if ($availableTemplates.Count -gt 0) { $availableTemplates | ForEach-Object { "- $_" } | Out-String } else { "None" })

## Missing Model Templates
$(if ($missingModels.Count -gt 0) { $missingModels | ForEach-Object { "- $_" } | Out-String } else { "None" })

## Environment Info
- PowerShell Version: $($PSVersionTable.PSVersion)
- Execution Directory: $(Get-Location)

## Notes
This report shows which video models have corresponding prompt templates available in the system.
The presence of model-specific templates is required for the `optimizar_prompt` workflow.
"@

# Save the report
$reportPath = "smith/docs/storyboards/model_compatibility_report.md"
$reportContent | Out-File -FilePath $reportPath -Encoding UTF8

Write-Host "Model compatibility report saved to: $reportPath" -ForegroundColor Green
Write-Host "Compatible models: $($compatibleModels -join ', ')" -ForegroundColor Cyan
Write-Host "Models missing templates: $($missingModels -join ', ')" -ForegroundColor Yellow

if ($missingModels.Count -gt 0) {
    Write-Host "WARNING: Some models are missing templates which may affect the workflow." -ForegroundColor Yellow
}

Write-Host "Model compatibility check completed!" -ForegroundColor Green