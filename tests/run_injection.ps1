# Build and run tests/test_injection.tg, or another test named by -Test (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_injection.ps1 -Process <tigr_process clone> [-Compiler daomai.exe]
#
# A stand-in powershell.exe goes first on PATH. It passes the script it receives to
# the real Windows PowerShell with the console code page set to 65001 (a UTF-8
# system), after renaming RequestVerificationAsync so that no dialog can appear.
param(
    [string]$Compiler = 'daomai.exe',
    [string]$Test = 'test_injection.tg',
    [string]$Process = (Join-Path $PSScriptRoot '..\..\tigr_process')
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$base64 = Join-Path (Split-Path -Parent $root) 'tigr_base64'
$work = Join-Path ([IO.Path]::GetTempPath()) ("tigr-bio-" + [Guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force (Join-Path $work 'fake') | Out-Null
$code = 1
try {
    Add-Type -OutputType ConsoleApplication -OutputAssembly (Join-Path $work 'fake\powershell.exe') -TypeDefinition @'
using System;
using System.Diagnostics;
using System.IO;
using System.Text;

public static class FakePowerShell {
    public static int Main(string[] args) {
        var bytes = new MemoryStream();
        string script = "";
        for (int i = 0; i + 1 < args.Length; i++) {
            if (String.Equals(args[i], "-EncodedCommand", StringComparison.OrdinalIgnoreCase)) {
                script = Encoding.Unicode.GetString(Convert.FromBase64String(args[i + 1]));
                break;
            }
        }
        if (script.Length == 0) {
            using (var stdin = Console.OpenStandardInput()) stdin.CopyTo(bytes);
            script = Encoding.UTF8.GetString(bytes.ToArray());
        }
        var utf8 = new UTF8Encoding(false);
        script = script.Replace("RequestVerificationAsync", "NoSuchMethod");
        string dir = Path.GetDirectoryName(Process.GetCurrentProcess().MainModule.FileName);
        string file = Path.Combine(dir, "script.ps1.txt");
        File.WriteAllText(file, script, utf8);
        File.WriteAllText(Environment.GetEnvironmentVariable("TIGR_BIO_SEEN"), "seen");
        string sys = Environment.SystemDirectory;
        var start = new ProcessStartInfo(Path.Combine(sys, "cmd.exe"),
            "/d /c \"chcp 65001 >nul & \"" + Path.Combine(sys, "WindowsPowerShell\\v1.0\\powershell.exe")
            + "\" -NoProfile -NonInteractive -Command - < \"" + file + "\"\"");
        start.UseShellExecute = false;
        using (var child = Process.Start(start)) { child.WaitForExit(); return child.ExitCode; }
    }
}
'@
    $exe = Join-Path $work 'test.exe'
    Set-Location $work
    & $Compiler build ((Join-Path $root (Join-Path 'tests' $Test))) --path $root --path (Resolve-Path $Process).Path --path (Resolve-Path $base64).Path -o $exe
    if ($LASTEXITCODE -ne 0) { Write-Host 'build failed'; exit 1 }
    $env:TIGR_BIO_MARKER = Join-Path $work 'marker'
    $env:TIGR_BIO_SEEN = Join-Path $work 'seen'
    $env:PATH = (Join-Path $work 'fake') + ';' + $env:PATH
    & $exe
    $code = $LASTEXITCODE
} finally {
    Set-Location $root
    Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
}
exit $code
