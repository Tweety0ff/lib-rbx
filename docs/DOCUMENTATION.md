# NovaUI Documentation

NovaUI is a Roblox executor GUI library. This guide describes the public API, the purpose of each UI element, its configuration options, and the methods available for controlling it from Lua.

## Table of contents

- [Creating a window](#creating-a-window)
- [Window methods](#window-methods)
- [Tabs and sections](#tabs-and-sections)
- [UI elements](#ui-elements)
- [Modules](#modules)
- [Configuration files](#configuration-files)
- [Information islands](#information-islands)
- [Themes](#themes)
- [Keybinds](#keybinds)
- [Popups](#popups)
- [Notifications](#notifications)
- [Interface sounds and mouse behavior](#interface-sounds-and-mouse-behavior)
- [Icons](#icons)

## Creating a window

Create the main NovaUI window with `Library:CreateWindow(options)`:

```lua
local Window = Library:CreateWindow({
    Title = "My Hub",
    Author = "by me",
    Icon = "layers",
    Theme = "Dark",
    ToggleKey = Enum.KeyCode.RightShift,
    Folder = "MyScript",
    AutoUnlockMouse = true,
    UISounds = true,
})
```

### Window options

| Option | Type | Description |
|---|---|---|
| `Title` | string | The title displayed in the window header. |
| `Author` | string | The author or creator label displayed by the interface. |
| `Icon` | string | Lucide icon name used for the window's collapsed island indicator. |
| `Theme` | string | Initial theme name. If omitted, NovaUI uses the saved/default theme when available. |
| `ToggleKey` | Enum.KeyCode | Keyboard key used to show or hide the interface. |
| `Folder` | string | Root folder name used for library files and the ScreenGui name. Defaults to `NovaUI`. |
| `AutoUnlockMouse` | boolean | If enabled, temporarily releases the mouse when the open menu is obstructed by the game's mouse lock. |
| `UISounds` | boolean | Enables or disables interface sound effects when the window is created. |

## Window methods

| Method | Description |
|---|---|
| `Window:Tab(options)` | Creates a new tab and returns its tab API. |
| `Window:Notify(options)` | Displays a notification. See [Notifications](#notifications). |
| `Window:Destroy()` | Destroys the interface and shuts down the library's active UI behavior. |
| `Window.OnDestroy = function() end` | Assign a callback that is invoked when the window is destroyed. Use it to clean up connections or restore game state. |
| `Window:SmallIsland(options)` | Creates a compact, horizontally arranged information island. |
| `Window:BigIsland(options)` | Creates a larger information panel with a title and vertically arranged statistics. |

Running the script again replaces the previous NovaUI window.

## Tabs and sections

### Tabs

Create a tab with `Window:Tab(options)`:

```lua
local Main = Window:Tab({
    Title = "Main",
    Icon = "house",
})
```

| Option | Type | Description |
|---|---|---|
| `Title` | string | Text displayed as the tab's name. |
| `Icon` | string | Lucide icon displayed beside the tab name. |

A tab is a container for sections and UI elements such as buttons, toggles, sliders, and modules.

### Sections

Use `Tab:Section(options)` to group related controls:

```lua
local section = Main:Section({
    Title = "Player",
    Open = true,
})

section:SetOpen(false)
```

| Option or method | Description |
|---|---|
| `Title` | Section heading shown above the controls in the group. |
| `Open` | Initial expanded state. Set to `true` to show the section contents or `false` to collapse them. |
| `section:SetOpen(boolean)` | Expands or collapses the section programmatically. |

Elements added after a section are placed in that section until another section is created.

## UI elements

The same controls can be created directly on a tab or inside a module's settings panel. Each element accepts an options table. Unless stated otherwise, `Callback` is a function invoked when the user changes or activates the element.

### Common options

| Option | Type | Description |
|---|---|---|
| `Title` | string | Main label displayed for the element. |
| `Desc` | string | Optional secondary description displayed with the element. |
| `Icon` | string | Optional Lucide icon name displayed beside the element. |
| `Flag` | string or false | Configuration key used to save the element's value. Set to `false` to exclude it from configuration saving. |
| `Callback` | function | Function called when the element is interacted with or its value changes. The callback argument depends on the element type. |

### Button

A button runs an action once when clicked. Use it for commands such as resetting a value, showing a message, or running a one-time operation.

```lua
Tab:Button({
    Title = "Reset",
    Desc = "Restore the default value",
    Icon = "rotate-ccw",
    Callback = function()
        print("Reset clicked")
    end,
})
```

**Options:** `Title` is the button label; `Desc` is optional explanatory text; `Icon` is an optional icon; `Callback` is called when the button is clicked. A button does not represent a persistent on/off state.

### Toggle

A toggle switches a boolean setting on or off. Its callback receives the new boolean state.

```lua
local toggle = Tab:Toggle({
    Title = "Fly",
    Value = false,
    Callback = function(enabled)
        print(enabled)
    end,
})

toggle:Set(true)
```

| Option or method | Description |
|---|---|
| `Value` | Initial state. `true` means enabled; `false` means disabled. |
| `Callback(enabled)` | Called when the state changes. `enabled` is the new boolean value. |
| `toggle:Set(boolean)` | Sets the toggle state programmatically and invokes its callback. |

### Slider

A slider selects a numeric value within a defined range. Use it for settings such as speed, field of view, volume, or distance.

```lua
local slider = Tab:Slider({
    Title = "Speed",
    Step = 1,
    Value = {
        Min = 0,
        Max = 100,
        Default = 50,
    },
    Callback = function(value)
        print(value)
    end,
})

slider:Set(70)
slider:SetRange(0, 200)
```

| Option or method | Description |
|---|---|
| `Value.Min` | Lowest selectable value. |
| `Value.Max` | Highest selectable value. |
| `Value.Default` | Initial slider value. |
| `Step` | Increment used when adjusting the slider. |
| `Callback(value)` | Called when the selected number changes. |
| `slider:Set(number)` | Sets the current value programmatically and invokes the callback. |
| `slider:SetRange(min, max)` | Changes the allowed minimum and maximum range. |

### Dropdown

A dropdown lets the user choose one option from a list of values.

```lua
local dropdown = Tab:Dropdown({
    Title = "Mode",
    Values = { "A", "B" },
    Value = "A",
    Callback = function(value)
        print(value)
    end,
})

dropdown:Show("B")
dropdown:Refresh({ "A", "B", "C" })
```

| Option or method | Description |
|---|---|
| `Values` | Array of strings displayed as selectable options. |
| `Value` | Initially selected option. |
| `Callback(value)` | Called when the user selects an option. Receives the selected value. |
| `dropdown:Show(value)` | Updates the displayed selection without invoking the callback. |
| `dropdown:Set(value)` | Sets the selected value and invokes the callback. |
| `dropdown:Refresh(values)` | Replaces the available options with a new array. |

### Input

An input field accepts text entered by the user. Use it for names, search queries, or other text settings.

```lua
local input = Tab:Input({
    Title = "Name",
    Placeholder = "Enter a name...",
    Callback = function(text)
        print(text)
    end,
})
```

| Option | Description |
|---|---|
| `Placeholder` | Hint displayed while the input is empty. |
| `Callback(text)` | Called when the input value is submitted/changed by the control. Receives the text string. |
| `input:Set(text)` | Sets the input value programmatically and invokes the callback. |
| `input:Get()` | Returns the current input value. |

### Color picker

A color picker lets the user choose a color. The selected color is provided as a Roblox `Color3` value.

```lua
local picker = Tab:ColorPicker({
    Title = "Color",
    Value = Color3.fromHex("#ff8800"),
    Callback = function(color)
        print(color)
    end,
})

picker:Show(Color3.new(1, 1, 1))
picker:Set(Color3.new(1, 0, 0))
```

| Option or method | Description |
|---|---|
| `Value` | Initial color as a `Color3` value. |
| `Callback(color)` | Called when the selected color changes. Receives a `Color3` value. |
| `picker:Show(color)` | Updates the displayed color without invoking the callback. |
| `picker:Set(color)` | Updates the color and invokes the callback. |

Click the color square to open the picker. The adjacent hexadecimal field can be used to copy the current hex value or enter another hex color.

## Modules

A module is a feature card with its own enabled/disabled state and an optional settings panel. Clicking the card toggles the feature; the arrow opens its settings panel when the module contains child controls.

```lua
local Fly = Tab:Module({
    Title = "Fly",
    Icon = "plane",
    Callback = function(enabled)
        print("Fly:", enabled)
    end,
})

Fly:Slider({
    Title = "Speed",
    Value = { Min = 1, Max = 100, Default = 50 },
    Callback = function(value)
        print("Speed:", value)
    end,
})

Fly:Set(true)
print(Fly:Get())
```

| Option or method | Description |
|---|---|
| `Title` | Module name displayed on the feature card. |
| `Icon` | Optional Lucide icon displayed on the card. |
| `Desc` | Optional short description of the feature. |
| `Keybind` | Off by default. `true` adds a **Keybind** row at the top of the module's settings panel, and a key (`Enum.KeyCode.F`, a name such as `"F"`, or `"MouseButton2"`) also sets the initial key. When a key is bound, a badge with it appears on the card. |
| `KeybindMode` | `"Toggle"` (default) or `"Hold"`. Right-click the key button in the panel to switch it. |
| `Callback(enabled)` | Called when the module is enabled or disabled. Receives the new boolean state. |
| `Fly:Set(boolean)` | Enables or disables the module programmatically and runs its callback. |
| `Fly:Get()` | Returns whether the module is currently enabled. |
| `Fly:Button(...)`, `Fly:Toggle(...)`, `Fly:Slider(...)`, etc. | Add controls to the module's settings panel. These controls use the same options and methods described in [UI elements](#ui-elements). |

The settings arrow is only shown when the module has settings controls.

### Color module

`ColorModule` is a module with a color instead of a settings panel. Clicking the card turns it on or off; the color square on the right opens the picker with a hex field.

```lua
local Highlight = Tab:ColorModule({
    Title = "Highlight",
    Color = Color3.fromRGB(255, 70, 70),
    Callback = function(enabled, color) end,
    ColorChanged = function(color, enabled) end,
})

Highlight:Set(true)
Highlight:SetColor(Color3.fromRGB(0, 255, 0))
print(Highlight:Get(), Highlight:GetColor())
```

`Enabled = true` turns it on at start. `Keybind`, `KeybindMode` and `Flag` work as on other modules; the color is saved as `<Flag>.Color`.

### Big module and nested modules

Every module panel accepts the same elements as a tab, including other modules. `BigModule` (or `Big = true`) opens a wider and taller panel, meant for groups of sub-modules.

```lua
local Esp = Tab:BigModule({ Title = "ESP", Callback = function(enabled) end })
local Highlight = Esp:ColorModule({ Title = "Highlight" })
local Boxes = Esp:Module({ Title = "Boxes" })
Boxes:Slider({ Title = "Thickness", Value = { Min = 1, Max = 5, Default = 2 } })
```

Turning the parent off does not turn sub-modules off, so check both states in your feature code.

## Configuration files

NovaUI can automatically save the values of `Toggle`, `Slider`, `Dropdown`, `Input`, and `ColorPicker` elements, as well as the enabled state of `Module` elements.

### Flags

A `Flag` is a stable key used to identify an element in saved configuration data:

```lua
Tab:Toggle({
    Title = "Fly",
    Flag = "fly",
    Callback = function(enabled) end,
})

Tab:Input({
    Title = "Name",
    Flag = false,
    Callback = function() end,
})
```

- If `Flag` is a string, that string is used as the element's configuration key.
- If `Flag` is `false`, the element is not saved.
- If `Flag` is omitted, NovaUI generates a key from the tab, module, and element names.

Use explicit flags for important settings. Automatically generated keys depend on element names, so renaming an element can prevent NovaUI from finding its previously saved value.

### Configuration methods

| Method | Description |
|---|---|
| `Window:SaveConfig(name)` | Saves the current flagged values to a configuration file. Returns whether the save operation succeeded. |
| `Window:LoadConfig(name)` | Loads the named configuration and applies saved values. Callbacks for changed elements are invoked. Returns whether loading succeeded. |
| `Window:DeleteConfig(name)` | Deletes the named configuration. Returns whether the file was deleted. |
| `Window:GetConfigs()` | Returns a sorted list of available configuration names. |
| `Window:SetAutoload(name)` | Stores the configuration name that should be loaded automatically later. |
| `Window:LoadAutoload()` | Loads the previously selected autoload configuration. Call this near the end of your script. |

Configuration files are stored in `<Folder>/configs/`. The default location is `NovaUI/configs/`.

The executor must support the relevant file functions: `writefile`, `readfile`, `isfile`, `makefolder`, and `listfiles`. Operations that require an unavailable function may fail.

## Information islands

Information islands are draggable HUD panels that display live values. A statistic getter is evaluated four times per second.

### Small island

A small island displays statistics in a compact horizontal row:

```lua
local Small = Window:SmallIsland({
    X = 12,
    Y = 64,
    Name = "Performance",
})

Small:Stat("FPS", function()
    return 60
end, "gauge")

Small:SetVisible(false)
```

| Option or method | Description |
|---|---|
| `X` | Initial horizontal position. Defaults to `12`. |
| `Y` | Initial vertical position. Defaults to `64`. |
| `Name` | Name used to identify the island internally. |
| `Small:Stat(name, getter, iconName)` | Adds a statistic row. `name` is its label, `getter` is an optional function that returns the displayed value, and `iconName` is an optional Lucide icon. |
| `stat:Set(value)` | Sets the displayed value manually and stops automatic updates for that statistic. |
| `stat:Remove()` | Removes the statistic row. |
| `Small:SetVisible(boolean)` | Shows or hides the island. |

### Big island

A big island displays a title and vertically arranged statistics:

```lua
local Big = Window:BigIsland({
    Title = "Game info",
    Icon = "crosshair",
    Width = 240,
    X = 12,
    Y = 108,
})

local Boss = Big:Stat("Boss HP", nil, "heart")
Boss:Set("500")
Boss:Remove()
```

| Option or method | Description |
|---|---|
| `Title` | Heading displayed at the top of the panel. Defaults to `Info`. |
| `Icon` | Optional Lucide icon shown beside the heading. |
| `Width` | Panel width in pixels. Defaults to `240`. |
| `X` | Initial horizontal position. Defaults to `12`. |
| `Y` | Initial vertical position. Defaults to `108`. |
| `Name` | Name used to identify the island internally. |
| `Big:Stat(name, getter, iconName)` | Adds a statistic row with a label, optional value getter, and optional icon. |
| `stat:Set(value)` | Manually changes the displayed value and disables the getter for that row. |
| `stat:Remove()` | Removes the statistic row. |
| `Big:SetVisible(boolean)` | Shows or hides the island. |

Both island types can be dragged around the screen. Module panels and color palettes can also be moved by dragging their headers.

## Themes

NovaUI includes the following themes:

- `Dark`
- `Liquid Glass`
- `Catppuccin`
- `Tokyo Night`
- `Dracula`
- `Nord`
- `Rose Pine`
- `Custom`

### Theme methods

| Method | Description |
|---|---|
| `Window:SetTheme(name)` | Switches the interface to the specified theme. |
| `Window:GetTheme()` | Returns the current theme name. |
| `Window:GetThemes()` | Returns the list of available theme names. |
| `Window:GetThemeKeys()` | Returns the list of customizable color keys. |
| `Window:GetThemeColor(key)` | Returns the current color assigned to the specified key. |
| `Window:OnThemeChanged(callback)` | Registers a callback invoked when the theme or one of its colors changes. The callback receives the theme name. |
| `Window:SetThemeColor(key, color)` | Changes a theme color. Editing a color switches the active theme to `Custom`. |
| `Window:SetDefaultTheme(name)` | Sets the theme that should be used by default on future launches. |
| `Window:GetDefaultTheme()` | Returns the saved default theme name. |
| `Window:SaveTheme()` | Saves the custom theme to `<Folder>/theme.json`. |
| `Window:ResetTheme()` | Removes the saved theme and restores `Dark`. |
| `Window:SetTransparency(value)` | Sets interface transparency. The usual range is `0..90`; `Liquid Glass` uses `30..70`. |
| `Window:GetTransparency()` | Returns the current transparency value. |
| `Window:GetTransparencyRange()` | Returns the minimum and maximum transparency values supported by the current theme. |

### Theme color keys

| Key | Description |
|---|---|
| `Background` | Main interface background. |
| `Text` | Primary text color. |
| `Muted` | Secondary or less prominent text color. |
| `Slider` | Accent color used by sliders and related highlights. |
| `Toggle` | Color used to indicate toggle state. |
| `Dialog` | Background color used by panels and dialogs. |

## Keybinds

`Target:Keybind(options)` adds a card with a key button. Click it, then press a key or a mouse button (MouseButton2/3) to bind it. `Backspace` clears the binding, `Escape` cancels. Right-click the button to change its mode. Binds do not fire while typing in a text box.

```lua
Tab:Keybind({
    Title = "Fly key",
    Icon = "keyboard",
    Value = Enum.KeyCode.G,
    Mode = "Toggle",
    Callback = function(state)
        print(state)
    end,
    Changed = function(key)
        print("bound to", key)
    end,
})
```

| Option or method | Description |
|---|---|
| `Value` | Initial key as an `Enum.KeyCode` or name. Omit for no key. |
| `Mode` | `"Press"` (default): `Callback()` on every press. `"Toggle"`: `Callback(state)` flips on every press. `"Hold"`: `Callback(true)` on press and `Callback(false)` on release. |
| `Modes` | Optional list of modes the right-click cycle uses. |
| `Changed(key)` | Called when the key changes. `key` is a key name or `nil`. |
| `Flag` | Saved in configs as `"Key\|Mode"`. Use `Flag = false` to skip saving. |
| `Bind:Set(key)`, `Bind:Get()` | Set or read the key name. |
| `Bind:SetMode(mode)`, `Bind:GetMode()`, `Bind:GetState()` | Mode and toggle state. |

### Keybind on Toggle and Button

`Toggle` and `Button` accept the same opt-in `Keybind` option: `Keybind = true` adds an empty key button to the card, `Keybind = Enum.KeyCode.H` also sets the key. A toggle uses `KeybindMode = "Toggle"` (default) or `"Hold"`; a button runs its `Callback` on every press. The key is saved in configs as `<Flag>.Key`. The returned object exposes it as `.Bind` (`:Set`, `:Get`, `:SetMode`).

```lua
Tab:Toggle({ Title = "ESP", Keybind = Enum.KeyCode.H, Callback = function(on) end })
Tab:Button({ Title = "Panic", Keybind = true, Callback = function() end })
```

## Popups

`Window:Popup(options)` shows a centered dialog with a dimmed background. It works even while the window is minimized, releases a locked mouse while it is open, and queues if another popup is already shown. `Window:Dialog` is an alias.

```lua
Window:Popup({
    Title = "Warning",
    Content = "Script made by Tweety and wq0pse",
    Type = "Warning",
    Buttons = {
        { Title = "Cancel" },
        { Title = "OK", Callback = function() print("accepted") end },
    },
})
```

| Option | Description |
|---|---|
| `Title`, `Content` | Heading and wrapped body text. |
| `Type` | `"Info"` (default), `"Warning"`, `"Error"` or `"Success"`. Sets the icon and its color. |
| `Icon` | Custom Lucide name or asset id. |
| `Buttons` | List of `{ Title, Callback, Primary }`. The last button is highlighted unless `Primary` is set. Default: one `OK` button. |
| `Duration` | Close automatically after this many seconds, with a progress bar. |
| `Closable` | Click on the background closes the popup. Default: only when there is one button. |
| `Width`, `Dim` | Dialog width in pixels and background transparency (default 0.5). |
| `OnClose()` | Called after the popup is closed. |

`Window:Popup` returns a handle with `:Close()`.

## Notifications

Notifications display short messages to the user. You can configure their position, sound, and volume.

### Display a notification

```lua
Window:Notify({
    Title = "NovaUI",
    Content = "Settings saved",
    Duration = 6,
    Icon = "star",
})
```

| Option | Description |
|---|---|
| `Title` | Notification heading. |
| `Content` | Main notification message. |
| `Duration` | How long the notification remains visible. |
| `Icon` | Optional Lucide icon displayed in the notification. |

### Notification methods

| Method | Description |
|---|---|
| `Window:SetNotifyPosition(name)` | Sets the notification corner. Supported values: `Top Right`, `Top Left`, `Bottom Right`, and `Bottom Left`. |
| `Window:SetNotifySound(name)` | Selects a built-in sound or a custom sound file. Built-in values include `Ping`, `Click`, `Switch`, `Button`, `Bass`, `Snap`, `Oof`, `Victory`, and `Off`. |
| `Window:SetNotifySoundId(assetId)` | Sets a custom Roblox audio asset ID for notification sounds. |
| `Window:SetNotifyVolume(value)` | Sets notification volume. The documented range is `0..2`. |
| `Window:GetNotifySounds()` | Returns the built-in sounds, available custom sound files, and `Off`. |
| `Window:GetNotifyPositions()` | Returns the supported notification positions. |

### Custom notification sounds

To use a custom sound (for example, a hit sound), place an `.mp3`, `.ogg`, or `.wav` file in `workspace/<Folder>/sounds/`. The default folder is `NovaUI/sounds/`; it is created automatically when supported.

The file name without its extension appears in `Window:GetNotifySounds()`. Select it with `Window:SetNotifySound("hitsound")`.

The executor must support `listfiles` and `getcustomasset`. Custom game sounds are not bundled with NovaUI; add only audio files you have the right to use.

## Interface sounds and mouse behavior

The interface provides sound effects for opening and collapsing the window, switching tabs, toggling controls, clicking buttons, opening lists, and interacting with panels.

| Method | Description |
|---|---|
| `Window:SetUISounds(boolean)` | Enables or disables interface sound effects. |
| `Window:SetUIVolume(value)` | Sets interface sound volume. Supported range: `0..1`. |
| `Window:SetAutoUnlockMouse(boolean)` | Enables or disables automatic mouse unlocking while the menu is open. |

If the mouse is already free, NovaUI leaves it unchanged. If the game has locked it (for example, with shift lock or first-person controls), the library releases the mouse while the menu is open and restores the previous behavior when the menu is collapsed.

## Icons

Any icon name from the [Lucide icon library](https://lucide.dev/icons) can be used in the `Icon` option of supported elements.

The name-to-asset map is stored in `icons/lucide.json` (1700+ icons, data from [Footagesus/Icons](https://github.com/Footagesus/Icons), MIT), not in `main.lua`. On first run it is downloaded as plain JSON (no `loadstring`) and cached in `<Folder>/icons.json`; later runs read the cache. A small built-in set (`bell`, `x`, `layers`, chevrons, etc.) keeps the interface working offline.

An `Icon` value may be:

- a Lucide name: `"sword"`, `"lucide:sword"`, `"Sword"`;
- an asset id: `123456789` or `"rbxassetid://123456789"`;
- any `rbxasset://` / `https://` image path;
- a name registered with `Window:AddIcon("logo", 123456789)` or `CustomIcons = { logo = 123456789 }`.

`Window:HasIcon(name)` tells whether a value resolves. Unknown names fall back to plain text.

CreateWindow options: `Icons = false` disables downloading, `IconsUrl = "..."` uses another JSON file (`{ "name": assetId }`).

## Complete example

The [example.lua](../example.lua) file demonstrates the library in practice. It includes:

- Performance statistics displayed in small and big islands.
- Modules with sliders and nested settings.
- Buttons, toggles, dropdowns, inputs, and color pickers.
- Theme selection and custom theme editing.
- Notification configuration and sound settings.
- Island visibility controls.
- Saving, loading, autoloading, and deleting configurations.
- Cleanup when the window is destroyed.

You can copy the relevant sections into your own script and customize them as needed.
