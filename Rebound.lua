---====== Initialize ======---
local gameData = game.ReplicatedStorage:WaitForChild("GameData")
local latestRoom = gameData:WaitForChild("LatestRoom")

local spawnCount = 0
local maxSpawn = 4 -- 1 initial spawn + 3 comebacks
local isEntityActive = false
local roomConnection

---====== Load Modules Once ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner/refs/heads/main/init.luau"))()
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

---====== Core Functions ======---
local function SpawnEntity()
	if isEntityActive or spawnCount >= maxSpawn then return end
	
	isEntityActive = true
	spawnCount = spawnCount + 1
	print("Spawning Rebound! Current spawn count: " .. spawnCount .. " of " .. maxSpawn)
	
	local TweenService = game:GetService("TweenService")

	---====== Helper Audio Functions ======---
	local function GetGitSound(GithubSnd, SoundName)
		local url = GithubSnd
		if not isfile(SoundName .. ".mp3") then
			writefile(SoundName .. ".mp3", game:HttpGet(url))
		end
		local sound = Instance.new("Sound")
		sound.SoundId = (getcustomasset or getsynasset)(SoundName .. ".mp3")
		return sound
	end
  
	---====== Intro Warning (First Spawn Only) ======---
	if spawnCount == 1 then
		local Reboundcolor = Instance.new("ColorCorrectionEffect", game.Lighting) 
		game.Debris:AddItem(Reboundcolor, 24)
		Reboundcolor.Name = "Warn"
		Reboundcolor.TintColor = Color3.fromRGB(65, 138, 255) 
		Reboundcolor.Saturation = -0.7 
		Reboundcolor.Contrast = 0.2

		TweenService:Create(Reboundcolor, TweenInfo.new(15), {TintColor = Color3.fromRGB(255, 255, 255), Saturation = 0, Contrast = 0}):Play()
		local TW = TweenService:Create(game.Lighting.MainColorCorrection, TweenInfo.new(5), {TintColor = Color3.fromRGB(255, 255, 255)})
		TW:Play()

		local cue1 = Instance.new("Sound")
		cue1.Parent = game.Workspace
		cue1.Name = "Scream"
		cue1.SoundId = "rbxassetid://9114397505"
		local distort = Instance.new("DistortionSoundEffect", cue1)
		distort.Level = 1
		local distort2 = Instance.new("DistortionSoundEffect", cue1)
		distort2.Level = 1
		local pitch = Instance.new("PitchShiftSoundEffect", cue1)
		pitch.Octave = 0.5
		local pitch2 = Instance.new("PitchShiftSoundEffect", cue1)
		pitch2.Octave = 0.5
		local pitch3 = Instance.new("PitchShiftSoundEffect", cue1)
		pitch3.Octave = 0.5
		cue1.Volume = 0.1
		cue1:Play()
		
		local cue2 = GetGitSound("https://github.com/thelostw3r/ScriptsForMyModes/blob/main/ReboundWarning.mp3?raw=true", "ReboundWarning")
		cue2.Parent = game.Workspace
		cue2.Name = "Spawn"
		cue2.Volume = 2
		cue2.TimePosition = 0
		cue2.PlaybackSpeed = 1
		cue2:Play()

		local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
		local camara = game.Workspace.CurrentCamera
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
			camara.CFrame = camara.CFrame * shakeCf
		end)
		
		camShake:Start()
		camShake:ShakeOnce(10, 3, 0.1, 6, 2, 0.5)
		
		task.wait(4)
	end

	---====== Create Entity ======---
	local entity = Spawner:Create({
		Entity = {
			Name = "Rebound",
			Asset = "rbxassetid://13499570750",
			HeightOffset = 0
		},
		Lights = {
			Flicker = { Enabled = false, Duration = 1 },
			Shatter = false,
			Repair = false
		},
		Earthquake = { Enabled = false },
		CameraShake = {
			Enabled = true,
			Range = 100,
			Values = {7.5, 15, 0.1, 2}
		},
		Movement = {
			Speed = 120,
			Delay = 8,
			Reversed = true
		},
		Rebounding = {
			Enabled = false,
			Type = "Ambush", 
			Min = 1,
			Max = 1,
			Delay = 2
		},
		Damage = {
			Enabled = true,
			Range = 40,
			Amount = 125
		},
		Crucifixion = {
			Enabled = true,
			Range = 40,
			Resist = false,
			Break = true
		},
		Death = {
			Type = "Guiding",
			Hints = {
				"You died to an entity known as Rebound",
				"You can tell his presence by hearing 'Thunder'",
				"He will come 3 times after his initial spawn",
				"So every time you hear the thunder, hide!"
			},
			Cause = "Rebound"
		}
	})

	---====== Callbacks ======---
	entity:SetCallback("OnSpawned", function()
		print("Entity has spawned")
		local bruh = workspace:WaitForChild("Rebound", 10):WaitForChild("RushNew", 10)
		if not bruh then return end
		
		local sound = Instance.new("Sound", workspace)
		sound.SoundId = "rbxassetid://6734393210"
		sound.Volume = 3
		sound:Play()
		local ids = Instance.new("DistortionSoundEffect", sound)
		ids.Level = 0.65
		local revers = Instance.new("ReverbSoundEffect", sound)
		revers.DecayTime = 1.5
		revers.Density = 1
		revers.Diffusion = 1
		revers.DryLevel = -6
		
		local sound1 = Instance.new("Sound", workspace)
		sound1.SoundId = "rbxassetid://5246103002"
		sound1.Volume = 3
		sound1:Play()
		local ids1 = Instance.new("DistortionSoundEffect", sound1)
		ids1.Level = 0.65
		local revers1 = Instance.new("ReverbSoundEffect", sound1)
		revers1.DecayTime = 1.5
		revers1.Density = 1
		revers1.Diffusion = 1
		revers1.DryLevel = -6
		local pitch4 = Instance.new("PitchShiftSoundEffect", sound1)
		pitch4.Octave = 0.5
		
		task.wait(2.5)
		
		local sound3 = Instance.new("Sound", workspace)
		sound3.SoundId = "rbxassetid://139319051979882"
		sound3.Volume = 5
		sound3:Play()
		local revers2 = Instance.new("ReverbSoundEffect", sound3)
		revers2.DecayTime = 1.5
		revers2.Density = 1
		revers2.Diffusion = 1
		revers2.DryLevel = -6
		
		task.wait(1.8)
		
		local move = GetGitSound("https://github.com/thelostw3r/ScriptsForMyModes/blob/main/ReboundMoving.mp3?raw=true", "ReboundMoving")
		move.Parent = bruh
		move.Name = "ReboundMoving"
		move.Volume = 1
		move.Looped = false
		move.RollOffMaxDistance = 500
		move.RollOffMinDistance = 20
		move.RollOffMode = Enum.RollOffMode.Linear
		
		local vroom = TweenService:Create(move, TweenInfo.new(2), {Volume = 1.5})
		local distort4 = Instance.new("DistortionSoundEffect", move)
		distort4.Level = 0.75
		local tree = Instance.new("TremoloSoundEffect", move)
		tree.Depth = 1
		tree.Duty = 1
		tree.Frequency = 5
		local eq = Instance.new("EqualizerSoundEffect", move)
		eq.HighGain = -10
		eq.MidGain = 10
		eq.LowGain = 10
		
		task.wait(1)
		move:Play()
		vroom:Play()
	end)

	entity:SetCallback("OnDespawned", function()
		print("Rebound despawned")
		isEntityActive = false
		
		if spawnCount >= maxSpawn and roomConnection then
			roomConnection:Disconnect()
			roomConnection = nil
			print("Rebound cycle complete!")
			
			local player = game.Players.LocalPlayer
			local hum = player and player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if hum and hum.Health > 0 then
				achievementGiver({
					Title = "Out of many Rebounds",
					Desc = "Back for more!",
					Reason = "Encounter Rebound",
					Image = "rbxassetid://2129254734"
				})
			end
		end
	end)

	entity:SetCallback("OnDamagePlayer", function(newHealth: number)
		if newHealth <= 0 then
			loadstring(game:HttpGet("https://raw.githubusercontent.com/eoyoustme/ohh/refs/heads/main/Rebound%20jumpscare"))()
		end
	end)

	---====== Run entity ======---
	entity:Run()
end

---====== Connections ======---
roomConnection = latestRoom.Changed:Connect(function()
	if not isEntityActive and spawnCount < maxSpawn then
		task.wait(1)
		SpawnEntity()
	end
end)

---====== Start Chain ======---
SpawnEntity()
