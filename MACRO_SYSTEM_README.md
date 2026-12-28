# G-code Macro System

## Overview
The G-code editor now includes a macro system that allows users to define keyboard shortcuts (Ctrl+1 through Ctrl+0) to quickly insert frequently-used G-code snippets.

## Features

### 1. **Macro Button**
- Located in the editor toolbar (orange **⚡ Macros** button)
- Opens the Macro Editor window
- Tooltip: "Edit G-code macros (Ctrl+1 through Ctrl+0)"

### 2. **10 Customizable Macros**
- **Ctrl+1** through **Ctrl+9**: Macros 1-9
- **Ctrl+0**: Macro 10

### 3. **Macro Editor Window**
- Modern dark-themed UI matching the application style
- Left panel: List of all 10 macros with their keyboard shortcuts
- Right panel: Editor for the selected macro
  - Macro name field
  - G-code content editor (multi-line with syntax highlighting support)

### 4. **Persistent Storage**
- Macros are automatically saved to:
  - Windows: `%APPDATA%\GcodeAnalyzer\macros.json`
- Settings persist between application sessions
- JSON format for easy manual editing if needed

### 5. **Default Macros**
When first installed or after reset, the following default macros are provided:

| Shortcut | Name | G-code Content |
|----------|------|----------------|
| Ctrl+1 | Initialize | `G21 G90`<br>`G17` |
| Ctrl+2 | Home All | `G28` |
| Ctrl+3 | Spindle On | `M3 S10000` |
| Ctrl+4 | Spindle Off | `M5` |
| Ctrl+5 | Rapid Retract | `G0 Z10` |
| Ctrl+6 | Coolant On | `M8` |
| Ctrl+7 | Coolant Off | `M9` |
| Ctrl+8 | Program End | `M5`<br>`M9`<br>`G28`<br>`M30` |
| Ctrl+9 | Dwell 2s | `G4 P2` |
| Ctrl+0 | Comment | `(Insert comment here)` |

## Usage

### Editing Macros
1. Click the **⚡ Macros** button in the toolbar (or **Tools → Macros Editor**)
2. Select a macro from the left panel
3. Edit the macro name and G-code content
4. Click **💾 Save** to save changes
5. Click **Close** when finished

### Using Macros
1. Position your cursor in the editor where you want to insert G-code
2. Press **Ctrl+[1-9 or 0]** to insert the corresponding macro
3. The macro content is inserted at the cursor position
4. Automatic newline handling ensures proper formatting

### Resetting to Defaults
1. Open the Macro Editor
2. Click **↺ Reset to Defaults**
3. Confirm the action
4. All macros will be restored to their default values

## Smart Insertion
The macro system intelligently handles newlines:
- Adds a newline before the macro if not at the start of a line
- Adds a newline after the macro if not at the end of the file
- Ensures inserted code is properly separated from existing code

## Technical Details

### Files Created
- `MacroSettings.cs` - Handles loading/saving of macro settings
- `MacroCommands.cs` - Defines the WPF routed commands for each macro
- `MacroEditorWindow.xaml` - UI for the macro editor
- `MacroEditorWindow.xaml.cs` - Logic for the macro editor
- `macros.json` - User's macro definitions (stored in AppData)

### Integration
- Integrated into `GcodeEditorWindow.xaml` and `.xaml.cs`
- Keyboard shortcuts are handled through WPF's command system
- Macros are loaded on editor window initialization
- Macros are reloaded after closing the macro editor

## Benefits
1. **Speed**: Insert common G-code patterns with a single keystroke
2. **Consistency**: Ensure standardized initialization, shutdown, and common operations
3. **Customization**: Adapt macros to your specific workflow and machine
4. **Learning**: New users can use default macros as learning templates
5. **Productivity**: Reduce repetitive typing and errors
