# Platforms

| Target | `from biometric import ...` | Stubs |
|---|---|---|
| Windows x64 | Builds and runs; Windows Hello calls fail ([defect](troubleshooting.md)) | `bio_stub` and `bio_android` run |
| Linux x64 | Builds, then stops at run time with `native DLL calls (@extern) are not supported on Linux` | `bio_stub` runs |
| Android ARM64 | Does not build, because the Windows process backend imports `kernel32.dll` | `bio_stub` builds (not run on a device) |

The package does not pick a backend for you. On Linux and Android, import a stub directly instead of `biometric`.

The Windows backend is written for Windows 10 build 10240 or later.

## Stubs

Both stubs export `BiometricResult`, `bio_win_available` and `bio_win_authenticate`, the same names as the Windows backend module `biometric.bio_windows`. They do not export `biometric_available` or `biometric_authenticate`.

| Import | `error` returned by `bio_win_authenticate` |
|---|---|
| `biometric.bio_stub` | `not supported on this platform` |
| `biometric.bio_android` | `Android biometric requires an Activity Context; use BiometricPrompt in an Activity instead` |

```tigr
from biometric.bio_stub import BiometricResult, bio_win_available, bio_win_authenticate

def main() -> None:
    print(bio_win_available())    # False
    result: BiometricResult = bio_win_authenticate("Confirm your identity")
    print(result.error)           # not supported on this platform

main()
```

## Android

Android's `BiometricPrompt` needs an Activity context, which a command-line process does not have. For real biometrics in an app, call `BiometricPrompt` from an Activity or Fragment.
