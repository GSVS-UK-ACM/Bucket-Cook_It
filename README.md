# Bucket - Cook It

Cooks soup and stew in the standard metal bucket. A cooked batch makes 13 full bowls or 27 smaller bowls. Both choices split the same meal and return one empty bucket.

[Download version 0.1.6 on Nexus Mods](https://www.nexusmods.com/projectzomboid/mods/545?tab=files) · [Client and dedicated-server install guide](distribution/nexus-0.1.6/INSTALL.txt)

<img src="src/BucketCookIt/42/poster.png" alt="Illustration of a steaming bucket of stew over a campfire, with bowls beside it" width="360">

## Cooking and serving

Version 0.1.6 targets Project Zomboid Build 42.21 and works with the vanilla right-click cooking menu. Project Cook 1.4.7 with NeatUI Framework is optional if you prefer its Base Cooking window.

Start with a metal bucket at least 90% full of water. Each eligible fill makes one rated bucket batch. The batch accepts up to 40 ordinary ingredient additions with stock recipes. Meat and vegetables use their usual amounts per addition, so add several portions to make a richer batch. Seasonings that can be added directly use up to about 6⅔ times the usual amount per addition, subject to the game's cooking rules and the available seasoning.

Cook in a heat source with enough container capacity. A heavily loaded bucket may need a fireplace or a larger oven. Right-click the cooked bucket and choose a serving recipe. Bring 13 or 27 empty bowls for the selected option. You can mix regular bowls and fired clay bowls. Both choices produce the regular vanilla served soup or stew bowls.

Each serving weighs its share of the meal plus the empty bowl. For a cooked bucket weighing 19, expect about 1.88 per full bowl or 1.17 per smaller bowl.

The mod shows a short light-blue thank-you with the GitHub support link in each player's multiplayer chat box. It also writes the line to `console.txt` in multiplayer and solo games.

## In-game screenshots

The same venison, vegetable and beans stew shown in Project Cook and in the vanilla inventory.

![Project Cook's Base Cooking screen showing the bucket stew with 22 of 40 ingredient additions used](docs/screenshots/bucket-stew-project-cook.png)

![Vanilla inventory tooltip showing the bucket stew's ingredients, seasonings and cooking time](docs/screenshots/bucket-stew-inventory.png)

## Building test packages

Build the separate test ZIPs with `pwsh -File tools/Build-TestPackages.ps1`. Pass `-MorningCallRoot <checkout>` with the Morning Call source to include both mods in each ZIP. See the [client instructions](distribution/CLIENT-INSTALL.txt), [server instructions](distribution/SERVER-INSTALL.txt), and [test checklist](distribution/TEST-CHECKLIST.txt).

## Support

If you'd like to help GSVS UK ACM make and maintain mods, you can [buy us a coffee on Patreon](https://www.patreon.com/cw/GSVS_UK_ACM/shop) or [report an issue on GitHub](https://github.com/GSVS-UK-ACM/Bucket-Cook_It/issues).
