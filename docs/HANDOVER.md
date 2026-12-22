# Handover

- BCI-M1-001 targets the installed 42.21 client and Project Cook 1.4.7. The owner will transfer the server ZIP and run the in-game checks.
- The empty metal bucket is a vanilla 10 L item. Stock soup/stew recipes require at least 90% water and create food items with no fluid component. This test build treats eligible fills as a single rated batch and rounds the cooking pot's two- and four-serving yields to 13 and 27.
- Either serving recipe accepts empty regular `Base.Bowl` and fired pottery `Base.ClayBowl` together in one counted ingredient. Both produce the regular vanilla served bowl items. The game divides the source meal across the selected 13 or 27 servings in one craft.
- The [canonical GitHub repository](https://github.com/xboxnuker-rgb/Bucket-Cook_It) was empty at setup. Source lives on `main`. Test ZIPs stay local.
- The Projects Hub has one local source-project row. The GitHub activity snapshot on 22 December 2026 was zero open issues and zero open pull requests. The Hub change is local.
- Version 0.1.2 includes the client thank-you and is packaged as two Build 42.21 ZIPs under `dist/`. This PC remains on 0.1.1 for the current bowl test. The earlier ZIPs remain available for rollback.
- Next, the owner finishes the current 0.1.1 mixed-bowl test. When ready for the next test, transfer 0.1.2 to the test server and clients and check the local log with [the test checklist](../distribution/TEST-CHECKLIST.txt).

## Verification on 22 December 2026

- **BCI-M1-001 offline game API check — Retry 11** passed. Used `javac -d dist/verify dist/verify/BucketChecks.java` to compile the standalone probe, then ran the probe from the installed game directory using its bundled OpenJDK 25 with `projectzomboid.jar` on the classpath. Earlier attempts exercised harness setup, the game classpath and Kahlua exposure, then caught an inverted seasoning eligibility check. The final probe used synthetic ingredient data with the installed game's objects and Lua engine. It checked the bucket cap, seasoning scaling, idempotence, cooked-only seasoning, unmodified pot, water and result, serving-menu syntax and native script parsing for both serving recipes.
- `pwsh -NoProfile -File tools/Build-TestPackages.ps1` passed. Checked the six mod file hashes and version-folder layout in each ZIP, the separate install guides and test checklist, and the six installed client file hashes. The default profile readback showed exactly one new mod ID and no other content changes.
- Game launch, client/server connection, the full Project Cook window flow, and actual oven, campfire and serving behaviour remain for owner testing.

## Owner test in progress

- The owner reached the cooking step on the multiplayer test and reported a prepared bucket at about 19 encumbrance. Cooking and serving results are pending.
- The installed 42.21 tile definitions list standard campfires at 10, standard and antique ovens at 15, and house fireplaces and large industrial ovens at 20. Test the current bucket in an empty 20-capacity cooker. Also test whether a heavily loaded batch fits the standard oven and campfire promised by the mod.
- The owner reached serving on 0.1.0 and reported that fired pottery bowls did not count. They confirmed they want regular and fired clay bowls to count together. Both native serving recipes now use one counted input with the same two bowl types as vanilla `Make2Bowls` and `Make4Bowls`, plus the empty-container check.

## BCI-M1-002 verification

- Re-ran the offline probe with the installed 42.21 game JAR and bundled Java 25 after compiling `dist/verify/BucketChecks.java`. It passed bowl input checks for both types on both recipes, plus output counts, empty-bucket return, cooking flags and the existing Lua checks.
- `pwsh -NoProfile -File tools/Build-TestPackages.ps1` passed. All six source mod files matched both 0.1.1 archives and the updated local install. The server and friends still need 0.1.1. Mixed-bowl crafting in multiplayer remains for the owner test.

## BCI-M1-003 verification

- The offline Kahlua probe used the installed Build 42.21 game JAR and bundled Java 25. One message was logged across repeated callbacks on the client, the server call printed nothing, and the text contained the correct mod name and GitHub support link. The bowl regression checks still passed.
- `pwsh -NoProfile -File tools/Build-TestPackages.ps1` passed. Both archives contained the seven source mod files, a matching install guide, and the checklist. Their checksums are in `dist/SHA256SUMS.txt`.
- Compared installed client and Morning Call Workshop staging files before and after packaging. Their hashes matched. Live 0.1.2 log and multiplayer checks remain for the owner test.
- **BCI-M1-003 source commit — Retry 1** uses the existing Morning Call repository's GSVS commit identity for this command. The first commit stopped because this checkout had no configured author.
