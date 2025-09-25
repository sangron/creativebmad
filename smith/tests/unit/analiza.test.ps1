
Describe 'analiza.toml via Gemini CLI' {

    BeforeAll {
        $script:tempDir = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ([System.Guid]::NewGuid().ToString()))
        $script:originalPath = $env:PATH
        $env:PATH = "$($script:tempDir.FullName);$script:originalPath"
        $script:logFile = Join-Path $script:tempDir.FullName "test.log"

        # Create a fake smith.ps1 and a fake Start-Job.ps1 in the temporary directory
        # These will be found first because the temp dir is first in the PATH.
        Set-Content -Path (Join-Path $script:tempDir.FullName "smith.ps1") -Value "param([string]$p, [string]$c); 'smith called' | Out-File -FilePath '$($script:logFile)' -Append"
        Set-Content -Path (Join-Path $script:tempDir.FullName "Start-Job.ps1") -Value "param([scriptblock]$ScriptBlock); 'Start-Job called' | Out-File -FilePath '$($script:logFile)' -Append"
    }

    AfterAll {
        $env:PATH = $script:originalPath
        if (Test-Path $script:tempDir) {
            Remove-Item -Path $script:tempDir -Recurse -Force
        }
    }

    BeforeEach {
        if (Test-Path $script:logFile) { Remove-Item $script:logFile }
    }

    Context 'Integration with Gemini CLI' {

        It 'Should exit with an error if no text or file is provided' {
            gemini -p "/analiza prompt='Test'"
            $LASTEXITCODE | Should -Not -Be 0
        }

        It 'Should call smith with text input' {
            gemini -p "/analiza txt='some text' prompt='Test'"
            Test-Path $script:logFile | Should -Be $true
            Get-Content $script:logFile | Should -Contain 'smith called'
        }

        It 'Should call Start-Job for background execution' {
            gemini -p "/analiza sub='true' txt='some text' prompt='Test'"
            Test-Path $script:logFile | Should -Be $true
            Get-Content $script:logFile | Should -Contain 'Start-Job called'
        }
    }
}
