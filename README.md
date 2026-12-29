<p align="center">
  <img src="assets/vein.svg" width="64" alt="">
</p>

<h1 align="center">Vein</h1>

<p align="center">
  A blazing-fast Windows text editor written entirely in <a href="https://github.com/anomalyco/blood">Blood</a>.<br>
  <strong>640 KB</strong> &nbsp;·&nbsp; One executable &nbsp;·&nbsp; No installer
</p>

<p align="center">
  <strong><a href="https://github.com/hankdank/Vein/releases/latest/download/Vein-Windows-x64.zip">Download for Windows x64</a></strong>
  &nbsp; / &nbsp; <a href="docs/shortcuts.md">Shortcuts</a>
  &nbsp; / &nbsp; <a href="docs/performance.md">Benchmarks</a>
  &nbsp; / &nbsp; <a href="#build">Build</a>
</p>

![Vein editing its own text buffer in the Garnet theme](docs/vein.png)

## Open a million lines

The screenshot shows Vein editing [its own text buffer](app/buffer.blood). The whole editor fits in **640,000 bytes**. In [11 warm-cache runs](docs/performance.md), launching Vein with a 100 MB file containing one million lines took a median **98 ms** to reach a responsive window.

The buffer keeps a gap near the cursor and indexes line breaks on either side. Type a character and the rest of the file can stay where it is. The renderer draws the rows you can see.

## Try it

[Download the ZIP](https://github.com/hankdank/Vein/releases/latest/download/Vein-Windows-x64.zip), extract it and run `Vein.exe`. The current preview is unsigned and targets Windows 10 and 11 on x64 processors with AVX2. You don't need the Blood compiler to run it.

| To… | Press |
| --- | --- |
| Open a folder | `Ctrl Shift O` |
| Jump between tabs and recent files | `Ctrl P` |
| Add the next matching selection | `Ctrl D` |
| Find a command | `Ctrl Shift P` |
| Format JSON, sort lines or clean up whitespace | `Alt Shift F` |
| Hide the interface and just write | `F11` |

Drop files or a folder onto the window. Open **Settings** with `Ctrl ,` to choose Garnet, OLED or Light, adjust typography, or switch to classic tabs. New blank tabs open in the background by default. Change that under **Workspace**.

You can also open a folder and a couple of files from a terminal.

```powershell
.\Vein.exe .\app .\app\main.blood .\app\buffer.blood
```

[All keyboard shortcuts](docs/shortcuts.md) · [Windows integration](docs/windows.md)

## Build

Use PowerShell 7, a working Windows x64 installation of [Blood 0.0.26](https://github.com/anomalyco/blood/releases/tag/v0.0.26) and LLVM's `llvm-objcopy.exe` on PATH. Windows support in Blood is experimental. See the [toolchain notes](docs/windows.md#building-from-source).

```powershell
.\build.ps1
.\bin\Vein.exe
```

The build runs the tests first. Add `-Benchmark` to run the in-memory benchmarks. The editor, buffer, renderer and resource packer are written in Blood. PowerShell handles the build and optional Windows registration.

## Before you use it daily

Vein opens UTF-8 files up to 1 GiB. Very long lines and whole-file operations can pause the interface. Complex scripts, input methods and mixed-DPI displays still need testing. Vein prompts before closing modified tabs, but **there's no crash recovery yet**.

Found a rough edge? [Open an issue](https://github.com/hankdank/Vein/issues/new/choose) with a small example that reproduces it. Remove personal information from screenshots and sample files.

[Contributing](CONTRIBUTING.md) · [MIT license](LICENSE) · [Third-party notices](licenses/)
