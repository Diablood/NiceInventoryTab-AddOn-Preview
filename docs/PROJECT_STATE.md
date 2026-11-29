# Project state

## Current milestone

- Version: `1.3.2`
- Name: Fix RimWorld 1.7 startup crash
- Branch: `fix/startup-texture-initialization`
- Base: `v1.3.1` (`8bf2b7c`)
- Status: validated and closed
- Tag: `v1.3.2`
- Validated local revision: `r1` (startup correction)
- Workshop ID: `3777164660`
- Workshop URL: https://steamcommunity.com/sharedfiles/filedetails/?id=3777164660

## Behavior and implementation

- Declare main-thread startup for PreviewTogglePatch and PreviewPanelPatch, which own preview textures.
- Compile a dedicated net10.0 assembly against RimWorld 1.7 and Harmony 3. LoadFolders loads root plus 1.7 for 1.7, root plus 1.6 for 1.6.
- The 1.7 assembly and source projects target 1.3.2.0. The historical 1.6 assembly remains at its tested 1.3.0.0 version; 1.6 compilation references are unavailable.
- No save-data migration, actual apparel mutation or changes to Nice Inventory Tab itself.

## Validation

- On RimWorld 1.7.5021.1365, the maintainer confirmed several successful launches with Harmony/Core/Nice Inventory Tab/Preview, then confirmed all mod functions.
- Latest reviewed Player.log shows successful bootstrap and clean shutdown, without the texture-startup warnings or VK_ERROR_DEVICE_LOST.
- Original crash report: crash-20261129-141101.txt. The Vulkan failure mechanism is not proven; successful regression is user-reported and supported by the startup journal.
- Source build, consistency/package and deployed-file checks are recorded in TESTING_CURRENT.md.
- Git publication and local staging do not constitute a Steam Workshop upload.

## Previous release

- v1.3.1 declared 1.6/1.7 compatibility using one shared DLL. Current 1.7 engine builds now use a separate compiled assembly.
