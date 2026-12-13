param([string]$OutputPath = 'dist\latest\MonitorScaleTray.exe')
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutputPath) | Out-Null
if (-not (Test-Path assets\monitor.ico)) {
    Copy-Item -LiteralPath 'assets\icon-options\A-expand-plus30.ico' -Destination 'assets\monitor.ico'
}
$compiler = Join-Path $env:WINDIR 'Microsoft.NET\Framework64\v4.0.30319\csc.exe'
$sources = Get-ChildItem -LiteralPath src -Filter *.cs | ForEach-Object { $_.FullName }
& $compiler /nologo /target:winexe /platform:x64 /optimize+ "/out:$OutputPath" /win32icon:assets\monitor.ico /win32manifest:app.manifest /reference:System.dll /reference:System.Core.dll /reference:System.Drawing.dll /reference:System.Windows.Forms.dll /reference:System.Web.Extensions.dll $sources
if ($LASTEXITCODE -ne 0) { throw 'Compilation failed' }
Write-Output (Get-Item -LiteralPath $OutputPath | Select-Object FullName,Length)
