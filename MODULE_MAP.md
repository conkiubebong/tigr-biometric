# Module map

## Capabilities

Distribution `tigr-biometric` exposes `import biometric`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Check biometric availability | `biometric_available() -> bool` | windows-x64 |
| Prompt biometric auth | `biometric_authenticate(reason: str) -> BiometricResult` | windows-x64 |
| Windows Hello backend | `biometric.bio_windows.bio_win_available`, `bio_win_authenticate` | windows-x64 |
| Stub backend (Linux, generic) | `biometric.bio_stub.bio_win_available`, `bio_win_authenticate` | windows-x64, linux-x64 |
| Android stub | `biometric.bio_android.bio_win_available`, `bio_win_authenticate` | android-arm64 |

## Source ownership

Ported from the Windows SDK surface exposed by tauri-plugin-biometric (MIT/Apache-2.0).
No code is copied; the Windows Hello API names come from the Windows SDK.

## Dependencies

| Import | Used in | Provided by |
| --- | --- | --- |
| `proc_command` | `biometric/bio_windows.tg` | tigr-process |
| `proc_windows` | `biometric/bio_windows.tg` | tigr-process |
