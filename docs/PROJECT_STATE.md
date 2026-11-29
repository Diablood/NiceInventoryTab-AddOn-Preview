# Project state

## Current milestone

- Version: `1.3.3`
- Name: Defer preview texture loading
- Branch: `fix/defer-preview-textures`
- Base: `v1.3.2` (`723f4a2`)
- Status: validated and closed
- Tag: `v1.3.3`
- Validated local revision: `r1` (defer-textures-r1)
- Workshop ID: `3777164660`
- Workshop URL: https://steamcommunity.com/sharedfiles/filedetails/?id=3777164660

## Implementation

- Load preview toolbar textures once, during the first gear-tab GUI draw. No ContentFinder lookup remains in static field initialization.
- Keep main-thread startup attributes and dedicated 1.7 net10.0 assembly. Runtime/source target version is 1.3.3.0 for 1.7; historical 1.6 binary remains 1.3.0.0.
- Startup logs identify the loaded DLL; the first draw records when toolbar textures are loaded.
- No save-data or apparel changes, and no modifications to Nice Inventory Tab itself.

## Validation and limits

- Maintainer repeated tests without crashing on 2026-11-29 after the 1.3.2 recurrence (crash-20261129-151821.txt).
- Latest two reviewed logs load defer-textures-r1 from Mods. The latest records first gear-tab texture loading at 15:26:07 and clean closure at 15:27:55. Neither contains device loss or a crash marker.
- This supports deferred initialization as a fix; the underlying Vulkan device-loss mechanism is not proven. The prior 1.3.2 validation was superseded by a recurring crash.
- Build, package and binary checks are recorded separately from user-reported testing. Workshop upload remains manual.
