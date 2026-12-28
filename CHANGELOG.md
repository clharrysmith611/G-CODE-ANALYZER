# Changelog

All notable changes to this project are documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/).

## [1.0.1] - 2026-12-27

### Changed
- New files now default to the `.gcode` extension in both the main window and the editor's **Save As** dialog. Previously the editor defaulted to `.nc`. All other extensions (`.nc`, `.ngc`, `.tap`, any text file) are still supported.

## [1.0.0] - 2026-12-27

First public open-source release under the MIT License.

### Features
- 2D (XY) and interactive 3D toolpath views with color-coded G0/G1/G2/G3 moves, direction arrows and mm/inch dimensions.
- Media-player-style simulator (0.25×–32×, timeline scrubbing, line stepping) synchronized with the editor.
- G-code editor with live error highlighting, undo/redo, F6 preview, and automatic versioned backups (`name.OLD###.ext`).
- Simulator-based selection and visibility filtering (hide/show selections, line ranges, rapids, cutting-only, invert).
- Find & Replace (regex, match case, whole word), Z-Value Parameter Editor, Unit Converter, Remove G0 Lines, Reverse Arc.
- 10 customizable keyboard macros (`Ctrl+1` … `Ctrl+0`) stored in `%APPDATA%\GcodeAnalyzer\macros.json`.
- Searchable in-app help and a G-code/GRBL command reference.

### Changed
- Retargeted from .NET 9 (end of support November 2026) to **.NET 10 LTS**. The ClickOnce bootstrapper now installs the .NET 10 Desktop Runtime.
- Release builds are produced automatically by GitHub Actions as a self-contained single-file EXE and a framework-dependent ZIP.
- The license is now **MIT** (previously GPL-3.0).

### Fixed
- Toolbar buttons, menu icons, help navigation and statistics headers showed `?`/`??` instead of symbols because some source files had been saved with a non-UTF-8 encoding. All glyphs are restored and the affected files are now UTF-8.
- The parser ignored lines with `N` sequence numbers (`N10 G1 X5`), lines where the motion word was not first (`G90 G0 X0 Y0`), modal continuation moves (`X10 Y5` after `G1`), and values with a leading decimal point (`X.5`). Toolpaths and statistics for CAM-generated files are now complete.
- Fixed possible null-reference crashes in the 2D dimension drawing and in the 3D Top/Front/Side preset views.
- Resolved all compiler warnings; CI now builds with warnings treated as errors.
- In-app help now lists the error types that are actually detected.

[1.0.1]: https://github.com/clharrysmith611/G-CODE-ANALYZER/releases/tag/v1.0.1
[1.0.0]: https://github.com/clharrysmith611/G-CODE-ANALYZER/releases/tag/v1.0.0
