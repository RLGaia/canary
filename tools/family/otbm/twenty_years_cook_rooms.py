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
#   * Trash of the Titans (part 4): the pirate docks, the ship with its helm (the lever) and the open sea where the
#     players sail as ships against the Pirate Ship and the Titano Dragon (BR: a dock, a teleport north to the ship,
#     the helm, the bolt dock in the south, the Pirate Ship in the south-west, the dragon in the north centre), at
#     33478-33524,31482-31514.
#   * Nimmersatt's Brood (part 4): the Dragon Pack arena behind the lever room our map has in the breeding ground
#     (33259,31061,13): seven levers in a row (EN/BR order), the grate in the south and the treasure chest behind it,
#     at 33478-33504,31516-31541.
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

AREA3 = (33478, 31482, 33524, 31514)
SEA_WALK = [4809, 4810, 4811, 4812, 4813, 4814]  # shallow water, walkable
SEA_DEEP = [4597, 4598, 4599, 4600]  # the ocean
DECK = 486  # a ship's deck
HELM = 5425  # old steering wheel
BOAT = 1761  # small boat
BALLISTA = 5692
DOCKS = (33479, 31506, 33484, 31512)
DOCK_ARRIVAL = (33481, 31511)
DOCK_TO_SHIP = (33481, 31506)  # forcefield north: to the ship (BR)
DOCK_BOAT = (33479, 31512)  # back to Meriana (ours)
SHIP = (33479, 31484, 33485, 31490)
SHIP_HELM = (33482, 31485)
SHIP_BOAT = (33479, 31490)  # back to the docks (ours)
SEA = (33489, 31484, 33522, 31512)
BOLT_DOCK = (33500, 31511, 33510, 31512)  # the dock in the south of the sea (BR)
BOLT_BALLISTA = (33505, 31512)

AREA4 = (33478, 31516, 33504, 31541)
DRAGON_GROUND = 11278  # as in the breeding ground
ARENA = (33480, 31519, 33502, 31534)
ARENA_LEVERS = [(33482 + 3 * i, 31518) for i in range(7)]  # Maliz, Vengar, Bruton, Greedok, Vilear, Crultor, Despor
GRATE = (33491, 31535)
BARS = 2184
HOARD = (33489, 31536, 33493, 31538)
HOARD_CHEST = (33491, 31538)
EXITS4 = [(33480, 31534), (33493, 31538)]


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
    # part 4: Trash of the Titans
    import random
    rnd = random.Random(33)
    x0, y0, x1, y1 = AREA3
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, rnd.choice(SEA_DEEP))
    carve(DOCKS, WOOD)
    put(DOCK_TO_SHIP[0], DOCK_TO_SHIP[1], WOOD, [(FORCEFIELD, EXIT_AID)])
    put(DOCK_BOAT[0], DOCK_BOAT[1], WOOD, [(BOAT, EXIT_AID)])
    carve(SHIP, DECK)
    put(SHIP_HELM[0], SHIP_HELM[1], DECK, [(HELM, OBJECT_AID)])
    put(SHIP_BOAT[0], SHIP_BOAT[1], DECK, [(BOAT, EXIT_AID)])
    for x in range(SEA[0], SEA[2] + 1):
        for y in range(SEA[1], SEA[3] + 1):
            put(x, y, rnd.choice(SEA_WALK))
    carve(BOLT_DOCK, WOOD)
    put(BOLT_BALLISTA[0], BOLT_BALLISTA[1], WOOD, [(BALLISTA, OBJECT_AID)])
    # part 4: Nimmersatt's Brood
    x0, y0, x1, y1 = AREA4
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, FILL)
    carve(ARENA, DRAGON_GROUND)
    for (x, y) in ARENA_LEVERS:
        put(x, y, DRAGON_GROUND, [(LEVER, OBJECT_AID)])
    put(GRATE[0], GRATE[1], DRAGON_GROUND, [(BARS, OBJECT_AID)])
    carve(HOARD, DRAGON_GROUND)
    put(HOARD_CHEST[0], HOARD_CHEST[1], DRAGON_GROUND, [(CHEST, OBJECT_AID)])
    for (x, y) in EXITS4:
        put(x, y, DRAGON_GROUND, [(FORCEFIELD, EXIT_AID)])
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
    tiles.write(out, squares, 'Gaia Family: 20 Years a Cook rooms (ours)')
    with open(out.replace('.otbm', '-npc.xml'), 'w') as f:
        f.write(NPC_XML)
    print('wrote %s: %d squares' % (out, len(squares)))
