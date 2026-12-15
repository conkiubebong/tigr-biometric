# tigr_biometric

Biometric authentication (fingerprint, face) for Tigr through Windows Hello (`UserConsentVerifier`) on Windows x64, with stub backends that always report "not available".

> **Known defect:** in the current code the Windows Hello backend does not work. `biometric_available()` always returns `False` and `biometric_authenticate()` always fails, without showing a dialog. See [Troubleshooting](biometric/docs/troubleshooting.md).

## Install

```
daomai install tigr_process
daomai install tigr_biometric
```

`tigr_biometric` has no release listed in `update.json` yet, so the second command currently fails. Until it is released, clone this repository and pass `--path <clone>` to `daomai run` or `daomai build`.

## Quick start

```tigr
from biometric import biometric_available, biometric_authenticate

def main() -> None:
    if biometric_available():
        result = biometric_authenticate("Confirm your identity")
        if result.success:
            print("verified")
        else:
            print("failed: " + result.error)
    else:
        print("biometric not available on this device")

main()
```

## Imports

| Import | Gives | Page |
|---|---|---|
| `biometric` | `biometric_available`, `biometric_authenticate`, `BiometricResult` (Windows x64) | [Usage](biometric/docs/usage.md) |
| `biometric.bio_stub`, `biometric.bio_android` | stubs that never succeed | [Platforms](biometric/docs/platforms.md) |

Full index: [biometric/docs/README.md](biometric/docs/README.md). Licence: [MIT](biometric/LICENSE-MIT) or [Apache-2.0](biometric/LICENSE-APACHE); see also the [upstream notice](biometric/LICENSE-UPSTREAM).
