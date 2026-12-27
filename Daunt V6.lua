--- prevent from spawning at door 50 or 100
local LatestRoom = game:GetService("ReplicatedStorage").GameData.LatestRoom
if LatestRoom.Value ~= 50 and LatestRoom.Value ~= 100 then

--- Load spawner
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

--- Create entity
local EntityConfig = {
Model = "rbxassetid://14306732361",
CustomName = "Daunt",
Speed = 40,
DelayTime = 0,
HeightOffset = 1,
BackwardsMovement = true,
Rebounding = {
Enabled = false,
Min = 1,
Max = 1,
Delay = 0,
},
FlickerLights = { false, 0 },
BreakLights = true,
CamShake = { true, { 1.5, 20, 0.1, 1 }, 200 },
CanKill = true,
KillRange = 40,
Jumpscare = {
false,
{
Image1 = "rbxassetid://0",
Image2 = "rbxassetid://0",
Sound1 = { "0", { Volume = 1 } },
Sound2 = { "0", { Volume = 1 } },
Tease = { false, Min = 0, Max = 0 },
Flashing = { false, Color3.fromRGB(0, 0, 0) },
Shake = false,
},
},
CustomDialog = {
"You died to daunt",
"When it is near you will feel shaking",
"Hide when you feel the shake!"
},
}
---====== Safe check ======---
local entity = Spawner.createEntity(EntityConfig)
if not entity then
warn("Failed to create entity")
return
end
---====== Debug ======---
entity.Debug.OnEntitySpawned = function()
print("Entity has spawned!")
end
entity.Debug.OnEntityStartMoving = function()
print("Entity has started moving!")
end
entity.Debug.OnEntityEnteredRoom = function(room)
print("Entity has entered room!")
end
entity.Debug.OnEntityFinishedRebound = function()
print("Entity has finished rebound!")
end
entity.Debug.OnLookAtEntity = function()
print("Player has looked at entity!")
end
entity.Debug.OnDeath = function()
print("Player has died to entity!")
end
entity.Debug.OnEntityDespawned = function()
    print("Entity has despawned!")
end

---====== Run entity ======---
Spawner.runEntity(entity)
end
