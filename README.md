# tigr_biometric

Biometric authentication (fingerprint, face) for Tigr through Windows Hello (`UserConsentVerifier`) on Windows x64, with explicit unsupported-platform stubs.

## Install

```
daomai install tigr_biometric
```

The release declares its `tigr_process` and `tigr_base64` dependencies; `daomai install` resolves them automatically.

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
