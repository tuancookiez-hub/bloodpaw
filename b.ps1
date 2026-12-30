# Runs Blood 0.0.28 with the compiler tools: powershell -File b.ps1 check | dist
# BLOOD_BIN and LLVM_HOME say where yours are. Without them the folders of the author's PC are used.
$Words = $args
$vs = 'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools'
cmd /c "`"$vs\VC\Auxiliary\Build\vcvars64.bat`" >nul 2>&1 && set" | ForEach-Object {
  if ($_ -match '^(PATH|INCLUDE|LIB|LIBPATH|WindowsSdkDir|WindowsSDKVersion|VCToolsInstallDir)=(.*)$') { Set-Item "env:$($matches[1])" $matches[2] }
}
$L = if ($env:LLVM_HOME) { $env:LLVM_HOME } else { (Get-ChildItem 'E:\blood-tools\llvm' -Directory | Select-Object -First 1).FullName }
$B = if ($env:BLOOD_BIN) { $env:BLOOD_BIN } else { 'E:\blood-tools\blood-0.0.28\x\bin' }
$env:PATH = "$B;$L\bin;$env:PATH"
$env:BLOOD_CC = "$L\bin\clang.exe"
Remove-Item env:BLOOD_STD_STORE -ErrorAction SilentlyContinue
Set-Location $PSScriptRoot
# The compiler's own runtime goes into the program, because VCRUNTIME140.dll is not on every PC. Blood asks for the shared one by name, so a folder
# that is looked at first has the one to build in under those names.
$own = Join-Path ([IO.Path]::GetTempPath()) 'paw_runtime'
New-Item -ItemType Directory -Force $own | Out-Null
foreach ($pair in 'msvcrt=libcmt', 'vcruntime=libvcruntime', 'ucrt=libucrt') {
  $asked, $built = $pair.Split('=')
  $lib = $env:LIB.Split(';') | Where-Object { $_ } | ForEach-Object { [IO.Path]::Combine($_.Trim(), "$built.lib") } | Where-Object { [IO.File]::Exists($_) } | Select-Object -First 1
  if (-not $lib) { Write-Output "There is no $built.lib in the build tools"; exit 1 }
  [IO.File]::Copy($lib, [IO.Path]::Combine($own, "$asked.lib"), $true)
}
$env:LIB = "$own;$env:LIB"
# `b.ps1 dist`: the finished program with its icon and sounds, and dist\BloodPaw.zip to hand out
if ($Words[0] -eq 'dist') {
  $to = 'dist\BloodPaw'
  if (Test-Path $to) { Remove-Item -Recurse $to }
  New-Item -ItemType Directory -Force $to | Out-Null
  & blood build --release -o paw-raw.exe
  if ($LASTEXITCODE -ne 0) { exit 1 }
  & .\paw-raw.exe --finish assets $to\BloodPaw.exe
  if ($LASTEXITCODE -ne 0) { exit 1 }
  $needs = & "$L\bin\llvm-readobj.exe" --coff-imports $to\BloodPaw.exe | Select-String '^\s+Name: (\S+\.dll)' | ForEach-Object { $_.Matches[0].Groups[1].Value }
  $bad = $needs | Where-Object { $_ -match '^(vcruntime|msvcp|ucrtbase|api-ms-win-crt)' }
  if (-not $needs -or $bad) { Write-Output "Not fit to hand out, it needs: $($bad -join ', ')"; exit 1 }
  Copy-Item LICENSE, THIRD_PARTY_NOTICES.md $to
  & "$env:SystemRoot\System32\tar.exe" -a -c -f dist\BloodPaw.zip -C dist BloodPaw
  if ($LASTEXITCODE -ne 0) { exit 1 }
  Get-FileHash dist\BloodPaw.zip | Select-Object -ExpandProperty Hash
  exit 0
}
& blood @Words
exit $LASTEXITCODE
