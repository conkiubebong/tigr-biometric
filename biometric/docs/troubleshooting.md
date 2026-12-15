# Troubleshooting

## Windows Hello is unavailable

`biometric_available()` returns `False` when the device is absent, Windows Hello
is not configured, policy disables it, or PowerShell/WinRT cannot start. This is
a valid result; callers should show their fallback authentication path.

The backend sends PowerShell through `-EncodedCommand` and bridges WinRT
`IAsyncOperation` values through `System.WindowsRuntimeSystemExtensions`. The
reason text is passed as an environment value and is never interpolated into
PowerShell source.

The authentication prompt requires an interactive desktop session. Services,
remote non-interactive sessions, and test runners without a Windows Hello device
will return a failure result instead of showing a dialog.

## `daomai install tigr_biometric` fails

Refresh the DaoMai module index, then install the module by name. The release
declares `tigr_process` and `tigr_base64` as dependencies, so they are installed
automatically.

## A dependency import is missing

Use `daomai module tigr_biometric` to inspect the installed version and its
dependency list. Reinstall the published release if the local module store is
stale.
