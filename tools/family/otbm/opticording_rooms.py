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

Part 2 (2026-12-09):
  * Krailos (floor 8, ours: the map has nothing there). BR/EN: a pick on 33709,31687,7 leads into a small cave; in its
    north-west a 5x5 colour puzzle (white floors turning blue, red, yellow), a hallway whose floor shows two binary
    numbers (00001011, 00001111; black marble here), a stone wall (draft) to the east and behind it a dark tunnel to the
    Planegazer site with the Opticorder Analyser and the book "Woe of the Planegazers" (BR: 33699,31673,8). Ladder
    back up at the arrival.
  * Cosmic Chamber rooms (floor 15, 33540-33600 x 31528-31545, ours; EN: "teleported to another room one floor
    down"): the antechamber (way back to the Cosmic Chamber), the water room in the west (start square with an
    emerald, 5x7 platforms on water, the goal strip and the lever), the control chamber in the east (5x9 ornamented
    floor, a topaz on the start square), and An Observer Eye's room (the eye in the middle, the safe northern row, the
    fragile wall and the Opticorder Analyser behind it).

Part 3 (2026-12-10):
  * The Planegazers' gate room (floor 15, ours at the BR square of Luis' diary, 33858,32240,15; our map is empty there):
    the skull pillar and the pillar vine in the Deep Hub ruin (33978/33982,32177,14) lead here. Wooden room with the
    rice field, the pig and the sheep (BR), the Opticorder Rectifier, the chest with the Blue Spectacles, the diary on
    a table, the square where the energy gate appears (north, "directly across the room", EN) and a way back (ours).
  * The Headquarters of the Planegazers (floor 15, 33864-33960 x 32070-32144): walls and floors drawn square by square
    from TibiaWiki EN's map "Planegazer headquarters.png" (4 pixels a square; the three prisoners' cells, the four books
    and the gate to the Chamber of Reflections all fall on the BR/EN squares). Ghosts of a Planegazer, the three
    prisoners (WOX, Yielothax, Glimpse of Allusion), the gate at 33954,32076 (BR). Arrival from the energy gate and the
    way back: the south-west room (ours).
  * The Chamber of Reflections (floor 15, ours east of the headquarters): a lever room with five squares (BR) and the
    boss room with five small prisons to the north (BR/EN: Last Planegazer, Reflection of Obujos, of a Mage, of
    Mawhawk, an empty one), each with the imprisoned reflection's figure (client objects 27614-27617).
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
    build2(out)
    build3(out)
    return list(out.values())


# ===== Part 2 =====
MARBLE_W = 409  # white marble floor: the colour puzzle's squares
MARBLE_B = 410  # black marble floor: the binary "1"s in the hallway (ours)
STONE = 416
WATER = 622
LADDER = 1948
DRAFT_WALL = 22738  # stone wall (draft), EN
ANALYSER_K = 22678  # Opticorder Analyser (Krailos)
ANALYSER_C = 24924  # opticorder analyser (An Observer Eye's room)
BOOKS = 2824
EMERALD = 24933  # large glowing emerald: the walker's start square (ours look)
TOPAZ = 8646  # large gem: the controller's start square (ours look)
LEVER = 2772
UNDER = 24891  # platform under water
FIELD = 1949  # magic forcefield: ways out (ours)

KZ = 8
K_ARRIVAL = (33706, 31686, 33712, 31691)
K_LADDER = (33709, 31687)
K_WEST = (33686, 31688, 33705, 31689)  # corridor from the arrival to the west
K_HALL = (33685, 31671, 33687, 31689)  # the hallway north with the binary floor
K_PUZZLE_ROOM = (33683, 31662, 33689, 31670)
K_GRID = (33684, 31663)  # 5x5, top-left
K_DRAFT = (33690, 31665)
K_TUNNEL = (33691, 31665, 33698, 31665)
K_TUNNEL2 = (33698, 31666, 33698, 31668)
K_SITE = (33694, 31669, 33703, 31677)
K_ANALYSER = (33700, 31670)
K_BOOK = (33699, 31673)  # BR: Woe of the Planegazers
BINARY = ('00001011', '00001111')  # EN/BR: 11 and 15

CZ = 15
C_ANTE = (33560, 31540, 33566, 31544)
C_EXIT = (33563, 31544)
C_WEST_CORRIDOR = (33549, 31542, 33559, 31542)
C_EAST_CORRIDOR = (33567, 31542, 33573, 31542)
C_START = (33544, 31542, 33548, 31542)
C_EMERALD = (33546, 31542)
C_PLATFORMS = (33544, 31535, 33548, 31541)
C_GOAL = (33544, 31533, 33548, 31534)
C_LEVER = (33546, 31533)
C_CONTROL = (33574, 31534, 33578, 31542)
C_TOPAZ = (33576, 31542)
E_ROOM = (33591, 31531, 33599, 31540)
E_WALL = (33595, 31530)
E_ALCOVE = (33594, 31529, 33596, 31529)
E_ANALYSER = (33595, 31528)
E_EXIT = (33591, 31531)  # the north-west corner of the safe row


def build2(out):
    def put(x, y, z, ground, items=()):
        out[(x, y, z)] = {'pos': (x, y, z), 'ground': ground, 'items': list(items)}

    def carve(box, z, ground):
        for x in range(box[0], box[2] + 1):
            for y in range(box[1], box[3] + 1):
                put(x, y, z, ground)

    # Krailos
    for box in (K_ARRIVAL, K_WEST, K_HALL, K_PUZZLE_ROOM, K_TUNNEL, K_TUNNEL2, K_SITE):
        carve(box, KZ, CAVE)
    put(K_LADDER[0], K_LADDER[1], KZ, CAVE, [LADDER])
    for col, bits in zip((K_HALL[0], K_HALL[2]), BINARY):
        for i, bit in enumerate(bits):
            if bit == '1':
                put(col, K_HALL[1] + 1 + i, KZ, MARBLE_B)
    for dx in range(5):
        for dy in range(5):
            put(K_GRID[0] + dx, K_GRID[1] + dy, KZ, MARBLE_W)
    put(K_DRAFT[0], K_DRAFT[1], KZ, CAVE, [(DRAFT_WALL, OBJECT_AID)])
    carve(K_SITE, KZ, WOOD)
    put(K_ANALYSER[0], K_ANALYSER[1], KZ, WOOD, [(ANALYSER_K, OBJECT_AID)])
    put(K_BOOK[0], K_BOOK[1], KZ, WOOD, [(BOOKS, OBJECT_AID)])

    # Cosmic Chamber rooms
    for box in (C_ANTE, C_WEST_CORRIDOR, C_EAST_CORRIDOR, C_START, C_GOAL, C_CONTROL, E_ROOM, E_ALCOVE):
        carve(box, CZ, STONE)
    put(C_EXIT[0], C_EXIT[1], CZ, STONE, [(FIELD, EXIT_AID)])
    carve(C_PLATFORMS, CZ, WATER)
    for x in range(C_PLATFORMS[0], C_PLATFORMS[2] + 1):
        for y in range(C_PLATFORMS[1], C_PLATFORMS[3] + 1):
            out[(x, y, CZ)]['items'].append(UNDER)
    put(C_EMERALD[0], C_EMERALD[1], CZ, STONE, [EMERALD])
    put(C_LEVER[0], C_LEVER[1], CZ, STONE, [(LEVER, OBJECT_AID)])
    carve(C_CONTROL, CZ, ORNAMENT)
    put(C_TOPAZ[0], C_TOPAZ[1], CZ, ORNAMENT, [TOPAZ])
    put(E_WALL[0], E_WALL[1], CZ, STONE, [(WALL_H, OBJECT_AID)])
    put(E_ANALYSER[0], E_ANALYSER[1], CZ, STONE, [(ANALYSER_C, OBJECT_AID)])
    put(E_EXIT[0], E_EXIT[1], CZ, STONE, [(FIELD, EXIT_AID)])


# ===== Part 3 =====
# stone wall pieces by the walls next to them (E, W, S, N); the map uses this set (1294-1304) everywhere
WALL_BY_SIDES = {'EW': 1295, 'E': 1295, 'W': 1295, 'SN': 1294, 'S': 1294, 'N': 1294, '': 1294,
                 'ES': 1296, 'WS': 1297, 'WN': 1298, 'EN': 1299, 'WSN': 1300, 'ESN': 1301, 'EWN': 1302,
                 'EWS': 1303, 'EWSN': 1304}
GRASS = 106
DIRT = 103
RICE = (10126, 10127, 10128, 10129)
RECTIFIER = 27588
SPECTACLES_CHEST = 4073  # treasure chest (immovable; ours)
BOOK = 2824
TELEPORT = 27589  # the energy gate's look (client "teleport", EN: Energy Gate)
FIGURES = (27617, 27616, 27615, 27614, None)  # Last Planegazer, Obujos, a Mage, Mawhawk, empty (BR, left to right)

GZ = 15
G_FLOOR = (33846, 32233, 33862, 32247)
G_FIELD = (33847, 32235, 33849, 32245)
G_RECTIFIER = (33855, 32240)
G_CHEST = (33856, 32240)
G_TABLE = (33858, 32240)  # BR: Diary of Luis, Gatekeeper of the Planegazers
G_ARRIVAL = (33855, 32246)
G_EXIT = (33862, 32247)

HQ_X, HQ_Y = 33864, 32070
HQ_ROWS = (
    '                                                ##########################',
    '                                                #........................#',
    '                                                #........................#',
    '                                                #..####################..#           #########',
    '                                                #..#                  #..#           #.......#',
    '                                                #..######             #..#           #.......#',
    '           #########                            #..##...#             #..#           #.......#',
    '           #.......#                            #.......#             #..#           #.......#',
    '           #.......#                            #..##...#             #..#           #.......#',
    '           #..##...#                            #..##...#             #..#        ####.......####',
    '           #.......#                            #..##...#             #..#        #.............#',
    '           #.......#                            #..######             #..#        #.............#',
    '           ####.####                            #..#                  #..#        #..#########..#',
    '     ##########.#################               #..######             #..#        #..#       #..#',
    '     #..........................#               #..##...#       #######..#        #..#       #..#',
    '     #..........................#               #..##...#       #....##..#        #..#       #..#',
    '######..##############.#######..#               #.......#       #....##..#        #..#       #..#',
    '#...##..#         ####.####  #..#  ############ #..##...#       #....##..#        #..#       #..#',
    '#...##..#         #.......#  #..#  #..........# #..##...#       #........#        #..#       #..#',
    '#...##..#         #.......#  #..#  #..........# #..######       #....##..#        #..#       #..#',
    '#.......#         #.......#  #..#  #...####...# #..#            #....##..#        #..#       #..#',
    '#...##..#         #.......#  #..#  #..........# #..#            #....##..#        #..#       #..#',
    '#...##..#         #.......#  #..#  #..........# #..#            #######..#        #..#       #..#',
    '#...##..#         #########  #..#  #..........# #..#                  #..#        #..#       #..#',
    '######..########             #..#  #####.###### #..#                  #..#        #..#       #..#',
    '     #..##.....#             #..########.########..####################..##########..#########..#',
    '     #..##.....#             #..................................................................#',
    '     #..##.....#             #..................................................................#',
    '     #......#..#             #..################..############.###############################..#',
    '     #..##..#..#             #..#              #..#        ###.###                           #..#',
    '     #..##.....#             #..#######        #..#        #.....#                           #..#',
    '     #..##.....#             #..##....#        #..#        #.....#                           #..#',
    '     #..########             #..##....#        #..#        #.....#                           #..#',
    '     #..#                    #.......##        #..#        #.....#                           #..#',
    '     #..#                    #..##...##        #..#        #.....#                           #..#',
    '     #..#                    #..##....#        #..#        #.....#                           #..#',
    '     #..#                    #..##....#        #..#        #######                           #..#',
    '     #..#                    #..#######        #..#                                          #..#',
    '     #..######################..#              #..#                                          #..#',
    '     #..........................#              #..#                                          #..#',
    '     #..........................#              #..#                                          #..#',
    '     ###########..############..#              #..#     ##############   ##############      #..#',
    '               #..#          #..#              #..#     #............#   #............#      #..#',
    '               #..#          #..#              #..#     #............#   #............#      #..#',
    '               #..#          #..#              #..#     #..########..#   #..########..#      #..#',
    '               #..#          #..######         #..#     #..#.g#Gg.#..#   #..#w  www#..#      #..#',
    '               #..#          #..##...#         #..#######..#.bb#g.#..#####..#wwww#w#..########..#',
    '               #..#          #..##...#         #...........#.bb#g.#.........#wwbwww#............#',
    '               #..#          #.......#         #...........#.gg#g.#.........########............#',
    '               #..#          #..##...#         #..#######..#.gggg.#..#####..#......#..###########',
    '               #..#          #..##...#         #..#     #..#......#..#   #..#......#..#',
    '               #..#          #..######         #..#     #..####.###..#   #..####.###..#',
    '               #..#          #..#              #..#     #............#   #............#',
    '               #..#          #..#              #..#     #............#   #............#',
    '               #..#          #..#              #..#     ##############   ##############',
    '               #..#          #..#              #..#',
    '           #####..#####      #..################..#',
    '           #..........#      #....................#',
    '          g#..........#      #....................#',
    '          g#..........#      ###################..#',
    '           #..........#                        #..#',
    '            ..........#                        #..#     ##############',
    '           g .........#                        #..#     #............#',
    '          gg..........#                        #..#     #............#',
    '          ggg.. ..                             #..#     #..########..#',
    '         ggggggggg                             #..#     #..#.yy#s.#..#',
    '      ggggggg ggg                              #..#######..#.ysss.#..#',
    '      ggggggggggg                              #...........#.yyoo.#..#',
    '         gggggggggg                            #...........#.yooo.#..#',
    '    g     gggggggg                             ##########..#.ooso.#..#',
    '                gg                                      #..#......#..#',
    '                                                        #..####.###..#',
    '                                                        #............#',
    '                                                        #............#',
    '                                                        ##############',
)

HQ_TP = (33954, 32076)  # BR: the gate to the Chamber of Reflections
HQ_EXIT = (33878, 32132)  # ours: back to the gate room
HQ_BOOKS = ((33919, 32086), (33901, 32092), (33907, 32090), (33877, 32080))  # BR: council, Dolis I, savant, Dolis II
HQ_NPC_SQUARES = ((33927, 32117), (33944, 32117), (33928, 32137))  # BR/EN: Glimpse, WOX, Yielothax
GHOSTS = ((33889, 32109), (33916, 32096), (33946, 32096), (33958, 32110), (33904, 32127), (33898, 32118))

L_FLOOR = (33987, 32099, 33997, 32103)
L_EXIT = (33987, 32101)
L_TILES = (33991, 32101, 33995, 32101)
L_LEVER = (33996, 32101)
B_FLOOR = (33985, 32111, 33999, 32123)
B_CELLS = (33986, 33989, 33992, 33995, 33998)
B_CELL_Y = (32107, 32110)
B_EXIT = (33992, 32123)


def autowalls(put, floors, z, ground, extra_walls=()):
    """Walls on every square next to the floor (8 directions) that is not floor, pieces by their wall neighbours."""
    walls = set(extra_walls)
    for (x, y) in floors:
        for dx in (-1, 0, 1):
            for dy in (-1, 0, 1):
                if (x + dx, y + dy) not in floors:
                    walls.add((x + dx, y + dy))
    for (x, y) in walls:
        sides = ''.join(s for s, d in (('E', (1, 0)), ('W', (-1, 0)), ('S', (0, 1)), ('N', (0, -1)))
                        if (x + d[0], y + d[1]) in walls)
        put(x, y, z, ground, [WALL_BY_SIDES[sides]])


def box(b):
    return {(x, y) for x in range(b[0], b[2] + 1) for y in range(b[1], b[3] + 1)}


def build3(out):
    def put(x, y, z, ground, items=()):
        out[(x, y, z)] = {'pos': (x, y, z), 'ground': ground, 'items': list(items)}

    # the gate room
    floors = box(G_FLOOR)
    autowalls(put, floors, GZ, WOOD)
    for (x, y) in floors:
        put(x, y, GZ, WOOD)
    for (x, y) in box(G_FIELD):
        put(x, y, GZ, DIRT, [RICE[(x + y) % 4]] if x != G_FIELD[0] + 1 else [])
    put(G_RECTIFIER[0], G_RECTIFIER[1], GZ, WOOD, [(RECTIFIER, OBJECT_AID)])
    put(G_CHEST[0], G_CHEST[1], GZ, WOOD, [(SPECTACLES_CHEST, OBJECT_AID)])
    put(G_TABLE[0], G_TABLE[1], GZ, WOOD, [TABLE, BOOK])
    put(G_EXIT[0], G_EXIT[1], GZ, WOOD, [(FIELD, EXIT_AID)])

    # the headquarters, from the EN map
    for j, row in enumerate(HQ_ROWS):
        for i, c in enumerate(row):
            x, y = HQ_X + i, HQ_Y + j
            if c == ' ':
                continue
            if c == '#' and (x, y) not in HQ_NPC_SQUARES:
                continue  # walls below
            ground = {'g': GRASS, 'b': DIRT, 'y': ORNAMENT, 'o': ORNAMENT, 's': ORNAMENT}.get(c, STONE)
            if c == 'w' and (x, y) not in HQ_NPC_SQUARES:
                ground = WATER
            put(x, y, GZ, ground)
    walls = {(HQ_X + i, HQ_Y + j) for j, row in enumerate(HQ_ROWS) for i, c in enumerate(row)
             if c == '#' and (HQ_X + i, HQ_Y + j) not in HQ_NPC_SQUARES}
    for (x, y) in walls:
        sides = ''.join(s for s, d in (('E', (1, 0)), ('W', (-1, 0)), ('S', (0, 1)), ('N', (0, -1)))
                        if (x + d[0], y + d[1]) in walls)
        put(x, y, GZ, STONE, [WALL_BY_SIDES[sides]])
    put(HQ_TP[0], HQ_TP[1], GZ, STONE, [(TELEPORT, EXIT_AID)])
    put(HQ_EXIT[0], HQ_EXIT[1], GZ, STONE, [(FIELD, EXIT_AID)])
    for (x, y) in HQ_BOOKS:
        put(x, y, GZ, STONE, [TABLE, BOOK])

    # the Chamber of Reflections
    lever_floor = box(L_FLOOR)
    boss_floor = box(B_FLOOR)
    for cx in B_CELLS:
        boss_floor |= {(cx, y) for y in range(B_CELL_Y[0], B_CELL_Y[1] + 1)}
    autowalls(put, lever_floor, GZ, STONE)
    autowalls(put, boss_floor, GZ, STONE)
    for (x, y) in lever_floor | boss_floor:
        put(x, y, GZ, STONE)
    for x in range(L_TILES[0], L_TILES[2] + 1):
        put(x, L_TILES[1], GZ, ORNAMENT)
    put(L_LEVER[0], L_LEVER[1], GZ, STONE, [(LEVER, OBJECT_AID)])
    put(L_EXIT[0], L_EXIT[1], GZ, STONE, [(FIELD, EXIT_AID)])
    for cx, fig in zip(B_CELLS, FIGURES):
        put(cx, B_CELL_Y[0], GZ, ORNAMENT, [fig] if fig else [])
    put(B_EXIT[0], B_EXIT[1], GZ, STONE, [(FIELD, EXIT_AID)])


def monster_xml():
    lines = ['<?xml version="1.0"?>', '<monsters>']
    spawns = [((33852, 32244), 2, ['Pig', 'Sheep'])] + [(g, 3, ['Ghost of a Planegazer']) for g in GHOSTS]
    for (cx, cy), radius, names in spawns:
        lines.append('\t<monster centerx="%d" centery="%d" centerz="%d" radius="%d">' % (cx, cy, GZ, radius))
        for k, name in enumerate(names):
            lines.append('\t\t<monster name="%s" x="%d" y="0" z="%d" spawntime="%d" />' % (name, k, GZ, 180 if 'Ghost' in name else 60))
        lines.append('\t</monster>')
    lines.append('</monsters>')
    return '\n'.join(lines) + '\n'

NPC_XML = '''<?xml version="1.0"?>
<npcs>
	<npc centerx="32595" centery="32007" centerz="9" radius="0">
		<npc name="Opticorder Forge" x="0" y="0" z="9" spawntime="60" />
	</npc>
	<npc centerx="32814" centery="32901" centerz="13" radius="0">
		<npc name="Mysterious Device" x="0" y="0" z="13" spawntime="60" />
	</npc>
	<npc centerx="33927" centery="32117" centerz="15" radius="0">
		<npc name="Glimpse of Allusion" x="0" y="0" z="15" spawntime="60" />
	</npc>
	<npc centerx="33944" centery="32117" centerz="15" radius="0">
		<npc name="WOX" x="0" y="0" z="15" spawntime="60" />
	</npc>
	<npc centerx="33928" centery="32137" centerz="15" radius="0">
		<npc name="Yielothax (NPC)" x="0" y="0" z="15" spawntime="60" />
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
    with open(out.replace('.otbm', '-monster.xml'), 'w') as f:
        f.write(monster_xml())
    print('wrote %s: %d squares' % (out, len(squares)))
