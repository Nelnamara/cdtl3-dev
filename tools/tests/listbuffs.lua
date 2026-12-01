-- Buffs in the spell lists (Data.lua `buff = true`; WoW: Forever's Gore Drinker): while auras are secret
-- a cast in the entry's startedBy list starts the buff at its listed length, only for a character with
-- its talent. Real files, real AceDB, real event handlers. Elsewhere the lists hold no buffs.
dofile(HARNESS_DIR .. "/wow.lua")
PLAYER.class = "WARRIOR"

CDTL3DB = { profileKeys = { ["Tester - Realm"] = "Default" }, profiles = { Default = {} } }

LoadTOC(HARNESS_TOCFILE)
Login()
Advance(11)
local fails = 0
local function check(label, ok, detail)
	if not ok then fails = fails + 1 end
	print(string.format("  %-4s %s %s", ok and "ok" or "FAIL", label, detail or ""))
end
local tables = CDTL3.db.profile.tables
local base = #ERRORS
local GORE, TALENT = 1323969, 1323967
local BLOODTHIRST, BLOODRAGE, HEROIC = 23881, 2687, 78

local function clear(t) for k in pairs(t) do t[k] = nil end end
local function live(name) return CDTL3:GetExistingCooldown(name, "buffs") end
local function saved(name) return CDTL3:GetSpellSettings(name, "buffs") end
local function clearLive()
	for i = #CDTL3.cooldowns, 1, -1 do
		local cd = CDTL3.cooldowns[i]
		if cd.icon and cd.icon.Hide then pcall(cd.icon.Hide, cd.icon) end
		table.remove(CDTL3.cooldowns, i)
	end
end
local function reset()
	clear(tables["buffs"]); clear(tables["spells"])
	clearLive()
	CDTL3.spellCastTimes = {}
	CDTL3.recentAuras = {}
	TARGET = nil
	SECRET_AURAS = true
	AURAS = { HELPFUL = {}, HARMFUL = {} }
	KNOWN[TALENT] = true
end
local function declare(id, name)
	SPELLINFO[id] = { name, 136000 }
	KNOWN[id] = true
	BASECD[id] = 0
end
declare(BLOODTHIRST, "Bloodthirst"); declare(BLOODRAGE, "Bloodrage"); declare(HEROIC, "Heroic Strike")
SPELLINFO[GORE] = { "Gore Drinker", 135727 }
local function cast(id) FireEvent("UNIT_SPELLCAST_SUCCEEDED", "player", "Cast-" .. id, id) end
local function poll(f, seconds)
	for _ = 1, math.floor(seconds / 0.02 + 0.5) do NOW = NOW + 0.02; f.__scripts.OnUpdate(f, 0.02) end
end

local listed
for _, s in ipairs(CDTL3.spellData) do
	if s.buff then listed = s end
end

print("[list buffs " .. FLAVOR .. "]")
if CDTL3.isForever then
	check("Forever's Warrior list carries Gore Drinker as a buff", listed and listed.id == GORE and listed.bCD == 8000 and listed.talent == TALENT)

	reset()
	cast(BLOODTHIRST)
	local s, f = saved("Gore Drinker"), live("Gore Drinker")
	check("secret auras, talent known: Bloodthirst saves Gore Drinker", s ~= nil and s.bCD == 8000 and s.id == GORE and not s.ignored,
		s and string.format("bCD=%s ignored=%s", tostring(s.bCD), tostring(s.ignored)) or "not saved")
	check("  and starts an 8 s timer", f ~= nil and f.data.baseCD == 8, f and tostring(f.data.baseCD) or "no frame")
	check("  listed for this character", s and CDTL3:IsUsedBy("buffs", GORE) == true)

	poll(f, 3)
	local before = f.data.currentCD
	cast(BLOODRAGE)
	check("Bloodrage 3 s later restarts it", live("Gore Drinker") == f and f.data.currentCD > before + 2,
		string.format("before=%.2f after=%.2f", before, f.data.currentCD))
	check("  still one Gore Drinker frame", #(function() local n = {}; for _, cd in ipairs(CDTL3.cooldowns) do if cd.data and cd.data.name == "Gore Drinker" then n[#n + 1] = cd end end; return n end)() == 1)

	poll(f, 9)
	cast(HEROIC)
	check("Heroic Strike doesn't start it", live("Gore Drinker") == nil or (live("Gore Drinker").data.currentCD or 0) <= 0.05)

	reset()
	KNOWN[TALENT] = nil
	cast(BLOODTHIRST)
	check("without the talent: nothing saved, no timer", saved("Gore Drinker") == nil and live("Gore Drinker") == nil)

	reset()
	SECRET_AURAS = false
	cast(BLOODTHIRST)
	check("readable auras: left to UNIT_AURA, no timer", live("Gore Drinker") == nil and saved("Gore Drinker") == nil)

	reset()
	cast(BLOODTHIRST)
	local e = saved("Gore Drinker")
	clearLive()
	e.ignored = true
	cast(BLOODTHIRST)
	check("ignored in Filters: no timer", live("Gore Drinker") == nil)

	reset()
	CDTL3.db.profile.global["buffs"]["enabled"] = false
	cast(BLOODTHIRST)
	check("buffs turned off: nothing saved, no timer", saved("Gore Drinker") == nil and live("Gore Drinker") == nil)
	CDTL3.db.profile.global["buffs"]["enabled"] = true

	reset()
	SPELLCD[BLOODTHIRST] = { startTime = NOW, duration = 6, isEnabled = true }
	local ok = pcall(CDTL3.ScanSharedSpellCooldown, CDTL3, "Bloodthirst", 6)
	check("shared cooldown scan never saves the buff as a spell", ok and CDTL3:GetSpellSettings("Gore Drinker", "spells") == nil)
else
	check("no buffs in this client's lists", listed == nil)
	reset()
	cast(BLOODTHIRST)
	check("Bloodthirst starts no Gore Drinker", live("Gore Drinker") == nil and saved("Gore Drinker") == nil)
end
SECRET_AURAS = false

print(string.format("RESULT listbuffs %s: fails=%d lua errors=%d", FLAVOR, fails, #ERRORS - base))
