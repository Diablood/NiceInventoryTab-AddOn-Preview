# Nice Inventory Tab Add-on: Preview

RimWorld 1.6 / 1.7 add-on for **Nice Inventory Tab** that adds a rotatable and zoomable preview of the selected pawn without modifying the original mod.

![Workshop key image](docs/images/workshop-main.png)

![In-game integrated preview](docs/images/workshop-preview.png)

## Stable release

Current stable version:

```text
1.3.4 - Minimize static preview state
```

Steam Workshop:

https://steamcommunity.com/sharedfiles/filedetails/?id=3777164660

## Version-specific builds

RimWorld 1.7 uses a dedicated net10.0 DLL in 1.7/Assemblies, built with build-1.7.cmd. RimWorld 1.6 retains its previously validated binary. Toolbar textures are loaded on the first gear-tab draw rather than at startup. The preview uses an on-demand camera offset and a generic reference for tab tracking to reduce typed static state. The prior 1.3.3 startup crash recurred; this new workaround passed five candidate launches. The precise Vulkan failure mechanism is not established. Repeated startups and all preview controls were validated by the maintainer on 2026-11-29.

## Features

- Preview integrated directly beside Nice Inventory Tab.
- Follows the selected pawn or corpse.
- Zooms in and out with vanilla controls at the top of the preview.
- Rotates through all four orientations with left and right controls.
- Shows or hides helmets and hats only in the preview; the highlighted helmet button means headgear is visible.
- Hides or restores the outfit with a shirt button, remembering the headgear preference. Clicking helmet while the outfit is hidden restores everything.
- Can be shown or hidden from the Nice Inventory Tab toolbar.
- Expands the host tab only while visible and closes with it. Switching to vanilla view hides the preview while preserving visibility, zoom and rotation preferences.
- Uses runtime compatibility checks and never modifies Nice Inventory Tab's assembly.

## Requirements

- RimWorld 1.6 or 1.7 (unstable compatibility tested by the maintainer)
- Harmony
- Nice Inventory Tab
- .NET SDK capable of building `net472` for development builds

## Build

From the repository root:

```powershell
.\build-1.7.cmd
```

The default paths match the maintainer's current RimWorld installation. A different RimWorld Managed directory can be passed as the first argument.

```powershell
.\build.cmd "C:\Program Files (x86)\Steam\steamapps\common\RimWorld\RimWorldWin64_Data\Managed"
```

For the startup correction candidate, RimWorld 1.7 loads 1.7/Assemblies and uses build-1.7.cmd. RimWorld 1.6 retains the old binary in 1.6/Assemblies. Historical shared-DLL compatibility was tested in October, before the current startup crash.

## Clean RimWorld package

Build and generate the player-facing ZIP with:

```powershell
.\package-mod.cmd
```

The archive is written to `dist/` and contains only the installable mod folder. Source code, documentation, tools, screenshots, debug symbols and repository metadata are excluded and validated before success is reported.

## Workshop staging

Build, package and install a clean local copy into RimWorld's `Mods` directory with:

```powershell
.\stage-workshop.cmd
```

The staging command preserves `About/PublishedFileId.txt`, ensuring that later uploads update Workshop item `3777164660` instead of creating a new item.

See [`docs/PACKAGING.md`](docs/PACKAGING.md), [`docs/WORKSHOP_DESCRIPTION.md`](docs/WORKSHOP_DESCRIPTION.md) and [`docs/WORKSHOP_PUBLICATION.md`](docs/WORKSHOP_PUBLICATION.md).

## Development workflow

- `main`: stable releases beginning with `1.0.0`.
- `develop`: latest validated development milestone.
- `feature/*`: one temporary feature or release-preparation milestone.
- `fix/*`: one temporary corrective milestone.
- Final milestone commits use `<version> - <description>`.
- Local revision suffixes such as `r1` are never used in commits or tags.
- Validated milestones are integrated into `develop` with `--ff-only` and receive one annotated `v<version>` tag.
- Stable releases are fast-forwarded from `develop` into `main`.

See [`docs/BRANCHING_WORKFLOW.md`](docs/BRANCHING_WORKFLOW.md) and [`docs/MILESTONE_PUBLICATION.md`](docs/MILESTONE_PUBLICATION.md).
