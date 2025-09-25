BeforeAll {
    # Paths are relative to the project root, where Pester is expected to run.
    $script:LogScriptPath = (Resolve-Path "expansion-packs/prompt-engineer/smith/.gemini/scripts/powershell/log.ps1").Path
    $script:LogFilePath = Join-Path -Path (Get-Location).Path -ChildPath "smith-execution.log"
}

Describe 'log.ps1 Script Logic' {

    BeforeEach {
        # Clean up the log file before each test to ensure a clean state.
        if (Test-Path $script:LogFilePath) {
            Remove-Item $script:LogFilePath
        }
    }

    AfterAll {
        # Final cleanup after all tests in the file have run.
        if (Test-Path $script:LogFilePath) {
            Remove-Item $script:LogFilePath
        }
    }

    It 'Should log a direct task successfully' {
        & $script:LogScriptPath -Status "Success" -Delegated "false" -Message "Direct task completed."
        
        (Test-Path $script:LogFilePath) | Should -Be $true
        $logContent = Get-Content $script:LogFilePath
        $logContent | Should -Match "^\[\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\] \[Success\] \[Direct Task\] Direct task completed\.$"
    }

    It 'Should log a delegated task with all details' {
        & $script:LogScriptPath -Status "Error" -Delegated "true" -WorkflowName "MyWorkflow" -StepName "Step1" -agent "test-agent" -task "test-task" -Message "Delegated task failed."
        
        (Test-Path $script:LogFilePath) | Should -Be $true
        $logContent = Get-Content $script:LogFilePath
        $logContent | Should -Match "^\[\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\] \[Error\] \[Delegated\] \[Workflow: MyWorkflow\] \[Step: Step1\] \[Manager: test-agent\] \[Task: test-task\] Delegated task failed\.$"
    }

    It 'Should handle missing optional parameters gracefully' {
         & $script:LogScriptPath -Status "Info" -Delegated "true" -Message "Minimal delegated log."

        (Test-Path $script:LogFilePath) | Should -Be $true
        $logContent = Get-Content $script:LogFilePath
        $logContent | Should -Match "^\[\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2}\] \[Info\] \[Delegated\] Minimal delegated log\.$"
        $logContent | Should -Not -Match "Workflow|Step|Manager|Task"
    }

    It 'Should append to the log file correctly' {
        & $script:LogScriptPath -Status "Success" -Delegated "false" -Message "First entry."
        & $script:LogScriptPath -Status "Warning" -Delegated "false" -Message "Second entry."
        
        $logContent = Get-Content $script:LogFilePath
        $logContent.Count | Should -Be 2
        $logContent[0] | Should -Match "First entry\.$"
        $logContent[1] | Should -Match "Second entry\.$"
    }
}