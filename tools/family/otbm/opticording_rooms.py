#!/usr/bin/env python3
"""Gaia Family server: our own rooms for the Opticording Sphere Quest (Quest Roadmap #35).

Our map lacks most of the quest's places (checked 2026-12-08); Rodrigo (2026-12-08): own rooms where the map lacks
them, four parts. This writes data-otservbr-global/world/custom/family-opticording.otbm (+ -npc.xml).

Part 1:
  * The Kazordoon Planegazer site in the Dwarf Mines (TibiaWiki EN: the Opticorder Forge NPC at 32595,32011,9, the
    room east of the flooded tunnel, 32593,32013,9; BR: the room at 32586,32009,9). The tunnel on our map ends at
    32577,32013,9 behind a rock (32576,32013, removed here). West of the room: the four engraved floor squares (sun,
    burning hand, snake, nothing; looks ours: ornamented floor) and the stone tablet with the riddle; the room's west
    wall opens at 32583,32013 when they are walked in the riddle's order (the script). Inside: the Opticorder Forge,
    the Strangely Shaped Block in the east, a torch bearer by the entrance (opens it from inside), a table with the
    two Planegazer notes (texts set by the script).
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles  # noqa: E402

OBJECT_AID = 48831  # the quest's objects (levers, forge, tablet...)
EXIT_AID = 48830  # ways out

CAVE = 354
CAVE2 = 351
WOOD = 408
ORNAMENT = 520  # ornamented floor: the four engraved squares (looks ours)
WALL_V = 1545
WALL_H = 1546
TABLET = 19393  # stone tablet: "The sun with its burning grasp devours the nothingness twice."
FORGE = 19388
BLOCK = 19390  # strangely shaped block
TORCH = 19080  # torch bearer
TABLE = 17367

Z = 9
STRIP = (32576, 32010, 32582, 32016)
SUN, HAND, SNAKE, NOTHING = (32579, 32011), (32580, 32012), (32579, 32013), (32578, 32012)
TABLET_POS = (32580, 32009)
ENTRANCE = (32583, 32013)
ROOM = (32584, 32006, 32598, 32016)
FORGE_POS = (32595, 32006)
BLOCK_POS = (32598, 32011)
TORCH_POS = (32583, 32015)
TABLE_POS = (32586, 32007)


def build():
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    def carve(box, ground):
        for x in range(box[0], box[2] + 1):
            for y in range(box[1], box[3] + 1):
                put(x, y, ground)

    # the strip west of the room, joined to the tunnel's end
    carve(STRIP, CAVE)
    for (x, y) in (SUN, HAND, SNAKE, NOTHING):
        put(x, y, ORNAMENT)
    put(TABLET_POS[0], TABLET_POS[1], CAVE2, [WALL_H, (TABLET, OBJECT_AID)])
    # the room's west wall with the closed entrance and the torch bearer inside
    for y in range(ROOM[1], ROOM[3] + 1):
        put(ENTRANCE[0], y, WOOD, [WALL_V])
    out[(TORCH_POS[0], TORCH_POS[1], Z)]['items'].append((TORCH, OBJECT_AID))
    carve(ROOM, WOOD)
    put(FORGE_POS[0], FORGE_POS[1], WOOD, [(FORGE, OBJECT_AID)])
    put(BLOCK_POS[0], BLOCK_POS[1], WOOD, [(BLOCK, OBJECT_AID)])
    put(TABLE_POS[0], TABLE_POS[1], WOOD, [TABLE])
    return list(out.values())

NPC_XML = '''<?xml version="1.0"?>
<npcs>
	<npc centerx="32595" centery="32007" centerz="9" radius="0">
		<npc name="Opticorder Forge" x="0" y="0" z="9" spawntime="60" />
	</npc>
</npcs>
'''

if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-opticording.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: Opticording Sphere rooms (ours)')
    with open(out.replace('.otbm', '-npc.xml'), 'w') as f:
        f.write(NPC_XML)
    print('wrote %s: %d squares' % (out, len(squares)))
