# NovaUI

GUI-библиотека для Roblox executor: вкладки, модули с настройками, островки с информацией, уведомления, темы и редактор тем.

## Запуск примера

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/example.lua"))()
```

## Подключение в своём скрипте

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Tweety0ff/lib-rbx/main/main.lua"))()
local Window = Library:CreateWindow({ Title = "My Hub", Author = "by me" })

local Main = Window:Tab({ Title = "Main", Icon = "house" })
Main:Toggle({ Title = "Fly", Callback = function(on) print(on) end })

Window:SettingsTab()
```

Документация: [docs/DOCUMENTATION.md](docs/DOCUMENTATION.md)

## Файлы

| Файл | Что это |
|---|---|
| `main.lua` | сама библиотека |
| `example.lua` | пример со всеми основными элементами |
| `docs/` | документация |

## Благодарности

- Оформление вдохновлено [WindUI](https://github.com/Footagesus/WindUI) (MIT, Footagesus), оттуда взята часть цветов.
- Значки [Lucide](https://lucide.dev) загружаются через [Footagesus/Icons](https://github.com/Footagesus/Icons).
