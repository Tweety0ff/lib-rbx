# NovaUI

NovaUI is a graphical user interface (GUI) library for Roblox executors. It provides tabs, configurable modules, UI controls, information islands, notifications, themes, a theme editor, and configuration management.

## Run the example

Execute the following Lua code in your Roblox executor:

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/example.lua"))()
```

The example demonstrates the library's features and includes a complete settings tab.

## Use NovaUI in your own script

Load the library, create a window, add a tab, and place UI elements inside it:

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/main.lua"))()
local Window = Library:CreateWindow({ Title = "My Hub", Author = "by me" })

local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Toggle({
    Title = "Fly",
    Callback = function(enabled)
        print(enabled)
    end,
})
```

See the [full documentation](docs/DOCUMENTATION.md) for all available elements, options, methods, and examples.

## Repository structure

| File or directory | Description |
|---|---|
| `main.lua` | The NovaUI library implementation. Load this file to use the library in your script. |
| `example.lua` | A runnable example that demonstrates the available features and provides a complete settings interface. |
| `docs/` | Project documentation, including descriptions and usage examples for the public API. |

## Acknowledgements

- The visual design is inspired by [WindUI](https://github.com/Footagesus/WindUI) (MIT, by Footagesus); some colors were adapted from it.
- Every [Lucide](https://lucide.dev) icon is available by name. The name-to-asset map lives in `icons/lucide.json` (data from [Footagesus/Icons](https://github.com/Footagesus/Icons), MIT), is downloaded once and cached in `<Folder>/icons.json`.
