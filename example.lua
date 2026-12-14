local BASE = "https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/"
local Library = loadstring(game:HttpGet(BASE .. "main.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local Window = Library:CreateWindow({ Title = "Nova Hub", Author = "by Tweety0ff" })

local LocalPlayer = Players.LocalPlayer

local frames, fps, since = 0, 0, os.clock()
local counter = RunService.RenderStepped:Connect(function()
	frames += 1
	local now = os.clock()
	if now - since >= 0.5 then
		fps = math.floor(frames / (now - since) + 0.5)
		frames, since = 0, now
	end
end)

local function enemies()
	local list = {}
	for _, player in ipairs(Players:GetPlayers()) do
		local character = player.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local enemy = player ~= LocalPlayer and (LocalPlayer.Team == nil or player.Team ~= LocalPlayer.Team)
		if enemy and humanoid and humanoid.Health > 0 then
			table.insert(list, player)
		end
	end
	return list
end

local Small = Window:SmallIsland()
Small:Stat("FPS", function() return fps end, "gauge")
Small:Stat("Ping", function() return math.floor(LocalPlayer:GetNetworkPing() * 2000) .. " ms" end, "wifi")

local Big = Window:BigIsland({ Title = "Game info", Icon = "crosshair" })
Big:Stat("Enemies left", function() return #enemies() end, "users")
Big:Stat("Nearest", function()
	local mine = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
	if not mine then return nil end
	local name, best = nil, math.huge
	for _, player in ipairs(enemies()) do
		local root = player.Character:FindFirstChild("HumanoidRootPart")
		local distance = root and (root.Position - mine.Position).Magnitude
		if distance and distance < best then
			name, best = player.DisplayName, distance
		end
	end
	return name and (name .. " " .. math.floor(best) .. "m")
end, "map-pin")

Window.OnDestroy = function()
	counter:Disconnect()
end

local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Section({ Title = "Functions" })

local Fov = 100
local Zoom
Zoom = Main:Module({
	Title = "Custom FOV", Icon = "eye", Desc = "Click to enable, arrow for settings",
	Callback = function(on) workspace.CurrentCamera.FieldOfView = on and Fov or 70 end,
})
Zoom:Toggle({ Title = "Notify on change", Callback = function(on) print(on) end })
Zoom:Slider({
	Title = "Value", Value = { Min = 40, Max = 120, Default = Fov },
	Callback = function(v)
		Fov = v
		if Zoom:Get() then workspace.CurrentCamera.FieldOfView = v end
	end,
})

Main:Toggle({ Title = "Example toggle", Desc = "Put your function here", Callback = function(on) print(on) end })
Main:Dropdown({ Title = "Mode", Values = { "Normal", "Fast", "Silent" }, Callback = function(v) print(v) end })
Main:Input({ Title = "Text", Placeholder = "Type here", Callback = function(v) print(v) end })
Main:Button({ Title = "Notify", Callback = function()
	Window:Notify({ Title = "Nova Hub", Content = "Button pressed" })
end })

Window:SettingsTab()
