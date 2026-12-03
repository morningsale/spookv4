local Licence = ... or {}

-- Refuse to run unless init.lua authenticated this session.
if type(Licence) ~= "table" or Licence.Verified ~= true then
	return warn("[Enhancement.gg] Not authenticated.")
end
local RAW_BASE = "https://raw.githubusercontent.com/soryedforgive/enhancementgg/main"
local Directory = "enhancementgg"
local Queue = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)

if Queue and not shared.EnhancementTeleportQueued then
	shared.EnhancementTeleportQueued = true
	local Key = tostring(Licence.Key or "")
	local Valid = Key ~= "" and Key ~= "KEY-HERE" and string.match(Key, "^[%w_%-]+$") ~= nil and #Key <= 128
	local Script = if Valid
		then string.format('loadstring(game:HttpGet("%s/init.lua", true), "init")({Key = "%s"})', RAW_BASE, Key)
		else string.format('loadstring(game:HttpGet("%s/init.lua", true), "init")()', RAW_BASE)
	pcall(Queue, Script)
end

if game.GameId == 2619619496 then
	-- Fetch bedwars script fresh from raw each time
	local ok, src = pcall(game.HttpGet, game, RAW_BASE .. "/games/bedwars.luau", true)
	if ok and src then
		loadstring(src)(Licence)
	end
end
