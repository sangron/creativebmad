# Validate docs/guion/ input files and schema
# Blocking validation that checks existence, accessibility, non-empty
# Fails early with detailed error

# Define the expected file paths
$expectedFiles = @(
    "docs/guion/draft.md",
    "docs/guion/cast.md", 
    "docs/guion/escenarios.md"
)

# Check each file
foreach ($file in $expectedFiles) {
    Write-Host "Checking file: $file" -ForegroundColor Cyan
    
    # Check if file exists
    if (-not (Test-Path $file)) {
        Write-Host "ERROR: File does not exist: $file" -ForegroundColor Red
        exit 1
    }
    
    # Check if file is accessible
    try {
        $content = Get-Content $file -ErrorAction Stop
    }
    catch {
        Write-Host "ERROR: File is not accessible: $file" -ForegroundColor Red
        Write-Host "Reason: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
    
    # Check if file is empty
    if ($content -eq $null -or $content.Length -eq 0) {
        Write-Host "ERROR: File is empty: $file" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "PASS: File validation passed: $file" -ForegroundColor Green
}

Write-Host "All input files validation completed successfully!" -ForegroundColor Green