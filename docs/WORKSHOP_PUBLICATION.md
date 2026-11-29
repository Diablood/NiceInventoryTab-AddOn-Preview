# Steam Workshop publication

## Published item

- Title: `Nice Inventory Tab Add-on: Preview`
- Git release version: `1.3.4`
- Workshop ID: `3777164660`
- Workshop URL: https://steamcommunity.com/sharedfiles/filedetails/?id=3777164660
- Identifier file: `About/PublishedFileId.txt`

The initial upload is complete. The identifier file is a permanent release artifact and must remain unchanged for every future update.

## Workshop image set

Use the two prepared images in this order:

1. `docs/images/workshop-main.png` — primary promotional image with the mod title and RimWorld `1.7` badge. The same image is stored as `About/Preview.png`.
2. `docs/images/workshop-preview.png` — secondary in-game screenshot showing the actual integrated result.

The existing images illustrate the integrated preview and zoom controls; they predate the headgear and outfit buttons. Refreshing them is a follow-up presentation task.

## RimWorld 1.7 startup correction

Build with build-1.7.cmd against the installed 1.7 game/Harmony. Package both 1.6 and 1.7 folders; the 1.6 DLL remains unchanged. Stage the complete runtime package into Mods using stage-workshop.cmd -SkipBuild. Preserve item 3777164660. The primary promotional image now displays the 1.7 badge; the rest of its pixels are unchanged.

## Build and stage the clean local mod

From the repository root after local validation:

```powershell
.\tools\check-project-consistency.cmd -ExpectedVersion 1.3.4
.\tools\check-project-consistency.cmd -ExpectedVersion 1.3.4 -RequirePublicationReady
.\build-1.7.cmd
.\package-mod.cmd -SkipBuild
.\stage-workshop.cmd -SkipBuild
```

Default staged location:

```text
D:\SteamLibrary\steamapps\common\RimWorld\Mods\NiceInventoryTab-AddOn-Preview
```

The staging process is generated from the validated clean ZIP. It preserves `About/PublishedFileId.txt` and refuses to continue if the repository and staged identifiers disagree.

## Finalize the stable release in Git

Commit the validated feature branch:

```powershell
git add -A
git diff --cached --check
git commit -m "1.3.4 - Minimize static preview state"
```

Fast-forward the validated feature branch into `develop`:

```powershell
git switch develop
git pull --ff-only origin develop
git merge --ff-only fix/minimize-static-preview-state
git push origin develop
```

Fast-forward the stable branch from `develop`:

```powershell
git switch main
git pull --ff-only origin main
git merge --ff-only develop
git push origin main
```

Create and push the unique annotated stable tag:

```powershell
git tag -a v1.3.4 -m "1.3.4 - Minimize static preview state"
git push origin v1.3.4
```

Verify that `develop`, `main` and `v1.3.4` resolve to the same commit.

## Workshop update

- Never remove, replace or regenerate `About/PublishedFileId.txt`.
- Run `stage-workshop.cmd`; it preserves item ID `3777164660` in the local upload folder.
- Use RimWorld's Workshop update action rather than creating a new item.
- Confirm the Workshop URL still points to item `3777164660` before publishing the update.
- Suggested Steam change note for `1.3.4`: `Reduce static preview state to address recurring startup crashes on RimWorld 1.7 while preserving preview controls.`
