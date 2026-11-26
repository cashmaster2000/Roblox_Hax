
--[[
  ROBLOX-HAX EXECUTOR LOADER
  Optimized for Synapse, Scriptware, Fluxus, etc.
 
  Instructions:
  1. Copy this entire block.
  2. Paste into your executor console.
  3. Run it in-game.
]]

local Http = game:GetService("HttpService")
local Players = game:GetService("Players")

-- Game Database
local Games = {
    [79546208627805] = { Name = "99 Nights", Url = "https://raw.githubusercontent.com/cashmaster2000/Roblox_Hax/refs/heads/main/99Nights.luau" },
    [2753915549]   = { Name = "Blox Fruits", Url = "https://raw.githubusercontent.com/cashmaster2000/Roblox_Hax/refs/heads/main/BloxFruits.luau" },
    [17625359962]  = { Name = "RIVALS", Url = "https://raw.githubusercontent.com/cashmaster2000/Roblox_Hax/refs/heads/main/Rivals.luau" }
}

local PlaceId = game.PlaceId
local CurrentGame = Games[PlaceId]

if not CurrentGame then
    warn("[ROBLOX-HAX] Unsupported Game ID: " .. tostring(PlaceId))
    return
end

print("[ROBLOX-HAX] Detected: " .. CurrentGame.Name)
print("[ROBLOX-HAX] Fetching script...")

pcall(function()
    local Response = Http:GetAsync(CurrentGame.Url)
   
    if not Response or #Response < 10 then
        warn("[ROBLOX-HAX] Failed to fetch script")
        return
    end
   
    -- Execute the fetched code
    local Func, Err = loadstring(Response)
    if Func then
        print("[ROBLOX-HAX] Executing " .. CurrentGame.Name .. "...")
        pcall(Func)
    else
        warn("[ROBLOX-HAX] Load Error: " .. tostring(Err))
    end
end)

