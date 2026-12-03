# Jukahama Suite - Quest Log

**Your quests grouped by zone, with a map of where each one takes you.**

Quest Log replaces Blizzard's quest log with one window: your quest list on the left, and on the
right a map of the chosen quest's location above its full text on parchment.

*Requires [Jukahama Suite - Core](https://www.curseforge.com/wow/addons/jukahama-suite-core).*

## Features

- **Grouped by zone.** Quests sit under their zone (Mulgore, Thousand Needles, Orgrimmar...) and
  class quests under your class. Zones start folded, except the one you are in; click a zone to
  open or fold it.
- **At a glance:** each quest shows its level, its name, whether it is complete, and what to do
  next, such as *Ready for turn-in* or *3/5 Gloomrise Toxin Sample*.
- **Quest count** (for example *Quests: 21/40*) always in view.
- **Search box** finds a quest by name as you type.
- **Location card** (with Jukahama Suite - Map installed): a piece of the Jukahama map centred on
  where the quest sends you, with its objectives marked and the place name above it (*Skywatcher
  Plateau, Mulgore*). Click it to open the full map there.
- **Beside the map** (with Jukahama Suite - Map installed): the map's quest button, or your quest
  log key while the map is open, opens the quest log on a book page docked beside the map, the
  list and a quest's details turning like pages. Open the map while the quest log window is open,
  and the log moves beside it.
- **Quest details** on parchment: objectives and their progress, description, and rewards (items
  to choose from, items you also receive, and experience).
- Opens with your usual quest log key.

## Works well with

- **Jukahama Suite - Map** (optional): needed for the location card and the quest log beside the
  map.
- **Questie** (optional): the location card marks Questie's objectives, and finds quests the game
  gives no location for.

## Removing it

Remove the folder and Blizzard's quest log comes back unchanged.

## Source code

This addon is open source on GitHub: [Jk-Hamly/Jukahama-Suite-Quest-Log](https://github.com/Jk-Hamly/Jukahama-Suite-Quest-Log), one of the Jukahama Suite's repositories (one per addon). Its code is under the MIT License, so you are free to use, change and share it; the game data and art it ships keep their own licences (see its LICENSE.txt).

## Credits

The suite's data and art come from these sources, with thanks. Their licences travel with the
data that uses them.

- **Blizzard Entertainment**: World of Warcraft: Forever's art, interface templates and client
  data, which every window and the map's images are made from. World of Warcraft is a trademark of
  Blizzard Entertainment, Inc.; this suite is not affiliated with or endorsed by Blizzard.
- **MapGen**: the world and dungeon map images and zone data, rendered from the game client's
  files.
- **AI-generated art**: the Alliance and Horde wax seals on the work order page, made for the
  suite (not covered by the code's MIT License).
- **[forever-db](https://github.com/foreverfraddons/forever-db)** (GPL-3.0): WoW Forever's
  townsfolk, vendors and their stock, mailboxes, dungeon entrances, and the boats and zeppelins
  with their routes.
- **Data from [ForeverDB.net](https://foreverdb.net)** (GPL-3.0): the Warband Journal's dungeon
  and raid bosses and what each drops, with drop chances from players' kills in WoW Forever
  (Classic's from cMaNGOS classic-db where Forever has none).
- **[cMaNGOS classic-db](https://github.com/cmangos/classic-db)** (GPL-3.0): what each NPC does,
  vendors' stock, dungeons' levels, where instance entrances lead and where bosses stand.
- **WoW Forever and WoW Classic client tables** (from [wago.tools](https://wago.tools);
  Blizzard Entertainment's game data): where each instance portal stands, so every door of an
  instance has its own entrance, every recipe a work order can ask for, with its materials, and
  the flight masters the map finds the player from inside instances.
- **[Dungeon Journal](https://www.curseforge.com/wow/addons/dungeonjournal)** by Exehn: the idea of
  finding the player inside instances from the game's navigation distances to flight masters.
  The map's way of doing it is written anew, with none of its code.

Through forever-db:

- [QuestieDB (WoW Forever)](https://github.com/Questie/QuestieDB) (GPL-3.0)
- [VMaNGOS world database](https://github.com/vmangos/core) (GPL-2.0-or-later)
- [pfQuest database](https://github.com/shagu/pfQuest) (MIT)
- [AllTheThings (WoW Forever database)](https://github.com/ATTWoWAddon/AllTheThings) (MIT)
- WoW Forever client tables ([wago.tools](https://wago.tools), via AllTheThings): Blizzard
  Entertainment's game data
- [LegacyForever](https://github.com/cjber/legacy-forever) (GPL-3.0-or-later)
- [Shortest Path Forever](https://github.com/cjber/shortest-path-forever) (GPL-3.0-or-later)
- [Drop Tables](https://github.com/valcheffnet/DropTables) (CC BY-SA 4.0), with Blackthornes
  Farmer (MIT), EG Link (CC BY 4.0) and Everloot (CC BY-SA 4.0) data
- WoW Forever client terrain ([wago.tools](https://wago.tools)), zone borders after OpenMap's
  method (MIT)
