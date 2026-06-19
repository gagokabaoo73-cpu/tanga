-- --- LOCAL SCRIPT (CLIENT SIDE ONLY) ---
-- Place this script in: StarterPlayer > StarterPlayerScripts
-- This effect is purely visual and is NOT seen by the server or other players.

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local localPlayer = Players.LocalPlayer
local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()

-- --- CONFIGURATION ---
local GIANT_SCALE = 100 -- Set the multiplier (e.g., 100x larger)
local DETECTION_RADIUS = 200 -- How close (in studs) you must be to the plots for them to instantly scale up

-- Valid fruit names in GAG2 to apply the effect to
local TARGET_FRUIT_NAMES = {
	"Dragon Fruit", "Pomegranate", "Cherry", 
	"Mango", "Horned Melon", "Acorn", 
	"Glow Mushroom"
}

-- Ensure this folder exists where your plots/crops are kept in workspace.
-- If the game uses a different name, update this folder path.
local gardenPlotsFolder = Workspace:WaitForChild("GardenPlots") 

-- --- FUNCTIONALITY ---

-- Check if the object name matches GAG2 fruit types
local function isTargetFruit(object)
	for _, fruitName in ipairs(TARGET_FRUIT_NAMES) do
		-- This check allows "Golden Mango" or "Rainbow Dragon Fruit" to work as well
		if string.find(object.Name, fruitName) then
			return true
		end
	end
	return false
end

-- Instantly apply the 100x scale
local function applyGiantScale(fruit)
	if fruit:IsA("Model") then
		-- Modern Roblox Model Scaling
		fruit:ScaleTo(GIANT_SCALE)
		-- Optional: Keep collision disabled on client to prevent clipping issues
		for _, part in ipairs(fruit:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	elseif fruit:IsA("BasePart") then
		-- Single Part Scaling
		fruit.Size = fruit.Size * GIANT_SCALE
		fruit.CanCollide = false
	end
end

-- Wait for everything to load, then run the scan
task.wait(2) -- Small initial delay to allow workspace loads
print("Visual 100x Giant Fruit script activated.")

-- 1. Scan and instantly resize fruits that already exist
for _, item in ipairs(gardenPlotsFolder:GetChildren()) do
	if isTargetFruit(item) then
		applyGiantScale(item)
	end
end

-- 2. Watch for new fruits spawning (as they grow in GAG2) and resize them instantly
gardenPlotsFolder.ChildAdded:Connect(function(newItem)
	task.wait(0.1) -- Small delay to ensure model structure is loaded
	if isTargetFruit(newItem) then
		applyGiantScale(newItem)
	end
end)
