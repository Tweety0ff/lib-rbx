# Документация NovaUI

## Окно

```lua
local Window = Library:CreateWindow({
    Title = "My Hub",
    Author = "by me",
    Icon = "layers",                 -- значок островка при сворачивании
    Theme = "Dark",                  -- без этого поля берётся сохранённая тема
    ToggleKey = Enum.KeyCode.RightShift,
    Folder = "MyScript",             -- корневая папка файлов и имя ScreenGui, по умолчанию "NovaUI"
    AutoUnlockMouse = true,          -- открытое меню освобождает мышь, если игра её заблокировала
    UISounds = true,                 -- звуки интерфейса
})
```

| Метод | Что делает |
|---|---|
| `Window:Tab({ Title, Icon })` | новая вкладка |
| `Window:Notify({ Title, Content, Duration, Icon })` | уведомление |
| `Window:Destroy()` | выгрузить меню и выключить функции |
| `Window.OnDestroy = function() end` | вызывается при выгрузке |

Повторный запуск скрипта заменяет старое меню новым.

## Элементы

Одинаково работают на вкладке и в настройках модуля.

```lua
local section = Tab:Section({ Title = "Player", Open = true })  -- всё ниже входит в категорию
section:SetOpen(false)

Tab:Button({ Title = "Reset", Desc = "описание", Icon = "rotate-ccw", Callback = function() end })

local toggle = Tab:Toggle({ Title = "Fly", Value = false, Callback = function(on) end })
toggle:Set(true)

local slider = Tab:Slider({ Title = "Speed", Step = 1, Value = { Min = 0, Max = 100, Default = 50 }, Callback = function(v) end })
slider:Set(70)
slider:SetRange(0, 200)

local dropdown = Tab:Dropdown({ Title = "Mode", Values = { "A", "B" }, Value = "A", Callback = function(v) end })
dropdown:Show("B")                   -- меняет подпись без вызова Callback

Tab:Input({ Title = "Name", Placeholder = "...", Callback = function(text) end })

local picker = Tab:ColorPicker({ Title = "Color", Value = Color3.fromHex("#ff8800"), Callback = function(color) end })
picker:Show(Color3.new(1, 1, 1))     -- меняет цвет без вызова Callback
picker:Set(Color3.new(1, 0, 0))      -- меняет цвет и вызывает Callback
```

Цвет выбирается в панели по нажатию на квадрат. Поле с hex рядом можно копировать и вставлять в него свой код.

`input:Set(text)`, `dropdown:Set(value)` меняют значение и вызывают Callback, `dropdown:Refresh(values)` заменяет список.

## Модуль

Нажатие по карточке включает функцию, стрелка открывает панель её настроек справа.

```lua
local Fly = Tab:Module({ Title = "Fly", Icon = "plane", Callback = function(on) end })
Fly:Slider({ Title = "Speed", Value = { Min = 1, Max = 100, Default = 50 }, Callback = function(v) end })

Fly:Set(true)
print(Fly:Get())
```

Стрелка появляется, только если у модуля есть настройки.

## Конфиги

Значения `Toggle`, `Slider`, `Dropdown`, `Input`, `ColorPicker` и состояние `Module` сохраняются автоматически.

```lua
Tab:Toggle({ Title = "Fly", Flag = "fly", Callback = function(on) end })  -- свой ключ
Tab:Input({ Title = "Name", Flag = false, Callback = function() end })    -- не сохранять
```

Без `Flag` ключ собирается из названий вкладки, модуля и элемента. Если переименовать элемент, старое значение не подхватится, поэтому для важных настроек задавай `Flag`.

| Метод | Что делает |
|---|---|
| `Window:SaveConfig(name)` | сохранить |
| `Window:LoadConfig(name)` | загрузить и вызвать Callback изменённых элементов |
| `Window:DeleteConfig(name)` | удалить |
| `Window:GetConfigs()` | список имён |
| `Window:SetAutoload(name)` | запомнить конфиг для автозагрузки |
| `Window:LoadAutoload()` | загрузить его, вызывать в конце скрипта |

Файлы лежат в `<Folder>/configs/` (по умолчанию `NovaUI/configs/`). Нужна поддержка `writefile`, `readfile`, `isfile`, `makefolder`, `listfiles` в executor.

## Островки

```lua
local Small = Window:SmallIsland({ X = 12, Y = 64 })
Small:Stat("FPS", function() return 60 end, "gauge")

local Big = Window:BigIsland({ Title = "Game info", Icon = "crosshair", Width = 240 })
local Boss = Big:Stat("Boss HP", nil, "heart")
Boss:Set("500")
Boss:Remove()

Small:SetVisible(false)
```

Функция в `Stat` вызывается 4 раза в секунду. Островки можно перетаскивать. Панели модулей и палитры тоже двигаются за заголовок.

## Темы

`Dark`, `Liquid Glass`, `Catppuccin`, `Tokyo Night`, `Dracula`, `Nord`, `Rose Pine`, `Custom`.

| Метод | Что делает |
|---|---|
| `Window:SetTheme(name)` | переключить тему |
| `Window:GetTheme()`, `Window:GetThemes()` | текущая тема и список тем |
| `Window:GetThemeKeys()`, `Window:GetThemeColor(key)` | ключи цветов и цвет |
| `Window:OnThemeChanged(function(name) end)` | вызывается при смене темы или цвета |
| `Window:SetThemeColor(key, color)` | изменить цвет, тема становится `Custom` |
| `Window:SetDefaultTheme(name)` | эта тема будет открываться при запуске, `Window:GetDefaultTheme()` вернёт её |
| `Window:SaveTheme()` | сохранить в `<Folder>/theme.json` |
| `Window:ResetTheme()` | удалить сохранённую и вернуть `Dark` |
| `Window:SetTransparency(0..90)` | прозрачность, на Liquid Glass 30..70 |

Ключи цветов: `Background`, `Text`, `Muted`, `Slider` (акцент), `Toggle`, `Dialog` (панели).

## Уведомления

```lua
Window:SetNotifyPosition("Top Right")   -- Top Right, Top Left, Bottom Right, Bottom Left
Window:SetNotifySound("Ping")           -- Ping, Click, Switch, Button, Bass, Snap, Oof, Victory, Off
Window:SetNotifySoundId(1234567890)     -- свой звук по asset id
Window:SetNotifyVolume(0.5)             -- 0..2
Window:GetNotifySounds()                -- встроенные + свои файлы + Off
```

**Свои звуки (например хитсаунд).** Положи файл `.mp3`, `.ogg` или `.wav` в папку `workspace/<Folder>/sounds/` (по умолчанию `NovaUI/sounds/`, папка создаётся сама). Его имя без расширения появится в списке `GetNotifySounds()` и работает в `SetNotifySound("hitsound")`. Нужны `listfiles` и `getcustomasset` в executor. Готовые звуки сторонних игр в библиотеку не включены, файл ты добавляешь сам.

```lua
```

## Звуки интерфейса и мышь

Открытие и сворачивание, вкладки, переключатели, кнопки, списки и панели озвучены.

```lua
Window:SetUISounds(false)          -- выключить звуки интерфейса
Window:SetUIVolume(0.5)            -- 0..1
Window:SetAutoUnlockMouse(false)   -- не трогать блокировку мыши
```

Если мышь уже свободна, меню её не трогает. Если игра её заблокировала (shift lock, первое лицо), мышь освобождается на время, пока меню открыто, и возвращается при сворачивании.

## Значки

Любое имя из [lucide.dev/icons](https://lucide.dev/icons). Все значки встроены в `main.lua`, ничего скачивать не нужно (asset id взяты из [Footagesus/Icons](https://github.com/Footagesus/Icons), MIT).

Вкладка настроек целиком расписана в [example.lua](../example.lua), её можно копировать и менять.
