# Installs a local WinCompositorGuard build.
param(
    [string]$ExecutablePath = (Join-Path $PSScriptRoot 'build\WinCompositorGuard.exe')
)

$ErrorActionPreference = 'Stop'
$executable = Get-Item -LiteralPath $ExecutablePath
if ($executable.PSIsContainer -or $executable.Name -ine 'WinCompositorGuard.exe') {
    throw 'Specify a local WinCompositorGuard.exe file.'
}

$process = Start-Process -FilePath $executable.FullName -ArgumentList '--install' -Verb RunAs -Wait -PassThru
if ($process.ExitCode -ne 0) {
    throw "WinCompositorGuard --install failed with exit code $($process.ExitCode)."
}
