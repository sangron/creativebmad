
BeforeAll {
    $script:CommandPath = (Resolve-Path "expansion-packs/prompt-engineer/smith/.gemini/commands/analiza.toml").Path
    $tomlContent = Get-Content $script:CommandPath -Raw
    $scriptContent = [regex]::match($tomlContent, '(?ms)script = """\s*(.*?)\s*"""$').Groups[1].Value
    $script:ScriptBlock = [scriptblock]::create($scriptContent)
}

Describe 'analiza.toml Script Logic' {

    BeforeEach {
        $env:prompt = $null
        $env:txt = $null
        $env:arch = $null
        $env:sub = $null
        $script:InvokedCommand = $null
    }

    Context 'Input Validation' {
        It 'Should throw an error if no input is provided' {
            { 
                $env:prompt = "Test prompt"
                & $script:ScriptBlock 
            } | Should -Throw "Se debe proporcionar texto (-txt) o un archivo (-arch)."
        }
    }

    Context 'Execution Logic' {
        It 'Should call `gemini smith` for foreground execution' {
            # Spy on Invoke-Expression
            function Invoke-Expression { param($command) $script:InvokedCommand = $command; return "smith agent output" }
            
            $env:prompt = "Analyze this"
            $env:txt = "Some content"
            $result = & $script:ScriptBlock

            $script:InvokedCommand | Should -Match "gemini smith -p `"Analyze this`" -c `"Some content`""
            $result | Should -Be "smith agent output"
        }

        It 'Should call `gemini /analiza` for background execution' {
            # Spy on Invoke-Expression
            function Invoke-Expression { param($command) $script:InvokedCommand = $command }

            $env:prompt = "Analyze this"
            $env:txt = "Some content"
            $env:sub = $true
            $result = & $script:ScriptBlock

            $script:InvokedCommand | Should -Match "gemini -y -p `"/analiza prompt='Analyze this' txt='Some content'`""
            $result | Should -Be "Análisis iniciado en segundo plano."
        }
    }
}
