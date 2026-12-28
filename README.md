# G-CODE Analyzer

[![Build](https://github.com/clharrysmith611/G-CODE-ANALYZER/actions/workflows/build.yml/badge.svg)](https://github.com/clharrysmith611/G-CODE-ANALYZER/actions/workflows/build.yml)
[![Latest release](https://img.shields.io/github/v/release/clharrysmith611/G-CODE-ANALYZER?sort=semver)](https://github.com/clharrysmith611/G-CODE-ANALYZER/releases/latest)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![.NET 10](https://img.shields.io/badge/.NET-10.0-512BD4)](https://dotnet.microsoft.com/download/dotnet/10.0)
[![Platform: Windows](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078D6)](#system-requirements)

**A free, open-source G-code viewer, analyzer, editor and toolpath simulator for CNC routers, mills, laser cutters and GRBL machines, for Windows.**

G-CODE Analyzer loads your `.nc`, `.gcode`, `.ngc` or `.tap` program and shows **synchronized 2D and 3D views** of the toolpath, together with a **full-featured editor**, a **media-player-style simulator**, **automatic error detection** and **run-time estimation**. Click a line in the editor and it lights up in the 3D view; scrub the simulator and the editor follows along. Every save makes a **versioned backup**, so you never lose your original G-code.

> Built by a woodworker for the CNC community at **Colorado CNC Wood Shop**.

---

## Table of Contents

- [Features](#features)
- [Download & Installation](#download--installation)
- [System Requirements](#system-requirements)
- [Quick Start](#quick-start)
- [User Guide](#user-guide)
  - [Main Window](#main-window)
  - [2D View](#2d-view)
  - [3D View](#3d-view)
  - [Simulator](#simulator)
  - [G-code Editor](#g-code-editor)
  - [Selection Tools](#selection-tools)
  - [Visibility Filtering](#visibility-filtering)
  - [Find & Replace](#find--replace)
  - [Z-Value Parameter Editor](#z-value-parameter-editor)
  - [Unit Converter](#unit-converter)
  - [Other Editing Tools](#other-editing-tools)
  - [Macros](#macros)
  - [Built-in Help & G-code Reference](#built-in-help--g-code-reference)
- [Keyboard Shortcuts](#keyboard-shortcuts)
- [Analysis Details](#analysis-details)
- [Files & Settings](#files--settings)
- [Building from Source](#building-from-source)
- [Project Structure](#project-structure)
- [Troubleshooting & FAQ](#troubleshooting--faq)
- [Contributing](#contributing)
- [License](#license)
- [Acknowledgments](#acknowledgments)

---

## Features

### 📊 Analysis
- **Statistics**: total lines, movement commands, rapid/linear/arc move counts, total, cutting and rapid distance.
- **Bounding box**: min/max X, Y and Z with overall width, height and depth.
- **Estimated run time**, calculated from the feed rates (`F`) in your program.
- **Error detection**: arcs missing their I/J/K center offsets, invalid parameter values, **redundant (zero-length) moves**, **duplicate toolpaths**, and files with no motion at all.
- **Error filters**: hide redundant-move or duplicate-toolpath warnings so you can focus on the critical ones.

### 🎨 Visualization
- **2D top-down (XY) view** with pan, zoom and rotation, **direction arrows**, start/end markers and **automatic dimension lines in mm and inches**.
- **Interactive 3D view** (HelixToolkit) with orbit, pan, zoom and **Top / Front / Side** preset views.
- **Color-coded moves**:

  | Color | Move |
  |-------|------|
  | 🟠 Orange | Rapid move (`G0`) |
  | 🔵 Blue | Linear cut (`G1`) |
  | 🟢 Green | Clockwise arc (`G2`) |
  | 🟣 Purple | Counter-clockwise arc (`G3`) |

- **Editor ↔ view synchronization**: selected editor lines are highlighted in the 3D view.

### 🎬 Simulation
- Media-player controls: **skip to start, previous line, slower, play/pause, faster, next line, skip to end**.
- **Playback speed from 0.25× to 32×**.
- **Timeline scrubbing** to jump anywhere in the program.
- **Current line display** that stays in sync with the editor.

### ✏️ Editing
- Dedicated G-code editor with line numbers, monospace font and **live error highlighting**.
- **Undo / redo**, cut / copy / paste.
- **Preview changes (F6)** in the 2D/3D views *without saving*.
- **Automatic versioned backups** on every save (`part.OLD001.gcode`, `part.OLD002.gcode`, …).
- **Find & Replace** with regular expressions, match case and whole word.
- **Z-Value Parameter Editor**: bulk-edit Z, X, Y, F, S, P, T, M, E, A, B or Q values on every line at a given Z depth or depth range.
- **Unit converter** (inches ↔ millimeters) that can insert results directly into your code.
- **Remove G0 lines** and **Reverse Arc** tools.
- **10 keyboard macros** (`Ctrl+1` … `Ctrl+0`) for frequently used snippets, with a macro editor.

### 🔍 Selection & Visibility
- Select code **relative to the simulator position** (to start, to end, or between two marked points).
- **Hide / show** selected lines or line ranges, **hide all rapids**, **show only cutting moves**, **invert visibility**. Hidden moves stay visible as faint outlines for context.

### 📚 Built-in Help
- Searchable **application help** window (yellow **?** button).
- **G-code & GRBL command reference** (`F1` in the editor) covering motion, units, coordinate systems, M-codes and GRBL `$` commands.

---

## Download & Installation

1. Go to the **[latest release](https://github.com/clharrysmith611/G-CODE-ANALYZER/releases/latest)**.
2. Download one of:

   | Download | Use it if… |
   |----------|------------|
   | `GcodeAnalyzer-<version>-win-x64-self-contained.zip` | **Recommended.** Single `GcodeAnalyzer.exe`; nothing else to install. |
   | `GcodeAnalyzer-<version>-win-x64-framework-dependent.zip` | You already have the [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) and want a smaller download. |

3. Extract the ZIP anywhere (for example `C:\Tools\GcodeAnalyzer`).
4. Run **`GcodeAnalyzer.exe`**.

> **Windows SmartScreen:** the executable is not code-signed, so Windows may show *"Windows protected your PC"*. Click **More info → Run anyway**. You can verify the download against `SHA256SUMS.txt` on the release page.

To uninstall, delete the folder. To also remove your macros, delete `%APPDATA%\GcodeAnalyzer`.

---

## System Requirements

| | Minimum |
|---|---|
| **OS** | Windows 10 or Windows 11 (64-bit) |
| **Runtime** | None for the self-contained build; [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0) for the framework-dependent build |
| **Graphics** | DirectX 10-capable GPU (for the 3D view) |
| **Memory** | 2 GB RAM (4 GB+ recommended for very large files) |

---

## Quick Start

1. Launch **GcodeAnalyzer.exe**.
2. Click **Select G-code File...** and open a program. You can try [`samples/example-pocket.nc`](samples/example-pocket.nc).
3. Review the **statistics** and **error list**.
4. Look over the toolpath in the **2D** and **3D** tabs.
5. Press **▶ Play** in the simulator to watch the program run.
6. Click **Edit / Create G-code File...** to open the editor, make changes, press **F6** to preview, then **Ctrl+S** to save (a backup is created automatically).

---

## User Guide

### Main Window

| Control | Purpose |
|---------|---------|
| **Select G-code File...** | Open and analyze an existing file. |
| **Edit / Create G-code File...** | Open the editor for the loaded file, or create a new file. |
| **Statistics panel** | File, move-count, distance, bounding-box, time and error summary. |
| **Error list** | Every detected problem with its line number. |
| **Hide redundant move errors / Hide duplicate toolpath errors** | Filter less critical warnings. |
| **Yellow ? button** | Opens the application help. |

### 2D View

Top-down XY plot of the toolpath with direction arrows, a green start marker, a red end marker and dimension lines that show width and height in **mm and inches**.

| Input | Action |
|-------|--------|
| Left-drag | Pan |
| Right-drag | Rotate around Z |
| Mouse wheel | Zoom |
| **Reset View** | Restore the default view |

### 3D View

| Input | Action |
|-------|--------|
| Left-drag | Pan |
| Right-drag | Orbit camera |
| Mouse wheel | Zoom |
| Arrow keys | Rotate camera |
| `,` / `.` | Rotate around the Z axis |
| **Top / Front / Side** | Preset camera views |
| **Reset View** | Zoom to fit |

### Simulator

| Button | Action |
|--------|--------|
| ⏮ | Skip to start |
| ◀ | Previous line |
| ⏪ | Slower (down to 0.25×) |
| ▶ / ⏸ | Play / pause |
| ⏩ | Faster (up to 32×) |
| ▶ | Next line |
| ⏭ | Skip to end |

Drag the **timeline slider** to jump to any point. The current line number is shown on screen and kept in sync with the editor.

### G-code Editor

- Line numbers, monospace font, and lines with errors highlighted as you type.
- Status bar showing a **● Modified** indicator and an **⚠ error count**.
- **Preview Changes (F6)** sends the edited code to the main window's 2D/3D views and simulator without touching the file on disk.
- **Save (Ctrl+S)** / **Save As (Ctrl+Shift+S)** create a versioned backup of any file they overwrite.

**Menus:** File · Edit · Select · View · Tools

### Selection Tools

All of these are in the editor's **Select** menu:

| Command | Description |
|---------|-------------|
| Select All / Select None / Invert Selection | Standard selection operations |
| Select From Simulator Position to Start | Select every line already executed |
| Select From Simulator Position to End | Select every line still to run |
| Set Selection Start at Simulator Position | Mark the beginning of a range |
| Set Selection End at Simulator Position | Mark the end of a range |

### Visibility Filtering

The **View** menu controls which lines are drawn in the 3D view. This is very helpful when you need to isolate overlapping passes:

| Command | Description |
|---------|-------------|
| Show All Lines (Reset) | Draw everything |
| Hide Selected Lines | Hide the current selection |
| Show Only Selected Lines | Hide everything except the selection |
| Add to Hidden / Unhide Selected Lines | Incrementally adjust what is hidden |
| Hide Line Range... / Show Only Line Range... | Filter by line numbers |
| Hide Rapid Moves (G0) | Remove positioning moves |
| Show Only Cutting Moves | Show only `G1`/`G2`/`G3` |
| Invert Visibility | Swap hidden and visible lines |

**Example: inspect a single pass**
1. Play the simulator to the start of the pass → **Select → Set Selection Start at Simulator Position**.
2. Play to the end of the pass → **Select → Set Selection End at Simulator Position**.
3. **View → Show Only Selected Lines**.

**Example: see what is left to cut**
1. Run the simulator to the current point → **Select → Select From Simulator Position to Start**.
2. **View → Hide Selected Lines**.

### Find & Replace

`Ctrl+F` / `Ctrl+H`. Supports **match case**, **whole word** and **regular expressions**; *replace next* or *replace all*. `Enter`/`F3` = find next, `Shift+Enter`/`Shift+F3` = find previous.

### Z-Value Parameter Editor

`Ctrl+E`. Bulk-modify lines by cutting depth:

1. **Find** lines with a Z value (`-5.0`), a range (`-3.2 to -5.1`), or leave blank for all lines.
2. **Choose** the parameter to modify: `Z`, `X`, `Y`, `F` (feed), `S` (spindle), `P` (dwell), `T` (tool), `M`-code, `E` (extrusion), `A`/`B` (rotary axes) or `Q` (peck depth).
3. **Enter** a new value: *set absolute*, *add offset* or *subtract offset*, and optionally add the parameter to lines that don't have it.
4. **Preview**, then **Apply Changes**.

When text is selected in the editor, the Z-Value editor only works on the selection.

### Unit Converter

`Ctrl+U`. Converts between inches and millimeters and can insert the result at the cursor.

### Other Editing Tools

| Tool | Description |
|------|-------------|
| **Remove G0 Lines...** | Deletes every line starting with `G0` from the selection or document (with confirmation). |
| **Reverse Arc** | Reverses the direction of travel of the selected `G2`/`G3` arcs. Connected arc chains are rewritten so they run from end to start. |

### Macros

Ten customizable snippets bound to `Ctrl+1` … `Ctrl+9` and `Ctrl+0`. Edit them with **Tools → Macros Editor** or the **⚡ Macros** toolbar button. Defaults:

| Shortcut | Name | G-code |
|----------|------|--------|
| `Ctrl+1` | Initialize | `G21 G90` / `G17` |
| `Ctrl+2` | Home All | `G28` |
| `Ctrl+3` | Spindle On | `M3 S10000` |
| `Ctrl+4` | Spindle Off | `M5` |
| `Ctrl+5` | Rapid Retract | `G0 Z10` |
| `Ctrl+6` | Coolant On | `M8` |
| `Ctrl+7` | Coolant Off | `M9` |
| `Ctrl+8` | Program End | `M5` / `M9` / `G28` / `M30` |
| `Ctrl+9` | Dwell 2s | `G4 P2` |
| `Ctrl+0` | Comment | `(Insert comment here)` |

Macros are inserted at the cursor with newlines handled automatically. See [MACRO_SYSTEM_README.md](MACRO_SYSTEM_README.md) for details.

### Built-in Help & G-code Reference

- **Application help**: the yellow **?** button in the main window. It is searchable and organized by topic.
- **G-code reference**: `F1` or **❓ G-code Help** in the editor. It covers `G0`–`G3`, `G4`, `G17`–`G19`, `G20`/`G21`, `G28`, `G53`–`G59`, `G90`/`G91`, `G92`, common M-codes, F/S/T/X/Y/Z/I/J/K/R parameters, and GRBL commands (`$$`, `$#`, `$G`, `$H`, `$X`, `$J=`, `!`, `~`, `?`).

---

## Keyboard Shortcuts

### Main Window
| Shortcut | Action |
|----------|--------|
| Arrow keys | Rotate 3D camera |
| `,` / `.` | Rotate around Z |

### Editor
| Shortcut | Action |
|----------|--------|
| `Ctrl+S` | Save |
| `Ctrl+Shift+S` | Save As |
| `Alt+F4` | Close editor |
| `Ctrl+Z` / `Ctrl+Y` | Undo / Redo |
| `Ctrl+X` / `Ctrl+C` / `Ctrl+V` | Cut / Copy / Paste |
| `Ctrl+A` | Select all |
| `Ctrl+D` | Select none |
| `Ctrl+I` | Invert selection |
| `Ctrl+F`, `Ctrl+H` | Find & Replace |
| `Ctrl+E` | Z-Value Parameter Editor |
| `Ctrl+U` | Unit Converter |
| `F6` | Preview changes |
| `F1` | G-code help |
| `Ctrl+1` … `Ctrl+9`, `Ctrl+0` | Insert macro 1–10 |

### Find & Replace Dialog
| Shortcut | Action |
|----------|--------|
| `Enter` / `F3` | Find next |
| `Shift+Enter` / `Shift+F3` | Find previous |
| `Esc` | Close |

---

## Analysis Details

| Topic | Behavior |
|-------|----------|
| **Motion commands** | `G0`, `G1`, `G2`, `G3` (and `G00`–`G03`). The motion word can appear anywhere on the line (`G90 G0 X0 Y0`), lines may start with `N` sequence numbers, and **modal continuation lines** (`X10 Y5` after a `G1`) are drawn using the last motion mode. Canned cycles (`G80`–`G89`) end the modal motion. |
| **Parameters** | `X Y Z I J K F S E`, including values such as `X.5` or `Z-.25`. |
| **Arcs** | I/J/K center-offset format. Arcs written only with `R` are flagged as missing I/J/K. |
| **Arc bounds** | The bounding box includes arc extremes, not just endpoints. |
| **Positioning** | Coordinates are treated as absolute (`G90`). Incremental (`G91`) programs will not plot correctly. |
| **Run-time estimate** | Distance ÷ feed rate per move. The last `F` value is modal; if none has been set, **1000 mm/min** is assumed. Rapids are estimated at **5000 mm/min**. Acceleration is not modeled, so real machines take somewhat longer. |
| **Units** | Statistics are shown in millimeters; the 2D dimension lines show both mm and inches. |
| **Ignored lines** | Comments (`( )` and `;`), M-codes, tool changes, and non-motion G-codes (`G4`, `G10`, `G17`, `G20`/`G21`, `G28`, `G92`, …). These don't affect the toolpath. |

### Errors and warnings

| Message | Meaning |
|---------|---------|
| *Arc command G2/G3 missing I, J, or K offset parameters* | Arc has no center offset (for example, `R`-format arcs). |
| *Invalid parameter value* | A parameter value could not be read as a number. |
| *Redundant move* | The move ends where the tool already is (zero-length). Can be hidden. |
| *Duplicate toolpath* | The same segment was already cut earlier; the original line is shown. Can be hidden. |
| *No movement commands found in file* | The file contains no recognizable motion. |

> ⚠️ **Safety:** G-CODE Analyzer is a planning and verification aid, not a replacement for a dry run. Always confirm work offsets, tool lengths and clearances on your machine.

---

## Files & Settings

| Item | Location |
|------|----------|
| Macros | `%APPDATA%\GcodeAnalyzer\macros.json` (plain JSON, safe to back up or share) |
| Backups | Next to the edited file: `name.OLD001.ext`, `name.OLD002.ext`, … |
| Supported extensions | `.nc`, `.gcode`, `.ngc`, `.tap` (any text file can be opened via *All Files*) |
| Default save extension | `.gcode` for new files (any supported extension can be chosen in *Save As*) |

---

## Building from Source

### Prerequisites
- Windows 10/11
- [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0)
- *Optional:* Visual Studio 2026 (or 2022 17.14+) with the **.NET desktop development** workload

### Clone & build

```powershell
git clone https://github.com/clharrysmith611/G-CODE-ANALYZER.git
cd G-CODE-ANALYZER
dotnet build GcodeAnalyzer/GcodeAnalyzer.csproj -c Release
dotnet run --project GcodeAnalyzer/GcodeAnalyzer.csproj
```

Or open `GcodeAnalyzer/GcodeAnalyzer.sln` in Visual Studio and press **F5**.

### Publish

```powershell
# Self-contained single-file executable (no runtime needed on the target PC)
dotnet publish GcodeAnalyzer/GcodeAnalyzer.csproj -c Release -r win-x64 --self-contained true `
  -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:EnableCompressionInSingleFile=true -o publish

# Framework-dependent (requires .NET 10 Desktop Runtime)
dotnet publish GcodeAnalyzer/GcodeAnalyzer.csproj -c Release -r win-x64 --self-contained false -o publish
```

A ClickOnce profile (`Properties/PublishProfiles/ClickOnceProfile.pubxml`) is also included for producing a `setup.exe` installer from Visual Studio (**Build → Publish**).

### Continuous integration & releases

- **[Build workflow](.github/workflows/build.yml)**: builds every push and pull request to `main` on `windows-latest`, treating warnings as errors.
- **[Release workflow](.github/workflows/release.yml)**: pushing a tag such as `v1.2.0` publishes both ZIP packages plus `SHA256SUMS.txt` to a new GitHub Release:

  ```powershell
  git tag -a v1.2.0 -m "G-CODE Analyzer v1.2.0"
  git push origin v1.2.0
  ```

---

## Project Structure

```
G-CODE-ANALYZER/
├── .github/
│   ├── ISSUE_TEMPLATE/              # Bug report & feature request templates
│   └── workflows/                   # CI build and tagged-release pipelines
├── GcodeAnalyzer/
│   ├── GcodeAnalyzer.sln            # Visual Studio solution
│   ├── GcodeAnalyzer.csproj         # WPF project (.NET 10, HelixToolkit.Wpf)
│   ├── App.xaml(.cs)                # Application entry / splash screen
│   ├── MainWindow.xaml(.cs)         # Main window: file loading, stats, errors, 2D view
│   ├── Toolpath3DViewer.xaml(.cs)   # 3D view and simulator
│   ├── GcodeParser.cs               # G-code tokenizer/parser
│   ├── GcodeAnalysisResult.cs       # Statistics, bounds, run-time estimate, errors
│   ├── GcodeEditorWindow.xaml(.cs)  # Editor, selection & visibility tools, backups
│   ├── FindReplaceDialog.xaml(.cs)  # Find & replace (regex/case/whole word)
│   ├── ZValueEditorDialog.xaml(.cs) # Bulk parameter editor by Z depth
│   ├── LineRangeDialog.xaml(.cs)    # Line-range input for visibility filters
│   ├── UnitConverterWindow.xaml(.cs)# Inch/mm converter
│   ├── MacroCommands.cs             # Ctrl+0..9 routed commands
│   ├── MacroSettings.cs             # Macro persistence (JSON in %APPDATA%)
│   ├── MacroEditorWindow.xaml(.cs)  # Macro editor UI
│   ├── ApplicationHelpWindow.xaml(.cs) # In-app user guide
│   ├── GcodeHelpWindow.xaml(.cs)    # G-code / GRBL command reference
│   ├── Images/                      # App icon and splash image
│   └── Properties/PublishProfiles/  # ClickOnce publish profile
├── samples/                         # Example G-code to try
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE                          # MIT
├── MACRO_SYSTEM_README.md           # Macro system details
└── README.md
```

### Technology

| | |
|---|---|
| Language | C# (latest, nullable enabled) |
| Framework | .NET 10 (LTS), WPF |
| 3D rendering | [HelixToolkit.Wpf](https://github.com/helix-toolkit/helix-toolkit) 3.1.2 |
| Architecture | Code-behind windows with a separate parser/analysis model |

---

## Troubleshooting & FAQ

**The app won't start / says .NET is missing.**
Use the *self-contained* download, or install the [.NET 10 Desktop Runtime (x64)](https://dotnet.microsoft.com/download/dotnet/10.0).

**The 3D view is blank or very slow.**
Update your graphics driver. For very large files, use **View → Hide Rapid Moves (G0)** or line-range filtering to reduce what is drawn.

**My file uses inches (G20). Are the numbers wrong?**
Coordinates are shown as written in the file, and the statistics panel labels them as mm. For an inch program, read those values as inches. The run-time estimate stays valid as long as feed rates use the same unit.

**Where did my original file go after saving?**
It is next to the saved file as `name.OLD###.ext`. The highest number is the most recent backup.

**Does it support my controller's dialect?**
Standard absolute-mode (`G90`) G-code from GRBL, LinuxCNC, Mach3/4 and most CAM post-processors (Fusion 360, VCarve/Aspire, Carbide Create, Estlcam, …) works. Commands that don't move the tool are ignored for plotting. See [Analysis Details](#analysis-details) for the current limitations (`G91` incremental mode and `R`-format arcs).

**How do I reset my macros?**
Open the Macros Editor and click **↺ Reset to Defaults**, or delete `%APPDATA%\GcodeAnalyzer\macros.json`.

---

## Contributing

Bug reports, feature ideas and pull requests are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) and use the [issue templates](https://github.com/clharrysmith611/G-CODE-ANALYZER/issues/new/choose).

---

## License

G-CODE Analyzer is released under the **[MIT License](LICENSE)**.

Copyright © 2025-2026 Harry Smith & Colorado CNC Wood Shop.

You are free to use, copy, modify, merge, publish, distribute, sublicense and/or sell copies of the software, provided the copyright notice and permission notice are included. The software is provided **"as is", without warranty of any kind**.

Third-party components:
- [HelixToolkit](https://github.com/helix-toolkit/helix-toolkit): MIT License.

---

## Acknowledgments

- The [HelixToolkit](https://github.com/helix-toolkit/helix-toolkit) team for the excellent WPF 3D library.
- The GRBL, LinuxCNC and wider CNC communities for documentation and feedback.

---

**Made with ❤️ for the CNC community.** If this tool saves you a ruined workpiece, please ⭐ the repository so others can find it.

<sub>Keywords: G-code viewer, G-code analyzer, G-code editor, G-code simulator, CNC toolpath viewer, CNC simulator, GRBL, LinuxCNC, Mach3, CNC router, CNC mill, laser engraver, NC file viewer, .nc .gcode .ngc .tap, WPF, C#, .NET, Windows</sub>
