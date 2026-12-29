param([switch]$Benchmark)
$ErrorActionPreference = 'Stop'
$originalPath = $env:Path
$originalCC = $env:BLOOD_CC
$root = Split-Path -Parent $PSScriptRoot
$build = Join-Path $root '.build'
New-Item -ItemType Directory -Force $build, (Join-Path $root 'bin') | Out-Null
Push-Location (Join-Path $root 'app')
try {
    $blood = "$env:LOCALAPPDATA\Programs\Blood"
    $env:Path = "$blood\bin;$env:Path"
    if (!$env:BLOOD_CC -and (Test-Path -LiteralPath "$blood\llvm-mingw\clang.exe")) {
        $env:BLOOD_CC = "$blood\llvm-mingw\clang.exe"
    }
    function Invoke-VeinBuildTool {
        param([string]$Tool, [string[]]$Arguments)
        & $Tool @Arguments
        if ($LASTEXITCODE -ne 0) { throw "Vein build failed in $Tool ($LASTEXITCODE)" }
    }
    Invoke-VeinBuildTool blood.exe @('test')
    Invoke-VeinBuildTool blood.exe @('build','vein.main','--release','--opt','s','--lto','full','-o',"$build\editor.exe")
    Invoke-VeinBuildTool blood.exe @('build','vein.pack.main','-o',"$build\pack.exe")
    Invoke-VeinBuildTool llvm-objcopy.exe @('--strip-all','--subsystem=windows',"$build\editor.exe","$build\Vein.exe")
    Invoke-VeinBuildTool "$build\pack.exe" @("$root\assets\vein.ico","$build\Vein.exe","$root\assets\Vein.manifest","$root\assets\text.ico")
    Copy-Item -LiteralPath "$build\Vein.exe" -Destination "$root\bin\Vein.exe" -Force
    if ($Benchmark) {
        Invoke-VeinBuildTool blood.exe @('build','vein.bench.main','-o',"$build\benchmark.exe")
        Invoke-VeinBuildTool "$build\benchmark.exe" @()
    }
} finally {
    $env:BLOOD_CC = $originalCC
    $env:Path = $originalPath
    Pop-Location
}
