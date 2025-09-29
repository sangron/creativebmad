
param(
    [string]$Status,        # Éxito o Error
    [string]$Delegated,     # True si fue una tarea delegada (se convierte a bool internamente)
    [string]$agent,         # Nombre del agente
    [string]$task,          # Nombre de la tarea
    [string]$WorkflowName,  # Nombre del workflow (si aplica)
    [string]$StepName,      # Nombre del step (si aplica)
    [string]$Message        # Mensaje adicional
)

$IsDelegated = [bool]::Parse($Delegated)

$logFilePath = "smith-execution.log"

# Obtener fecha y hora actual
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

# Construir el prefijo de la entrada de log
$logPrefix = "[$timestamp] [$Status]"

if ($IsDelegated) {
    $logPrefix += " [Delegated]"
} else {
    $logPrefix += " [Direct Task]"
}

if($WorkflowName) { $logPrefix += " [Workflow: $WorkflowName]" }
if($StepName)     { $logPrefix += " [Step: $StepName]" }
if($agent)        { $logPrefix += " [Manager: $agent]" }
if($task)         { $logPrefix += " [Task: $task]" }

# Construir la entrada de log completa
$logEntry = "$logPrefix $Message"

# Añadir al archivo de log
Add-Content -Path $logFilePath -Value $logEntry
