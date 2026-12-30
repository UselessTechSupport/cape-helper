# JACA

**Just Another Cape Assistant**: a RuneScape 3 plugin that tracks and guides the Quest, Master Quest (MQC), Completionist and Trimmed Completionist capes.

<p align="center">
  <a href="docs/claimable.png"><img src="docs/claimable.png" height="165" alt="Claimable achievements on the Master Quest cape"></a>
  <a href="docs/up-next.png"><img src="docs/up-next.png" height="165" alt="Up next on the Completionist cape"></a>
  <a href="docs/compact.png"><img src="docs/compact.png" height="165" alt="A guide in the compact window"></a>
  <br>
  <sub>Claimable, Up next and Compact. Click one to enlarge it.</sub>
</p>

## Features

- **Know what to do next.** *Up next* lists what you can work on now, nearest to finished first.
- **Never miss a reward.** *Claimable* lists finished work that only needs a talk, hand-in or claim.
- **Follow a guide.** 638 guides, with an arrow and the distance where the place is known.
- **See what is missing.** Every achievement shows what it needs first and what is left, with live counts.
- **Open it from the game.** Select a cape in the Adventure Guide (Journey, Gielinor Complete) and JACA opens on it.

Your progress is read from the game client. Everything JACA saves stays on your computer, and it sends nothing anywhere.

> [!NOTE]
> The guides are written from the RuneScape Wiki, and most have not been checked in game yet. If a step is wrong, use *Report step*.

## Installing

JACA runs in the RuneScape beta client and needs PrettyUI (mod.io id 6398181).

1. Put this folder in `C:\ProgramData\Jagex\RuneScape-BETA\dev_plugins` as `JACA`, next to PrettyUI in a folder named `prettyui`.
2. Run `prf` in the developer console, or restart the client, and enable JACA.

To keep plugins in another folder, point the client at it with `plugins_setpath`.

## Using it

| In the window | What it does |
| --- | --- |
| **To do, Locked, Done** | The cape's own list. *Show parts* opens an achievement made of others; *Locked* starts with what is nearest to unlocked. |
| **Type** | Click to go through quests and lore, activities, skills, combat and exploration. |
| **Search** | Finds names and the tags `[guide]`, `[claim]` and `[pin]`. A list shows at most 110 rows. |
| **Pin** | Keeps an achievement at the top of every list. |
| **Compact** | Hides the list and keeps only the open achievement. |
| **Needed first** | Click a quest or achievement to open it (most can be); *Back* returns. |
| **Show arrow** | Points at the current step. |
| **Step done** | For the steps JACA cannot see, about a third. The rest tick themselves. *Undo step* and *Reset steps* take ticks back. |
| **Report step** | Notes a wrong step and where you stood, on your computer only. *Options* prints the list to the console. |
| **Options** | Area tasks in *Up next* (off at first), the message when something becomes claimable, following the Adventure Guide, and reported steps. |

Full quests, skill levels, Archaeology qualification parts and area tasks have no guide, only the live checklist.

## For developers

After changing a file, reload with `prl JACA`. After a change to `plugin.json`, run `prf` first.

<details>
<summary>Tests, data and release</summary>

```sh
lua tests/run.lua            # logic, Lua 5.4
lua tests/window.lua         # the window on the real prettyui, needs ../prettyui

# after a game update, from a freshly rebuilt RS3CacheMCP database
python3 tools/build_data.py [path/to/rs3-cache.db]
```

Run these from the plugin's folder. Without a path, `build_data.py` looks for `../../RS3CacheMCP/data/rs3-cache.db`.

`python3 tools/build_release.py --email you@example.com` makes the zip for mod.io: only the files the plugin runs on, with the contact address and prettyui's mod.io id (6398181) filled in.

</details>

<details>
<summary>What each file does</summary>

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

</details>

---

<sub>Called Cape Helper up to version 0.13.0. Thanks to Fafnir for the name suggestion.</sub>
