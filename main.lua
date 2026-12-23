local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TextService = game:GetService("TextService")

local ICONS = {
	["triangle-alert"] = 125920361880643,
	["circle-x"] = 76821953846248,
	["circle-check"] = 85262178816537,
	["info"] = 124560466474914,
	["keyboard"] = 121474456068237,
	["bell"] = 97392696311902,
	["chevron-down"] = 134243273101015,
	["chevron-left"] = 73780377692148,
	["chevron-right"] = 92473583511724,
	["chevron-up"] = 122444883127455,
	["crosshair"] = 134242818164054,
	["layers"] = 81973586053257,
	["minus"] = 118026365011536,
	["settings"] = 80758916183665,
	["star"] = 136141469398409,
	["table"] = 109109148250737,
	["x"] = 110786993356448,
}

local DEFAULT_ICONS_URL = "https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/icons/lucide.json"

local NOTIFY_POSITIONS = { "Bottom Right", "Bottom Left", "Top Right", "Top Left" }
local NOTIFY_SOUNDS = {
	Ping = "rbxasset://sounds/electronicpingshort.wav",
	Click = "rbxasset://sounds/clickfast.wav",
	Switch = "rbxasset://sounds/switch.wav",
	Button = "rbxasset://sounds/button.wav",
	Bass = "rbxasset://sounds/bass.wav",
	Snap = "rbxasset://sounds/snap.mp3",
	Oof = "rbxasset://sounds/uuhhh.mp3",
	Victory = "rbxasset://sounds/victory.wav",
}
local UI_SOUNDS = {
	Open = { "rbxasset://sounds/switch.wav", 1.25, 0.6 },
	Close = { "rbxasset://sounds/switch.wav", 0.8, 0.6 },
	Click = { "rbxasset://sounds/button.wav", 1, 0.5 },
	On = { "rbxasset://sounds/clickfast.wav", 1.3, 0.5 },
	Off = { "rbxasset://sounds/clickfast.wav", 0.8, 0.5 },
	Tab = { "rbxasset://sounds/clickfast.wav", 1, 0.35 },
	Panel = { "rbxasset://sounds/button.wav", 1.4, 0.4 },
}
local BUILTIN_SOUND_ORDER = { "Ping", "Click", "Switch", "Button", "Bass", "Snap", "Oof", "Victory" }
local TweenService = game:GetService("TweenService")

local hex = Color3.fromHex
local THEME_KEYS = { "Background", "Text", "Muted", "Slider", "Toggle", "Dialog" }
local THEME_NAMES = { "Dark", "Liquid Glass", "Catppuccin", "Tokyo Night", "Dracula", "Nord", "Rose Pine", "Custom" }

local function palette(background, textColor, muted, toggle, slider, dialog)
	return {
		Background = hex(background), Text = hex(textColor), Muted = hex(muted), Toggle = hex(toggle),
		Slider = hex(slider), Dialog = hex(dialog), Rim = 0.88, Sheen = 1, Glow = 0.45, Glass = false,
	}
end

local Themes = {
	["Dark"] = palette("101010", "FFFFFF", "a1a1aa", "33C759", "0091FF", "1a1a1a"),
	["Liquid Glass"] = palette("0b0b0d", "FFFFFF", "d4d4d8", "34d399", "d4d4d8", "1c1c1f"),
	["Catppuccin"] = palette("1e1e2e", "cdd6f4", "a6adc8", "a6e3a1", "cba6f7", "313244"),
	["Tokyo Night"] = palette("1a1b26", "c0caf5", "7982a9", "9ece6a", "7aa2f7", "24283b"),
	["Dracula"] = palette("282a36", "f8f8f2", "9ea8c7", "50fa7b", "bd93f9", "343746"),
	["Nord"] = palette("2e3440", "eceff4", "aab4c5", "a3be8c", "88c0d0", "3b4252"),
	["Rose Pine"] = palette("191724", "e0def4", "908caa", "9ccfd8", "ebbcba", "26233a"),
}
local glass = Themes["Liquid Glass"]
glass.Rim, glass.Sheen, glass.Glow, glass.Glass = 0.1, 0.88, 0.78, true
Themes.Custom = table.clone(Themes.Dark)
local WHITE = Color3.new(1, 1, 1)

local function tween(o, props, t, style, direction)
	local tw = TweenService:Create(o, TweenInfo.new(t or 0.25, style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

local function isPress(i)
	return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end

local function isMove(i)
	return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
end

local function call(fn, ...)
	if fn then task.spawn(fn, ...) end
end

local Library = {}

function Library:CreateWindow(config)
	config = config or {}
	local env = typeof(getgenv) == "function" and getgenv() or _G
	local root = tostring(config.Folder or "NovaUI"):gsub("[^%w%-_ ]", "")
	if root == "" then root = "NovaUI" end
	local envKey = "NovaWindow_" .. root
	local THEME_FILE = root .. "/theme.json"
	local DEFAULT_THEME_FILE = root .. "/default_theme.txt"
	local SOUND_FOLDER = root .. "/sounds"
	local configFolder = root .. "/configs"
	local ICON_FILE = root .. "/icons.json"
	local customIcons = {}

	local function mergeIcons(raw)
		local ok, data = pcall(HttpService.JSONDecode, HttpService, raw)
		if not ok or type(data) ~= "table" then return false end
		for k, v in pairs(data) do
			if type(k) == "string" and type(v) == "number" then ICONS[k] = v end
		end
		return true
	end

	do
		local loaded = false
		if config.Icons ~= false then
			if isfile and readfile and isfile(ICON_FILE) then
				local ok, raw = pcall(readfile, ICON_FILE)
				loaded = ok and mergeIcons(raw)
			end
			if not loaded and game.HttpGet then
				local ok, raw = pcall(game.HttpGet, game, config.IconsUrl or DEFAULT_ICONS_URL)
				if ok and type(raw) == "string" and mergeIcons(raw) then
					loaded = true
					if writefile then
						pcall(function()
							if makefolder and not (isfolder and isfolder(root)) then makefolder(root) end
							writefile(ICON_FILE, raw)
						end)
					end
				end
			end
		end
		for k, v in pairs(config.CustomIcons or {}) do customIcons[tostring(k):lower()] = v end
	end
	if env[envKey] then
		pcall(function() env[envKey]:Destroy(true) end)
		env[envKey] = nil
	end

	local saved = false
	pcall(function()
		if not (isfile and isfile(THEME_FILE)) then return end
		local data = HttpService:JSONDecode(readfile(THEME_FILE))
		Themes.Custom = table.clone(data.Glass and Themes["Liquid Glass"] or Themes.Dark)
		for _, key in ipairs(THEME_KEYS) do
			Themes.Custom[key] = hex(data[key])
		end
		saved = true
	end)

	local defaultTheme
	pcall(function()
		if isfile and isfile(DEFAULT_THEME_FILE) then defaultTheme = readfile(DEFAULT_THEME_FILE) end
	end)

	local Window, connections, tabs = {}, {}, {}
	local cleanups = {}
	local activeCount = 0
	local hudBackgrounds, islands = {}, {}
	local themeListeners = {}
	local themeName = Themes[config.Theme] and config.Theme or Themes[defaultTheme] and defaultTheme or saved and "Custom" or "Dark"
	local bindings, redraws = {}, {}

	local function theme()
		return Themes[themeName]
	end

	local function paint(obj, prop, key)
		if key == "White" then
			obj[prop] = WHITE
			return
		end
		obj[prop] = theme()[key]
		table.insert(bindings, { obj, prop, key })
	end

	local function connect(signal, fn)
		local c = signal:Connect(fn)
		table.insert(connections, c)
	end

	local function create(class, props, parent)
		local i = Instance.new(class)
		if i:IsA("GuiObject") then i.BorderSizePixel = 0 end
		for k, v in pairs(props or {}) do i[k] = v end
		i.Parent = parent
		return i
	end

	local function corner(parent, radius)
		return create("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
	end

	local function squircle(parent, radius, key, transparency, props, clickable)
		local f = create(clickable and "TextButton" or "Frame", { BackgroundTransparency = transparency or 0 }, parent)
		if clickable then
			f.AutoButtonColor = false
			f.Text = ""
		end
		for k, v in pairs(props or {}) do f[k] = v end
		corner(f, radius)
		paint(f, "BackgroundColor3", key)
		return f
	end

	local function outline(parent, radius, transparency)
		return create("UIStroke", {
			Color = WHITE, Transparency = transparency or 0.9, Thickness = 1,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		}, parent)
	end

	local function text(parent, value, size, props, key)
		local t = create("TextLabel", {
			BackgroundTransparency = 1, Text = value, TextSize = size,
			Font = Enum.Font.BuilderSansMedium, TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
		}, parent)
		for k, v in pairs(props or {}) do t[k] = v end
		paint(t, "TextColor3", key or "Text")
		return t
	end

	local function resolveIcon(name)
		if type(name) == "number" then return "rbxassetid://" .. name end
		if type(name) ~= "string" or name == "" then return nil end
		if name:find("^rbxasset") or name:find("^https?://") then return name end
		if name:find("^%d+$") then return "rbxassetid://" .. name end
		name = name:gsub("^lucide[:%-]", ""):lower():gsub("[%s_]+", "-")
		local id = customIcons[name] or ICONS[name]
		return id and ("rbxassetid://" .. id) or nil
	end

	local function icon(parent, name, size, props, key, fallback)
		local image = resolveIcon(name)
		if not image then
			return text(parent, fallback or "", size, props, key)
		end
		local i = create("ImageLabel", { BackgroundTransparency = 1, Image = image }, parent)
		for k, v in pairs(props or {}) do
			if k ~= "TextXAlignment" then i[k] = v end
		end
		paint(i, "ImageColor3", key or "Text")
		return i
	end

	local function centered(size, x, y)
		return {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(x.Scale, x.Offset, y.Scale, y.Offset),
			Size = UDim2.fromOffset(size, size), TextXAlignment = Enum.TextXAlignment.Center,
		}
	end

	local uiSoundsOn, uiVolume = config.UISounds ~= false, 0.5
	local uiSounds = {}
	local function playUI(kind)
		if not uiSoundsOn then return end
		local def = UI_SOUNDS[kind]
		if not def then return end
		local snd = uiSounds[kind]
		if not snd then
			snd = create("Sound", { Name = root .. "UI" .. kind, SoundId = def[1], PlaybackSpeed = def[2] }, SoundService)
			uiSounds[kind] = snd
		end
		snd.Volume = def[3] * uiVolume * 2
		SoundService:PlayLocalSound(snd)
	end

	function Window:SetUISounds(on)
		uiSoundsOn = on == true
	end

	function Window:SetUIVolume(volume)
		uiVolume = math.clamp(volume, 0, 1)
	end

	local function drag(handle, start, move, stop)
		local active, origin
		connect(handle.InputBegan, function(i)
			if isPress(i) then
				active, origin = true, i.Position
				start(i.Position)
			end
		end)
		connect(UIS.InputChanged, function(i)
			if active and isMove(i) then move(i.Position, i.Position - origin) end
		end)
		connect(UIS.InputEnded, function(i)
			if active and isPress(i) then
				active = false
				if stop then stop() end
			end
		end)
	end

	local parent = typeof(gethui) == "function" and gethui()
		or Players.LocalPlayer:WaitForChild("PlayerGui")
	local old = parent:FindFirstChild(root)
	if old then old:Destroy() end
	local gui = create("ScreenGui", {
		Name = root, ResetOnSpawn = false, IgnoreGuiInset = true,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
	}, parent)

	local W, H = 600, 430
	local main = create("CanvasGroup", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(W, H), BackgroundTransparency = 1, Active = true, GroupTransparency = 1,
	}, gui)
	local background = squircle(main, 26, "Background", 0, { Size = UDim2.fromScale(1, 1) })
	corner(main, 26)
	local sheen = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BackgroundTransparency = theme().Sheen }, main)
	corner(sheen, 26)
	create("UIGradient", {
		Rotation = 70,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.45, 0.85), NumberSequenceKeypoint.new(1, 0.4),
		}),
	}, sheen)
	local gloss = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, Visible = theme().Glass }, main)
	corner(gloss, 26)
	create("UIGradient", {
		Rotation = 90,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.1, 0.9), NumberSequenceKeypoint.new(0.35, 0.97),
			NumberSequenceKeypoint.new(0.8, 0.99), NumberSequenceKeypoint.new(1, 0.9),
		}),
	}, gloss)
	local rim = outline(main, 26, theme().Rim)
	local rimGradient = create("UIGradient", {
		Enabled = theme().Glass,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.25, 0.92), NumberSequenceKeypoint.new(0.5, 0.05),
			NumberSequenceKeypoint.new(0.75, 0.92), NumberSequenceKeypoint.new(1, 0),
		}),
	}, rim)
	TweenService:Create(rimGradient, TweenInfo.new(9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()

	local scale = create("UIScale", {}, main)
	local function fitValue()
		local v = gui.AbsoluteSize
		if v.X > 0 then return math.min(1, (v.X - 24) / W, (v.Y - 24) / H) end
		return 1
	end
	connect(gui:GetPropertyChangedSignal("AbsoluteSize"), function() scale.Scale = fitValue() end)

	local top = create("Frame", { Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1, Active = true }, main)
	text(top, config.Title or "Nova Hub", 18, {
		Position = UDim2.fromOffset(20, 11), Size = UDim2.new(1, -120, 0, 20), Font = Enum.Font.BuilderSansBold,
	})
	text(top, config.Author or "", 13, {
		Position = UDim2.fromOffset(20, 31), Size = UDim2.new(1, -120, 0, 16),
	}, "Muted")

	local function spring(obj, stiffness, damping)
		local anchor = obj.Position
		local position, velocity, goal = Vector2.zero, Vector2.zero, nil
		local function apply()
			obj.Position = UDim2.new(anchor.X.Scale, position.X, anchor.Y.Scale, position.Y)
		end
		connect(RunService.RenderStepped, function(dt)
			if not goal then return end
			local steps = math.clamp(math.ceil(dt * 240), 1, 16)
			local h = dt / steps
			for _ = 1, steps do
				velocity += ((goal - position) * stiffness - velocity * damping) * h
				position += velocity * h
			end
			if (goal - position).Magnitude < 0.05 and velocity.Magnitude < 0.5 then
				position, velocity = goal, Vector2.zero
				apply()
				goal = nil
				return
			end
			apply()
		end)
		return {
			to = function(v) goal = v end,
			snap = function(v)
				position, velocity, goal = v, Vector2.zero, nil
				apply()
			end,
			get = function() return position end,
		}
	end

	local mainSpring = spring(main, 625, 50)
	local start
	drag(top, function()
		start = mainSpring.get()
	end, function(_, d)
		mainSpring.to(start + Vector2.new(d.X, d.Y))
	end)

	local function topButton(name, symbol, offset)
		local b = squircle(top, 10, "White", 1, {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, offset, 0.5, 0), Size = UDim2.fromOffset(32, 32),
		}, true)
		local s = create("UIScale", {}, b)
		icon(b, name, 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Muted", symbol)
		connect(b.MouseEnter, function()
			tween(b, { BackgroundTransparency = 0.88 })
			tween(s, { Scale = 1.12 }, 0.3, Enum.EasingStyle.Back)
		end)
		connect(b.MouseLeave, function()
			tween(b, { BackgroundTransparency = 1 })
			tween(s, { Scale = 1 })
		end)
		return b
	end
	local closeButton, minButton = topButton("x", "×", -28), topButton("minus", "–", -64)

	local function scroller(position, size, pad, gap)
		local s = create("ScrollingFrame", {
			Position = position, Size = size, BackgroundTransparency = 1, ScrollBarThickness = 0,
			CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, main)
		create("UIPadding", {
			PaddingLeft = UDim.new(0, pad), PaddingRight = UDim.new(0, pad),
			PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, pad),
		}, s)
		create("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, s)
		return s
	end

	local side = scroller(UDim2.fromOffset(0, 58), UDim2.new(0, 170, 1, -62), 10, 4)
	local current

	local popups = {}
	local catcher = create("TextButton", {
		Position = UDim2.fromOffset(0, 58), Size = UDim2.new(1, 0, 1, -58),
		BackgroundTransparency = 1, Text = "", ZIndex = 19, Visible = false,
	}, main)
	local function closePopup(level)
		local anyOpen = false
		for _, item in ipairs(popups) do
			if item.level >= (level or 1) then item.close() end
			anyOpen = anyOpen or item.open
		end
		catcher.Visible = anyOpen
	end
	connect(catcher.Activated, function() closePopup(1) end)

	local function popup(button, title, width, level, edge)
		local item = { level = level, open = false, offset = Vector2.zero }
		local panel = create("CanvasGroup", {
			Size = UDim2.fromOffset(width, 100), ZIndex = 20 + level, Visible = false, GroupTransparency = 1,
		}, gui)
		paint(panel, "BackgroundColor3", "Dialog")
		corner(panel, 16)
		local border = outline(panel, 16, 0.82)
		local panelScale = create("UIScale", {}, panel)
		local sink = create("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 0 }, panel)
		connect(sink.Activated, function() closePopup(level + 1) end)
		text(panel, title, 14, {
			Position = UDim2.fromOffset(14, 10), Size = UDim2.new(1, -28, 0, 18), Font = Enum.Font.BuilderSansBold,
		})
		local handle = create("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, Text = "" }, panel)
		local holder = create("ScrollingFrame", {
			Position = UDim2.fromOffset(8, 34), Size = UDim2.new(1, -16, 1, -42), BackgroundTransparency = 1,
			ScrollBarThickness = 0, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		}, panel)
		local layout = create("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, holder)
		item.holder, item.frame = holder, panel

		local function geometry()
			local k = math.max(scale.Scale, 0.01)
			local h = math.clamp(layout.AbsoluteContentSize.Y / math.max(panelScale.Scale, 0.01) + 44, 60, item.maxHeight or 320)
			local view, origin = gui.AbsoluteSize, gui.AbsolutePosition
			local x = edge.AbsolutePosition.X + edge.AbsoluteSize.X - origin.X + 8
			if x + width * k > view.X - 8 then
				local anchor = level > 1 and edge or button
				x = math.max(anchor.AbsolutePosition.X - origin.X - width * k - 8, 8)
			end
			local y = math.clamp(button.AbsolutePosition.Y - origin.Y - 6, 8, math.max(view.Y - h * k - 8, 8))
			return UDim2.fromOffset(x + item.offset.X, y + item.offset.Y), UDim2.fromOffset(width, h)
		end
		connect(layout:GetPropertyChangedSignal("AbsoluteContentSize"), function()
			if item.open then
				local position, size = geometry()
				tween(panel, { Position = position, Size = size }, 0.35)
			end
		end)

		local dragFrom
		drag(handle, function()
			dragFrom = item.offset
		end, function(_, d)
			item.offset = dragFrom + Vector2.new(d.X, d.Y)
			panel.Position = (geometry())
		end)

		function item.follow()
			if not item.open then return end
			local at = edge.AbsolutePosition
			if at ~= item.at then
				item.at = at
				panel.Position = geometry()
			end
		end

		function item.close()
			if not item.open then return end
			item.open = false
			tween(border, { Transparency = 1 }, 0.07)
			if item.onToggle then item.onToggle(false) end
			tween(panel, { GroupTransparency = 1, Position = panel.Position - UDim2.fromOffset(18, 0) }, 0.25)
			task.delay(0.25, function()
				if not item.open then panel.Visible = false end
			end)
		end

		function item.show()
			closePopup(level)
			item.offset = Vector2.zero
			item.open = true
			catcher.Visible = true
			if item.onToggle then item.onToggle(true) end
			holder.CanvasPosition = Vector2.zero
			panelScale.Scale = scale.Scale
			panel.Visible = true
			border.Transparency = 1
			tween(border, { Transparency = 0.82 }, 0.35)
			item.at = edge.AbsolutePosition
			local position, size = geometry()
			panel.Size = size
			panel.Position = position - UDim2.fromOffset(28, 0)
			panelScale.Scale = scale.Scale * 0.95
			tween(panel, { Position = position, GroupTransparency = 0 }, 0.45)
			tween(panelScale, { Scale = scale.Scale }, 0.45)
		end

		table.insert(popups, item)
		return item
	end

	connect(RunService.RenderStepped, function()
		for _, item in ipairs(popups) do item.follow() end
	end)

	local binds, listening, consumed = {}, nil, nil
	local KEY_SHORT = {
		LeftShift = "LShift", RightShift = "RShift", LeftControl = "LCtrl", RightControl = "RCtrl",
		LeftAlt = "LAlt", RightAlt = "RAlt", MouseButton2 = "MB2", MouseButton3 = "MB3", Return = "Enter",
		Zero = "0", One = "1", Two = "2", Three = "3", Four = "4", Five = "5", Six = "6", Seven = "7", Eight = "8", Nine = "9",
		Backquote = "`", Minus = "-", Equals = "=", LeftBracket = "[", RightBracket = "]", Semicolon = ";",
		Quote = "'", Comma = ",", Period = ".", Slash = "/", BackSlash = "\\", Escape = "Esc",
		Insert = "Ins", Delete = "Del", PageUp = "PgUp", PageDown = "PgDn",
	}
	local function keyLabel(name)
		return name and (KEY_SHORT[name] or name) or "None"
	end
	local function inputName(i)
		local kind = i.UserInputType
		if kind == Enum.UserInputType.Keyboard then return i.KeyCode.Name end
		if kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.MouseButton2
			or kind == Enum.UserInputType.MouseButton3 then
			return kind.Name
		end
		return nil
	end

	connect(UIS.InputBegan, function(i, processed)
		local name = inputName(i)
		if not name then return end
		if listening then
			if name == "MouseButton1" then return end
			consumed = i
			local l = listening
			listening = nil
			if name == "Escape" then
				l.cancel()
			else
				l.assign(name ~= "Backspace" and name or nil)
			end
			return
		end
		if processed then return end
		for _, b in ipairs(binds) do
			if b.key == name then b.fire(true) end
		end
	end)
	connect(UIS.InputEnded, function(i)
		local name = inputName(i)
		if not name then return end
		for _, b in ipairs(binds) do
			if b.key == name then b.fire(false) end
		end
	end)

	local flags, flagOrder = {}, {}
	local function register(o, path, get, set, late)
		if o.Flag == false then return end
		local key = o.Flag or (path .. "/" .. tostring(o.Title))
		local base, n = key, 1
		while flags[key] do
			n += 1
			key = base .. "#" .. n
		end
		flags[key] = { get = get, set = set, late = late }
		table.insert(flagOrder, key)
	end

	local function select(tab)
		if current == tab then return end
		current = tab
		for _, t in ipairs(tabs) do
			local on = t == tab
			t.page.Visible = on
			tween(t.button, { BackgroundTransparency = on and 0.88 or 1 })
			tween(t.label, { TextTransparency = on and 0 or 0.45, Position = UDim2.fromOffset(t.x + (on and 4 or 0), 0) }, 0.3)
		end
		tab.page.Position = UDim2.fromOffset(132, 58)
		tween(tab.page, { Position = UDim2.fromOffset(170, 58) }, 0.4)
		for i, s in ipairs(tab.cards) do
			s.Scale = 0.9
			task.delay((i - 1) * 0.035, tween, s, { Scale = 1 }, 0.4, Enum.EasingStyle.Back)
		end
	end

	function Window:Tab(info)
		local Tab = {}
		local page = scroller(UDim2.fromOffset(170, 58), UDim2.new(1, -174, 1, -62), 10, 7)
		page.Visible = false

		local tabButton = squircle(side, 12, "White", 1, { Size = UDim2.new(1, 0, 0, 36), LayoutOrder = #tabs }, true)
		local labelX = 12
		if info.Icon then
			labelX = 38
			icon(tabButton, info.Icon, 17, centered(17, UDim.new(0, 23), UDim.new(0.5, 0)))
		end
		local tabLabel = text(tabButton, info.Title, 15, {
			Position = UDim2.fromOffset(labelX, 0), Size = UDim2.new(1, -labelX - 8, 1, 0), TextTransparency = 0.45,
		})
		local entry = { page = page, button = tabButton, label = tabLabel, cards = {}, x = labelX }
		table.insert(tabs, entry)
		connect(tabButton.Activated, function()
			playUI("Tab")
			select(entry)
		end)

		local function build(Target, container, cards, level, edge, path)
		local order = 0
		local target = container

		local function card(o, rightSpace, extra)
			order += 1
			local head = o.Desc and 56 or 44
			local c = squircle(target, 16, "White", 0.94, {
				Size = UDim2.new(1, 0, 0, head + (extra or 0)), LayoutOrder = order, ClipsDescendants = true,
			})
			local s = create("UIScale", {}, c)
			table.insert(cards, s)
			outline(c, 16, 0.93)
			local x = 14
			if o.Icon then
				x = 44
				icon(c, o.Icon, 18, centered(18, UDim.new(0, 23), UDim.new(0, head / 2)))
			end
			text(c, o.Title, 15, { Position = UDim2.fromOffset(x, o.Desc and 10 or 12), Size = UDim2.new(1, -x - 14 - rightSpace, 0, 20) })
			if o.Desc then
				text(c, o.Desc, 13, { Position = UDim2.fromOffset(x, 30), Size = UDim2.new(1, -x - 14 - rightSpace, 0, 16) }, "Muted")
			end
			return c, head, s
		end

		local function hit(c, height, s)
			local b = create("TextButton", { Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1, Text = "" }, c)
			connect(b.MouseEnter, function() tween(c, { BackgroundTransparency = 0.89 }) end)
			connect(b.MouseLeave, function()
				tween(c, { BackgroundTransparency = 0.94 })
				tween(s, { Scale = 1 })
			end)
			connect(b.MouseButton1Down, function() tween(s, { Scale = 0.97 }, 0.1) end)
			connect(b.MouseButton1Up, function() tween(s, { Scale = 1 }, 0.35, Enum.EasingStyle.Back) end)
			return b
		end

		local function makeBind(c, head, o, margin, ro)
			local modes = o.Modes or { "Press", "Toggle", "Hold" }
			local mode = table.find(modes, o.Mode) and o.Mode or modes[1]
			local key = o.Value
			if typeof(key) == "EnumItem" then key = key.Name end
			if key == "" or key == "None" then key = nil end
			local active, waiting = false, false
			local chip = squircle(c, 9, "White", 0.9, {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -margin, 0, head / 2), Size = UDim2.fromOffset(60, 28),
			}, true)
			local label = text(chip, "", 13, {
				Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center,
			})
			local bind = { key = key, held = false }
			local api = {}

			local function refresh()
				local value = waiting and "..." or keyLabel(key)
				if not waiting and key and mode ~= "Press" then value = value .. "  ·  " .. mode end
				label.Text = value
				local width = TextService:GetTextSize(value, 13, Enum.Font.BuilderSansMedium, Vector2.new(400, 30)).X + 22
				tween(chip, { Size = UDim2.fromOffset(math.clamp(width, 46, 170), 28) }, 0.25, Enum.EasingStyle.Back)
			end

			function bind.fire(down)
				if down then
					bind.held = true
				else
					if not bind.held then return end
					bind.held = false
				end
				if o.Handler then
					call(o.Handler, down, mode)
				elseif mode == "Press" then
					if down then call(o.Callback) end
				elseif mode == "Toggle" then
					if down then
						active = not active
						call(o.Callback, active)
					end
				else
					active = down
					call(o.Callback, down)
				end
			end
			table.insert(binds, bind)

			local function setKey(name, silent)
				if typeof(name) == "EnumItem" then name = name.Name end
				if name == "" or name == "None" then name = nil end
				key, bind.key, waiting, bind.held = name, name, false, false
				refresh()
				if not silent then call(o.Changed, key) end
			end

			function api:Set(name)
				setKey(name)
			end
			function api:Get()
				return key
			end
			function api:GetMode()
				return mode
			end
			function api:SetMode(m)
				if table.find(modes, m) then
					mode, active = m, false
					refresh()
					call(o.ModeChanged, mode)
				end
			end
			function api:GetState()
				return active
			end

			connect(chip.Activated, function()
				if waiting then return end
				playUI("Panel")
				if listening then listening.cancel() end
				waiting = true
				refresh()
				listening = {
					assign = function(name) setKey(name) end,
					cancel = function()
						waiting = false
						refresh()
					end,
				}
			end)
			connect(chip.MouseButton2Click, function()
				if #modes < 2 then return end
				playUI("Click")
				api:SetMode(modes[(table.find(modes, mode) % #modes) + 1])
			end)

			register(ro, path, function() return (key or "None") .. "|" .. mode end, function(v)
				if type(v) ~= "string" then return end
				local k, m = v:match("^([^|]*)|?(.*)$")
				if m and table.find(modes, m) then mode, active = m, false end
				setKey(k, true)
				call(o.Changed, key)
			end)
			refresh()
			return api
		end

		function Target:Section(o)
			local open = o.Open ~= false
			order += 1
			local header = create("TextButton", {
				Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "", LayoutOrder = order,
			}, container)
			text(header, o.Title, 17, { Size = UDim2.new(1, -30, 1, 0), Font = Enum.Font.BuilderSansBold })
			local at = centered(16, UDim.new(1, -16), UDim.new(0.5, 0))
			local down = icon(header, "chevron-down", 16, at, "Muted", "v")
			local right = icon(header, "chevron-right", 16, at, "Muted", ">")

			order += 1
			local wrapper = create("Frame", {
				Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, ClipsDescendants = true, LayoutOrder = order,
			}, container)
			local body = create("Frame", {
				Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, 0), BackgroundTransparency = 1,
			}, wrapper)
			local gap = 7
			create("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder }, body)

			local function height()
				local total = 0
				for _, child in ipairs(body:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible then
						total += child.Size.Y.Offset + gap
					end
				end
				return math.max(total - gap, 0) + 2
			end
			local animating = 0
			local function follow()
				if open and animating == 0 then
					wrapper.Size = UDim2.new(1, 0, 0, height())
				end
			end
			connect(body.ChildAdded, function(child)
				if not child:IsA("GuiObject") then return end
				connect(child:GetPropertyChangedSignal("Size"), follow)
				follow()
			end)
			connect(body.ChildRemoved, follow)

			local function setOpen(v, instant)
				open = v
				down.Visible, right.Visible = open, not open
				animating += 1
				local mine = animating
				if open then wrapper.Visible = true end
				local goal = UDim2.new(1, 0, 0, open and height() or 0)
				if instant then
					wrapper.Size = goal
				else
					tween(wrapper, { Size = goal }, 0.35)
				end
				task.delay(instant and 0 or 0.36, function()
					if mine ~= animating then return end
					animating = 0
					if open then follow() else wrapper.Visible = false end
				end)
			end
			connect(header.Activated, function()
				playUI("Click")
				setOpen(not open)
			end)
			setOpen(open, true)
			target = body

			local api = {}
			function api:SetOpen(v)
				setOpen(v == true)
			end
			return api
		end

		function Target:Button(o)
			local c, head, s = card(o, o.Keybind and 120 or 30)
			local arrow = icon(c, "chevron-right", 18, {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(18, 18),
			}, "Muted", "›")
			local b = hit(c, head, s)
			connect(b.MouseEnter, function() tween(arrow, { Position = UDim2.new(1, -9, 0.5, 0) }) end)
			connect(b.MouseLeave, function() tween(arrow, { Position = UDim2.new(1, -14, 0.5, 0) }) end)
			connect(b.Activated, function()
				playUI("Click")
				c.BackgroundTransparency = 0.75
				tween(c, { BackgroundTransparency = 0.94 }, 0.5)
				call(o.Callback)
			end)
			local api = {}
			if o.Keybind then
				api.Bind = makeBind(c, head, {
					Value = o.Keybind ~= true and o.Keybind or nil, Modes = { "Press" }, Mode = "Press",
					Handler = function(down)
						if down then
							playUI("Click")
							call(o.Callback)
						end
					end,
				}, 40, { Flag = o.Flag == false and false or (o.Flag and (o.Flag .. ".Key")) or nil, Title = tostring(o.Title) .. " key" })
			end
			return api
		end

		function Target:Toggle(o)
			local state = o.Value == true
			local c, head, s = card(o, o.Keybind and 136 or 56)
			local track = squircle(c, 13, "White", 0.83, {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(44, 26),
			})
			local knob = squircle(track, 11, "White", 0, { Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(2, 2) })
			local function draw(animate)
				tween(track, { BackgroundColor3 = state and theme().Toggle or WHITE, BackgroundTransparency = state and 0 or 0.83 })
				if animate then
					tween(knob, { Size = UDim2.fromOffset(30, 22), Position = UDim2.fromOffset(state and 12 or 2, 2) }, 0.14)
					task.delay(0.12, function()
						tween(knob, { Size = UDim2.fromOffset(22, 22), Position = UDim2.fromOffset(state and 20 or 2, 2) }, 0.35, Enum.EasingStyle.Back)
					end)
				else
					knob.Position = UDim2.fromOffset(state and 20 or 2, 2)
				end
			end
			table.insert(redraws, function() draw(false) end)
			local api = {}
			function api:Set(v)
				state = v == true
				draw(true)
				call(o.Callback, state)
			end
			connect(hit(c, head, s).Activated, function()
				playUI(state and "Off" or "On")
				api:Set(not state)
			end)
			table.insert(cleanups, function() if state then api:Set(false) end end)
			register(o, path, function() return state end, function(v)
				if (v == true) ~= state then api:Set(v == true) end
			end, true)
			if o.Keybind then
				api.Bind = makeBind(c, head, {
					Value = o.Keybind ~= true and o.Keybind or nil, Modes = { "Toggle", "Hold" }, Mode = o.KeybindMode or "Toggle",
					Handler = function(down, mode)
						if mode == "Hold" then
							api:Set(down)
						elseif down then
							api:Set(not state)
						end
					end,
				}, 72, { Flag = o.Flag == false and false or (o.Flag and (o.Flag .. ".Key")) or nil, Title = tostring(o.Title) .. " key" })
			end
			draw(false)
			if state then call(o.Callback, true) end
			return api
		end

		function Target:Slider(o)
			local min, max, step = o.Value.Min, o.Value.Max, o.Step or 1
			local value = o.Value.Default or min
			local c, head = card(o, 60, 20)
			local number = text(c, tostring(value), 14, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 12), Size = UDim2.fromOffset(56, 20),
				TextXAlignment = Enum.TextXAlignment.Right,
			}, "Muted")
			local track = squircle(c, 3, "White", 0.86, { Position = UDim2.fromOffset(14, head), Size = UDim2.new(1, -28, 0, 6) })
			local fill = squircle(track, 3, "Slider", 0, { Size = UDim2.fromScale((value - min) / (max - min), 1) })
			local knob = squircle(fill, 8, "White", 0, {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(16, 16),
			})
			local knobScale = create("UIScale", {}, knob)
			local area = create("TextButton", {
				Position = UDim2.fromOffset(0, head - 12), Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1, Text = "",
			}, c)
			local function set(v)
				v = math.clamp(min + math.floor((v - min) / step + 0.5) * step, min, max)
				tween(fill, { Size = UDim2.fromScale((v - min) / math.max(max - min, 1), 1) }, 0.12)
				number.Text = tostring(v)
				if v ~= value then
					value = v
					call(o.Callback, v)
				end
			end
			local function update(p)
				local a = math.clamp((p.X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
				set(min + (max - min) * a)
			end
			drag(area, function(p)
				container.ScrollingEnabled = false
				tween(knobScale, { Scale = 1.4 }, 0.25, Enum.EasingStyle.Back)
				update(p)
			end, update, function()
				container.ScrollingEnabled = true
				tween(knobScale, { Scale = 1 })
			end)
			local api = {}
			function api:Set(v)
				set(v)
			end
			function api:SetRange(newMin, newMax, v)
				min, max = newMin, newMax
				set(v or value)
			end
			register(o, path, function() return value end, function(v)
				if type(v) == "number" then set(v) end
			end)
			return api
		end

		function Target:Dropdown(o)
			local open = false
			local values = o.Values or {}
			local selected = o.Value or values[1] or "-"
			local c, head, s = card(o, 140)
			local down = icon(c, "chevron-down", 16, centered(16, UDim.new(1, -22), UDim.new(0, head / 2)), "Muted", "v")
			local up = icon(c, "chevron-up", 16, centered(16, UDim.new(1, -22), UDim.new(0, head / 2)), "Muted", "^")
			up.Visible = false
			local label = text(c, selected, 14, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -36, 0, 0), Size = UDim2.fromOffset(150, head),
				TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
			}, "Muted")
			local rows = {}
			local function setOpen(v)
				open = v
				up.Visible, down.Visible = open, not open
				tween(c, { Size = UDim2.new(1, 0, 0, open and head + #values * 36 + 6 or head) }, 0.4)
				for i, row in ipairs(rows) do
					if open then
						row.Position = UDim2.fromOffset(40, head + (i - 1) * 36)
						task.delay(i * 0.03, tween, row, { Position = UDim2.fromOffset(8, head + (i - 1) * 36) }, 0.35)
					end
				end
			end
			local function choose(option)
				selected = option
				label.Text = option
				call(o.Callback, option)
			end
			local function fill()
				for _, row in ipairs(rows) do row:Destroy() end
				table.clear(rows)
				for i, option in ipairs(values) do
					local row = squircle(c, 10, "White", 0.95, {
						Position = UDim2.fromOffset(8, head + (i - 1) * 36), Size = UDim2.new(1, -16, 0, 32),
					}, true)
					text(row, option, 14, { Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0) })
					connect(row.MouseEnter, function() tween(row, { BackgroundTransparency = 0.86 }) end)
					connect(row.MouseLeave, function() tween(row, { BackgroundTransparency = 0.95 }) end)
					connect(row.Activated, function()
						playUI("Click")
						setOpen(false)
						choose(option)
					end)
					table.insert(rows, row)
				end
			end
			fill()
			connect(hit(c, head, s).Activated, function()
				playUI("Panel")
				setOpen(not open)
			end)

			local api = {}
			function api:Show(value)
				selected = value
				label.Text = value
			end
			function api:Set(value)
				choose(value)
			end
			function api:Get()
				return selected
			end
			function api:Refresh(newValues)
				values = newValues
				if not table.find(values, selected) then
					selected = values[1] or "-"
					label.Text = selected
				end
				fill()
				setOpen(false)
			end
			register(o, path, function() return selected end, function(v)
				if table.find(values, v) then choose(v) end
			end)
			return api
		end

		local function makeHexBox(holder)
			local box = create("TextBox", {
				Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 1, 0), BackgroundTransparency = 1,
				Text = "", PlaceholderText = "#FFFFFF", TextSize = 13, Font = Enum.Font.Code,
				ClearTextOnFocus = false, ClipsDescendants = true,
			}, holder)
			paint(box, "TextColor3", "Text")
			paint(box, "PlaceholderColor3", "Muted")
			return box
		end

		local function makePicker(pop, swatch, box, start, changed)
			local hue, sat, val = start:ToHSV()
			local area = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 152) }, pop.holder)
			local square = create("Frame", { Position = UDim2.fromOffset(6, 6), Size = UDim2.new(1, -46, 0, 140) }, area)
			corner(square, 8)
			local white = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE }, square)
			corner(white, 8)
			create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
			local black = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0) }, square)
			corner(black, 8)
			create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, black)
			local cursor = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ZIndex = 3,
			}, square)
			corner(cursor, 6)
			create("UIStroke", { Color = WHITE, Thickness = 2 }, cursor)

			local bar = create("Frame", {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6),
				Size = UDim2.fromOffset(22, 140), BackgroundColor3 = WHITE,
			}, area)
			corner(bar, 8)
			local keys = {}
			for i = 0, 6 do
				table.insert(keys, ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 1, 1)))
			end
			create("UIGradient", { Color = ColorSequence.new(keys), Rotation = 90 }, bar)
			local marker = create("Frame", {
				AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(1, 6, 0, 5), BackgroundColor3 = WHITE,
			}, bar)
			corner(marker, 3)
			create("UIStroke", { Color = Color3.new(0, 0, 0), Transparency = 0.5 }, marker)

			local function color()
				return Color3.fromHSV(hue, sat, val)
			end
			local function render(keepText)
				local value = color()
				swatch.BackgroundColor3 = value
				square.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
				cursor.Position = UDim2.fromScale(sat, 1 - val)
				marker.Position = UDim2.fromScale(0.5, hue)
				if not keepText then box.Text = "#" .. value:ToHex():upper() end
			end
			local function assign(value, keepText)
				hue, sat, val = value:ToHSV()
				render(keepText)
				changed(value)
			end
			local function parse(value)
				local digits = value:gsub("[%s#]", "")
				if #digits == 3 then
					digits = digits:gsub("%x", "%0%0")
				end
				if #digits == 6 and digits:match("^%x+$") then
					return Color3.fromHex(digits)
				end
				return nil
			end

			local function pick(target, apply)
				local press = create("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 4 }, target)
				local function update(p)
					apply(
						math.clamp((p.X - target.AbsolutePosition.X) / math.max(target.AbsoluteSize.X, 1), 0, 1),
						math.clamp((p.Y - target.AbsolutePosition.Y) / math.max(target.AbsoluteSize.Y, 1), 0, 1)
					)
					render()
					changed(color())
				end
				drag(press, function(p)
					pop.holder.ScrollingEnabled = false
					update(p)
				end, update, function()
					pop.holder.ScrollingEnabled = true
				end)
			end
			pick(square, function(x, y) sat, val = x, 1 - y end)
			pick(bar, function(_, y) hue = math.min(y, 0.999) end)

			connect(box.Focused, function()
				task.defer(function()
					box.SelectionStart = 1
					box.CursorPosition = #box.Text + 1
				end)
			end)
			connect(box:GetPropertyChangedSignal("Text"), function()
				if not box:IsFocused() or #box.Text:gsub("[%s#]", "") ~= 6 then return end
				local value = parse(box.Text)
				if value then assign(value, true) end
			end)
			connect(box.FocusLost, function()
				local value = parse(box.Text)
				if value and value:ToHex() ~= color():ToHex() then
					assign(value)
				else
					render()
				end
			end)
			connect(swatch.Activated, function()
				playUI("Panel")
				if pop.open then
					closePopup(level)
				else
					pop.show()
				end
			end)
			render()

			local picker = {}
			function picker.get()
				return color()
			end
			function picker.show(value)
				if value:ToHex() == color():ToHex() then return end
				hue, sat, val = value:ToHSV()
				render()
			end
			function picker.set(value)
				assign(value)
			end
			return picker
		end

		function Target:ColorPicker(o)
			local c, head = card(o, 130)
			local holder = squircle(c, 8, "White", 0.92, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -48, 0, (head - 28) / 2), Size = UDim2.fromOffset(82, 28),
			})
			local box = makeHexBox(holder)
			local swatch = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, (head - 28) / 2),
				Size = UDim2.fromOffset(28, 28), AutoButtonColor = false, Text = "",
			}, c)
			corner(swatch, 8)
			outline(swatch, 8, 0.7)

			local pop = popup(swatch, o.Title, 250, level, edge)
			local picker = makePicker(pop, swatch, box, o.Value, function(value) call(o.Callback, value) end)

			local api = {}
			function api:Show(value)
				picker.show(value)
			end
			function api:Set(value)
				picker.set(value)
			end
			function api:Get()
				return picker.get()
			end
			register(o, path, function() return { color = picker.get():ToHex() } end, function(v)
				if type(v) == "table" and v.color then picker.set(hex(v.color)) end
			end)
			return api
		end

		function Target:ColorModule(o)
			local state = false
			local c, head, s = card(o, o.Keybind and 132 or 52)
			local glow = squircle(c, 16, "Slider", 1, { Size = UDim2.new(1, 0, 0, head), ZIndex = 0 })
			local b = hit(c, head, s)
			local swatch = create("TextButton", {
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0, head / 2),
				Size = UDim2.fromOffset(30, 30), AutoButtonColor = false, Text = "",
			}, c)
			corner(swatch, 9)
			outline(swatch, 9, 0.6)

			local pop = popup(swatch, o.Title, 250, level, edge)
			local line = create("Frame", { Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, LayoutOrder = 2 }, pop.holder)
			local holder = squircle(line, 8, "White", 0.92, { Position = UDim2.fromOffset(6, 2), Size = UDim2.new(1, -12, 0, 30) })
			local box = makeHexBox(holder)

			local api = {}
			local picker = makePicker(pop, swatch, box, o.Color or o.Value or WHITE, function(value)
				call(o.ColorChanged, value, state)
			end)

			function api:Set(v)
				if state ~= (v == true) then
					activeCount += v and 1 or -1
				end
				state = v == true
				tween(glow, { BackgroundTransparency = state and theme().Glow or 1 }, 0.35)
				call(o.Callback, state, picker.get())
			end
			function api:Get()
				return state
			end
			function api:SetColor(value)
				picker.set(value)
			end
			function api:GetColor()
				return picker.get()
			end
			table.insert(redraws, function() glow.BackgroundTransparency = state and theme().Glow or 1 end)
			connect(b.Activated, function()
				playUI(state and "Off" or "On")
				api:Set(not state)
			end)
			table.insert(cleanups, function() if state then api:Set(false) end end)

			local function keyed(suffix, title)
				return {
					Flag = o.Flag == false and false or (o.Flag and (o.Flag .. suffix)) or nil,
					Title = tostring(o.Title) .. title,
				}
			end
			register(keyed(".Color", " color"), path, function() return { color = picker.get():ToHex() } end, function(v)
				if type(v) == "table" and v.color then picker.set(hex(v.color)) end
			end)
			register(o, path, function() return state end, function(v)
				if (v == true) ~= state then api:Set(v == true) end
			end, true)
			if o.Keybind then
				api.Bind = makeBind(c, head, {
					Value = o.Keybind ~= true and o.Keybind or nil, Modes = { "Toggle", "Hold" }, Mode = o.KeybindMode or "Toggle",
					Handler = function(down, mode)
						if mode == "Hold" then
							api:Set(down)
						elseif down then
							api:Set(not state)
						end
					end,
				}, 54, keyed(".Key", " key"))
			end
			if o.Enabled then api:Set(true) end
			return api
		end

		function Target:Input(o)
			local c, head = card(o, 160)
			local holder = squircle(c, 10, "White", 0.92, {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, (head - 30) / 2), Size = UDim2.fromOffset(150, 30),
			})
			local box = create("TextBox", {
				Position = UDim2.fromOffset(10, 0), Size = UDim2.new(1, -20, 1, 0), BackgroundTransparency = 1,
				Text = "", PlaceholderText = o.Placeholder or "...", TextSize = 14, Font = Enum.Font.BuilderSansMedium,
				ClearTextOnFocus = false, ClipsDescendants = true,
			}, holder)
			paint(box, "TextColor3", "Text")
			paint(box, "PlaceholderColor3", "Muted")
			connect(box.Focused, function() tween(holder, { BackgroundTransparency = 0.82, Size = UDim2.fromOffset(180, 30) }) end)
			connect(box.FocusLost, function()
				tween(holder, { BackgroundTransparency = 0.92, Size = UDim2.fromOffset(150, 30) })
				call(o.Callback, box.Text)
			end)
			local api = {}
			function api:Set(value)
				box.Text = tostring(value)
				call(o.Callback, box.Text)
			end
			function api:Get()
				return box.Text
			end
			register(o, path, function() return box.Text end, function(v)
				if v ~= box.Text then api:Set(v) end
			end)
			return api
		end

		function Target:Keybind(o)
			local c, head = card(o, 130)
			return makeBind(c, head, o, 14, o)
		end

		function Target:BigModule(o)
			local options = table.clone(o)
			options.Big = true
			return self:Module(options)
		end

		function Target:Module(o)
			local state = false
			local c, head, s = card(o, o.Keybind and 104 or 52)
			local glow = squircle(c, 16, "Slider", 1, { Size = UDim2.new(1, 0, 0, head), ZIndex = 0 })
			local b = hit(c, head, s)
			local gear = squircle(c, 10, "White", 0.9, {
				AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, -29, 0, head / 2), Size = UDim2.fromOffset(34, 34),
			}, true)
			gear.Visible = false
			local closed = icon(gear, "chevron-right", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Text", ">")
			local opened = icon(gear, "chevron-left", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "Text", "<")
			opened.Visible = false

			local pop = popup(gear, o.Title, o.Big and 330 or 270, level, edge)
			if o.Big then pop.maxHeight = 440 end
			pop.onToggle = function(isOpen)
				closed.Visible, opened.Visible = not isOpen, isOpen
			end
			connect(pop.holder.ChildAdded, function(child)
				if child:IsA("GuiObject") then gear.Visible = true end
			end)

			local api = {}
			function api:Set(v)
				if state ~= (v == true) then
					activeCount += v and 1 or -1
				end
				state = v == true
				tween(glow, { BackgroundTransparency = state and theme().Glow or 1 }, 0.35)
				call(o.Callback, state)
			end
			table.insert(redraws, function() glow.BackgroundTransparency = state and theme().Glow or 1 end)
			function api:Get()
				return state
			end
			connect(b.Activated, function()
				playUI(state and "Off" or "On")
				api:Set(not state)
			end)

			connect(gear.Activated, function()
				playUI("Panel")
				if pop.open then
					closePopup(level)
				else
					pop.show()
				end
			end)
			table.insert(cleanups, function() if state then api:Set(false) end end)
			register(o, path, function() return state end, function(v)
				if (v == true) ~= state then api:Set(v == true) end
			end, true)
			build(api, pop.holder, {}, level + 1, pop.frame, path .. "/" .. tostring(o.Title))
			if o.Keybind then
				local badge = squircle(c, 8, "White", 0.9, {
					AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -54, 0, head / 2), Size = UDim2.fromOffset(40, 24),
				})
				badge.Visible = false
				local badgeLabel = text(badge, "", 12, { Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center }, "Muted")
				local function showBadge(key)
					badge.Visible = key ~= nil
					if key then
						local value = keyLabel(key)
						badgeLabel.Text = value
						local width = TextService:GetTextSize(value, 12, Enum.Font.BuilderSansMedium, Vector2.new(300, 24)).X + 18
						badge.Size = UDim2.fromOffset(math.clamp(width, 30, 80), 24)
					end
				end
				local row = api:Keybind({
					Title = "Keybind", Icon = "keyboard", Value = o.Keybind ~= true and o.Keybind or nil, Modes = { "Toggle", "Hold" },
					Mode = o.KeybindMode or "Toggle",
					Handler = function(down, mode)
						if mode == "Hold" then
							api:Set(down)
						elseif down then
							api:Set(not state)
						end
					end,
					Changed = showBadge,
				})
				showBadge(row:Get())
			end
			if o.Value then api:Set(true) end
			return api
		end
	end
	build(Tab, page, entry.cards, 1, main, tostring(info.Title))

		if #tabs == 1 then select(entry) end
		return Tab
	end

	local notes = create("Frame", { Size = UDim2.new(0, 280, 1, -40), BackgroundTransparency = 1 }, gui)
	local noteList = create("UIListLayout", { Padding = UDim.new(0, 8) }, notes)
	local side_x = 1
	local sound = create("Sound", { Name = root .. "Sound", SoundId = NOTIFY_SOUNDS.Ping, Volume = 0.5 }, SoundService)
	local soundEnabled = true

	function Window:GetNotifyPositions()
		return NOTIFY_POSITIONS
	end

	function Window:SetNotifyPosition(name)
		local isTop = string.find(name, "Top") ~= nil
		local isLeft = string.find(name, "Left") ~= nil
		local anchor = Vector2.new(isLeft and 0 or 1, isTop and 0 or 1)
		notes.AnchorPoint = anchor
		notes.Position = UDim2.new(anchor.X, isLeft and 20 or -20, anchor.Y, isTop and 20 or -20)
		noteList.VerticalAlignment = isTop and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom
		side_x = isLeft and -1 or 1
	end
	Window:SetNotifyPosition("Top Right")

	local function soundFiles()
		local files = {}
		if listfiles and isfolder and isfolder(SOUND_FOLDER) then
			for _, path in ipairs(listfiles(SOUND_FOLDER)) do
				local name = path:match("([^/\\]+)%.%w+$")
				local ext = path:match("%.(%w+)$")
				ext = ext and ext:lower()
				if name and (ext == "mp3" or ext == "ogg" or ext == "wav") then files[name] = path end
			end
		end
		return files
	end

	function Window:GetNotifySounds()
		local list = table.clone(BUILTIN_SOUND_ORDER)
		local files = soundFiles()
		local names = {}
		for name in pairs(files) do table.insert(names, name) end
		table.sort(names)
		for _, name in ipairs(names) do table.insert(list, name) end
		table.insert(list, "Off")
		return list
	end

	function Window:SetNotifySound(name)
		local id = NOTIFY_SOUNDS[name]
		if not id then
			local path = soundFiles()[name]
			if path and getcustomasset then
				local ok, asset = pcall(getcustomasset, path)
				id = ok and asset or nil
			end
		end
		soundEnabled = id ~= nil
		if soundEnabled then sound.SoundId = id end
	end

	function Window:SetNotifySoundId(assetId)
		sound.SoundId = "rbxassetid://" .. tostring(assetId)
		soundEnabled = true
	end

	function Window:SetNotifyVolume(volume)
		sound.Volume = math.clamp(volume, 0, 2)
	end

	function Window:PlayNotifySound()
		if soundEnabled then SoundService:PlayLocalSound(sound) end
	end

	function Window:Notify(o)
		local duration = o.Duration or 4
		Window:PlayNotifySound()
		local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, notes)
		local away = UDim2.fromScale(1.2 * side_x, 0)
		local c = squircle(holder, 18, "Dialog", 0.02, { Position = away, Size = UDim2.new(1, 0, 0, 70) })
		outline(c, 18, 0.88)
		icon(c, o.Icon or "bell", 18, centered(18, UDim.new(0, 23), UDim.new(0, 21)), "Slider")
		text(c, o.Title, 16, { Position = UDim2.fromOffset(40, 12), Size = UDim2.new(1, -52, 0, 18), Font = Enum.Font.BuilderSansBold })
		text(c, o.Content or "", 13, { Position = UDim2.fromOffset(14, 34), Size = UDim2.new(1, -28, 0, 18) }, "Muted")
		local progress = squircle(c, 2, "Slider", 0, { Position = UDim2.fromOffset(14, 58), Size = UDim2.new(1, -28, 0, 3) })
		tween(holder, { Size = UDim2.new(1, 0, 0, 70) })
		tween(c, { Position = UDim2.new() }, 0.55, Enum.EasingStyle.Back)
		tween(progress, { Size = UDim2.fromOffset(0, 3) }, duration, Enum.EasingStyle.Linear)
		task.delay(duration, function()
			if not holder.Parent then return end
			tween(c, { Position = away }, 0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			task.wait(0.4)
			tween(holder, { Size = UDim2.new(1, 0, 0, 0) })
			task.wait(0.25)
			holder:Destroy()
		end)
	end

	local islandBackground
	local userTransparency, glassTransparency = 0, 45

	function Window:GetTransparency()
		return theme().Glass and glassTransparency or userTransparency
	end

	function Window:GetTransparencyRange()
		if theme().Glass then return 30, 70 end
		return 0, 90
	end

	local function applyTransparency()
		local t = Window:GetTransparency() / 100
		tween(background, { BackgroundTransparency = t }, 0.3)
		for _, hudFrame in ipairs(hudBackgrounds) do
			tween(hudFrame, { BackgroundTransparency = math.min(t, 0.6) }, 0.3)
		end
		if islandBackground then
			tween(islandBackground, { BackgroundTransparency = math.min(t, 0.6) }, 0.3)
		end
	end

	function Window:SetTransparency(percent)
		local low, high = Window:GetTransparencyRange()
		percent = math.clamp(percent, low, high)
		if theme().Glass then
			glassTransparency = percent
		else
			userTransparency = percent
		end
		applyTransparency()
	end

	function Window:GetThemes()
		return THEME_NAMES
	end

	local function repaint(duration)
		for i = #bindings, 1, -1 do
			local b = bindings[i]
			if not b[1].Parent then
				table.remove(bindings, i)
			elseif duration > 0 then
				tween(b[1], { [b[2]] = theme()[b[3]] }, duration)
			else
				b[1][b[2]] = theme()[b[3]]
			end
		end
		for _, redraw in ipairs(redraws) do redraw() end
		sheen.BackgroundTransparency = theme().Sheen
		rim.Transparency = theme().Rim
		rimGradient.Enabled = theme().Glass
		gloss.Visible = theme().Glass
		applyTransparency()
		for _, listener in ipairs(themeListeners) do call(listener, themeName) end
	end

	function Window:AddIcon(name, id)
		customIcons[tostring(name):lower()] = id
	end

	function Window:HasIcon(name)
		return resolveIcon(name) ~= nil
	end

	function Window:GetTheme()
		return themeName
	end

	function Window:GetThemeKeys()
		return table.clone(THEME_KEYS)
	end

	function Window:OnThemeChanged(listener)
		table.insert(themeListeners, listener)
	end

	function Window:SetTheme(name)
		if not Themes[name] then return end
		themeName = name
		repaint(0.45)
	end

	function Window:GetThemeColor(key)
		return theme()[key]
	end

	function Window:SetThemeColor(key, value)
		if themeName ~= "Custom" then
			Themes.Custom = table.clone(theme())
			themeName = "Custom"
		end
		Themes.Custom[key] = value
		repaint(0)
	end

	function Window:SaveTheme()
		if not writefile then return false end
		local data = { Glass = theme().Glass }
		for _, key in ipairs(THEME_KEYS) do
			data[key] = theme()[key]:ToHex()
		end
		writefile(THEME_FILE, HttpService:JSONEncode(data))
		return true
	end

	function Window:SetDefaultTheme(name)
		if not (writefile and Themes[name]) then return false end
		local ok = pcall(writefile, DEFAULT_THEME_FILE, name)
		if ok then defaultTheme = name end
		return ok
	end

	function Window:GetDefaultTheme()
		return defaultTheme
	end

	function Window:ResetTheme()
		if delfile and isfile and isfile(THEME_FILE) then delfile(THEME_FILE) end
		Themes.Custom = table.clone(Themes.Dark)
		Window:SetTheme("Dark")
	end

	local island = squircle(gui, 24, "Background", 0, {
		AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -70),
		Size = UDim2.fromOffset(220, 48), Visible = false,
	}, true)
	islandBackground = island
	applyTransparency()
	outline(island, 24, 0.85)
	local badge = squircle(island, 17, "Slider", 0.1, {
		AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 7, 0.5, 0), Size = UDim2.fromOffset(34, 34),
	})
	icon(badge, config.Icon or "layers", 18, centered(18, UDim.new(0.5, 0), UDim.new(0.5, 0)), "White", "N")
	text(island, config.Title or "Nova Hub", 15, {
		Position = UDim2.fromOffset(50, 8), Size = UDim2.new(1, -86, 0, 17), Font = Enum.Font.BuilderSansBold,
	})
	local status = text(island, "", 12, { Position = UDim2.fromOffset(50, 26), Size = UDim2.new(1, -86, 0, 14) }, "Muted")
	icon(island, "chevron-down", 16, centered(16, UDim.new(1, -23), UDim.new(0.5, 0)), "Muted", "⌄")

	local islandSpring = spring(island, 380, 26)
	local home = Vector2.new(0, 12)

	connect(island.MouseEnter, function() tween(island, { Size = UDim2.fromOffset(240, 50) }, 0.35, Enum.EasingStyle.Back) end)
	connect(island.MouseLeave, function() tween(island, { Size = UDim2.fromOffset(220, 48) }, 0.3) end)

	local shown, token, destroyed = false, 0, false
	local dialogCount = 0
	local autoUnlock = config.AutoUnlockMouse ~= false
	local modal = create("TextButton", {
		Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1, Text = "", Modal = false,
	}, gui)
	local lockedBefore = nil
	local function applyMouse(v)
		if v then
			if autoUnlock and not lockedBefore then
				if UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
					lockedBefore = UIS.MouseBehavior
					modal.Modal = true
				else
					lockedBefore = nil
				end
			end
		else
			modal.Modal = false
			if lockedBefore then
				local restore = lockedBefore
				lockedBefore = nil
				task.defer(function()
					if UIS.MouseBehavior == Enum.MouseBehavior.Default then UIS.MouseBehavior = restore end
				end)
			end
		end
	end
	connect(RunService.RenderStepped, function()
		if lockedBefore and (shown or dialogCount > 0) and UIS.MouseBehavior ~= Enum.MouseBehavior.Default then
			UIS.MouseBehavior = Enum.MouseBehavior.Default
		end
	end)

	function Window:SetAutoUnlockMouse(on)
		autoUnlock = on == true
		if not autoUnlock then
			modal.Modal = false
			lockedBefore = nil
		elseif shown or dialogCount > 0 then
			applyMouse(true)
		end
	end

	local function setShown(v, quiet)
		if v == shown and quiet == nil and token > 0 then return end
		shown = v
		closePopup(1)
		if not quiet then playUI(v and "Open" or "Close") end
		applyMouse(v or dialogCount > 0)
		token += 1
		local mine = token
		if v then
			main.Visible = true
			rim.Transparency = 1
			tween(rim, { Transparency = theme().Rim }, 0.35)
			scale.Scale = fitValue() * 0.82
			tween(scale, { Scale = fitValue() }, 0.5, Enum.EasingStyle.Back)
			tween(main, { GroupTransparency = 0 }, 0.3)
			islandSpring.to(Vector2.new(home.X, -70))
			task.delay(0.3, function()
				if mine == token then island.Visible = false end
			end)
		else
			tween(rim, { Transparency = 1 }, 0.07)
			tween(scale, { Scale = fitValue() * 0.82 }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
			tween(main, { GroupTransparency = 1 }, 0.28)
			task.delay(0.3, function()
				if mine ~= token or destroyed then return end
				main.Visible = false
				status.Text = activeCount > 0 and ("Включено: " .. activeCount) or "Нажми, чтобы открыть"
				islandSpring.snap(Vector2.new(home.X, -70))
				island.Visible = true
				islandSpring.to(home)
			end)
		end
	end

	local islandStart, moved
	drag(island, function()
		islandStart, moved = islandSpring.get(), false
	end, function(_, d)
		if Vector2.new(d.X, d.Y).Magnitude > 6 then moved = true end
		if moved then
			local view = gui.AbsoluteSize
			local limit = math.max(view.X / 2 - 120, 0)
			home = Vector2.new(
				math.clamp(islandStart.X + d.X, -limit, limit),
				math.clamp(islandStart.Y + d.Y, 4, math.max(view.Y - 54, 4))
			)
			islandSpring.to(home)
		end
	end, function()
		if not moved then setShown(true) end
	end)
	connect(minButton.Activated, function() setShown(false) end)
	connect(UIS.InputBegan, function(i, processed)
		if consumed == i then
			consumed = nil
			return
		end
		if not processed and i.KeyCode == (config.ToggleKey or Enum.KeyCode.RightShift) then setShown(not shown) end
	end)

	local dialogQueue, dialogOpen = {}, nil
	local DIALOG_COLORS = {
		Warning = Color3.fromRGB(255, 184, 77), Error = Color3.fromRGB(255, 99, 99), Success = Color3.fromRGB(90, 220, 130),
	}
	local DIALOG_ICONS = { Warning = "triangle-alert", Error = "circle-x", Success = "circle-check", Info = "info" }
	local showNextDialog

	local function openDialog(o, handle)
		local kind = DIALOG_ICONS[o.Type] and o.Type or "Info"
		local accent = DIALOG_COLORS[kind]
		local width = o.Width or 390
		local content = o.Content or ""
		local bodyHeight = 0
		if content ~= "" then
			bodyHeight = TextService:GetTextSize(content, 14, Enum.Font.BuilderSansMedium, Vector2.new(width - 98, 2000)).Y
		end
		local buttons = o.Buttons
		if type(buttons) ~= "table" or #buttons == 0 then buttons = { { Title = "OK" } } end
		local height = math.max(50 + bodyHeight + (bodyHeight > 0 and 26 or 16) + 40 + 20, 136)

		dialogCount += 1
		applyMouse(true)
		playUI("Open")

		local overlay = create("TextButton", {
			Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
			Text = "", AutoButtonColor = false, ZIndex = 50, Active = true,
		}, gui)
		local group = create("CanvasGroup", {
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 20), Size = UDim2.fromOffset(width, height),
			BackgroundTransparency = 1, GroupTransparency = 1, Active = true,
		}, overlay)
		local pop = create("UIScale", { Scale = 0.88 }, group)
		local c = squircle(group, 22, "Dialog", 0, { Size = UDim2.fromScale(1, 1), Active = true })
		outline(c, 22, 0.88)

		local badge = create("Frame", {
			Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(46, 46),
			BackgroundColor3 = accent or theme().Slider, BackgroundTransparency = 0.85,
		}, c)
		create("UICorner", { CornerRadius = UDim.new(0, 14) }, badge)
		local image = resolveIcon(o.Icon or DIALOG_ICONS[kind])
		if image then
			local img = create("ImageLabel", {
				BackgroundTransparency = 1, Image = image, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(24, 24),
			}, badge)
			if accent then img.ImageColor3 = accent else paint(img, "ImageColor3", "Slider") end
		end
		text(c, o.Title or "Notice", 19, {
			Position = UDim2.fromOffset(78, 22), Size = UDim2.new(1, -98, 0, 24), Font = Enum.Font.BuilderSansBold,
		})
		if bodyHeight > 0 then
			text(c, content, 14, {
				Position = UDim2.fromOffset(78, 50), Size = UDim2.new(1, -98, 0, bodyHeight), TextWrapped = true,
				TextTruncate = Enum.TextTruncate.None, TextYAlignment = Enum.TextYAlignment.Top,
			}, "Muted")
		end

		local row = create("Frame", {
			AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -20), Size = UDim2.new(1, -40, 0, 40),
			BackgroundTransparency = 1,
		}, c)
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right,
			VerticalAlignment = Enum.VerticalAlignment.Center, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder,
		}, row)

		local closed = false
		local function close()
			if closed then return end
			closed = true
			tween(pop, { Scale = 0.92 }, 0.25)
			tween(group, { GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, 12) }, 0.25)
			tween(overlay, { BackgroundTransparency = 1 }, 0.3)
			playUI("Close")
			task.delay(0.32, function()
				overlay:Destroy()
				dialogCount -= 1
				dialogOpen = nil
				if dialogCount == 0 and not shown then applyMouse(false) end
				call(o.OnClose)
				if not destroyed then showNextDialog() end
			end)
		end
		handle.close = close

		for index, b in ipairs(buttons) do
			local primary = b.Primary == true or (b.Primary == nil and index == #buttons)
			local title = tostring(b.Title or "OK")
			local w = math.max(96, TextService:GetTextSize(title, 15, Enum.Font.BuilderSansBold, Vector2.new(400, 40)).X + 36)
			local btn = squircle(row, 12, primary and "Slider" or "White", primary and 0 or 0.9, {
				Size = UDim2.fromOffset(w, 40), LayoutOrder = index,
			}, true)
			text(btn, title, 15, {
				Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, Font = Enum.Font.BuilderSansBold,
			}, primary and "White" or "Text")
			connect(btn.MouseEnter, function() tween(btn, { BackgroundTransparency = primary and 0.12 or 0.82 }) end)
			connect(btn.MouseLeave, function() tween(btn, { BackgroundTransparency = primary and 0 or 0.9 }) end)
			connect(btn.Activated, function()
				playUI("Click")
				close()
				call(b.Callback)
			end)
		end

		connect(overlay.Activated, function()
			if o.Closable == true or (o.Closable ~= false and #buttons <= 1) then close() end
		end)

		if o.Duration then
			local bar = squircle(c, 2, "Slider", 0, { Position = UDim2.new(0, 20, 1, -11), Size = UDim2.new(1, -40, 0, 3) })
			tween(bar, { Size = UDim2.new(0, 0, 0, 3) }, o.Duration, Enum.EasingStyle.Linear)
			task.delay(o.Duration, close)
		end

		tween(overlay, { BackgroundTransparency = o.Dim or 0.5 }, 0.3)
		tween(group, { GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5) }, 0.4)
		tween(pop, { Scale = 1 }, 0.5, Enum.EasingStyle.Back)
	end

	showNextDialog = function()
		if dialogOpen or destroyed then return end
		local item = table.remove(dialogQueue, 1)
		while item and item.handle.cancelled do item = table.remove(dialogQueue, 1) end
		if not item then return end
		dialogOpen = item.handle
		openDialog(item.options, item.handle)
	end

	function Window:Popup(o)
		local handle = { cancelled = false }
		function handle:Close()
			if handle.close then handle.close() else handle.cancelled = true end
		end
		table.insert(dialogQueue, { options = o or {}, handle = handle })
		showNextDialog()
		return handle
	end
	Window.Dialog = Window.Popup

	function Window:Destroy(instant)
		if destroyed then return end
		destroyed = true
		for _, off in ipairs(cleanups) do off() end
		if Window.OnDestroy then Window.OnDestroy() end
		if env[envKey] == Window then env[envKey] = nil end
		local function finish()
			for _, c in ipairs(connections) do c:Disconnect() end
			sound:Destroy()
			for _, snd in pairs(uiSounds) do snd:Destroy() end
			gui:Destroy()
		end
		if instant then
			token += 1
			finish()
		else
			setShown(false)
			token += 1
			task.delay(0.3, finish)
		end
	end
	connect(closeButton.Activated, function() Window:Destroy() end)

	local watched, elapsed = {}, 0
	connect(RunService.Heartbeat, function(dt)
		elapsed += dt
		if elapsed < 0.25 then return end
		elapsed = 0
		for label, getter in pairs(watched) do
			local ok, result = pcall(getter)
			label.Text = ok and result ~= nil and tostring(result) or "-"
		end
	end)

	local function hud(x, y, radius)
		local box = squircle(gui, radius, "Background", math.min(Window:GetTransparency() / 100, 0.6), {
			Size = UDim2.fromOffset(0, 0),
		}, true)
		table.insert(hudBackgrounds, box)
		outline(box, radius, 0.85)
		local pop = create("UIScale", {}, box)
		local content = create("Frame", { BackgroundTransparency = 1, Size = UDim2.fromOffset(0, 0) }, box)
		connect(content:GetPropertyChangedSignal("AbsoluteSize"), function()
			box.Size = UDim2.fromOffset(content.AbsoluteSize.X, content.AbsoluteSize.Y)
		end)

		local mover = spring(box, 625, 50)
		mover.snap(Vector2.new(x, y))
		local from
		drag(box, function()
			from = mover.get()
		end, function(_, d)
			local view = gui.AbsoluteSize
			mover.to(Vector2.new(
				math.clamp(from.X + d.X, 4, math.max(view.X - box.AbsoluteSize.X - 4, 4)),
				math.clamp(from.Y + d.Y, 4, math.max(view.Y - box.AbsoluteSize.Y - 4, 4))
			))
		end)

		local api, visible = {}, true
		function api:SetVisible(v)
			visible = v == true
			if visible then
				box.Visible = true
				tween(pop, { Scale = 1 }, 0.35, Enum.EasingStyle.Back)
			else
				tween(pop, { Scale = 0 }, 0.2)
				task.delay(0.2, function()
					if not visible then box.Visible = false end
				end)
			end
		end
		return api, content
	end

	local function handle(row, value, getter)
		if getter then watched[value] = getter end
		local api = {}
		function api:Set(v)
			watched[value] = nil
			value.Text = tostring(v)
		end
		function api:Remove()
			watched[value] = nil
			row:Destroy()
		end
		return api
	end

	function Window:SmallIsland(o)
		o = o or {}
		local kind = "Small island"
		local api, content = hud(o.X or 12, o.Y or 64, 16)
		table.insert(islands, { name = o.Name or kind, api = api })
		content.AutomaticSize = Enum.AutomaticSize.X
		content.Size = UDim2.fromOffset(0, 32)
		create("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, content)
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 14),
			VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder,
		}, content)

		local order = 0
		function api:Stat(name, getter, iconName)
			order += 1
			local row = create("Frame", {
				BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 18), LayoutOrder = order,
			}, content)
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder,
				VerticalAlignment = Enum.VerticalAlignment.Center,
			}, row)
			if iconName then
				icon(row, iconName, 14, { Size = UDim2.fromOffset(14, 14), LayoutOrder = 0 }, "Muted")
			end
			local function part(value, key, index)
				return text(row, value, 13, {
					AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 18),
					TextTruncate = Enum.TextTruncate.None, LayoutOrder = index,
				}, key)
			end
			part(name, "Muted", 1)
			return handle(row, part("-", "Text", 2), getter)
		end
		return api
	end

	function Window:BigIsland(o)
		o = o or {}
		local kind = "Big island"
		local api, content = hud(o.X or 12, o.Y or 108, 20)
		table.insert(islands, { name = o.Name or kind, api = api })
		content.AutomaticSize = Enum.AutomaticSize.Y
		content.Size = UDim2.fromOffset(o.Width or 240, 0)
		create("UIPadding", {
			PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14),
			PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12),
		}, content)
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, content)

		local head = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 24) }, content)
		icon(head, o.Icon or "crosshair", 16, centered(16, UDim.new(0, 8), UDim.new(0.5, 0)), "Slider")
		text(head, o.Title or "Info", 15, {
			Position = UDim2.fromOffset(24, 0), Size = UDim2.new(1, -24, 1, 0), Font = Enum.Font.BuilderSansBold,
		})

		local order = 0
		function api:Stat(name, getter, iconName)
			order += 1
			local row = create("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 20), LayoutOrder = order }, content)
			local x = 0
			if iconName then
				x = 22
				icon(row, iconName, 14, centered(14, UDim.new(0, 8), UDim.new(0.5, 0)), "Muted")
			end
			text(row, name, 13, { Position = UDim2.fromOffset(x, 0), Size = UDim2.new(0.5, -x, 1, 0) }, "Muted")
			local value = text(row, "-", 13, {
				Position = UDim2.fromScale(0.5, 0), Size = UDim2.fromScale(0.5, 1), TextXAlignment = Enum.TextXAlignment.Right,
			})
			return handle(row, value, getter)
		end
		return api
	end

	local function ensureFolder()
		if not makefolder then return end
		for _, path in ipairs({ root, configFolder, SOUND_FOLDER }) do
			if not (isfolder and isfolder(path)) then pcall(makefolder, path) end
		end
	end

	local function configPath(name)
		name = tostring(name or ""):gsub("[^%w%-_ ]", "")
		if name == "" or name == "-" then return nil end
		return configFolder .. "/" .. name .. ".json"
	end

	function Window:SaveConfig(name)
		local path = configPath(name)
		if not (path and writefile) then return false end
		local data = {}
		for _, key in ipairs(flagOrder) do
			data[key] = flags[key].get()
		end
		ensureFolder()
		return (pcall(writefile, path, HttpService:JSONEncode(data)))
	end

	function Window:LoadConfig(name)
		local path = configPath(name)
		if not (path and isfile and isfile(path)) then return false end
		local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		if not ok or type(data) ~= "table" then return false end
		for _, late in ipairs({ false, true }) do
			for _, key in ipairs(flagOrder) do
				local flag = flags[key]
				if (flag.late == true) == late and data[key] ~= nil then
					local applied, err = pcall(flag.set, data[key])
					if not applied then warn("[" .. root .. "] " .. key .. ": " .. tostring(err)) end
				end
			end
		end
		return true
	end

	function Window:DeleteConfig(name)
		local path = configPath(name)
		if not (path and delfile and isfile and isfile(path)) then return false end
		delfile(path)
		return true
	end

	function Window:GetConfigs()
		local names = {}
		if listfiles and isfolder and isfolder(configFolder) then
			for _, path in ipairs(listfiles(configFolder)) do
				local name = path:match("([^/\\]+)%.json$")
				if name then table.insert(names, name) end
			end
		end
		table.sort(names)
		return names
	end

	function Window:SetAutoload(name)
		if not (configPath(name) and writefile) then return false end
		ensureFolder()
		return (pcall(writefile, configFolder .. "/autoload.txt", name))
	end

	function Window:LoadAutoload()
		local path = configFolder .. "/autoload.txt"
		if not (isfile and isfile(path)) then return nil end
		local name = readfile(path)
		return Window:LoadConfig(name) and name or nil
	end

	ensureFolder()
	env[envKey] = Window
	setShown(true, true)
	return Window
end

return Library
