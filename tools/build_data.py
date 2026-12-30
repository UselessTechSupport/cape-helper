#!/usr/bin/env python3
"""Writes src/data/achievements.lua from the decoded RS3 cache. Rerun after a game update.

    python3 tools/build_data.py [path/to/rs3-cache.db]

How an achievement record is read:
  prerequisites (skills, quests, previous, varps, wideVarps): skillCount[g] of group g are needed
  requirements (everything else): progressCount[g] of group g are needed
  unk1D and unk1F: how many of those groups are enough, all of them when missing
  the top byte of a listed achievement or quest id is its group, the low 16 bits the id
  "wide" lists hold varbits, the others hold plain player vars
"""
import collections, json, os, sqlite3, sys

HERE = os.path.dirname(os.path.abspath(__file__))
DB = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "../../../RS3CacheMCP/data/rs3-cache.db")
OUT = os.path.join(HERE, "../src/data/achievements.lua")
CAPES = [1, 1783, 1784, 1785]
SKILLS = ("Attack Defence Strength Constitution Ranged Prayer Magic Cooking Woodcutting Fletching Fishing "
          "Firemaking Crafting Smithing Mining Herblore Agility Thieving Slayer Farming Runecrafting Hunter "
          "Construction Summoning Dungeoneering Divination Invention Archaeology Necromancy").split()

db = sqlite3.connect("file:%s?mode=ro" % os.path.abspath(DB), uri=True)
ACH = {i: (n, json.loads(d)) for i, n, d in db.execute("select id,name,data from config where type='achievements'")}
QUEST = {i: (n, d) for i, n, d in db.execute("select id,name,display from config where type='Quest'")}
VARP = dict(db.execute("select id,name from config where type='VarPlayer' and id>=0"))
VARBIT = {-i - 1: n for i, n in db.execute("select id,name from varbit where domain='VarPlayer'")}
problems = []
# the first tab of the game's achievement list; names from the wiki's infoboxes
TYPES = {4745: "completionist", 4746: "lore", 4754: "activities", 4766: "area", 4815: "skills", 4817: "combat", 4868: "exploration"}


def var_name(v, wide, owner):
    # From about here the name list is older than the cache: names sit on the wrong ids. Read those by id.
    if v >= (61500 if wide else 13600):
        return -v - 1 if wide else v
    name = (VARBIT if wide else VARP).get(v)
    if not name:
        problems.append("%d: no name for %s %d" % (owner, "varbit" if wide else "varp", v))
    return name


def refs(aid, a, key, known):
    """The usable values of a list of packed ids, and their groups when any is not 0."""
    values, groups = [], []
    for v in a.get(key, []):
        name = known(v & 0xFFFF)
        if name is None:
            problems.append("%d: %s names unknown %d" % (aid, key, v & 0xFFFF))
            continue
        values.append(name)
        groups.append(v >> 16)
    return values, groups if any(groups) else []


def ach_ref(i):
    return i if i in ACH else None


def quest_ref(i):
    """The config name, or the id for a quest newer than the name lists."""
    return QUEST[i][0] if i in QUEST and QUEST[i][0] else i


def check(aid, what, need, groups):
    have = collections.Counter(groups)
    for g, n in enumerate(need):
        if have[g] < n:
            problems.append("%d: %s group %d needs %d, holds %d" % (aid, what, g, n, have[g]))


def tests(aid, a, keys):
    out = []
    for key in keys:
        for t in a.get(key, []):
            wide = key.startswith("wide")
            if key in ("bits", "wideBits"):
                names = [var_name(t["var"], wide, aid)]
                row = {"bit": t["bit"], "group": 0}
            else:
                names = [var_name(v, wide, aid) for v in t["vars"]]
                row = {"need": t["target"], "group": t["kind"]}
            row["vars"] = [n for n in names if n]
            if len(row["vars"]) != len(names):
                row["vars"] = []  # a part missing would read as a wrong number
            row["text"] = (t.get("text") or "").strip()
            out.append(row)
    return out


def record(aid):
    name, a = ACH[aid]
    r = {
        "config": name, "name": a["name"],
        "desc": " ".join(d["text"] for d in a["description"] if d["kind"] == 0),
        "reward": a.get("reward", "").replace("<br>", ", "),
        "members": not a.get("free"),
        "type": TYPES.get(a.get("category")),
        "skills": [{"level": s["level"], "ids": s["skills"], "group": s["ironman"]} for s in a.get("skills", [])],
        "goalSkills": [{"level": s["level"], "ids": s["skills"], "group": s["ironman"]} for s in a.get("skills2", [])],
        "preTests": tests(aid, a, ("varps", "wideVarps")),
        "tests": tests(aid, a, ("progress", "wideProgress", "bits", "wideBits")),
        "preNeed": a.get("skillCount", []), "preGroups": a.get("unk1D"),
        "need": a.get("progressCount", []), "needGroups": a.get("unk1F"),
    }
    if not r["type"]:
        problems.append("%d: unknown category %s" % (aid, a.get("category")))
    for key, known in (("quests", quest_ref), ("previous", ach_ref), ("children", ach_ref), ("questsDone", quest_ref)):
        r[key], r[key + "Groups"] = refs(aid, a, key, known)

    def groups(lists, keys):
        return [x["group"] for k in lists for x in r[k]] + [g for k in keys for g in (r[k + "Groups"] or [0] * len(r[k]))]
    check(aid, "prerequisite", r["preNeed"], groups(("skills", "preTests"), ("quests", "previous")))
    check(aid, "requirement", r["need"], groups(("goalSkills", "tests"), ("children", "questsDone")))
    return r


def lua(v):
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return '"' + v.replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ").replace("\r", "") + '"'
    if isinstance(v, list):
        return "{" + ",".join(lua(x) for x in v) + "}"
    return "{" + ",".join("%s=%s" % (k, lua(x)) for k, x in v.items() if x not in ("", [], None) and x is not False) + "}"


seen, todo = set(), list(CAPES)
while todo:
    i = todo.pop()
    if i in seen or i not in ACH:
        continue
    seen.add(i)
    todo += [v & 0xFFFF for k in ("children", "previous") for v in ACH[i][1].get(k, [])]

with open(OUT, "w", encoding="utf-8", newline="\n") as f:
    f.write("-- Generated by tools/build_data.py from the game cache. Do not edit.\nlocal A = {}\n")
    for i in sorted(seen):
        f.write("A[%d]=%s\n" % (i, lua(record(i))))
    quests = {}
    for i in seen:
        for k in ("quests", "questsDone"):
            for q in ACH[i][1].get(k, []):
                q &= 0xFFFF
                shown = QUEST[q][1] if q in QUEST else None
                quests[quest_ref(q)] = shown or quests.get(quest_ref(q))
                # an achievement for one quest carries that quest's name
                if not shown and k == "questsDone" and len(ACH[i][1][k]) == 1:
                    quests[quest_ref(q)] = ACH[i][1]["name"]
    for q, shown in quests.items():
        if not shown:
            problems.append("quest %s: no display name" % q)
    f.write("local Q = {}\n")
    for n, d in sorted(quests.items(), key=lambda x: str(x[0])):
        f.write("Q[%s]=%s\n" % (lua(n), lua(d or "Quest %s" % n)))
    f.write("return { achievements = A, quests = Q, skills = %s }\n" % lua(SKILLS))
print("%d achievements, %d quests, %d bytes" % (len(seen), len(quests), os.path.getsize(OUT)))
print("%d achievements without a config name, read by id" % sum(not ACH[i][0] for i in seen))
print("%d problems" % len(problems))
for p in problems[:30]:
    print("  " + p)
