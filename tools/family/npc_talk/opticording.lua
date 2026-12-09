-- Gaia Family server: Opticording Sphere Quest check (2026-12-08). The Mysterious Ornate Chest's five walls of
-- testimony in the order of the visions, the Opticorder Forge's "isolated cradle" and "Marionettes", with the lines of
-- the TibiaWiki BR page and the TibiaWiki EN spoiler. Run from the repository root:
--   luajit tools/family/npc_talk/opticording.lua

local T = dofile("tools/family/npc_talk/npc_talk.lua")
Position = Position or function(x, y, z) return { x = x, y = y, z = z, sendMagicEffect = function() end } end
DATA_DIRECTORY = DATA_DIRECTORY or "data-otservbr-global"
dofile("data-otservbr-global/lib/others/family_opticording.lua")
local O = FamilyOpticording
local chest = T.load("data-otservbr-global/npc/mysterious_ornate_chest.lua")
local forge = T.load("data-otservbr-global/npc/opticorder_forge.lua")

local function player()
	local p = T.player({})
	local kv = {}
	rawset(p, "kvdata", kv)
	rawset(p, "kv", function() return { scoped = function() return { get = function(_, k) return kv[k] end, set = function(_, k, v) kv[k] = v end, remove = function(_, k) kv[k] = nil end } end } end)
	return p
end
local q = function(p) return p:getStorageValue(O.S.Questline) end

local p = player()
T.check("the chest is silent before the visions", chest:say(p, "hi") == "")
chest:say(p, "bye")
p:setStorageValue(O.S.Questline, 2)
rawget(p, "kvdata").order = "venore,gnomebase,fiehonja,horestis,abdendriel"
T.check("first wall (BR)", chest:say(p, "hi") == "What veils the first wall of testimony.")
T.check("a wrong name (ours)", chest:say(p, "Garsharak") == "Rejected.")
local answers = { "Zathroth", "Ferumbras", "QJ-((", "Zoralurk", "Garsharak" }
for i, a in ipairs(answers) do
	local ask = chest:say(p, "hi")
	T.check("wall " .. i .. " asked", ask == "What veils the " .. O.ORDINAL[i] .. " wall of testimony.", ask)
	T.check("wall " .. i .. " accepted (BR)", chest:say(p, a) == "Accepted.")
end
T.check("five walls", q(p) == 3)
T.check("forge question (BR/EN)", forge:say(p, "hi") == "State the meaning of walls VB and VC of testimony.")
T.check("isolated cradle (BR/EN)", forge:say(p, "isolated cradle") == "Accepted. Forge activated." and q(p) == 4)
T.check("chest asks the meaning", chest:say(p, "hi") == "State the meaning of the first five walls of testimony.")
T.check("not before the forge has aligned the sphere", chest:say(p, "marionettes") == "Rejected." and q(p) == 4)
p:setStorageValue(O.S.Questline, 5)
chest:say(p, "hi")
T.check("Marionettes (EN)", chest:say(p, "Marionettes") == "Accepted." and q(p) == 6)

local early = player()
early:setStorageValue(O.S.Questline, 2)
rawget(early, "kvdata").order = "venore"
forge:say(early, "hi")
T.check("the forge refuses before the walls (ours)", forge:say(early, "isolated cradle") == "Rejected." and q(early) == 2)
T.finish()
