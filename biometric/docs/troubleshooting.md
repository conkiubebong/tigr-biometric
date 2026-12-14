# Troubleshooting

## Windows Hello is always "not available"

`biometric_available()` returns `False` and `biometric_authenticate()` returns `authentication failed (code -1)`, even on a machine where Windows Hello is set up. This is a defect in `bio_windows.tg`, not in your configuration. No dialog is shown. It has two causes, observed with Windows PowerShell 5.1:

1. The script is sent to `powershell.exe -Command -` on standard input and ends without a blank line, so PowerShell exits with code 0 without running the multi-line `try` block.
2. With the blank line added, the script runs and fails: `[System.__ComObject] does not contain a method named 'GetAwaiter'`. The WinRT operation has to be awaited another way.

Do not treat the current version as able to authenticate anyone.

`tests/test_win_bio.tg` passes despite this, because it accepts "not available" as a valid outcome.

## `daomai install tigr-biometric` fails

The message is `update.json has no valid latest release asset`: no release is listed yet. Clone the repository and pass `--path <clone>`.

## `proc_command` or `proc_windows` is not found

Install the dependency: `daomai install tigr-process`.
