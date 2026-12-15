# Runs the tigr_biometric tests on Windows x64, with tigr_process checked out next to this repository:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai <daomai.exe>]
# No Windows Hello dialog is shown: every test that reaches bio_windows runs through
# run_injection.ps1, whose stand-in powershell.exe disables the verification request.
param([string]$Daomai = 'daomai')
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root
$process = Join-Path (Split-Path -Parent $root) 'tigr_process'
if (-not (Test-Path $process)) { Write-Host "FAILED: dependency not found: $process"; exit 1 }
$fail = 0
foreach ($test in 'tests/test_stub.tg', 'tests/test_android_stub.tg') {
    Write-Host "== $test"
    & $Daomai run --path . $test
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED: $test (exit $LASTEXITCODE)"; $fail++ }
}
foreach ($test in 'test_win_bio.tg', 'test_injection.tg') {
    Write-Host "== tests/$test"
    powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $PSScriptRoot 'run_injection.ps1') -Compiler $Daomai -Process $process -Test $test
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED: tests/$test (exit $LASTEXITCODE)"; $fail++ }
}
if ($fail) { Write-Host "$fail test(s) failed"; exit 1 }
Write-Host 'tigr_biometric: all tests passed'
exit 0
