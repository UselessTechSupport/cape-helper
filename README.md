# JACA: Just Another Cape Assistant

A RuneScape 3 plugin that tracks and guides the Quest, Master Quest (MQC), Completionist and Trimmed Completionist capes.
Your progress is read from the game client. Settings, pins, hand ticks and reports are saved on this computer, and the plugin sends nothing anywhere.

It was called Cape Helper up to version 0.13.0. Thanks to Fafnir for the name suggestion.

## Screenshots

**Claimable**: finished work that only needs a talk, hand-in or claim

<img src="docs/claimable.png" width="705" alt="The JACA window on the Master Quest cape, listing 21 claimable achievements">

**Up next**: what you can work on now, nearest to finished first

<img src="docs/up-next.png" width="707" alt="The JACA window on the Completionist cape, listing the achievements nearest to finished">

**Compact**: only the open achievement, with its guide and how far the step is

<img src="docs/compact.png" width="390" alt="The compact JACA window showing the guide for Deep and Bloody Experience">

## What it does

**Lists**

- **Up next**: single achievements whose requirements you meet, nearest to finished first; area tasks are left out unless you turn them on in *Options*
- **Claimable** (marked `[claim]`): the work is done and only a talk, hand-in or claim is left, or a reward earned along the way is waiting
- **To do / Locked / Done**: the cape's own list; *Show parts* opens an achievement that is made of others. *Locked* starts with what is nearest to unlocked
- **Type**: click it to go through quests and lore, activities, skills, combat and exploration
- **Search**: names, and the tags `[guide]`, `[claim]` and `[pin]`
- A list shows at most 110 rows; search to narrow it

**One achievement**

- What is needed first, then the guide if there is one, then the parts still left with their live counts
- Most needed quests and achievements open with a click; *Back* returns
- **Pin** keeps it at the top of every list
- **Compact** hides the list and keeps only the open achievement

**Guides** (marked `[guide]`)

- 638 guides with 2,536 steps. About two thirds of the steps tick themselves; for the rest there is *Step done*
- *Show arrow* points at the current step and says how far it is; 825 steps have a known place
- A step with several parts names the ones left
- *Undo step* takes back the last step ticked by hand, *Reset steps* all of that guide's
- *Report step* notes a step that is wrong and where you stood; *Options* prints the list to the console
- The guides are written from the RuneScape Wiki, and most have not been checked in game yet
- Full quests, skill levels, Archaeology qualification parts and area tasks have no guide, only the live checklist

**Options**: area tasks in Up next, the message when something becomes claimable, following the Adventure Guide, reported steps

**In the Adventure Guide**: select one of the four capes under Journey, Gielinor Complete, and JACA opens on it; *Options* turns that off

## Installing

JACA runs in the RuneScape beta client and needs PrettyUI (mod.io id 6398181).

1. Put this folder in the client's `dev_plugins` folder (`C:\ProgramData\Jagex\RuneScape-BETA\dev_plugins`) as `JACA`, next to PrettyUI in a folder named `prettyui`. Another folder works too, once `plugins_setpath` points at it.
2. Refresh the plugin list with `prf` in the developer console, or restart the client, and enable JACA.
3. After changing a file, reload with `prl JACA`. After a change to `plugin.json`, run `prf` first.

## Layout

| File | Job |
| --- | --- |
| `main.lua` | starts everything, and runs the scan and the redraws |
| `src/data/achievements.lua` | generated: requirements of every achievement under the four capes |
| `src/state.lua` | done, ready or locked, and why |
| `src/scanner.lua` | keeps all statuses current, 40 a tick |
| `src/claims.lua` | which guides end in a claim, and whether only that is left |
| `src/saved.lua` | options, pins and reported steps |
| `src/where.lua` | how far a step is, and which way |
| `src/ticks.lua` | steps ticked by hand, remembered by how their text starts |
| `src/guides.lua` | the step format, which step is current, a few of the Comp guides, and the list of guide files |
| `src/data/guides_comp.lua`, `guides_comp_rest.lua` | Comp cape; the second has Kili's Knowledge, Ancient Invention, the fort, clues, music and talents |
| `src/data/guides_trim.lua` | Trimmed comp cape |
| `src/data/guides_arch.lua`, `guides_salty_sandy.lua`, `guides_farm.lua`, `guides_sets.lua`, `guides_reaper.lua` | the parts of the Trim sets: Archaeology masteries; the Arc and Menaphos; farm breeding logs; the Heart, Kili, Otto and War's Retreat; the 58 Reaper Crew bosses |
| `src/data/guides_quest_a.lua`, `guides_quest_e.lua`, `guides_quest_l.lua`, `guides_quest_s.lua`, `guides_varrock.lua` | Master Quest cape: A to D, E to K, L to R, S to Z, and New Varrock |
| `src/data/guide_forms.lua` | builds steps that tick themselves from an achievement's own checks; use it for new guides |
| `src/data/places.lua` | where the people and places some steps name are; one line a step |
| `src/journey.lua` | reads which cape is selected in the Adventure Guide's Journey; read-only |
| `src/view.lua` | what the window says |
| `src/window.lua`, `src/arrow.lua` | drawing |

## Working on it

    python3 tools/build_data.py [path/to/rs3-cache.db]   # after a game update, from a freshly rebuilt RS3CacheMCP database
    lua tests/run.lua                                    # logic, Lua 5.4
    lua tests/window.lua                                 # the window on the real prettyui, needs ../prettyui

Run these from the plugin's folder. Without a path, `build_data.py` looks for `../../RS3CacheMCP/data/rs3-cache.db`.

For release, `plugin.json` needs a `contactEmailAddress`, and prettyui's mod.io id (6398181) in place of the folder name.
