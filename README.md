![Polymagus, a wizard subclass for Baldur's Gate 3](cover.png)

# Polymagus

A wizard subclass for Baldur's Gate 3 that collects spells from every class. Built for levels 1-20 and based on The Polymag, a homebrew D&D subclass.

## Install

Quit the game, then:

```
git clone https://github.com/maxsaller/polymagus.git
cd polymagus
make install
```

Start the game, open the mod menu and turn on Polymagus. You only need to do that once.

| Command | What it does |
| --- | --- |
| `make install` | Copies the mod into the game's Mods folder |
| `make update` | Gets the latest version and replaces the old one |
| `make uninstall` | Removes the mod. Turn it off in the mod menu first |
| `make where` | Shows which Mods folder will be used |

The Mods folder is found automatically, for both the native Linux version and Proton, in any Steam library. If you have both, the one you played last is used. To choose the folder yourself:

```
make install BG3_DIR="/path/to/Baldur's Gate 3"
```

On Windows, copy `Polymagus.pak` to `%LOCALAPPDATA%\Larian Studios\Baldur's Gate 3\Mods`.

## What you need

- Mystra's Spells and 5.5e Spells, which add many of the spells you can learn
- UnlockLevelCurve, which the mod lists as a dependency and which lets you go past level 12

All three are in the in-game mod menu. Script Extender is not needed.

## Features

### Level 2: Spell Collector
- Learn spells from any class, up to 2nd level, and cast them with Intelligence. The limit rises to 3rd level at level 6.
- Learn as many spells per level as your proficiency bonus, instead of the usual 2.

### Level 6: Mind for Magic
- Once per long rest, cast two leveled spells with a single action. Both still use spell slots. Click Mind for Magic on your turn in combat, then cast.
- Pick 2 cantrips from any spell list.

### Level 10: Spell Collector Improved
- Learn non-wizard spells up to 4th level.
- Pick two 1st-level spells from any list. They are always prepared and free to cast.

### Level 14: Spell Collector Perfected
- Learn non-wizard spells up to 6th level.
- Pick 2 more cantrips from any spell list.

### Level 18: Spell Savant
- You no longer prepare spells.

### Level 20: Mind for Magic Perfected
- Mind for Magic comes back on a short rest.
- Pick one 2nd-level wizard spell. It is always prepared and free to cast.

## Good to know

- The mod menu shows no picture or description for mods installed this way. The subclass itself has all its art and text.
- From level 18, your spells show up under the Common tab.
- Respec your wizard at Withers if you add the mod to an existing save.

## Credits

Credit to CALAMITY PUNK PUBLISHING for collaboration on the subclass.

## License

Copyright (c) 2026 Max Saller

- **The mod, its text and its art:** [CC BY-NC-SA 4.0](LICENSE). You can share and adapt them if you give credit, don't use them commercially, and share your version under the same license.
- **The install scripts** (`install.sh` and `Makefile`): [MIT](LICENSE-MIT).

These licenses cover only original work in this repository. Baldur's Gate 3 belongs to Larian Studios, and Dungeons & Dragons to Wizards of the Coast.

Polymagus is unofficial Fan Content permitted under the [Fan Content Policy](https://company.wizards.com/en/legal/fancontentpolicy). Not approved/endorsed by Wizards. Portions of the materials used are property of Wizards of the Coast. ©Wizards of the Coast LLC.
