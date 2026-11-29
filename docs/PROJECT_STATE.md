# Project state

## Current milestone

- Version: `1.3.4`
- Name: Minimize static preview state
- Branch: `fix/minimize-static-preview-state`
- Base: v1.3.3 plus Workshop preview badge commit `36a44ad`
- Status: validated and closed
- Tag: `v1.3.4`
- Validated local revision: `r1`; candidate: static-state workaround, five clean launches followed by maintainer-reported functional tests, no anomaly reported.
- Workshop ID: `3777164660`
- Workshop URL: https://steamcommunity.com/sharedfiles/filedetails/?id=3777164660

## Implementation

- PortraitCameraOffset is an equivalent computed property, eliminating a typed static Vector3 field. The expanded tab is retained through object and compared by reference as before.
- Deferred toolbar textures and unconditional main-thread startup attributes remain in place.
- Remove the temporary diagnostic mode reader and conditional startup guards. Final release ignores diagnostic text files and always installs the two validated patches when host compatibility checks pass.
- Source and 1.7 DLL target 1.3.4.0. Existing 1.6 DLL remains 1.3.0.0 because original 1.6 references are unavailable; no 1.6 runtime changes are shipped.
- No changes to saves, actual pawn apparel or Nice Inventory Tab itself.

## Evidence and limits

- Previous startup fixes in 1.3.2/1.3.3 were insufficient. Intermittent Vulkan device loss recurred even with full assembly initialization and patches disabled.
- Progressive reduced-assembly tests and per-run logs are documented in TESTING_CURRENT.md and retained under dist/isolation-matrix-results.
- Five candidate startup trials ended cleanly with all patches enabled, and the maintainer reported in-game functions tested without reporting a failure.
- These trials support a workaround; no precise driver/engine cause has been established. The final release binary passed five additional startup trials after diagnostic removal; every launch ended cleanly. Per-run logs are retained in dist/isolation-matrix-results/release-1.log through release-5.log.
- Steam Workshop upload remains manual.
