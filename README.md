# Rally Copilot (Refactored & Enhanced Fork)

This is an enhanced and modularized fork of **Rally Copilot** for Assetto Corsa. It features an overhauled auto-generation engine, an expanded professional pacenote library, a granular turn-grade system, and a modernized, color-coded UI.

## Key Enhancements

### 1. Expanded Professional Pacenotes Library
The system has been scaled up to a library of 144 unique phrases, covering:
- **Turn Grades:** A 1-23 grade system representing nuanced cornering dynamics (e.g., `4+`, `6-`).
- **Turn Modifiers:** Detailed descriptors like `Into`, `Tightens into`, `And immediate`, `Cut`, and `Do not cut`.
- **Specialized Calls:** Automatable vertical oscillation notes like `Bumps`, and manual notes like `Closed chicane`, `Double caution`, and `Triple caution`.

### 2. Auto-Generation Engine Overhaul (`src/PaceNotes.lua` & `src/EditorConfig.lua`)
- **Granular Spline Parsing:** Calculates precise angles, curvature radii, and elevation changes to generate consistent pacenotes.
- **Turn Re-categorization:**
  - Grade 6 corners are reserved for almost flatout bends (requiring a slight lift or brake tap).
  - Shipped with a more cautious scaling factor where former 6s are mapped as 5s, and 5s as 4s.
  - Lowered thresholds to successfully detect slight "Flat" turns.
- **Bumps and Oscillation:** Detects consistent vertical oscillations over 40m+ surfaces before committing a `Bumps` call, avoiding clutter.
- **Dynamic Cautions:** Automatically places `Break` and `Caution` marks under strict entry-speed delta thresholds (such as after long straights). Double/Triple cautions are left for manual user placement.
- **Modifiers Pass:** Scans sequence distances to chain notes together with linking elements.

### 3. Audio & Voice Editor Fixes
- Consolidated index structures in `src/VoiceModes.lua` ensuring misc categories are accurately aligned without section index shifts.
- Fixed UI crashes in the Voice Mapper by properly integrating metadata and icon accessors.
- Re-mapped phrase names to maintain backward compatibility with original voice folders (e.g. `EngN.txt` configurations).

## Installation

1. Copy the contents of this folder into your Assetto Corsa Lua apps directory:
   `...\steamapps\common\assettocorsa\apps\lua\RallyCopilot`
2. Open Content Manager, enable the **Rally Copilot** app under Settings > Assetto Corsa > Apps.
3. Launch Assetto Corsa (with CSP) and configure/map your voices using the built-in Editor and Voice Mapper.

---
*Fork maintained and updated to provide native-feeling, highly accurate rally copilot notes.*
