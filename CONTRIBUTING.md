# Contributing to Vein

Use the [build instructions](README.md#development) and keep changes focused. Include a small reproduction, the affected Windows version, display scaling and the result of the relevant tests.

## Source layout

| Location | Responsibility |
| --- | --- |
| app/main.blood, app/win.blood | Windows input loop, frame callbacks, drawing primitives |
| app/buffer.blood, app/paged.blood, app/format.blood | UTF-8 editing, mapped files, history and formatting |
| app/input.blood, app/actions.blood | Pointer input, shortcuts, menus and commands |
| app/chrome.blood, app/icons.blood, app/theme.blood | Window controls, file marks, fonts and palettes |
| app/paint.blood, app/panels.blood, app/settings.blood | Visible rows, settings and folder tree |
| app/files.blood, app/picker.blood | File operations and Windows shell dialogs |
| app/lexer.blood, app/search.blood | Token coloring and file/command matching |
| app/checks.blood, inline tests | Regression tests and in-memory benchmarks |
| app/pack.blood, assets/ | Build-time Windows resources |

## Checks

1. Run `blood test` from `app`, then run `.\tools\build.ps1`from the repository root.
2. Resize from each edge and corner, maximize, restore and switch applications. Check that the rightmost controls follow the window.
3. Drop two disposable UTF-8 files into the editor. Open a folder, resize its tree, then close and reopen the sidebar. Check all three themes.
4. Type in the disposable files. Check undo, redo, canceled close, saving, external edits and reopening. Include Unicode, CRLF and a selection over 16 MiB. Never share private data in test files or screenshots.
5. For performance claims, report the workload, build version, run count and median. Distinguish queued input from display latency.

The build directories, compiled executables, local settings and private test files stay out of version control.
