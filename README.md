<p align="center"><img src="assets/vein.svg" width="56" alt=""></p>
<h1 align="center">Vein</h1>
<p align="center">A fast Windows text editor written entirely in <a href="https://github.com/anomalyco/blood">Blood</a>.<br>One 680 KB executable. No installer.</p>
<p align="center"><strong><a href="https://github.com/hankdank/Vein/releases/latest/download/Vein-Windows-x64.zip">Download for Windows x64</a></strong> · <a href="https://github.com/hankdank/Vein/releases/latest">Release notes</a></p>

![Vein editing its large-file engine in the Garnet theme](assets/vein.png)

Extract the ZIP and open **Vein.exe**. Drop a file or folder onto the window. Press **Ctrl+P** to switch files, **Ctrl+G** to jump to a line, **Ctrl+Shift+P** for commands, or **Ctrl+,** for settings.

### Large files

Vein opens files beyond 1 GiB. From 16 MiB onward it maps the file, draws a preview and indexes in short passes. The status bar shows progress, then the total lines and the current line’s width. Click the count to jump to a line. You can type while indexing continues. Select All, search and save finish any remaining indexing before they run.

In eight paired warm-cache launches with a 100 MB UTF-8 test file, the median time to a responsive window fell from **106 ms to 42 ms**. Full indexing finishes separately. Results vary by system.

This unsigned preview targets Windows 10 and 11 x64 with AVX2. Use UTF-8 text. Large-file mode keeps wrapping off. Copying, formatting or replacing large amounts of text can take time and use substantial memory. Saving streams a replacement and needs enough free space for a second copy. Avoid modifying a mapped file in another app. There is no crash recovery yet.

### Development

With PowerShell 7, [Blood 0.0.26](https://github.com/anomalyco/blood/blob/v0.0.26/docs/windows-bootstrap.md) and LLVM's `llvm-objcopy` on PATH, run `.\tools\build.ps1` to test and build. The optional `tools\Register-Vein.ps1` registers Vein as a choice for .txt in Windows Default apps.

[Contributions](CONTRIBUTING.md) are welcome. Include a minimal example and run `blood test` in `app` before submitting changes.

[MIT license](LICENSE) · [Third-party notices](licenses/)
