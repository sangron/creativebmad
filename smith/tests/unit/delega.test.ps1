Describe 'delega.ps1 Script Logic' {

    BeforeAll {
        $script:ScriptPath = (Resolve-Path "expansion-packs/prompt-engineer/smith/.gemini/scripts/powershell/delega.ps1").Path
        . $script:ScriptPath
    }

    It 'Should build a minimal command with defaults for standard output' {
        $global:invokedCommand = $null
        $global:addContentParams = $null
    Mock Invoke-Expression { param($Command) $global:invokedCommand = $Command } -Verifiable
    Mock Add-Content { param($Path, $Value, $Encoding) $global:addContentParams = $PSBoundParameters } -Verifiable
        Mock Get-Date { return "2025-01-01 12:00:00" } -Verifiable

    Invoke-Delegation -man "test-manager" -pro "test-process" -t "analiza" -i "input prompt" -agent "gemini"

        $global:addContentParams.Path | Should -Be "global-output.log"
        $global:addContentParams.Value | Should -Be "analiza - 2025-01-01 12:00:00"
    $global:addContentParams.Encoding.WebName | Should -Be "utf-8"

    $expectedCommand = 'gemini -y  analiza "input prompt" delegated=true man="test-manager" a="gemini" pro="test-process" | Out-File -FilePath global-output.log -Append -Encoding utf8'
    $global:invokedCommand | Should -Be $expectedCommand
    }

    It 'Should not throw with agent and model' {
        $global:invokedCommand = $null
    Mock Invoke-Expression { param($Command) $global:invokedCommand = $Command } -Verifiable
    Mock Add-Content { } -Verifiable

        { Invoke-Delegation -man "mgr" -pro "proc" -t "gen" -i "in" -agent "qwen" -m "qwen-turbo" } | Should -Not -Throw
    }

    It 'Should build correct command with agent and model' {
        $global:invokedCommand = $null
    Mock Invoke-Expression { param($Command) $global:invokedCommand = $Command } -Verifiable
    Mock Add-Content { } -Verifiable

    Invoke-Delegation -man "mgr" -pro "proc" -t "gen" -i "in" -agent "qwen" -m "qwen-turbo"
    # Use regex match for the command start because Should -StartWith
    # previously raised a ParameterBindingException in this test environment.
    $global:invokedCommand | Should -Match '^qwen -y\s*-m qwen-turbo'
        $global:invokedCommand | Should -Match 'man="mgr"'
        $global:invokedCommand | Should -Match 'pro="proc"'
        $global:invokedCommand | Should -Match 'a="qwen"'
    }

    It 'Should redirect to a file when specified' {
        $global:invokedCommand = $null
    Mock Invoke-Expression { param($Command) $global:invokedCommand = $Command } -Verifiable
    Mock Add-Content { } -Verifiable

    Invoke-Delegation -man "mgr" -pro "proc" -t "gen" -i "in" -o "f" -of "output.txt" -agent "test-agent"

    $expectedCommand = 'test-agent -y  gen "in" delegated=true man="mgr" a="test-agent" pro="proc" > output.txt'
    $global:invokedCommand | Should -Be $expectedCommand
    }

    It 'Should throw an error if output is file but no file path is provided' {
        Mock Invoke-Expression { } -Verifiable
        Mock Add-Content { } -Verifiable
        {
            Invoke-Delegation -man "mgr" -pro "proc" -t "gen" -i "in" -o "f"
        } | Should -Throw "Se debe especificar 'of' cuando 'o' es 'f'."
    }

    It 'Should correctly add and remove MCPs during execution' {
        $global:mcpAddCommands = @()
        $global:mcpRemoveCommands = @()
        $global:invokedCommand = $null
        Mock Invoke-Expression {
            param($Command)
            if ($Command -like "gemini mcp add*") {
                $global:mcpAddCommands += $Command
            } elseif ($Command -like "gemini mcp remove*") {
                $global:mcpRemoveCommands += $Command
            } else {
                $global:invokedCommand = $Command
            }
        } -Verifiable
        Mock Add-Content { } -Verifiable

        Invoke-Delegation -man "mgr" -pro "proc" -t "gen" -i "in" -mcpNames "p1,p2" -mcpCommands "cmd1,cmd2" -mcpArgs "arg1,arg2"

        $global:mcpAddCommands.Count | Should -Be 2
        $global:mcpAddCommands[0] | Should -Be "gemini mcp add p1 cmd1 arg1"
        $global:mcpAddCommands[1] | Should -Be "gemini mcp add p2 cmd2 arg2"

        $global:invokedCommand | Should -Not -BeNullOrEmpty

        $global:mcpRemoveCommands.Count | Should -Be 2
        $global:mcpRemoveCommands[0] | Should -Be "gemini mcp remove p1"
        $global:mcpRemoveCommands[1] | Should -Be "gemini mcp remove p2"
    }
}
