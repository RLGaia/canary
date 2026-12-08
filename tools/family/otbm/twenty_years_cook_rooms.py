# Gaia Family server: 20 Years a Cook, the rooms of part 2 that our map lacks (2026-12-08), built like
# twenty_five_rooms.py. All on the empty part of floor 15 at x 33401-33449, y 31495-31529, cut out of solid earth.
# Rodrigo (2026-12-08): our own rooms where the map lacks them, family numbers.
#   * Shabaal's Lair lever room (TibiaWiki BR places Cheaty there, 33430,31506,15): the lever, five lane squares,
#     Cheaty. The task itself runs in the crystal cave our map already has (33251-33340,31447-31508,15).
#   * The Fryclops' cellar: a door-lever room and the machine room (the Draccoon, his start lever, a strange machine,
#     ten levers in two rows of five, BR).
#   * Doctor Rudebert Evul: a dock with a paddle as the lever (BR), his house, three cellars (BR: floors -1 to -3;
#     ours: three rooms on this floor, reached by forcefields).
#   * The Serpentine Heist (part 3): the lever room behind the Ankrahmun trashcan and the tower's treasure vault (BR: a
#     lever room for five; the vault is where the Draccoon arrives), at 33451-33476,31494-31518.
# Every room has a way out (forcefield, action id 48828). Squares, sizes, grounds and the machine's look are ours.
# Positions must match FamilyCook in data-otservbr-global/lib/others/family_twenty_years_cook.lua.
#
#   python3 -I tools/family/otbm/twenty_years_cook_rooms.py
# writes data-otservbr-global/world/custom/family-twenty-years-cook.otbm (+ side files; the -npc.xml places Cheaty).
import os, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

Z = 15
FILL = 4427  # earth
STONE = 416
WOOD = 408  # wooden floor
WATER = 4597
FORCEFIELD = 1949
EXIT_AID = 48828
OBJECT_AID = 48829
LEVER = 8911
SMALL_LEVER = 2772
DOOR_LEVER = 44569  # the door that works as a lever (as in Kazordoon)
PADDLE = 1767
MACHINE = [8981, 8984, 8987, 8990, 21743]

AREA = (33400, 31494, 33450, 31530)
SHABAAL = (33426, 31503, 33434, 31509)
OOPS = (33402, 31496, 33410, 31500)
MACHINE_ROOM = (33402, 31503, 33420, 31515)
DOCK = (33439, 31496, 33448, 31501)
HOUSE = (33439, 31504, 33448, 31511)
CELLARS = [(33402, 31519, 33412, 31528), (33417, 31519, 33427, 31528), (33432, 31519, 33442, 31528)]

EXITS = [(33434, 31509), (33410, 31496), (33420, 31515), (33448, 31501),  # out of the lever rooms and the machine room
         (33439, 31511)]  # out of the doctor's house
CELLAR_DOWN = (33446, 31505)  # the doctor's cellar door
CELLAR_UP = [(33412, 31528), (33427, 31528), (33442, 31528)]

AREA2 = (33451, 31494, 33476, 31518)
SERP_LEVER_ROOM = (33453, 31496, 33461, 31501)
SERP_LEVER = (33453, 31499)
VAULT = (33453, 31504, 33470, 31516)
SANDSTONE = 10145  # dungeon floor, as in the time travel dungeon
CHEST = 4073  # treasure chest (cannot be moved)
EXITS2 = [(33461, 31496), (33470, 31516)]


def build():
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    x0, y0, x1, y1 = AREA
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, FILL)

    def carve(box, ground):
        for x in range(box[0], box[2] + 1):
            for y in range(box[1], box[3] + 1):
                put(x, y, ground)

    carve(SHABAAL, STONE)
    put(33426, 31506, STONE, [(LEVER, OBJECT_AID)])
    carve(OOPS, STONE)
    put(33402, 31498, STONE, [(DOOR_LEVER, OBJECT_AID)])
    carve(MACHINE_ROOM, STONE)
    put(33411, 31505, STONE, [(LEVER, OBJECT_AID)])  # the start lever in front of the Draccoon
    for i, x in enumerate(range(33409, 33414)):
        put(x, 31508, STONE, [MACHINE[i % len(MACHINE)]])
        put(x, 31509, STONE, [MACHINE[(i + 2) % len(MACHINE)]])
    for x in (33407, 33409, 33411, 33413, 33415):
        put(x, 31507, STONE, [(SMALL_LEVER, OBJECT_AID)])
        put(x, 31512, STONE, [(SMALL_LEVER, OBJECT_AID)])
    # the dock: water in the north, planks in the south, the paddle at the west end
    carve(DOCK, WOOD)
    for x in range(DOCK[0], DOCK[2] + 1):
        put(x, 31496, WATER)
        put(x, 31497, WATER)
    put(33440, 31498, WOOD, [(PADDLE, OBJECT_AID)])
    carve(HOUSE, STONE)
    for c in CELLARS:
        carve(c, STONE)
    for (x, y) in EXITS:
        put(x, y, out[(x, y, Z)]['ground'], [(FORCEFIELD, EXIT_AID)])
    put(CELLAR_DOWN[0], CELLAR_DOWN[1], STONE, [(FORCEFIELD, EXIT_AID)])
    for (x, y) in CELLAR_UP:
        put(x, y, STONE, [(FORCEFIELD, EXIT_AID)])
    # part 3: the Serpentine Heist
    x0, y0, x1, y1 = AREA2
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, FILL)
    carve(SERP_LEVER_ROOM, STONE)
    put(SERP_LEVER[0], SERP_LEVER[1], STONE, [(LEVER, OBJECT_AID)])
    carve(VAULT, SANDSTONE)
    for (x, y) in ((33455, 31505), (33468, 31505), (33455, 31514), (33468, 31514)):
        put(x, y, SANDSTONE, [CHEST])
    for (x, y) in EXITS2:
        put(x, y, out[(x, y, Z)]['ground'], [(FORCEFIELD, EXIT_AID)])
    return list(out.values())


NPC_XML = '''<?xml version="1.0"?>
<npcs>
	<npc centerx="33431" centery="31504" centerz="15" radius="1">
		<npc name="Cheaty (Shabaal)" x="0" y="0" z="15" spawntime="60" />
	</npc>
</npcs>
'''

if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-twenty-years-cook.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: 20 Years a Cook, part 2 rooms (ours)')
    with open(out.replace('.otbm', '-npc.xml'), 'w') as f:
        f.write(NPC_XML)
    print('wrote %s: %d squares' % (out, len(squares)))
