"""List the quest items the family market may sell (2026-10-25).

Ours (Gaia Family server). Asked by Rodrigo: the market had only buy offers
for quest items; now they get sell offers too, priced like every other item
(see data/scripts/family/market_bot.lua). Run from the repository root:

    python3 -I tools/family/market/quest_items.py data-otservbr-global/world/otservbr.otbm

Writes data/scripts/family/market_bot_quest_data.lua and
tools/family/market/quest_items.md.

A quest item is a market item (an id in market_bot_data.lua) that quest
content on this server hands out or asks for:
- the contents of the map's quest chests (action id 2000 and the special
  quest-chest action ids of quest_system1.lua);
- the reward tables of startup/tables/chest.lua;
- literal ids in addItem / addItemEx(Game.createItem(...)) calls and in
  itemId/id/item/reward = <id> fields of quest scripts, quest NPCs and our
  quest scripts.
Sources that are not quests are left out (surprise bags, baking, skinning,
fishing, mount taming, crafting, the soul pit, event and token traders, the
Tibiadrome shop), and so are the single ids listed in NOT_QUEST, reviewed by
hand. Event items (winter event, raid token souvenirs) stay buy only.
"""
import glob
import os
import re
import struct
import sys

ROOT = os.getcwd()
DATA = os.path.join(ROOT, "data/scripts/family/market_bot_data.lua")
OUT_LUA = os.path.join(ROOT, "data/scripts/family/market_bot_quest_data.lua")
OUT_MD = os.path.join(ROOT, "tools/family/market/quest_items.md")

# Action ids of quest chests that hand out their own map contents (quest_system1.lua).
CHEST_ACTION_IDS = {2000, 51400, 51715, 51716, 51717}

SCRIPT_DIRS = [
    "data-otservbr-global/scripts/quests", "data-otservbr-global/scripts/actions",
    "data-otservbr-global/scripts/creaturescripts", "data-otservbr-global/scripts/movements",
    "data-otservbr-global/scripts/lib", "data-otservbr-global/scripts/family",
    "data-otservbr-global/lib", "data-otservbr-global/npc", "data/scripts/family",
]
PATTERNS = [
    re.compile(r"addItem\s*\(\s*(\d{3,5})\b"),
    re.compile(r"addItemEx\s*\(\s*Game\.createItem\s*\(\s*(\d{3,5})\b"),
    re.compile(r"\b(?:itemId|itemid|itemID|item_id|item|id|reward|rewardId)\s*=\s*(\d{3,5})\b"),
]
# Files whose items are not quest items.
NOT_QUEST_FILES = {
    "random_items.lua": "surprise bags and boxes",
    "baking.lua": "baking",
    "skinning.lua": "skinning and dusting corpses",
    "fishing.lua": "fishing",
    "mechanical_fishing.lua": "fishing",
    "mounts.lua": "mount taming",
    "create_sugar_oat.lua": "crafting (mount taming item)",
    "falcon_shield.lua": "crafting from creature loot",
    "soul_prism.lua": "soul pit",
    "ruprecht.lua": "winter event trader",
    "santa_claus.lua": "winter event",
    "jorge.lua": "raid token souvenirs",
    "lorenzo.lua": "Tibiadrome shop",
    "sandra.lua": "vial deposit (lottery tickets)",
    "pemaret.lua": "trophy service",
    "swolt.lua": "rice exchange",
    "market_bot.lua": "the market itself",
    "market_bot_data.lua": "the market itself",
    "market_bot_quest_data.lua": "the market itself",
    "monk_gear.lua": "creature loot and shops",
    "loot_updates_data.lua": "creature loot",
    "loot_updates.lua": "creature loot",
    "house_decor_data.lua": "house furniture",
    "boss_coins.lua": "creature loot",
}
# Single ids found in quest-ish files that are not quest items (reviewed 2026-10-25).
NOT_QUEST = {
    3111: "fishbone (Twenty Miles seashells give one; common rubbish, 2026-11-27)",
    6278: "cake (baked from dough on fruit)",
    16251: "golem wrench (mount taming item)",
    17858: "leech (dug up; mount taming item)",
    21507: "pinch of crystal dust (grinder crafting)",
    5905: "vampire dust (from vampire corpses, only asked for by an NPC)",
    2472: "chest (the Sweet Dreams key chest placed by family_sweet_dreams.lua, not a reward)",
}

# Quest ingredients with no other source on this server: they get sell offers too (reviewed by hand).
ASKED_FOR = {
    21757: "25 Years of Tibia: calibrated indicator gauge (family_twenty_five_years.lua names it in a table, 2026-12-05)",
    21758: "25 Years of Tibia: copper valve (family_twenty_five_years.lua names it in a table, 2026-12-05)",
    37398: "25 Years of Tibia: wind-up loco from the Zao crate (family_twenty_five_years.lua names it in a field, 2026-12-05)",
    46628: "The Rise of Podzilla reward (family_podzilla.lua names it in a table, 2026-12-03)",
    48515: "Rootwalker addon item from Petaloid (family_podzilla.lua names it in a table, 2026-12-03)",
    36543: "Too Hot to Handle Quest tool (family_too_hot.lua names it in a field, 2026-11-29)",
    36544: "Too Hot to Handle Quest tool (family_too_hot.lua names it in a field, 2026-11-29)",
    36545: "Too Hot to Handle Quest tool (family_too_hot.lua names it in a field, 2026-11-29)",
    9249: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9251: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9233: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9235: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9247: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9252: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9248: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9537: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9236: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9237: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9238: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9239: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9240: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9241: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9255: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9147: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9148: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9149: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9150: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9151: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9152: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9153: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9154: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9155: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9156: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9157: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    9170: "Shadows of Yalahar Quest item (family_shadows_of_yalahar.lua names it in a table, 2026-11-27)",
    21745: "Brandon's wedding ring (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21746: "cursed gold (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21753: "nacre slab (blue) (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21861: "nacre slab (yellow) (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21862: "nacre slab (red) (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21754: "sea ear (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21770: "drowned seaman's skull (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    21795: "the time compass (Twenty Miles Beneath the Sea Quest; family_twenty_miles.lua names it in a table, 2026-11-27)",
    9306: "mechanical fishing rod (The Isle of Evil Quest; family_isle_of_evil.lua names it in a table, 2026-11-27)",
    9307: "mechanical fish (The Isle of Evil Quest; family_isle_of_evil.lua names it in a table, 2026-11-27)",
    9234: "worm punisher (The Isle of Evil Quest; family_isle_of_evil.lua names it in a table, 2026-11-27)",
    9390: "machine crate (The Isle of Evil Quest; family_isle_of_evil.lua names it in a table, 2026-11-27)",
    9391: "fan club membership card (The Isle of Evil Quest; family_isle_of_evil.lua names it in a table, 2026-11-27)",
    9399: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9383: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9372: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9373: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9374: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9401: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9375: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9382: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9376: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9387: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9400: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9377: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9379: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9385: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9384: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9378: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9381: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9386: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9380: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    9396: "Isle of Evil boss corpse reward (family_isle_of_evil.lua, 2026-11-27)",
    12251: "shapechanger (Last Creep Standing; family_last_creep.lua names it through a constant, 2026-11-25)",
    907: "shapeshifter ring (Last Creep Standing prize, 2026-11-25)",
    12057: "reward box (Last Creep Standing, 2026-11-25)",
    9616: "bejeweled ship's telescope (Treasure Hunt Quest reward; family_treasure_hunt.lua passes it through a function, 2026-11-24)",
    9185: "very old piece of paper (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9186: "old encrypted text (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9204: "old pirate poem (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9181: "top right part of a map (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9182: "top left part of a map (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9183: "lower right part of a map (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9184: "lower left part of a map (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9205: "pirate treasure map (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9177: "voodoo doll 3613 (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9178: "voodoo doll 2543 (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    9179: "voodoo doll 5261 (Treasure Hunt Quest; family_treasure_hunt.lua names it in a table, 2026-11-24)",
    48115: "taiyaki (Jean Pierre's Zaoan Sauce; the Candia lakes are not fished here, 2026-11-16)",
    6125: "tortoise egg from Nargor (Duncan; the nests script names it in a variable, 2026-11-17)",
    6100: "the Lethal Lissy's shirt (Ariella's pirate hat; its three sibling items are listed through the Nargor boss room chest, 2026-11-17)",
    170: "fake dwarven beard (Kissing a Pig; family_kissing_pig.lua names it in a variable, 2026-11-20)",
    172: "blank poetry parchment (Kissing a Pig, Olrik; 2026-11-20)",
    896: "Firlefanz (Kissing a Pig reward chest; 2026-11-20)",
    22704: "botanist's container with a skull orchid (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    22746: "ancient amulet (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    22195: "onyx pendant (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    22763: "shaggy ogre bag (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    8908: "slightly rusted helmet (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    8902: "slightly rusted shield (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    19159: "pannier backpack (The Repenters bonus; family_repenters.lua names it in a constant, 2026-11-23)",
    9016: "flask of rust remover (Krailos Quest; family_krailos.lua names it in a constant, 2026-11-22)",
    26181: "swan feather (Threatened Dreams, The Swan Feather Cloak; family_threatened_dreams.lua names it in a constant, 2026-11-22)",
    25779: "swan feather cloak (Threatened Dreams, Valindara; family_threatened_dreams.lua names it in a constant, 2026-11-22)",
    26074: "blessed acorn (Threatened Dreams, the happy sentient oaks; family_threatened_dreams.lua names it in a constant, 2026-11-22)",
    48197: "moon melon (Sweet Dreams sirup; family_sweet_dreams.lua names it in a constant, 2026-11-22)",
    48424: "pegasus feather (Sweet Dreams reward; family_sweet_dreams.lua names it in a constant, 2026-11-22)",
}


def map_chest_contents(path):
    data = open(path, "rb").read()
    n, i = len(data), 4
    sizes = {4: 2, 5: 2, 9: 2, 10: 2, 12: 1, 14: 1, 15: 1, 16: 4, 17: 1, 18: 4, 20: 4, 21: 4, 22: 2, 8: 5}

    def props(j):
        out = bytearray()
        while j < n:
            b = data[j]
            if b == 0xFD:
                out.append(data[j + 1])
                j += 2
            elif b in (0xFE, 0xFF):
                break
            else:
                out.append(b)
                j += 1
        return bytes(out), j

    def action_id(p):
        k = 2
        while k < len(p):
            a = p[k]
            k += 1
            if a in (6, 7, 19):
                k += 2 + struct.unpack_from("<H", p, k)[0]
            elif a in sizes:
                if a == 4:
                    return int.from_bytes(p[k:k + 2], "little")
                k += sizes[a]
            else:
                break
        return None

    stack, found = [], set()
    while i < n:
        b = data[i]
        if b == 0xFE:
            t = data[i + 1]
            p, j = props(i + 2)
            entry = None
            if t == 6 and len(p) >= 2:
                iid = struct.unpack_from("<H", p, 0)[0]
                if any(stack):
                    found.add(iid)
                entry = action_id(p) in CHEST_ACTION_IDS
            stack.append(entry)
            i = j
        elif b == 0xFF:
            stack.pop()
            i += 1
        else:
            i += 1
    return found


def balanced(s, j):
    depth = 0
    for k in range(j, len(s)):
        if s[k] == "{":
            depth += 1
        elif s[k] == "}":
            depth -= 1
            if depth == 0:
                return s[j:k + 1]
    return s[j:]


def main():
    market = {}
    for m in re.finditer(r"\[(\d+)\] = \{ \d+, \d+, \d+, \d+ \}, -- (.*)", open(DATA).read()):
        market[int(m.group(1))] = m.group(2)

    sources = {}

    def note(iid, src):
        if iid in market:
            sources.setdefault(iid, set()).add(src)

    for iid in map_chest_contents(sys.argv[1]):
        note(iid, "map quest chest")
    s = open("data-otservbr-global/startup/tables/chest.lua").read()
    for m in re.finditer(r"\breward\s*=\s*\{", s):
        for t in re.finditer(r"\{\s*(\d+)\s*(?:,\s*\d+\s*)?\}", balanced(s, m.end() - 1)):
            note(int(t.group(1)), "chest table")
    for d in SCRIPT_DIRS:
        for f in glob.glob(d + "/**/*.lua", recursive=True):
            base = os.path.basename(f)
            if base in NOT_QUEST_FILES:
                continue
            txt = open(f, errors="replace").read()
            for p in PATTERNS:
                for m in p.finditer(txt):
                    note(int(m.group(1)), base)
    for iid in ASKED_FOR:
        note(iid, "asked for by a quest NPC")
    for iid in NOT_QUEST:
        sources.pop(iid, None)

    with open(OUT_LUA, "w") as o:
        o.write("-- Generated by tools/family/market/quest_items.py. Do not edit by hand.\n")
        o.write("-- Market items handed out or asked for by quest content: they get sell offers too.\n")
        o.write("return {\n")
        for iid in sorted(sources):
            o.write("\t[%d] = true, -- %s\n" % (iid, market[iid]))
        o.write("}\n")
    with open(OUT_MD, "w") as o:
        o.write("# Quest items on the family market\n\nGenerated by quest_items.py: %d market items. "
                "Items a creature drops or an NPC sells already had sell offers; the others get one now.\n\n"
                % len(sources))
        o.write("| Item | Id | Found in |\n|---|---|---|\n")
        for iid in sorted(sources, key=lambda x: market[x].lower()):
            o.write("| %s | %d | %s |\n" % (market[iid], iid, ", ".join(sorted(sources[iid]))[:120]))
        o.write("\nLeft out on purpose: " + "; ".join(
            "%s (%s)" % (k, v) for k, v in sorted(NOT_QUEST_FILES.items())) + ". Single ids: " +
            "; ".join(v for _, v in sorted(NOT_QUEST.items())) + ".\n")
    print(len(sources), "quest items")


if __name__ == "__main__":
    main()
