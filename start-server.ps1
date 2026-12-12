$ErrorActionPreference = "Stop"
$projectDir = $PSScriptRoot
$nodeExe = "C:\Program Files\nodejs\node.exe"
$stdoutLog = Join-Path $projectDir "server.log"
$stderrLog = Join-Path $projectDir "server-error.log"

Set-Location $projectDir

$proc = Start-Process `
  -FilePath $nodeExe `
  -ArgumentList "server/index.js" `
  -WorkingDirectory $projectDir `
  -WindowStyle Hidden `
  -RedirectStandardOutput $stdoutLog `
  -RedirectStandardError $stderrLog `
  -PassThru `
  -Wait

exit $proc.ExitCode
