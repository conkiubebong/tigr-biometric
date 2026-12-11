# tigr-biometric

Biometric authentication (fingerprint, face ID) for Tigr. Uses Windows Hello (UserConsentVerifier) on Windows x64. Android and Linux return a stub result indicating the platform is not supported in a CLI context.

## Install

```
daomai install tigr-biometric
```

## Quick start

```tigr
from biometric import biometric_available, biometric_authenticate

if biometric_available():
    result = biometric_authenticate("Confirm your identity")
    if result.success:
        print("verified")
    else:
        print("failed: " + result.error)
else:
    print("biometric not available on this device")
```

## API

### `biometric_available() -> bool`
Return `True` when biometric authentication hardware is present and configured. On Windows x64, queries Windows Hello (UserConsentVerifier). Returns `False` when no sensor is found, the sensor is busy, the feature is disabled by policy, or Windows Hello is not set up.

### `biometric_authenticate(reason: str) -> BiometricResult`
Display the system biometric prompt with the given `reason` text and return the result. `reason` is shown in the Windows Hello dialog.

### `BiometricResult`
Result of an authentication attempt. Fields: `success: bool`, `error: str`. On failure `success` is `False` and `error` describes the reason (canceled, retries exhausted, device not present, etc.).

## Platform support

| Platform | Status |
|----------|--------|
| Windows x64 | ✅ |
| Linux x64 | ❌ |
| Android ARM64 | ❌ |

## License
MIT or Apache-2.0 — see LICENSE files.
