# Bucket - Cook It

Cooks soup and stew in the standard metal bucket. A cooked batch makes 13 full bowls or 27 smaller bowls. Both choices split the same meal and return one empty bucket.

## Test build 0.1.6

Target game version is Project Zomboid Build 42.21. Use Project Cook 1.4.7 with its NeatUI Framework dependency to test ingredient additions through Base Cooking. The mod also uses the vanilla right-click cooking menu.

Start with a metal bucket at least 90% full of water. Each eligible fill makes one rated bucket batch. The batch accepts up to 40 ordinary ingredient additions with stock recipes. Meat and vegetables use their usual amounts per addition, so add several portions to make a richer batch. Seasonings that can be added directly use up to about 6⅔ times the usual amount per addition, subject to the game's cooking rules and the available seasoning.

Cook in an oven or campfire. Right-click the cooked bucket and choose a serving recipe. Bring 13 or 27 empty bowls for the selected option. Regular bowls and fired clay bowls count toward the same total, including mixed stacks. Both produce the regular vanilla served soup or stew bowls.

Each serving weighs its share of the meal plus the empty bowl. For a cooked bucket weighing 19, expect about 1.88 per full bowl or 1.17 per smaller bowl.

Build the two install ZIPs with `pwsh -File tools/Build-TestPackages.ps1`. Pass `-MorningCallRoot <checkout>` with the Morning Call test source to include both mods in each ZIP. See the [client instructions](distribution/CLIENT-INSTALL.txt), [server instructions](distribution/SERVER-INSTALL.txt), and [test checklist](distribution/TEST-CHECKLIST.txt).

The test build shows a short light-blue thank-you with the GitHub support link in each player's multiplayer chat box. It also writes the line to `console.txt` in multiplayer and solo games.

## Support

If you'd like to help GSVS UK ACM make and maintain mods, you can [buy us a coffee on Patreon](https://www.patreon.com/cw/GSVS_UK_ACM/shop) or [report an issue on GitHub](https://github.com/GSVS-UK-ACM/Bucket-Cook_It/issues).
