# Handover

- BCI-M1-001 targets the installed 42.21 client and Project Cook 1.4.7. The owner will transfer the server ZIP and run the in-game checks.
- The empty metal bucket is a vanilla 10 L item. Stock soup/stew recipes require at least 90% water and create food items with no fluid component. This test build treats eligible fills as a single rated batch and rounds the cooking pot's two- and four-serving yields to 13 and 27.
- Either serving recipe accepts empty regular `Base.Bowl` and fired pottery `Base.ClayBowl` together in one counted ingredient. Both produce the regular vanilla served bowl items. The game divides the source meal across the selected 13 or 27 servings in one craft.
- The [canonical GitHub repository](https://github.com/GSVS-UK-ACM/Bucket-Cook_It) transferred to GSVS UK ACM with the same repository ID and `main` history. The previous personal-account URL redirects to it. The local `origin` uses the organisation URL.
- The Projects Hub has one live row under **Workshop and source projects**. Its snapshot on 22 December 2026 was zero open issues and zero open pull requests. Verified the row on Hub `main` at `95dbdd5`.
- Version 0.1.3 includes the client thank-you and serving weight fix. The paired Build 42.21 client and server ZIPs under `dist/paired/` also include Morning Call 1.0.2. The earlier ZIPs remain available for rollback.
- The owner reported that bowl weights looked right with the 0.1.3 serving fix and that the 0.1.5 paired test looked good before noticing the personal-account URL in chat.
- This PC has Bucket 0.1.6 and Morning Call 1.0.4 installed and enabled. Bucket points its light-blue notice directly to the organisation. Use [the test checklist](../distribution/TEST-CHECKLIST.txt) when switching the server and other clients to the paired build.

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

## BCI-M1-004 weight correction

- The owner got 13 servings in multiplayer. Each bowl was nearly as heavy as the bucket. The engine's native split divided nutrition but copied the batch ingredient list into each bowl. Its weight calculation used the complete list for each serving.
- For the two Bucket serving recipes, complete native handcrafting with adjusted outputs before inventory delivery and synchronization. Clear the copied weight-bearing ingredient list after the native bowl name and nutrition are applied. Each bowl weighs its own empty weight plus an equal share of the contents, excluding the weight of the returned empty bucket. The correction applies to newly served bowls.
- The Coffee Shop link is live in both GitHub main READMEs. GitHub commits are Bucket `1e43c8d` and Morning Call `3d1e17e`. The weight fix is in the local test set.
- `pwsh -NoProfile -File tools/Build-TestPackages.ps1 -MorningCallRoot <checkout>` built both paired ZIPs. Entry hashes for all 21 mod files matched the two source trees in each ZIP. Each archive contains the appropriate install guides and the Bucket test checklist.
- **BCI-M1-004 offline serving check — Retry 1** passed after giving the synthetic food objects a script item required by native nutrition copying. Compiled `dist/verify/BucketChecks.java` with `javac` and ran it from the installed game directory with the bundled Java 25 and Build 42.21 JAR. On a 19-weight fixture, both 13- and 27-bowl routes applied the expected weights before delivery, preserved the engine's split hunger and calories, kept the cooked flag, and returned one unmodified bucket. The probe also passed the unrelated-recipe, mixed-bowl definition and support-message checks. Live multiplayer confirmation is pending.
- The authorised local client upgrade installed Bucket 0.1.3 and Morning Call 1.0.2 while Project Zomboid was closed. Verified 21 installed file hashes against the paired client ZIP and one enabled entry for each mod in the default profile. The previous mod folders and profile are under `dist/local-install-backups/`. The game was left closed for the owner test.

## BCI-M1-005 in-game chat notice

- The owner expected the thank-you in the multiplayer chat box. The installed build only writes to the log. The new build waits for the default local chat tab and inserts one yellow notice into its history. It continues to log once in solo and multiplayer.
- The Build 42.21 Kahlua probe ran both mods through the installed `ISChat.addLineInChat` function with a synthetic chat tab. The notice entered the chat history once for each mod. The server, solo, delayed initialization and timeout checks passed. The offline bowl weight checks passed again.
- **BCI-M1-005 paired ZIP verification — Retry 1** passed after fixing how the fixture enumerated the install guides. Each archive matched all 21 source files and the previous build's bowl-serving code. Both installed versions still match the current bowl-weight test. Verify the new notices in multiplayer after that test.
- The next revision tested both assigned colours through the same Build 42.21 chat probe. Rebuilt the paired ZIPs and verified all 21 files in each. The owner authorised the local upgrade while the game was closed. The installed files matched the client ZIP and both default profile entries were present. The previous install and profile are backed up in `dist/local-install-backups/`. Live chat acceptance is pending.

## BCI-M1-006 organisation transfer

- GitHub confirmed repository ID `1506353830` under `GSVS-UK-ACM/Bucket-Cook_It` and `main` at `1e43c8d` immediately after the transfer. The old URL resolved to the new repository with HTTP 200. Updated the local remote and the 0.1.6 support message, README and install guides.
- Checked GitHub on 22 December 2026. The transferred repo had zero open issues, zero open pull requests and zero releases. **Projects Hub publish — Retry 1** pushed a README-only commit after the initial author address was rejected by GitHub's email privacy protection. The commit used the existing GSVS GitHub no-reply identity. Verified a single live row at `95dbdd5`. The separate Hub checkout's unrelated README edits stayed local.
- Re-ran the offline Kahlua probe for the new support URL, serving recipes and both chat colours. Both role-specific archives passed verification for all 21 files and their install guides. The ZIPs remain local test packages.
- **Bucket local install — Retry 1** found the renamed 0.1.6 client ZIP by its previously verified SHA-256. It updated the two changed Bucket files, confirmed all 21 installed mod files matched the archive, and confirmed both default profile entries. The game was closed. The earlier Bucket install and the existing profile were backed up under `dist/local-install-backups/`.
