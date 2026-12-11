# tigr-biometric

Biometric authentication (fingerprint, face ID) for Tigr.

- **Windows x64**: Windows Hello via `UserConsentVerifier` (WinRT). Requires
  Windows 10 build 10240 or later with a configured biometric sensor.
- **Android**: stub — `BiometricPrompt` requires an Activity Context not
  available in CLI processes. Integrate `BiometricPrompt` in an Activity for
  full Android biometric support.
- **Linux / other**: stub returning "not supported on this platform".

## Install

```sh
daomai install tigr-biometric
```

## Import

```python
from biometric import biometric_available, biometric_authenticate
```

## Usage

```python
from biometric import biometric_available, biometric_authenticate

if biometric_available():
    result = biometric_authenticate("Confirm your identity")
    if result.success:
        print("verified")
    else:
        print("failed:", result.error)
else:
    print("biometric authentication is not available on this machine")
```

On Linux or platforms without Windows Hello, import the stub directly:

```python
from biometric.bio_stub import bio_win_available, bio_win_authenticate
```

## Public API

```
BiometricResult: { success: bool, error: str }

biometric_available() -> bool
    Return True if Windows Hello is present and configured for this user.

biometric_authenticate(reason: str) -> BiometricResult
    Show the Windows Hello prompt. Returns success=True when verified.
```

## Origin

Inspired by [tauri-plugin-biometric](https://github.com/tauri-apps/plugins-workspace/tree/v2/plugins/biometric) (MIT/Apache-2.0).
No code is copied. The Windows Hello API surface (`UserConsentVerifier`) is from the Windows SDK.

## License

MIT or Apache-2.0 (your choice). See `LICENSE-MIT` and `LICENSE-APACHE`.
