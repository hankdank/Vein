# Windows

## Portable use

Extract the ZIP and open `Vein.exe`. No installation or registration is required. Vein stores its settings and up to 30 recent paths in JSON under `%LOCALAPPDATA%\Vein`.

## Optional file association

To make Vein available for plain text files in Windows Default apps, put the extracted folder in its permanent location and run `.\Register-Vein.ps1` from PowerShell. The script registers the executable and the text document icon under the current user's registry keys and opens Windows Settings. Choose Vein for `.txt` there. The script leaves the default selection to you. Rerun it if you move the executable.

To preview the script's action without writing registry entries, run `.\Register-Vein.ps1 -WhatIf`.

## Building from source

Use [Blood's Windows setup guide](https://github.com/anomalyco/blood/blob/v0.0.26/docs/windows-bootstrap.md). Verify that a new Blood project builds and runs, and that PowerShell can find `blood.exe` and `llvm-objcopy.exe`.

Close any copy running from `bin` and run `.\build.ps1`. The script respects `BLOOD_CC` for installations with a custom compiler driver. It compiles the editor with size optimization and full link-time optimization, strips symbols, sets the Windows GUI subsystem and embeds the [icon resources and manifest](../assets/README.md). If a build fails at link time, check the compiler's Windows SDK and linker configuration first.

For tests without packaging, use `blood test` from the `app` directory.
