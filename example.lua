local BASE = "https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/"
local Library = loadstring(game:HttpGet(BASE .. "main.lua"))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Window = Library:CreateWindow({
	Title = "Nova Hub",
	Author = "by Tweety0ff",
	Folder = "NovaUI",
	AutoUnlockMouse = true,
	UISounds = true,
})

local function character()
	return LocalPlayer.Character
end

local function humanoid()
	return character() and character():FindFirstChildOfClass("Humanoid")
end

local function rootPart()
	return character() and character():FindFirstChild("HumanoidRootPart")
end

local function notify(title, content)
	Window:Notify({ Title = title, Content = tostring(content) })
end

local function enemies()
	local list = {}
	for _, player in ipairs(Players:GetPlayers()) do
		local model = player.Character
		local body = model and model:FindFirstChildOfClass("Humanoid")
		local enemy = player ~= LocalPlayer and (LocalPlayer.Team == nil or player.Team ~= LocalPlayer.Team)
		if enemy and body and body.Health > 0 then
			table.insert(list, player)
		end
	end
	return list
end

local frames, fps, since = 0, 0, os.clock()
local counter = RunService.RenderStepped:Connect(function()
	frames += 1
	local now = os.clock()
	if now - since >= 0.5 then
		fps = math.floor(frames / (now - since) + 0.5)
		frames, since = 0, now
	end
end)

local Small = Window:SmallIsland()
Small:Stat("FPS", function() return fps end, "gauge")
Small:Stat("Ping", function() return math.floor(LocalPlayer:GetNetworkPing() * 2000) .. " ms" end, "wifi")
Small:Stat("Speed", function()
	local root = rootPart()
	if not root then return nil end
	local v = root.AssemblyLinearVelocity
	return math.floor(Vector3.new(v.X, 0, v.Z).Magnitude)
end, "zap")

local Big = Window:BigIsland({ Title = "Game info", Icon = "crosshair" })
Big:Stat("Enemies left", function() return #enemies() end, "users")
Big:Stat("Nearest", function()
	local mine = rootPart()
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

local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Section({ Title = "Modules" })

local Fov, defaultFov = 100, workspace.CurrentCamera.FieldOfView
local Zoom
Zoom = Main:Module({
	Title = "Custom FOV", Icon = "eye", Desc = "Click to enable, arrow for settings", Keybind = Enum.KeyCode.F,
	Callback = function(on) workspace.CurrentCamera.FieldOfView = on and Fov or defaultFov end,
})
Zoom:Slider({
	Title = "Value", Value = { Min = 40, Max = 120, Default = Fov },
	Callback = function(v)
		Fov = v
		if Zoom:Get() then workspace.CurrentCamera.FieldOfView = v end
	end,
})
Zoom:Toggle({ Title = "Notify on change", Keybind = true, Callback = function(on) notify("Notify on change", on) end })
Zoom:Dropdown({
	Title = "Preset", Values = { "70", "90", "120" }, Value = "90",
	Callback = function(v) notify("Preset", v) end,
})
Zoom:Input({ Title = "Note", Placeholder = "text", Callback = function(v) notify("Note", v) end })
Zoom:ColorPicker({ Title = "Color", Value = Color3.fromHex("#0091ff"), Callback = function() end })
Zoom:Button({ Title = "Reset FOV", Callback = function() workspace.CurrentCamera.FieldOfView = defaultFov end })

local Speed, defaultSpeed = 32, nil
local Walk
Walk = Main:Module({
	Title = "WalkSpeed", Icon = "zap", Keybind = Enum.KeyCode.X, KeybindMode = "Hold",
	Callback = function(on)
		local body = humanoid()
		if not body then return end
		if on then
			defaultSpeed = body.WalkSpeed
			body.WalkSpeed = Speed
		elseif defaultSpeed then
			body.WalkSpeed = defaultSpeed
		end
	end,
})
Walk:Slider({
	Title = "Speed", Value = { Min = 16, Max = 100, Default = Speed },
	Callback = function(v)
		Speed = v
		local body = humanoid()
		if Walk:Get() and body then body.WalkSpeed = v end
	end,
})

Main:Section({ Title = "Camera" })
Main:Input({
	Title = "Spectate", Icon = "search", Flag = false, Placeholder = "username",
	Callback = function(query)
		if query == "" then return end
		local needle = string.lower(query)
		for _, player in ipairs(Players:GetPlayers()) do
			local found = string.find(string.lower(player.Name), needle, 1, true)
				or string.find(string.lower(player.DisplayName), needle, 1, true)
			local body = found and player.Character and player.Character:FindFirstChildOfClass("Humanoid")
			if body then
				workspace.CurrentCamera.CameraSubject = body
				notify("Spectate", player.DisplayName)
				return
			end
		end
		notify("Spectate", "Player not found")
	end,
})
Main:Button({
	Title = "Reset camera", Icon = "camera",
	Callback = function()
		if humanoid() then workspace.CurrentCamera.CameraSubject = humanoid() end
	end,
})

Main:Section({ Title = "ESP" })

local highlights = {}
local Esp, Highlight, Outline

local function clearHighlights()
	for player, item in pairs(highlights) do
		item:Destroy()
		highlights[player] = nil
	end
end

local function updateHighlights()
	if not (Esp and Highlight and Outline and Esp:Get() and (Highlight:Get() or Outline:Get())) then
		clearHighlights()
		return
	end
	for _, player in ipairs(Players:GetPlayers()) do
		local body = player ~= LocalPlayer and player.Character
		local item = highlights[player]
		if item and item.Adornee ~= body then
			item:Destroy()
			highlights[player], item = nil, nil
		end
		if body then
			if not item then
				item = Instance.new("Highlight")
				item.Adornee = body
				item.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
				item.Parent = body
				highlights[player] = item
			end
			item.FillColor = Highlight:GetColor()
			item.FillTransparency = Highlight:Get() and 0.5 or 1
			item.OutlineColor = Outline:GetColor()
			item.OutlineTransparency = Outline:Get() and 0 or 1
		end
	end
end

Esp = Main:BigModule({
	Title = "ESP", Icon = "scan-eye", Desc = "Click to enable, arrow for modules", Keybind = true,
	Callback = function() task.defer(updateHighlights) end,
})
Highlight = Esp:ColorModule({
	Title = "Highlight", Icon = "highlighter", Color = Color3.fromRGB(255, 70, 70),
	Callback = function() task.defer(updateHighlights) end,
	ColorChanged = function() task.defer(updateHighlights) end,
})
Outline = Esp:ColorModule({
	Title = "Outline", Icon = "square", Color = Color3.fromRGB(255, 255, 255),
	Callback = function() task.defer(updateHighlights) end,
	ColorChanged = function() task.defer(updateHighlights) end,
})

local espClock = 0
local espLoop = RunService.Heartbeat:Connect(function(delta)
	espClock += delta
	if espClock > 0.5 then
		espClock = 0
		updateHighlights()
	end
end)

Main:Section({ Title = "Keybinds" })
Main:Keybind({
	Title = "Notify key", Icon = "keyboard", Value = Enum.KeyCode.G, Mode = "Press",
	Callback = function() notify("Keybind", "G pressed") end,
})
Main:Keybind({
	Title = "Toggle key", Icon = "keyboard", Value = Enum.KeyCode.H, Mode = "Toggle",
	Callback = function(on) notify("Keybind", on and "On" or "Off") end,
})
Main:Keybind({
	Title = "Hold key", Icon = "keyboard", Value = Enum.KeyCode.J, Mode = "Hold",
	Callback = function(down) notify("Keybind", down and "Held" or "Released") end,
})

local Test = Window:Tab({ Title = "Test", Icon = "flask-conical" })
Test:Section({ Title = "Elements" })
local toggle = Test:Toggle({ Title = "Toggle", Desc = "with description", Callback = function(on) notify("Toggle", on) end })
local slider = Test:Slider({ Title = "Slider", Step = 5, Value = { Min = 0, Max = 100, Default = 25 }, Callback = function() end })
local dropdown = Test:Dropdown({
	Title = "Dropdown", Values = { "Normal", "Fast", "Silent" },
	Callback = function(v) notify("Dropdown", v) end,
})
Test:Input({ Title = "Input", Placeholder = "Type here", Callback = function(v) if v ~= "" then notify("Input", v) end end })
local picker = Test:ColorPicker({ Title = "Color picker", Value = Color3.fromHex("#ff8800"), Callback = function() end })

Test:Section({ Title = "Change from code" })
Test:Button({ Title = "Set all", Icon = "wand-sparkles", Callback = function()
	toggle:Set(true)
	slider:Set(75)
	dropdown:Show("Silent")
	picker:Show(Color3.fromHex("#22cc88"))
	Zoom:Set(true)
end })

local custom
Test:Button({ Title = "Add island stat", Icon = "plus", Callback = function()
	if not custom then
		custom = Big:Stat("Clicks", nil, "mouse-pointer-click")
	end
	custom:Set(os.date("%H:%M:%S"))
end })
Test:Button({ Title = "Remove island stat", Icon = "minus", Callback = function()
	if custom then
		custom:Remove()
		custom = nil
	end
end })
Test:Button({ Title = "Popup", Icon = "triangle-alert", Callback = function()
	Window:Popup({
		Title = "Warning",
		Content = "Script made by Tweety and wq0pse",
		Type = "Warning",
		Buttons = { { Title = "Cancel" }, { Title = "OK" } },
	})
end })
Test:Button({ Title = "Notification", Icon = "bell", Callback = function()
	Window:Notify({ Title = "Nova Hub", Content = "Long notification test", Duration = 6, Icon = "star" })
end })

local Settings = Window:Tab({ Title = "Settings", Icon = "settings" })
Settings:Section({ Title = "Appearance", Open = false })
local DEFAULT_MARK = " (default)"
local function themeLabels()
	local list, default = {}, Window:GetDefaultTheme()
	for _, name in ipairs(Window:GetThemes()) do
		table.insert(list, name == default and name .. DEFAULT_MARK or name)
	end
	return list
end
local function themeLabel(name)
	return name == Window:GetDefaultTheme() and name .. DEFAULT_MARK or name
end
local themeList
themeList = Settings:Dropdown({
	Title = "Theme", Icon = "palette", Flag = false, Values = themeLabels(), Value = themeLabel(Window:GetTheme()),
	Callback = function(label) Window:SetTheme((label:gsub("%s*%(default%)$", ""))) end,
})
local low, high = Window:GetTransparencyRange()
local transparency = Settings:Slider({
	Title = "Transparency", Icon = "blend", Flag = false,
	Value = { Min = low, Max = high, Default = Window:GetTransparency() },
	Callback = function(v) Window:SetTransparency(v) end,
})

Settings:Button({ Title = "Set default theme", Icon = "star", Callback = function()
	local name = Window:GetTheme()
	local ok = Window:SetDefaultTheme(name)
	if ok then
		themeList:Refresh(themeLabels())
		themeList:Show(themeLabel(name))
	end
	notify("Theme", ok and ("Default: " .. name) or "writefile is not supported")
end })

Settings:Section({ Title = "Theme editor", Open = false })
local labels = { Slider = "Accent", Dialog = "Panels", Muted = "Secondary text" }
local pickers = {}
for _, key in ipairs(Window:GetThemeKeys()) do
	pickers[key] = Settings:ColorPicker({
		Title = labels[key] or key, Flag = false, Value = Window:GetThemeColor(key),
		Callback = function(value) Window:SetThemeColor(key, value) end,
	})
end
Settings:Button({ Title = "Save theme", Icon = "save", Callback = function()
	notify("Theme", Window:SaveTheme() and "Saved" or "writefile is not supported")
end })
Settings:Button({ Title = "Reset theme", Icon = "rotate-ccw", Callback = function() Window:ResetTheme() end })

Window:OnThemeChanged(function(name)
	themeList:Show(themeLabel(name))
	local newLow, newHigh = Window:GetTransparencyRange()
	transparency:SetRange(newLow, newHigh, Window:GetTransparency())
	for key, item in pairs(pickers) do
		item:Show(Window:GetThemeColor(key))
	end
end)

Settings:Section({ Title = "Islands", Open = false })
Settings:Toggle({ Title = "Small island", Flag = "SmallIsland", Value = true, Callback = function(on) Small:SetVisible(on) end })
Settings:Toggle({ Title = "Big island", Flag = "BigIsland", Value = true, Callback = function(on) Big:SetVisible(on) end })

Settings:Section({ Title = "Notifications", Open = false })
Settings:Dropdown({
	Title = "Position", Icon = "layout-grid", Flag = false, Values = Window:GetNotifyPositions(), Value = "Top Right",
	Callback = function(name)
		Window:SetNotifyPosition(name)
		notify("Position", name)
	end,
})
Settings:Dropdown({
	Title = "Sound", Icon = "volume-2", Flag = false, Values = Window:GetNotifySounds(), Value = "Ping",
	Callback = function(name)
		Window:SetNotifySound(name)
		notify("Sound", name)
	end,
})

Settings:Section({ Title = "Interface", Open = false })
Settings:Toggle({
	Title = "UI sounds", Icon = "volume-2", Flag = "UISounds", Value = true,
	Callback = function(on) Window:SetUISounds(on) end,
})
Settings:Slider({
	Title = "UI sound volume", Icon = "volume-1", Flag = "UIVolume", Step = 5, Value = { Min = 0, Max = 100, Default = 50 },
	Callback = function(v) Window:SetUIVolume(v / 100) end,
})
Settings:Toggle({
	Title = "Auto unlock mouse", Icon = "mouse-pointer-2", Flag = "AutoUnlock", Value = true,
	Callback = function(on) Window:SetAutoUnlockMouse(on) end,
})

Settings:Section({ Title = "Configs", Open = false })
local configName = Settings:Input({ Title = "Config name", Flag = false, Placeholder = "default", Callback = function() end })
local configList = Settings:Dropdown({ Title = "Saved configs", Flag = false, Values = Window:GetConfigs(), Callback = function() end })

local function selectedName()
	local typed = configName:Get()
	return typed ~= "" and typed or configList:Get()
end

Settings:Button({ Title = "Save config", Icon = "save", Callback = function()
	local name = selectedName()
	if name == "-" then name = "default" end
	local ok = Window:SaveConfig(name)
	configList:Refresh(Window:GetConfigs())
	notify("Config", ok and ("Saved: " .. name) or "Save failed")
end })
Settings:Button({ Title = "Load config", Icon = "folder-open", Callback = function()
	local name = configList:Get()
	notify("Config", Window:LoadConfig(name) and ("Loaded: " .. name) or "Nothing to load")
end })
Settings:Button({ Title = "Autoload selected", Icon = "repeat", Callback = function()
	local name = configList:Get()
	notify("Config", Window:SetAutoload(name) and ("Autoload: " .. name) or "Select a config")
end })
Settings:Button({ Title = "Delete config", Icon = "trash-2", Callback = function()
	local name = configList:Get()
	local ok = Window:DeleteConfig(name)
	configList:Refresh(Window:GetConfigs())
	notify("Config", ok and ("Deleted: " .. name) or "Nothing to delete")
end })

Settings:Slider({
	Title = "Sound volume", Icon = "volume-1", Flag = false, Step = 5, Value = { Min = 0, Max = 100, Default = 50 },
	Callback = function(v) Window:SetNotifyVolume(v / 100) end,
})

Settings:Section({ Title = "Script", Open = false })
Settings:Button({ Title = "Unload", Icon = "log-out", Callback = function() Window:Destroy() end })

Window.OnDestroy = function()
	counter:Disconnect()
	espLoop:Disconnect()
	clearHighlights()
	if humanoid() then workspace.CurrentCamera.CameraSubject = humanoid() end
end

Window:LoadAutoload()

Window:Popup({
	Title = "Warning",
	Content = "Script made by Tweety and wq0pse",
	Type = "Warning",
	Buttons = { { Title = "OK" } },
})
