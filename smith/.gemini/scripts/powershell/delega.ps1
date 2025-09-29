
# Eliminar cualquier definición previa de la función para evitar conflictos en pruebas o recargas
Remove-Item Function:Invoke-Delegation -ErrorAction SilentlyContinue


function Invoke-Delegation {
    param(
        [string]$man,           # El nombre del workflow|proceso|agente que delega la tarea.
        [string]$pro,           # El nombre del proceso|paso|funcion si se delega desde un workflow o proceso
        [string]$t,             # La tarea a ejecutar (ej. analiza, genera).
        [string]$i,             # La entrada para la tarea (inputPrompt).
    [string]$agent,         # (Opcional) El agente ejecutable (ej. gemini, qwen). Por defecto es 'gemini'.
        [string]$m,             # (Opcional) El modelo a utilizar por el agente.
        [string]$o,             # (Opcional) Tipo de salida: 'f' para archivo, cualquier otro valor para salida estándar.
        [string]$of,            # (Opcional) Ruta del archivo de salida, si 'o' es 'f'.
        [string]$mcpNames,      # (Opcional) Nombre del servidor MCP.
        [string]$mcpCommands,   # (Opcional) Comando o url para el servidor MCP.
        [string]$mcpArgs        # (Opcional) Argumentos para el servidor MCP.
    )

    # Lógica del comando en PowerShell
    # Construir el comando base con el agente y la opción -y
    $comando = $agent + " -y "
    $tarea = $t + " `"$i`""

    # Añadir modelo y contexto si se especifican
    if ($m) { $comando += " -m " + $m }

    # Añadir parámetros internos para logging si se proporcionan
    $tarea += " delegated=true"
    if ($man) { $tarea += " man=`"$man`"" }
    if ($agent) { $tarea += " a=`"$agent`"" }
    if ($pro) { $tarea += " pro=`"$pro`"" }

    $comando += " $tarea"

    # Añadir la salida si se especifica (redirección de shell)
    if ($o -eq "f") {
        if (-not $of) {
            throw "Se debe especificar 'of' cuando 'o' es 'f'."
        }
        $comando += " > " + $of
    } else {
        $logEntry = "$t - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        Add-Content -Path "global-output.log" -Value $logEntry -Encoding utf8
        $comando += " | Out-File -FilePath global-output.log -Append -Encoding utf8"
    }

    $executionSuccess = $false
    try {
        # MCP: Añadir proxies antes de la ejecución
        if ($mcpNames) {
            $mcpNamesArray = $mcpNames.Split(',')
            $mcpCommandsArray = $mcpCommands.Split(',')
            $mcpArgsArray = $mcpArgs.Split(',')

            for ($j = 0; $j -lt $mcpNamesArray.Length; $j++) {
                $name = $mcpNamesArray[$j].Trim()
                $cmd = $mcpCommandsArray[$j].Trim()
                $args = $mcpArgsArray[$j].Trim()
                $mcpAddCommand = "gemini mcp add " + $name + " " + $cmd + " " + $args
                Write-Output "Ejecutando MCP Add: $mcpAddCommand"
                Invoke-Expression -Command $mcpAddCommand
            }
        }

        # Ejecutar la tarea delegada
        Write-Output "Iniciando tarea '" + $t + "' en segundo plano con el comando: $comando"
        Invoke-Expression -Command $comando
        $executionSuccess = $true
    } finally {
        # MCP: Eliminar proxies después de la ejecución
        if ($mcpNames) {
            $mcpNamesArray = $mcpNames.Split(',')
            for ($j = 0; $j -lt $mcpNamesArray.Length; $j++) {
                $name = $mcpNamesArray[$j].Trim()
                $mcpRemoveCommand = "gemini mcp remove " + $name
                Write-Output "Ejecutando MCP Remove: $mcpRemoveCommand"
                Invoke-Expression -Command $mcpRemoveCommand
            }
        }
    }
}

# Si el script se ejecuta directamente, llama a la función con los parámetros del param block
if ($MyInvocation.InvocationName -eq '.') {
    # Dot sourced, no ejecución directa
} else {
    param(
        [string]$man,
        [string]$pro,
        [string]$t,
        [string]$i,
        [string]$a,
        [string]$m,
        [string]$o,
        [string]$of,
        [string]$mcpNames,
        [string]$mcpCommands,
        [string]$mcpArgs
    )
    Invoke-Delegation @PSBoundParameters
}