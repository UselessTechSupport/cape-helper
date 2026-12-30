# Cape Helper

Tracks and guides the Quest, Master quest, Completionist and Trimmed completionist capes in RuneScape 3.
Everything is read from the client; nothing is sent anywhere.

- **Up next**: single achievements whose requirements you meet, nearest to finished first
- **Claimable** (marked `[claim]`): the work is done and only a talk, hand-in or claim is left, or a reward earned along the way is waiting
- **To do / Locked / Done**: the cape's own list; *Show parts* opens one that is made of others
- **Detail**: what is needed first, then every remaining part with its live count
- **Type**: click it to go through quests and lore, activities, skills, combat and exploration
- **Pin** keeps an achievement at the top of every list; **Locked** starts with what is nearest to unlocked
- **Requirements** open with a click; *Back* returns
- **Options**: area tasks in Up next, the message when something becomes claimable, following the Adventure Guide, reported steps
- **Report step** notes a step that is wrong and where you stood, on this computer only; *Options* prints the list to the console
- **Search**: names, and the tags `[guide]`, `[claim]` and `[pin]`
- **Compact**: hides the list and keeps only the open achievement
- **In the Adventure Guide**: select a cape under Journey, Gielinor Complete, and Cape Helper opens on it; *Options* turns that off
- **Guides** (marked `[guide]`): steps that tick themselves, with an arrow and the distance where the place is known; a step with several parts names the ones left; *Undo step* takes back the last one ticked by hand
## Screenshots 
<img width="704" height="465" alt="image" src="https://github.com/user-attachments/assets/30688b01-9ef6-4fb0-8a86-f3d3fd17eed8" />

## Layout

| File | Job |
| --- | --- |
| `src/data/achievements.lua` | generated: requirements of every achievement under the four capes |
| `src/state.lua` | done, ready or locked, and why |
| `src/scanner.lua` | keeps all statuses current, 40 a tick |
| `src/claims.lua` | which guides end in a claim, and whether only that is left |
| `src/saved.lua` | options, pins and reported steps |
| `src/where.lua` | how far a step is, and which way |
| `src/ticks.lua` | steps ticked by hand, remembered by how their text starts |
| `src/guides.lua` | the first few walkthroughs, the step format, and which step is current |
| `src/data/guides_comp.lua`, `src/data/guides_trim.lua`, `src/data/guides_arch.lua`, `src/data/guides_salty_sandy.lua`, `src/data/guides_farm.lua`, `src/data/guides_sets.lua` | the Comp, Trim, Archaeology mastery, Arc, Menaphos and farm walkthroughs, then those for the Heart, Kili, Otto and War's Retreat sets |
| `src/data/guides_quest_a.lua`, `guides_quest_e.lua`, `guides_quest_l.lua`, `guides_quest_s.lua`, `guides_varrock.lua` | the Master Quest cape walkthroughs, alphabetical by the first letter in the file name, and New Varrock |
| `src/data/guides_comp_rest.lua` | Kili's Knowledge, Ancient Invention, the fort, clues, music and talents |
| `src/data/guides_reaper.lua` | the 58 Reaper Crew bosses |
| `src/data/guide_forms.lua` | builds steps that tick themselves from an achievement's own checks; use it for new guides |
| `src/data/places.lua` | where the people and places some steps name are; one line a step |
| `src/journey.lua` | reads which cape is selected in the Adventure Guide's Journey; read-only |
| `src/view.lua` | what the window says |
| `src/window.lua`, `src/arrow.lua` | drawing |

## Working on it

    python3 tools/build_data.py   # after a game update, once RS3CacheMCP is rebuilt
    lua tests/run.lua             # logic, Lua 5.4
    lua tests/window.lua          # the window on the real prettyui, needs ../prettyui

For release, `plugin.json` needs a contact address and prettyui's mod.io id (6398181) in place of the folder name.
