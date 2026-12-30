# Cape Helper

Tracks and guides the Quest, Master quest, Completionist and Trimmed completionist capes in RuneScape 3.
Everything is read from the client; nothing is sent anywhere.

- **Up next**: single achievements whose requirements you meet, nearest to finished first
- **Claimable** (marked `[claim]`): the work is done and only a talk, hand-in or claim is left, or a reward earned along the way is waiting
- **To do / Locked / Done**: the cape's own list; *Show parts* opens one that is made of others
- **Detail**: what is needed first, then every remaining part with its live count
- **Search**: names, and the tags `[guide]` and `[claim]`
- **In the Adventure Guide**: select a cape under Journey, Gielinor Complete, and Cape Helper opens on it; *Stop following* turns that off
- **With Unified Logs** (optional): click an achievement on its cape page and Cape Helper shows the guide; *Compact* keeps only that part
- **Guides** (marked `[guide]`): steps that tick themselves, with an arrow where the place is known

## Layout

| File | Job |
| --- | --- |
| `src/data/achievements.lua` | generated: requirements of every achievement under the four capes |
| `src/state.lua` | done, ready or locked, and why |
| `src/scanner.lua` | keeps all statuses current, 40 a tick |
| `src/claims.lua` | which guides end in a claim, and whether only that is left |
| `src/ticks.lua` | steps ticked by hand |
| `src/guides.lua` | the first few walkthroughs, the step format, and which step is current |
| `src/data/guides_comp.lua`, `src/data/guides_trim.lua`, `src/data/guides_arch.lua`, `src/data/guides_salty_sandy.lua`, `src/data/guides_farm.lua`, `src/data/guides_sets.lua` | the Comp, Trim, Archaeology mastery, Arc, Menaphos and farm walkthroughs, then those for the Heart, Kili, Otto and War's Retreat sets |
| `src/data/guides_quest_a.lua`, `guides_quest_e.lua`, `guides_quest_l.lua`, `guides_quest_s.lua`, `guides_varrock.lua` | the Master Quest cape walkthroughs, alphabetical by the first letter in the file name, and New Varrock |
| `src/data/guides_comp_rest.lua` | Kili's Knowledge, Ancient Invention, the fort, clues, music and talents |
| `src/data/guides_reaper.lua` | the 58 Reaper Crew bosses |
| `src/data/guide_forms.lua` | builds steps that tick themselves from an achievement's own checks; use it for new guides |
| `src/journey.lua` | reads which cape is selected in the Adventure Guide's Journey; read-only |
| `src/unifiedlogs.lua` | reads which achievement is open in Unified Logs; read-only, checked against 1.1.3 |
| `src/view.lua` | what the window says |
| `src/window.lua`, `src/arrow.lua` | drawing |

## Working on it

    python3 tools/build_data.py   # after a game update, once RS3CacheMCP is rebuilt
    lua tests/run.lua             # logic, Lua 5.4
    lua tests/window.lua          # the window on the real prettyui, needs ../prettyui
    UNIFIEDLOGS=folder lua tests/window.lua   # the same with an unpacked copy of Unified Logs, worth doing when it updates

For release, `plugin.json` needs a contact address and prettyui's mod.io id (6398181) in place of the folder name.
