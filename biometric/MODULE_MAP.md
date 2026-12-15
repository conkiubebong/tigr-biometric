# Module map

## Capabilities

Distribution `tigr_biometric` exposes `import biometric`.

| Capability | Public API | Verified targets |
| --- | --- | --- |
| Check biometric availability | `biometric_available() -> bool` | none ([defect](docs/troubleshooting.md)) |
| Prompt biometric auth | `biometric_authenticate(reason: str) -> BiometricResult` | none ([defect](docs/troubleshooting.md)) |
| Windows Hello backend | `biometric.bio_windows.bio_win_available`, `bio_win_authenticate` | none ([defect](docs/troubleshooting.md)) |
| Stub backend (Linux, generic) | `biometric.bio_stub.bio_win_available`, `bio_win_authenticate` | windows-x64, linux-x64 |
| Android stub | `biometric.bio_android.bio_win_available`, `bio_win_authenticate` | windows-x64 (not run on Android) |

## Source ownership

Ported from the Windows SDK surface exposed by tauri-plugin-biometric (MIT/Apache-2.0).
No code is copied; the Windows Hello API names come from the Windows SDK.

## Dependencies

| Import | Used in | Provided by |
| --- | --- | --- |
| `proc_command` | `bio_windows.tg` | tigr_process |
| `proc_windows` | `bio_windows.tg` | tigr_process |
