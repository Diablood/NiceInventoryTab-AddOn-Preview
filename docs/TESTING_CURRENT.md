# Current testing

## 1.3.4

Status: validated locally after `r1`; milestone closed for publication.

- Five candidate launches ended cleanly with all patches enabled. Maintainer subsequently reported functions tested in-game with no anomaly reported.
- Final code removes diagnostic switches/conditional attributes and retains the two static-state changes. Final 1.3.4 binary passed five additional startup trials; all logged clean shutdown and no device loss. Logs retained in dist/isolation-matrix-results/release-1.log through release-5.log.
- Original 1.6 DLL is intentionally retained unchanged. No save-data change or migration.
- Release build passed with zero warnings/errors. Publication-ready consistency and ZIP validation passed. Nine packaged runtime files match source by SHA-256; no diagnostics or PDBs are present. Final DLL version is 1.3.4.0; camera backing field is absent, tab cache is System.Object, startup attributes are present and diagnostic mode reader is absent. Legacy 1.6 DLL hash is unchanged.
- Five final startup trials ended cleanly. Local staging is performed after Git publication and verified against the ZIP; Steam upload remains manual.


## Progressive assembly isolation and candidate (2026-11-29)

- Status: five clean startup trials completed; maintainer reports in-game functions tested, with no failure reported. Release preparation pending; no new publication.
- Two clean launches each: dependency markers only, PreviewState, and PreviewState plus toolbar class (startup attributes disabled).
- Panel class without automatic execution: clean/crash/clean across three launches. Reduced panel fields only also crashed. Icon fields changed to object still crashed, and removing the static vector initializer alone also crashed.
- Further reduced fields with generic types: one clean launch. One clean launch with the equipment-tab field type restored; two clean launches with the vector field type alone restored. These small samples do not establish that any individual type is the cause.
- New full candidate: replace the static readonly camera vector with an equivalent computed property, and retain the previously expanded tab through an object reference (identity comparisons unchanged). No preview rendering behavior or save data is intentionally changed.
- Full candidate compiled successfully and was installed in Mods with diagnostic mode all. Five successive startup observations ended with clean exits; no Vulkan device-loss marker. All patches were enabled. Agent launches were observed at the menu. The maintainer subsequently reported functions tested in-game, without reporting an anomaly.
- DLL hashes verified before each run. Per-run logs, deployment hashes and results are retained under dist/isolation-matrix-results. No new version, commit, tag, GitHub push or Workshop upload.
- Current Mods copy is the FUNCTIONAL full candidate, not the earlier empty DLL. PreviewStartupDiagnostic.txt is set to all; do not upload diagnostic files to Workshop.
- The Vulkan failure mechanism remains unproven. Five successful trials do not establish permanent resolution of an intermittent crash.
- Consistency check recognizes the conditional startup attributes used by the isolation builds; startup attributes remain enabled in the deployed full candidate.


## Agent-run isolation evidence (2026-11-29)

- mode=none, full DLL: crash at 15:41:22, with the log explicitly confirming zero installed Harmony patches (dist/isolation-none-crash.log).
- No DLL, same active mod/assets: game remained open from 15:42:05 until normal exit at 15:43:37 (dist/isolation-no-dll-stable.log). DLL was restored afterwards.
- mode=none, full DLL repeated: crash at 15:44:13 after the same zero-patches log (dist/isolation-none-crash-2.log).
- Full DLL compiled without any StaticConstructorOnStartup attributes: crash at 15:45:24 without bootstrap logs (dist/isolation-no-init-crash.log). Absence of startup attributes was verified in the binary.
- Minimal net10.0 DLL, same assembly identity but no preview types or RimWorld/Harmony references: no device loss observed from launch at 15:46:46 through agent-requested normal exit (dist/isolation-empty-stable.log).
- These limited trials implicate loading/inspection of the full assembly more than execution of its patches; they do not establish the precise Vulkan cause or rule out timing effects.
- Mods currently contains the MINIMAL INACTIVE DIAGNOSTIC DLL, not a usable preview release. Original diagnostic full DLL is backed up in dist/isolation-none-original.dll; no-init and empty variants are preserved separately. Do not publish these diagnostics.
- No save was loaded or written. ModsConfig and original game files were not edited. No GitHub or Workshop publication occurred in this diagnostic sequence.


## Startup isolation diagnostic (2026-11-29)

- Branch: `diagnostic/isolate-startup-patches`; status: test pending. Version remains 1.3.3; no new release/tag.
- crash-20261129-153648.txt confirms Vulkan device loss with the correct 1.3.3 DLL from Mods. Toolbar textures had not been requested; deferred loading alone is insufficient.
- PreviewStartupDiagnostic.txt beside the 1.7 DLL selects none/toolbar/panel/all. No file means normal behavior (all). Invalid/unreadable mode disables patches and logs the reason.
- Build and consistency check passed with zero warnings/errors. Diagnostic installed in Mods after automatic backup; DLL hash verified and local mode file verified as none. No runtime success is claimed yet.
- Current test is none: mod, assemblies and assets remain present, but bootstrap returns before compatibility lookup and Harmony patch installation. Other startup-attributed classes remain loaded, so this isolates patches, not every consequence of loading the mod.
- Run the same four-mod list several times, waiting at the menu. Preview and its toolbar control are intentionally inactive. Check the log for isolation-r1, mode=none and zero Harmony patches. A successful run is not sufficient by itself because previous crashes were intermittent.
- Existing 1.3.3 validation above/below is historical and superseded by the crash recurrence. No diagnostic publication to GitHub or Workshop.


## 1.3.3

- Primary Workshop preview updated from 1.6 to 1.7 on 2026-11-29. Verified 1280x720 and 868998 bytes; all pixel changes are confined to the last version digit. About/Preview.png and docs/images/workshop-main.png match exactly.

Status: validated locally after `r1`; milestone closed for publication.

- Maintainer repeated the requested test sequence without crashing on 2026-11-29.
- Latest two logs identify the local deferred-loading DLL and no device-loss crash. Latest log also confirms first gear-tab draw followed by clean shutdown.
- Rebuild to 1.3.3.0 changes release metadata and startup log wording only after the validated deferred-loading implementation.
- Final Release build passed with zero warnings/errors; publication-ready consistency and ZIP validation passed for 1.3.3. Compiled 1.7 version is 1.3.3.0, with no toolbar ContentFinder lookup in the static initializer. ZIP size: 937777 bytes. The 1.6 DLL hash remains unchanged. The original 1.3.2 crash recurrence remains documented below; its successful tests were insufficient to establish a durable fix.


## Reopened startup crash investigation (2026-11-29)

- Status: release 1.3.2 fix was insufficient; deferred-texture candidate passed repeated maintainer tests on 2026-11-29.
- New crash: crash-20261129-151821.txt. Same Vulkan device-loss error. Report confirms the actual Workshop 1.7 DLL is 1.3.2.0; the startup-attribute warnings are absent.
- Earlier successful tests remain historical evidence; they do not establish the crash is resolved.
- Candidate defers all toolbar ContentFinder calls to first gear-tab GUI draw; no texture lookup remains in static field initialization. Startup logs include the exact assembly path and diagnostic marker.
- Diagnostic build and consistency check passed (zero warnings/errors). Binary inspection confirms no ContentFinder lookup in toolbar static initialization. Diagnostic package is in dist/diagnostics; the Workshop copy was backed up and updated locally using deploy-startup-test.ps1, with hashes verified. No Steam upload or Git publication performed.
- Maintainer reports repeated tests without crashing. Latest two logs confirm defer-textures-r1 loaded from the local Mods folder, not the published DLL. Latest log records toolbar texture loading at first gear-tab draw (15:26:07), then clean closure (15:27:55); neither log contains VK_ERROR_DEVICE_LOST or a crash marker. This supports the deferred-loading fix without establishing the precise Vulkan driver failure mechanism. No new release, commit or tag has been created.


## 1.3.2

Status: validated locally after `r1`; milestone closed for publication.

- Maintainer confirmed several successful startups and all preview features on 2026-11-29: visibility, rotation, zoom, outfit/headgear and vanilla-view switching.
- Reviewed Player.log shows successful initialization and clean shutdown with no texture-startup warning or device-loss crash.
- Release rebuild targets 1.3.2.0 on RimWorld 1.7; the 1.6 binary is retained unchanged. No new gameplay code is introduced after the validated candidate.
- Final Release build passed with zero warnings/errors. Publication-ready check passed for 1.3.2. ZIP validated with nine runtime files matching source by SHA-256.
- Compiled 1.7 assembly reports version 1.3.2.0; both texture-owning classes carry the startup attribute. Historical 1.6 DLL hash is unchanged.
- About/Preview.png is 913949 bytes, below the enforced 1,000,000-byte budget (Steamworks preview requirements reviewed on 2026-11-29).
- After Git publication, stage the clean runtime package in Mods and verify every deployed file against the ZIP. Steam upload remains manual.


## Startup crash correction candidate (2026-11-29)

- User reports startup crashes only with the add-on present in a four-mod minimal list.
- Reviewed crash-20261129-141101.txt and matching Logs/Player.log: VK_ERROR_DEVICE_LOST in Vulkan presentation, not a managed exception in the add-on. Texture startup warnings name both preview patch classes.
- Add StaticConstructorOnStartup to those classes; build a dedicated 1.7 net10.0 assembly. Maintainer confirmed multiple successful launches after the fix on 2026-11-29. The precise graphics-driver failure mechanism is not proven.
- Build succeeded on 1.7 references with zero warnings/errors; consistency and package validation passed. Inspected compiled metadata: both patch classes carry Verse.StaticConstructorOnStartup; 1.7 references UnityStubs and Harmony 3.
- Candidate deployed to Workshop folder 3777164660 with verified hashes and backup dist/startup-backup-20261129-141859-003.zip. Deployment command: tools/deploy-startup-test.ps1 -RepositoryRoot . -TargetModDirectory <installed mod folder>. Workshop publishing was not performed.
- Latest Player.log on 2026-11-29 contains successful add-on bootstrap at 14:22:44 and clean log closure at 14:22:47; no VK_ERROR_DEVICE_LOST, crash marker or missing texture-startup attribute warning was found. Maintainer subsequently confirmed all mod functionality passed: preview, rotation, zoom, clothing/headgear and vanilla-view switching. Startup and functional regression are validated by the maintainer on 2026-11-29.
- Required test: several consecutive startups with Harmony/Core/Nice Inventory Tab/Preview, then load a test save and check preview, zoom, rotation, clothing/headgear and vanilla-view switching. Confirm no texture-startup warning remains.


## 1.3.1

Status: validated locally; compatibility metadata release closed for publication.

Maintainer confirmed the latest update tests OK and authorized publication on 2026-10-14. This release retains the validated DLL from 1.3.0 without recompilation. Source project target version is 1.3.1.0; packaged assembly remains 1.3.0.0 by design. RimWorld 1.6 compilation references are no longer installed. No gameplay code changes or Steam upload are claimed.

### Final release checks

- Publication-ready consistency check passed for 1.3.1.
- package-mod.cmd -SkipBuild passed ZIP validation. Packaged DLL, About.xml, LoadFolders.xml and PublishedFileId.txt match the repository by SHA-256; the shipped DLL remains identical to the tested 1.3.0 binary.

### Compatibility metadata evidence (2026-10-14)

- Maintainer reports existing mod works on RimWorld 1.7 unstable; agent has not independently rerun the game.
- Local installation: 1.7.4977 rev1248.
- Check declared versions and both LoadFolders mappings; package with -SkipBuild to preserve the validated shared DLL.
- Consistency check and package with -SkipBuild passed. Repository and packaged DLL SHA-256 unchanged: 2C157665C060F87C99E5FC4EF3F919F249C29DA8A8914863E9D7FF67BCF06931.
- Local standalone staging directory is absent; no new local copy was installed.
- Verify supported versions and 1.7 Workshop tag when uploading the package to the existing item.

## 1.3.0

Status: validated locally after `r3`; milestone closed for publication.

Maintainer confirmed r3 tests OK on 2026-10-04. In-game acceptance is user-reported; the agent did not independently rerun the game or inspect Player.log. Historical r1/r2 evidence below records superseded behavior. No Steam upload is claimed. Final publication-ready check, Release rebuild and package build passed with zero warnings/errors. The final ZIP contains eight runtime files (930763 bytes) and Workshop ID 3777164660.

- r3 consistency and Release build passed without warnings/errors. Compiled-state tests passed repeated outfit off/on with both headgear preferences and helmet restore-all from either preference.
- r3 package installed locally; eight files match the archive by SHA-256. Workshop ID preserved. Prior copy backed up as local-backup-1.3.0-r2-20261004-234354.zip.

### r3 change

Remember the headgear preference while clothing is hidden. Test clothing off/on with headgear initially visible and initially hidden; restore the original choice in both cases. Clicking helmet while the entire outfit is hidden explicitly enables both, regardless of the remembered preference. Earlier evidence below describes previous revisions.

### r2 evidence

- Consistency check and Release build passed with zero warnings/errors.
- Executed the compiled PreviewState transitions: defaults, hide outfit, restore via helmet, hide helmet, hide/show clothes without helmet, restore helmet. All expected states passed.
- Package 1.3.0-r2 generated and staged; all eight installed files match the archive by SHA-256. Workshop ID 3777164660 preserved.
- Previous installed copy backed up as local-backup-1.3.0-r1-20261004-233343.zip.


The maintainer accepted r1 overall but reported that hiding clothing also hid headgear and the helmet button then had no visible effect. Inspection confirmed PawnRenderNodeWorker_Apparel_Head requires both Clothes and Headgear flags. The maintainer selected linked controls on 2026-10-04: showing headgear after hiding clothing restores the entire outfit. The r1 evidence below predates this correction.

### Automated evidence (2026-10-04)

- Installed RimWorld 1.6 API confirms separate renderClothes and renderHeadgear arguments; PortraitParams forwards both separately to PawnCacheRenderer.
- Consistency check, Release build and package build passed with zero warnings/errors.
- Archive: dist/NiceInventoryTab-AddOn-Preview-1.3.0-r1.zip (930696 bytes, eight runtime files).
- Installed into D:\SteamLibrary\steamapps\common\RimWorld\Mods\NiceInventoryTab-AddOn-Preview; all eight files match the archive by SHA-256.
- Previous installed copy backed up in dist/local-backup-1.2.0-20261004-231341.zip.
- Workshop ID 3777164660 preserved. No final commit, merge, tag or Steam upload; in-game results remain pending.

### Required in-game acceptance

1. Hide clothing: both controls deactivate and the entire outfit disappears. Click helmet: both activate and the entire outfit returns. Hide clothing again, then click shirt: both return. Hide only headgear, then hide/show clothing: headgear stays hidden. Repeat several times and verify highlights match the rendered state.
2. Confirm actual equipment and map appearance stay unchanged; highlights and French/English tooltips describe the state and next action.
3. Rotate, zoom, switch pawn/corpse, close/reopen the tab and switch to vanilla view/back; both choices should survive during the session.
4. Check a pawn without clothing and an animal, tooltips and toolbar spacing, and absence of new rendering errors.

Preferences reset to visible on a new session. No save migration or persistent apparel changes are introduced. Custom portrait renderer compatibility remains unverified.

## 1.2.0

Status: validated locally after `r1`; milestone closed for publication.

### Automated evidence (2026-10-04)

- Verified the installed RimWorld 1.6 PortraitsCache.Get renderHeadgear argument and its participation in portrait cache equality.
- Project consistency and publication-ready checks passed for 1.2.0; final Release rebuild and package build passed with zero warnings and zero errors. Final archive: dist/NiceInventoryTab-AddOn-Preview-1.2.0.zip (930400 bytes, eight runtime files, Workshop ID verified).
- Clean archive: dist/NiceInventoryTab-AddOn-Preview-1.2.0-r1.zip (930400 bytes, eight runtime files).
- Staged into D:\SteamLibrary\steamapps\common\RimWorld\Mods\NiceInventoryTab-AddOn-Preview; all eight files match the archive by SHA-256.
- Previous local copy backed up in dist/local-backup-1.1.1-20261004-225930.zip.
- Workshop ID 3777164660 is preserved in the repository, package and installed copy.
- Maintainer confirmed the in-game tests OK on 2026-10-04. Acceptance is user-reported; the agent did not independently run the game or inspect Player.log. No Steam upload is claimed. Final publication-ready check, Release rebuild and package build passed with zero warnings/errors. The final ZIP contains eight runtime files (930763 bytes) and Workshop ID 3777164660.

### In-game acceptance coverage

The icon is highlighted when headgear is visible. The preference lasts for the current session and defaults to visible after restart.

- Test a pawn with a helmet, a pawn with a hat and a pawn without headgear.
- Toggle headgear off/on: only the preview changes; worn items and map appearance stay unchanged.
- Check all four rotations, zoom limits and selection of another pawn or corpse.
- Check a non-human pawn and confirm safe behavior when headgear is inapplicable.
- Switch to vanilla view and back, close/reopen the inventory and hide/show the preview; headgear preference should survive within the session.
- Check immediate portrait refresh, English/French tooltips and control spacing.
- Recheck the 1.1.1 vanilla-view width regression and absence of new rendering/Harmony errors.
- Run consistency, Release build and clean-package validation after the candidate is implemented; preserve Workshop ID 3777164660.

## 1.1.1

Status: validated locally after `r1`; milestone closed for publication.

### Evidence recorded on 2026-10-04

- Maintainer explicitly confirmed version 1.1.1 validated in game. The checklist below documents the acceptance scope; individual steps and Player.log were not independently rerun by the agent.
- Standard consistency check and publication-ready check passed; Release build passed with zero warnings and zero errors.
- package-mod.cmd passed its build and ZIP layout validation (929947 bytes, eight runtime files). The packaged Workshop ID is 3777164660; About/PublishedFileId.txt has no Git diff.
- Windows PowerShell initially could not resolve Get-FileHash because of the inherited module search path. Retrying with the standard Windows module path succeeded; no repository script change was needed.

### Automated and build validation

1. Run `tools/check-project-consistency.cmd -ExpectedVersion 1.1.1`.
2. Confirm `About/About.xml` and the project versions resolve to `1.1.1` / `1.1.1.0`.
3. Run `build.cmd` and confirm a successful Release build.
4. Run `package-mod.cmd` and confirm `dist/NiceInventoryTab-AddOn-Preview-1.1.1.zip` is created.
5. Confirm `About/PublishedFileId.txt` remains unchanged as `3777164660`.

### Vanilla-view regression test

6. Start RimWorld with Harmony, Nice Inventory Tab and the add-on enabled.
7. Select a pawn and open Nice Inventory Tab with the preview visible.
8. Use Nice Inventory Tab's own button to switch to RimWorld's vanilla gear view.
9. Confirm the preview disappears immediately with its reserved right-side width.
10. Confirm the vanilla gear view itself remains fully usable and is not covered by the add-on.
11. Switch back to Nice Inventory Tab and confirm the preview returns because the player's preview toggle was still enabled.
12. Change zoom and orientation, switch to vanilla and back, then confirm both states are preserved.
13. Hide the preview manually with the add-on toggle, switch to vanilla and back, and confirm the preview stays hidden.
14. Re-enable the preview and repeat the Nice/vanilla switch several times.
15. Confirm the tab width remains stable and never grows cumulatively.
16. Close and reopen the gear tab and confirm normal preview behavior remains unchanged.
17. Confirm no new red error or compatibility error appears in `Player.log`.

### Existing behavior regression

18. Preview still follows the selected pawn or corpse in Nice Inventory view.
19. Minus and plus still control zoom between 25% and 200%.
20. Left and right arrows still rotate through all four orientations.
21. Closing the inventory tab still removes the preview immediately.
22. The Equipment-to-preview spacing and close-button clearance remain unchanged.

### Known limitations

- The standard portrait renderer may omit the equipped weapon.
- Preview visibility, orientation and zoom are not persisted beyond the current session.
- Alternative portrait renderers have not received dedicated compatibility adaptations.
