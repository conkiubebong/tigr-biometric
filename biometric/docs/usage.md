# Usage

The `biometric` import is the Windows backend. It needs [tigr-process](https://github.com/conkiubebong/tigr-process) (`daomai install tigr-process`), which it uses to start `powershell.exe`.

> In the current code the calls below compile and run, but the check is always `False` and authentication always fails. See [Troubleshooting](troubleshooting.md).

## API

| Name | Meaning |
|---|---|
| `biometric_available() -> bool` | Asks Windows Hello whether verification is available. Designed to return `True` only when a device is present and configured; `False` on any error. |
| `biometric_authenticate(reason: str) -> BiometricResult` | Asks Windows Hello to verify the user, showing `reason` in the system dialog. |
| `BiometricResult` | `success: bool` and `error: str`. A new result has `success = False` and an empty `error`. |

`reason` reaches PowerShell in the environment variable `TIGR_BIOMETRIC_REASON`, never as script text, so no character in it can run as code. A `reason` with a NUL character is refused (`reason contains a NUL character`). In v0.1.0 and earlier source, a `reason` with a typographic quote (U+2018..U+201B) could run PowerShell commands where the console code page decodes it (65001, 874, 1258 and others).

`tests/run_injection.ps1 -Process <tigr-process clone>` tests this without showing a dialog.

The availability check gives PowerShell 10 seconds and authentication gives it 60 seconds. The dialog needs a visible desktop session, so it may not appear from a service or other non-interactive session.

## Example

```tigr
from biometric import BiometricResult, biometric_authenticate

def main() -> None:
    result: BiometricResult = biometric_authenticate("Confirm your identity")
    if result.success:
        print("verified")
    else:
        print("not verified: " + result.error)

main()
```

With the current code this prints `not verified: authentication failed (code -1)`.

## Error messages

These are the messages the backend produces from Windows Hello result codes. Because of the defect, only the last row occurs today.

| `error` | Cause |
|---|---|
| `device busy` | result code 1 |
| `biometric device not present` | result code 2 |
| `disabled by policy` | result code 3 |
| `not configured for user` | result code 4 |
| `retries exhausted` | result code 5 |
| `canceled` | result code 6 |
| `failed to start powershell: ...` | `powershell.exe` could not be started |
| `authentication failed (code N)` | any other output; `-1` means the output was not a number |

If PowerShell exits with a non-zero code, `error` holds the exception message or the process error output instead.
