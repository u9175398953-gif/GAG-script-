-- StarterPlayer/StarterPlayerScripts/GameUI.lua
-- This script creates the main UI for the Grow a Garden game

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "GameUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Background (dark overlay)
local background = Instance.new("Frame")
background.Name = "Background"
background.Size = UDim2.new(1, 0, 1, 0)
background.BackgroundColor3 = Color3.fromRGB(20, 20, 20) -- Dark color
background.BackgroundTransparency = 0.1
background.BorderSizePixel = 0
background.Parent = screenGui

-- Title at top
local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, 0, 0, 60)
titleLabel.Position = UDim2.new(0, 0, 0, 20)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "Bacon Scriptz GAG"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 48
titleLabel.Font = Enum.Font.GothamBold
titleLabel.Parent = screenGui

-- Main container for buttons
local mainContainer = Instance.new("Frame")
mainContainer.Name = "MainContainer"
mainContainer.Size = UDim2.new(0.9, 0, 0.8, 0)
mainContainer.Position = UDim2.new(0.05, 0, 0.12, 0)
mainContainer.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
mainContainer.BorderSizePixel = 2
mainContainer.BorderColor3 = Color3.fromRGB(100, 100, 100)
mainContainer.Parent = screenGui

-- UIListLayout for organizing buttons
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 15)
listLayout.FillDirection = Enum.FillDirection.Horizontal
listLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
listLayout.VerticalAlignment = Enum.VerticalAlignment.Top
listLayout.Parent = mainContainer

-- Padding for container
local containerPadding = Instance.new("UIPadding")
containerPadding.PaddingTop = UDim.new(0, 20)
containerPadding.PaddingLeft = UDim.new(0, 20)
containerPadding.PaddingRight = UDim.new(0, 20)
containerPadding.Parent = mainContainer

-- Function to create a button panel
local function createButtonPanel(panelName, items, isSpawner)
	local panel = Instance.new("Frame")
	panel.Name = panelName
	panel.Size = UDim2.new(0, 350, 0, 500)
	panel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	panel.BorderSizePixel = 2
	panel.BorderColor3 = Color3.fromRGB(120, 120, 120)
	panel.Parent = mainContainer

	-- Title
	local panelTitle = Instance.new("TextLabel")
	panelTitle.Name = "PanelTitle"
	panelTitle.Size = UDim2.new(1, 0, 0, 40)
	panelTitle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	panelTitle.Text = panelName
	panelTitle.TextColor3 = Color3.fromRGB(255, 200, 100)
	panelTitle.TextSize = 24
	panelTitle.Font = Enum.Font.GothamBold
	panelTitle.BorderSizePixel = 0
	panelTitle.Parent = panel

	-- Scroll frame for items
	local scrollFrame = Instance.new("ScrollingFrame")
	scrollFrame.Name = "ScrollFrame"
	scrollFrame.Size = UDim2.new(1, 0, 1, -40)
	scrollFrame.Position = UDim2.new(0, 0, 0, 40)
	scrollFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	scrollFrame.BorderSizePixel = 0
	scrollFrame.ScrollBarThickness = 8
	scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
	scrollFrame.Parent = panel

	-- UIListLayout for items
	local itemLayout = Instance.new("UIListLayout")
	itemLayout.Padding = UDim.new(0, 10)
	itemLayout.FillDirection = Enum.FillDirection.Vertical
	itemLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
	itemLayout.Parent = scrollFrame

	-- UIPadding for items
	local itemPadding = Instance.new("UIPadding")
	itemPadding.PaddingTop = UDim.new(0, 10)
	itemPadding.PaddingLeft = UDim.new(0, 10)
	itemPadding.PaddingRight = UDim.new(0, 10)
	itemPadding.Parent = scrollFrame

	-- Create item buttons
	for _, itemName in ipairs(items) do
		local itemButton = Instance.new("Frame")
		itemButton.Name = itemName
		itemButton.Size = UDim2.new(1, -20, 0, 120)
		itemButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
		itemButton.BorderSizePixel = 1
		itemButton.BorderColor3 = Color3.fromRGB(100, 100, 100)
		itemButton.Parent = scrollFrame

		-- Item name label
		local itemNameLabel = Instance.new("TextLabel")
		itemNameLabel.Name = "ItemName"
		itemNameLabel.Size = UDim2.new(1, 0, 0, 30)
		itemNameLabel.BackgroundTransparency = 1
		itemNameLabel.Text = itemName
		itemNameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		itemNameLabel.TextSize = 18
		itemNameLabel.Font = Enum.Font.GothamBold
		itemNameLabel.Parent = itemButton

		-- Details section
		local detailsLabel = Instance.new("TextLabel")
		detailsLabel.Name = "Details"
		detailsLabel.Size = UDim2.new(1, -10, 0, 60)
		detailsLabel.Position = UDim2.new(0, 5, 0, 30)
		detailsLabel.BackgroundTransparency = 1
		detailsLabel.Text = ""
		detailsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
		detailsLabel.TextSize = 12
		detailsLabel.Font = Enum.Font.Gotham
		detailsLabel.TextWrapped = true
		detailsLabel.TextXAlignment = Enum.TextXAlignment.Left
		detailsLabel.Parent = itemButton

		-- Set details based on type
		if isSpawner == "pet" then
			detailsLabel.Text = "Weight: Unknown\nMutation: None\nRarity: Common"
		else
			detailsLabel.Text = "Seed Type: " .. itemName .. "\nGrowth Time: 5 min"
		end

		-- Spawn button
		local spawnButton = Instance.new("TextButton")
		spawnButton.Name = "SpawnButton"
		spawnButton.Size = UDim2.new(1, -10, 0, 28)
		spawnButton.Position = UDim2.new(0, 5, 1, -33)
		spawnButton.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
		spawnButton.BorderSizePixel = 0
		spawnButton.Text = "SPAWN"
		spawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)
		spawnButton.TextSize = 14
		spawnButton.Font = Enum.Font.GothamBold
		spawnButton.Parent = itemButton

		-- Spawn button hover effect
		spawnButton.MouseEnter:Connect(function()
			spawnButton.BackgroundColor3 = Color3.fromRGB(120, 170, 255)
		end)

		spawnButton.MouseLeave:Connect(function()
			spawnButton.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
		end)

		-- Spawn button click
		spawnButton.MouseButton1Click:Connect(function()
			-- Send spawn request to server
			local spawnEvent = ReplicatedStorage:FindFirstChild("SpawnEvent")
			if spawnEvent then
				spawnEvent:FireServer(itemName, isSpawner)
			end
			print("Spawning " .. itemName)
		end)
	end

	return panel
end

-- Get pets and seeds from ReplicatedStorage
local petsFolder = ReplicatedStorage:FindFirstChild("Pets")
local seedsFolder = ReplicatedStorage:FindFirstChild("Seeds")

local petList = {}
local seedList = {}

if petsFolder then
	for _, pet in pairs(petsFolder:GetChildren()) do
		table.insert(petList, pet.Name)
	end
end

if seedsFolder then
	for _, seed in pairs(seedsFolder:GetChildren()) do
		table.insert(seedList, seed.Name)
	end
end

-- Create pet spawner panel
createButtonPanel("Pet Spawner", petList, "pet")

-- Create seed spawner panel
createButtonPanel("Seed Spawner", seedList, "seed")
