# Gaia Family server: 25 Years of Tibia, the rooms our map lacks (2026-12-05), built like podzilla_rooms.py.
# The wikis place NPC MUD (EN 33461,31022,15) and Lord Retro's rooms (EN 33585,31052,15) next to the lever room, but
# our map has nothing there. Rodrigo (2026-12-05): four rooms of our own that allude to the four wiki stages. All on
# the empty part of floor 15 east of the lever room, cut out of solid earth:
#   * MUD's room: 15 x 11 black squares (the size of EN's picture of MUD's screen); MUD himself is invisible (EN).
#   * Stage 1, Rookgaard: grass; Lord Retro walled in at the west (BR: unreachable), four Parcel Castles in front of
#     him, the Time Distortion at the east (BR).
#   * Stage 2, Thais castle: stone floor; Lord Retro at the north, the Community Manager in the middle (BR).
#   * Stage 3, the Demon Oak: dirt; open traps and Ignore Buttons on the floor, a chest with the unremarkable hammer
#     at the west (BR).
#   * Stage 4, Ferumbras' Citadel: Lord Retro at the north behind magic walls (BR).
# Every stage has a magic forcefield in its north-west corner that leads out of the fight (BR: a teleport at the
# north of the first room). Squares, sizes and grounds are ours.
# Positions must match FamilyTwentyFive.R (data-otservbr-global/lib/others/family_twenty_five_retro.lua).
#
#   python3 -I tools/family/otbm/twenty_five_rooms.py
# writes data-otservbr-global/world/custom/family-twenty-five.otbm (+ side files; the -npc.xml places MUD).
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

Z = 15
FILL = 4427  # earth (as around the lever room)
BLACK = 410  # MUD's room and the citadel
GRASS = 106
STONE = 416  # stone floor
DIRT = 351  # dirt floor
CHEST = 2472
FORCEFIELD = 1949
TRAP = 31924  # open trap (closes to 31925)
IGNORE_BUTTON = 37169
MAGIC_WALL = 2129  # the lasting magic wall (EN: 2128/2129)
EXIT_AID = 48826
OBJECT_AID = 48827

AREA = (33598, 31034, 33720, 31058)  # all earth first
MUD_ROOM = (33601, 31037, 33615, 31047)
STAGES = [
    (33621, 31037, 33643, 31053, GRASS),  # 1 Rookgaard
    (33649, 31037, 33667, 31053, STONE),  # 2 Thais castle
    (33673, 31037, 33693, 31053, DIRT),  # 3 Demon Oak
    (33699, 31037, 33717, 31055, BLACK),  # 4 Ferumbras' Citadel
]
ROOK_POCKET = (33621, 31042, 33625, 31048)  # earth ring around Lord Retro (inside: 33622-33624, 31043-31047)
CHEST_POS = (33674, 31045)
TRAPS = [(33677, 31040), (33689, 31040), (33677, 31050), (33689, 31050)]
BUTTONS = [(33683, 31041), (33683, 31049), (33679, 31045), (33687, 31045)]
RETRO_CELL = (33708, 31039)
MUD = (33608, 31041)


def build():
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    x0, y0, x1, y1 = AREA
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, FILL)

    def carve(box, ground):
        bx0, by0, bx1, by1 = box[:4]
        for x in range(bx0, bx1 + 1):
            for y in range(by0, by1 + 1):
                put(x, y, ground)

    carve(MUD_ROOM, BLACK)
    for st in STAGES:
        carve(st, st[4])
        put(st[0], st[1], st[4], [(FORCEFIELD, EXIT_AID)])  # the way out
    # stage 1: Lord Retro walled in at the west
    px0, py0, px1, py1 = ROOK_POCKET
    for x in range(px0, px1 + 1):
        for y in range(py0, py1 + 1):
            if x in (px0, px1) or y in (py0, py1):
                put(x, y, FILL)
    # stage 3
    put(CHEST_POS[0], CHEST_POS[1], DIRT, [(CHEST, 100)])  # action id 100: cannot be moved (2026-12-08; the script uses the square)
    for (x, y) in TRAPS:
        put(x, y, DIRT, [TRAP])
    for (x, y) in BUTTONS:
        put(x, y, DIRT, [IGNORE_BUTTON])
    # stage 4: magic walls around Lord Retro
    cx, cy = RETRO_CELL
    for dx in (-1, 0, 1):
        for dy in (-1, 0, 1):
            if dx or dy:
                put(cx + dx, cy + dy, BLACK, [MAGIC_WALL])
    return list(out.values())


NPC_XML = '''<?xml version="1.0"?>
<npcs>
	<npc centerx="%d" centery="%d" centerz="%d" radius="1">
		<npc name="MUD" x="0" y="0" z="%d" spawntime="60" />
	</npc>
</npcs>
'''

if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-twenty-five.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: 25 Years of Tibia, MUD and Lord Retro (ours)')
    with open(out.replace('.otbm', '-npc.xml'), 'w') as f:
        f.write(NPC_XML % (MUD[0], MUD[1], Z, Z))
    print('wrote %s: %d squares' % (out, len(squares)))
