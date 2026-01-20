local type_custom = typeof
if not LPH_OBFUSCATED then
	LPH_JIT = function(...)
		return ...;
	end;
	LPH_JIT_MAX = function(...)
		return ...;
	end;
	LPH_NO_VIRTUALIZE = function(...)
		return ...;
	end;
	LPH_NO_UPVALUES = function(f)
		return (function(...)
			return f(...);
		end);
	end;
	LPH_ENCSTR = function(...)
		return ...;
	end;
	LPH_ENCNUM = function(...)
		return ...;
	end;
	LPH_ENCFUNC = function(func, key1, key2)
		if key1 ~= key2 then return print("LPH_ENCFUNC mismatch") end
		return func
	end
	LPH_CRASH = function()
		return print(debug.traceback());
	end;
    SWG_DiscordUser = "swim"
    SWG_DiscordID = 1337
    SWG_Private = true
    SWG_Dev = false
    SWG_Version = "free"
    SWG_Title = 'swimhub.xyz / @t.me/TridentSurvivalNews'
    SWG_ShortName = 'free'
    SWG_FullName = 'ts'
    SWG_FFA = false
end;
--- FABRICATED VALUES END!!!

local workspace = cloneref(game:GetService("Workspace"))
local Players = cloneref(game:GetService("Players"))
local RunService = cloneref(game:GetService("RunService"))
local Lighting = cloneref(game:GetService("Lighting"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local HttpService = cloneref(game:GetService("HttpService"))
local GuiInset = cloneref(game:GetService("GuiService")):GetGuiInset()
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local Camera = workspace.CurrentCamera

local function getfile(name)
    local repo = "https://raw.githubusercontent.com/SWIMHUBISWIMMING/swimhub/main/"
    local success, content = pcall(game.HttpGet, game, repo..name)
    if success then return content else return print("getfile returned error \""..content.."\"") end
end
local function isswimhubfile(file)
    return isfile("swimhub/new/files/"..file)
end
local function readswimhubfile(file)
    if not isswimhubfile(file) then return false end
    local success, returns = pcall(readfile, "swimhub/new/files/"..file)
    if success then return returns else return print(returns) end
end
local function loadswimhubfile(file)
    if not isswimhubfile(file) then return false end
    local success, returns = pcall(loadstring, readswimhubfile(file))
    if success then return returns else return print(returns) end
end
local function getswimhubasset(file)
    if isswimhubfile(file) then return false end
    local success, returns = pcall(getcustomasset, "swimhub/new/files/"..file)
    if success then return returns else return print(returns) end
end
do
    if not isfolder("swimhub") then makefolder("swimhub") end
    if not isfolder("swimhub/new") then makefolder("swimhub/new") end
    if not isfolder("swimhub/new/files") then makefolder("swimhub/new/files") end
    local function getfiles(force, list)
        for _, file in list do
            if (force or not force and not isswimhubfile(file)) then
                writefile("swimhub/new/files/"..file, getfile(file))
            end
        end
    end
    local gotassets = getfile("assets.json")
    local assets = HttpService:JSONDecode(gotassets)
    local localassets = readswimhubfile("assets.json")
    if localassets then
        localassets = HttpService:JSONDecode(localassets)
        if localassets.version ~= assets.version then
            writefile("swimhub/new/files/assets.json", gotassets)
            getfiles(true, assets.list)
        end
    else
        writefile("swimhub/new/files/assets.json", gotassets)
    end
    getfiles(false, assets.list)
end

-- swimhub main

local cheat = {
    Library = nil,
    Toggles = nil,
    Options = nil,
    ThemeManager = nil,
    SaveManager = nil,
    connections = {
        heartbeats = {},
        renderstepped = {}
    },
    drawings = {},
    hooks = {}
}
cheat.utility = {} do
    cheat.utility.new_heartbeat = function(func)
        local obj = {}
        cheat.connections.heartbeats[func] = func
        function obj:Disconnect()
            if func then
                cheat.connections.heartbeats[func] = nil
                func = nil
            end
        end
        return obj
    end
    cheat.utility.new_renderstepped = function(func)
        local obj = {}
        cheat.connections.renderstepped[func] = func
        function obj:Disconnect()
            if func then
                cheat.connections.renderstepped[func] = nil
                func = nil
            end
        end
        return obj
    end
    cheat.utility.new_drawing = function(drawobj, args)
        local obj = Drawing.new(drawobj)
        for i, v in pairs(args) do
            obj[i] = v
        end
        cheat.drawings[obj] = obj
        return obj
    end
    cheat.utility.new_hook = function(f, newf, usecclosure) LPH_NO_VIRTUALIZE(function()
        if usecclosure then
            local old; old = hookfunction(f, newcclosure(function(...)
                return newf(old, ...)
            end))
            cheat.hooks[f] = old
            return old
        else
            local old; old = hookfunction(f, function(...)
                return newf(old, ...)
            end)
            cheat.hooks[f] = old
            return old
        end
    end)() end
    local connection; connection = RunService.Heartbeat:Connect(LPH_NO_VIRTUALIZE(function(delta)
        for _, func in pairs(cheat.connections.heartbeats) do
            func(delta)
        end
    end))
    local connection1; connection1 = RunService.RenderStepped:Connect(LPH_NO_VIRTUALIZE(function(delta)
        for _, func in pairs(cheat.connections.renderstepped) do
            func(delta)
        end
    end))
    cheat.utility.unload = function()
        connection:Disconnect()
        connection1:Disconnect()
        for key, _ in pairs(cheat.connections.heartbeats) do
            cheat.connections.heartbeats[key] = nil
        end
        for key, _ in pairs(cheat.connections.renderstepped) do
            cheat.connections.heartbeats[key] = nil
        end
        for _, drawing in pairs(cheat.drawings) do
            drawing:Remove()
            cheat.drawings[_] = nil
        end
        for hooked, original in pairs(cheat.hooks) do
            if type(original) == "function" then
                hookfunction(hooked, clonefunction(original))
            else
                hookmetamethod(original["instance"], original["metamethod"], clonefunction(original["func"]))
            end
        end
    end
end

local function noop() end
local function create_simple_library()
    local UI_FONT = Enum.Font.Gotham
    local UI_FONT_BOLD = Enum.Font.GothamSemibold
    local TOGGLE_ON_COLOR = Color3.fromRGB(80, 220, 120)
    local TOGGLE_OFF_COLOR = Color3.fromRGB(220, 80, 80)
    local registry = {
        toggles = {},
        sliders = {},
        dropdowns = {},
        keybinds = {}
    }
    local core = game:GetService("CoreGui")
    local sg_parent = core:FindFirstChild("RobloxGui") or core
    local sg = Instance.new("ScreenGui")
    sg.Name = "swimhub_simple"
    sg.ResetOnSpawn = false
    sg.IgnoreGuiInset = false
    sg.Enabled = true
    sg.Parent = sg_parent

    local root = Instance.new("Frame")
    root.Name = "Root"
    root.Size = UDim2.fromOffset(720, 560)
    root.Position = UDim2.new(0, 20, 0, 20)
    root.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    root.BorderColor3 = Color3.fromRGB(80, 80, 80)
    root.Parent = sg

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Position = UDim2.fromOffset(12, 8)
    title.Size = UDim2.new(1, -24, 0, 20)
    title.Font = UI_FONT_BOLD
    title.TextSize = 18
    title.TextColor3 = Color3.fromRGB(230, 230, 230)
    title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    title.TextStrokeTransparency = 0.5
    title.Text = SWG_Title
    title.Parent = root

    do
        local dragging = false
        local drag_input = nil
        local drag_start = nil
        local start_pos = nil
        local function update(input)
            local delta = input.Position - drag_start
            root.Position = UDim2.new(start_pos.X.Scale, start_pos.X.Offset + delta.X, start_pos.Y.Scale, start_pos.Y.Offset + delta.Y)
        end
        local function begin_drag(input)
            dragging = true
            drag_start = input.Position
            start_pos = root.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
        root.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                begin_drag(input)
            end
        end)
        title.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                begin_drag(input)
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseMovement then
                drag_input = input
            end
        end)
        UserInputService.InputChanged:Connect(function(input)
            if input == drag_input and dragging then
                update(input)
            end
        end)
    end

    local tabbar = Instance.new("Frame")
    tabbar.BackgroundTransparency = 1
    tabbar.Position = UDim2.fromOffset(12, 32)
    tabbar.Size = UDim2.new(1, -24, 0, 26)
    tabbar.Parent = root

    local tablayout = Instance.new("UIListLayout")
    tablayout.FillDirection = Enum.FillDirection.Horizontal
    tablayout.Padding = UDim.new(0, 6)
    tablayout.Parent = tabbar

    local content = Instance.new("Frame")
    content.BackgroundTransparency = 1
    content.Position = UDim2.fromOffset(12, 64)
    content.Size = UDim2.new(1, -24, 1, -76)
    content.Parent = root

    local keybinds = Instance.new("Frame")
    keybinds.Name = "KeybindFrame"
    keybinds.Visible = false
    keybinds.Size = UDim2.fromOffset(220, 180)
    keybinds.Position = UDim2.new(0, 20, 0, 590)
    keybinds.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    keybinds.BorderColor3 = Color3.fromRGB(80, 80, 80)
    keybinds.Parent = sg

    local keylayout = Instance.new("UIListLayout")
    keylayout.Padding = UDim.new(0, 4)
    keylayout.Parent = keybinds

    local keytitle = Instance.new("TextLabel")
    keytitle.BackgroundTransparency = 1
    keytitle.TextXAlignment = Enum.TextXAlignment.Left
    keytitle.Size = UDim2.new(1, -12, 0, 20)
    keytitle.Position = UDim2.fromOffset(6, 6)
    keytitle.Font = UI_FONT_BOLD
    keytitle.TextSize = 18
    keytitle.TextColor3 = Color3.fromRGB(230, 230, 230)
    keytitle.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    keytitle.TextStrokeTransparency = 0.5
    keytitle.Text = "Keybinds"
    keytitle.Parent = keybinds

    local bind_entries = {}
    local bind_list = {}
    local listening = nil

    local function update_bind_label(bind)
        local label = bind_entries[bind]
        if not label then return end
        local state = bind.active and "ON" or "OFF"
        label.Text = string.format("%s: %s [%s]", bind.text, bind.key_name, state)
        label.TextColor3 = bind.active and TOGGLE_ON_COLOR or TOGGLE_OFF_COLOR
    end

    local function register_bind(bind)
        bind_list[#bind_list + 1] = bind
        if not bind.no_ui then
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -12, 0, 18)
            label.Font = Enum.Font.SourceSans
            label.TextSize = 16
            label.TextColor3 = TOGGLE_OFF_COLOR
            label.Parent = keybinds
            bind_entries[bind] = label
            update_bind_label(bind)
        end
    end

    UserInputService.InputBegan:Connect(function(input, gpe)
        if gpe then return end
        if listening then
            listening.key = input.KeyCode
            listening.key_name = input.KeyCode.Name
            listening.button.Text = listening.key_name
            update_bind_label(listening)
            listening = nil
            return
        end
        for i = 1, #bind_list do
            local bind = bind_list[i]
            if bind.key and input.KeyCode == bind.key then
                if bind.mode == "Hold" then
                    bind.active = true
                    if bind.callback then bind.callback(true) end
                    if bind.sync_toggle and bind.toggle then bind.toggle:SetValue(true) end
                else
                    bind.active = not bind.active
                    if bind.callback then bind.callback(bind.active) end
                    if bind.sync_toggle and bind.toggle then bind.toggle:SetValue(bind.active) end
                end
                update_bind_label(bind)
            end
        end
    end)
    UserInputService.InputEnded:Connect(function(input, gpe)
        if gpe then return end
        for i = 1, #bind_list do
            local bind = bind_list[i]
            if bind.mode == "Hold" and bind.key and input.KeyCode == bind.key then
                bind.active = false
                if bind.callback then bind.callback(false) end
                if bind.sync_toggle and bind.toggle then bind.toggle:SetValue(false) end
                update_bind_label(bind)
            end
        end
    end)

    local function clamp_number(value, min, max)
        value = tonumber(value)
        if value == nil then return nil end
        if min and value < min then return min end
        if max and value > max then return max end
        return value
    end

    local function round_number(value, decimals)
        if value == nil then return nil end
        if not decimals or decimals <= 0 then
            return math.floor(value + 0.5)
        end
        local mult = 10 ^ decimals
        return math.floor(value * mult + 0.5) / mult
    end

    local function create_section(parent, title_text)
        local box = Instance.new("Frame")
        box.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        box.BorderColor3 = Color3.fromRGB(60, 60, 60)
        box.Size = UDim2.new(1, 0, 0, 200)
        box.Parent = parent

        local title = Instance.new("TextLabel")
        title.BackgroundTransparency = 1
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Position = UDim2.fromOffset(8, 6)
        title.Size = UDim2.new(1, -16, 0, 18)
            title.Font = UI_FONT_BOLD
            title.TextSize = 14
            title.TextColor3 = Color3.fromRGB(230, 230, 230)
            title.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            title.TextStrokeTransparency = 0.5
            title.Text = title_text
            title.Parent = box

        local list = Instance.new("Frame")
        list.BackgroundTransparency = 1
        list.Position = UDim2.fromOffset(6, 28)
        list.Size = UDim2.new(1, -12, 1, -34)
        list.Parent = box

        local layout = Instance.new("UIListLayout")
        layout.Padding = UDim.new(0, 6)
        layout.Parent = list

        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            box.Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y + 36)
        end)

        local function add_row(height)
            local row = Instance.new("Frame")
            row.BackgroundTransparency = 1
            row.Size = UDim2.new(1, 0, 0, height or 24)
            row.Parent = list
            return row
        end

        local section = {}

        function section:AddLabel(text)
            local row = add_row(20)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, 0, 1, 0)
            label.Font = UI_FONT
            label.TextSize = 26
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = text
            label.Parent = row
            local obj = {}
            function obj:AddColorPicker(_, opts)
                section:AddColorPicker(text, opts)
                return obj
            end
            return obj
        end

        function section:AddToggle(id, opts)
            local row = add_row(24)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -120, 1, 0)
            label.Font = Enum.Font.SourceSans
            label.TextSize = 20
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "toggle"
            label.Parent = row

            local button = Instance.new("TextButton")
            button.Size = UDim2.fromOffset(100, 22)
            button.Position = UDim2.new(1, -100, 0, 1)
            button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            button.BorderColor3 = Color3.fromRGB(70, 70, 70)
            button.Font = UI_FONT_BOLD
            button.TextSize = 16
            button.TextColor3 = TOGGLE_OFF_COLOR
            button.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            button.TextStrokeTransparency = 0.5
            button.Parent = row

            local toggle = { value = opts.Default and true or false, button = button }
            function toggle:SetValue(val, silent)
                toggle.value = val and true or false
                button.Text = toggle.value and "ON" or "OFF"
                button.TextColor3 = toggle.value and TOGGLE_ON_COLOR or TOGGLE_OFF_COLOR
                if toggle._binds then
                    for i = 1, #toggle._binds do
                        local bind = toggle._binds[i]
                        if bind.mode ~= "Hold" then
                            bind.active = toggle.value
                            update_bind_label(bind)
                        end
                    end
                end
                if not silent and opts.Callback then opts.Callback(toggle.value) end
            end
            button.MouseButton1Click:Connect(function()
                toggle:SetValue(not toggle.value)
            end)
            toggle:SetValue(toggle.value, true)
            if id then
                registry.toggles[id] = toggle
            end

            function toggle:AddColorPicker(_, picker_opts)
                section:AddColorPicker("color", picker_opts)
                return toggle
            end
            function toggle:AddKeyPicker(_, picker_opts)
                section:AddKeyPicker(opts.Text or "bind", picker_opts, toggle)
                return toggle
            end
            return toggle
        end

        function section:AddSlider(id, opts)
            if type(id) == "string" and id:lower():find("font") and id:lower():find("size") then
                return { OnChanged = noop }
            end
            local row = add_row(30)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -220, 1, 0)
            label.Font = UI_FONT
            label.TextSize = 20
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "slider"
            label.Parent = row

            local bar = Instance.new("Frame")
            bar.Size = UDim2.fromOffset(200, 8)
            bar.Position = UDim2.new(1, -200, 0, 12)
            bar.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            bar.BorderColor3 = Color3.fromRGB(70, 70, 70)
            bar.Parent = row

            local fill = Instance.new("Frame")
            fill.Size = UDim2.fromScale(0, 1)
            fill.BackgroundColor3 = Color3.fromRGB(90, 140, 220)
            fill.BorderSizePixel = 0
            fill.Parent = bar

            local value_text = Instance.new("TextLabel")
            value_text.BackgroundTransparency = 1
            value_text.TextXAlignment = Enum.TextXAlignment.Right
            value_text.Size = UDim2.fromOffset(200, 18)
            value_text.Position = UDim2.new(1, -200, 0, -6)
            value_text.Font = UI_FONT
            value_text.TextSize = 12
            value_text.TextColor3 = Color3.fromRGB(230, 230, 230)
            value_text.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            value_text.TextStrokeTransparency = 0.6
            value_text.Parent = row

            local min = opts.Min or 0
            local max = opts.Max or 100
            local range = max - min
            local slider = {}
            slider.value_text = value_text
            slider.suffix = opts.Suffix or ""
            slider.min = min
            slider.max = max
            local on_changed = opts.Callback
            function slider:OnChanged(fn) on_changed = fn end
            local dragging = false

            local function set_value(val)
                val = clamp_number(val, min, max)
                if val == nil then return end
                val = round_number(val, opts.Rounding)
                local alpha = range == 0 and 0 or (val - min) / range
                fill.Size = UDim2.fromScale(alpha, 1)
                value_text.Text = tostring(val) .. (opts.Suffix or "")
                slider.value = val
                if on_changed then on_changed(val) end
            end
            local function update_from_input(x)
                local rel = x - bar.AbsolutePosition.X
                local alpha = math.clamp(rel / bar.AbsoluteSize.X, 0, 1)
                local val = min + (range * alpha)
                set_value(val)
            end

            bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = true
                    update_from_input(input.Position.X)
                end
            end)
            bar.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 then
                    dragging = false
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                    update_from_input(input.Position.X)
                end
            end)
            function slider:SetValue(val)
                set_value(val)
            end
            local initial = opts.Default
            if initial == nil then
                initial = min or 0
            end
            slider.default = initial
            set_value(initial)
            if id then
                registry.sliders[id] = slider
            end
            return slider
        end

        function section:AddInput(id, opts)
            local row = add_row(28)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -220, 1, 0)
            label.Font = UI_FONT
            label.TextSize = 18
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "input"
            label.Parent = row

            local box = Instance.new("TextBox")
            box.ClearTextOnFocus = false
            box.Size = UDim2.fromOffset(200, 22)
            box.Position = UDim2.new(1, -200, 0, 2)
            box.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            box.BorderColor3 = Color3.fromRGB(70, 70, 70)
            box.Font = UI_FONT
            box.TextSize = 14
            box.TextColor3 = Color3.fromRGB(230, 230, 230)
            box.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            box.TextStrokeTransparency = 0.5
            box.Text = opts.Default or ""
            box.Parent = row

            local input = {}
            function input:GetValue()
                return box.Text
            end
            function input:SetValue(text)
                box.Text = text or ""
            end
            if id then
                registry.inputs = registry.inputs or {}
                registry.inputs[id] = input
            end
            return input
        end

        function section:AddButton(id, opts)
            local row = add_row(28)
            local button = Instance.new("TextButton")
            button.Size = UDim2.new(1, 0, 1, 0)
            button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            button.BorderColor3 = Color3.fromRGB(70, 70, 70)
            button.Font = UI_FONT_BOLD
            button.TextSize = 16
            button.TextColor3 = Color3.fromRGB(230, 230, 230)
            button.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            button.TextStrokeTransparency = 0.5
            button.Text = opts.Text or "button"
            button.Parent = row
            if opts.Callback then
                button.MouseButton1Click:Connect(opts.Callback)
            end
            local obj = {}
            if id then
                registry.buttons = registry.buttons or {}
                registry.buttons[id] = obj
            end
            return obj
        end

        function section:AddDropdown(id, opts)
            if type(id) == "string" and id:lower():find("font") then
                return {}
            end
            if opts.Multi then
                local dropdown = { kind = "multi" }
                local label_row = add_row(20)
                local label = Instance.new("TextLabel")
                label.BackgroundTransparency = 1
                label.TextXAlignment = Enum.TextXAlignment.Left
                label.Size = UDim2.new(1, 0, 1, 0)
                label.Font = UI_FONT
                label.TextSize = 20
                label.TextColor3 = Color3.fromRGB(200, 200, 200)
                label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                label.TextStrokeTransparency = 0.5
                label.Text = opts.Text or "dropdown"
                label.Parent = label_row

                local selected = {}
                local values = opts.Values or {}
                if type(opts.Default) == "table" then
                    for k, v in pairs(opts.Default) do
                        if v then selected[k] = true end
                    end
                elseif type(opts.Default) == "number" and values[opts.Default] then
                    selected[values[opts.Default]] = true
                end

                local function emit()
                    dropdown.value = selected
                    if opts.Callback then
                        local out = {}
                        for k, v in pairs(selected) do
                            if v then out[k] = true end
                        end
                        opts.Callback(out)
                    end
                end

                dropdown.buttons = {}
                for i = 1, #values do
                    local name = values[i]
                    local row = add_row(22)
                    local btn = Instance.new("TextButton")
                    btn.Size = UDim2.new(1, 0, 1, 0)
                    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                    btn.BorderColor3 = Color3.fromRGB(70, 70, 70)
                    btn.Font = UI_FONT
                    btn.TextSize = 13
                    btn.TextColor3 = Color3.fromRGB(230, 230, 230)
                    btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    btn.TextStrokeTransparency = 0.5
                    btn.Parent = row
                    local function refresh()
                        btn.Text = (selected[name] and "[x] " or "[ ] ") .. name
                    end
                    dropdown.buttons[name] = btn
                    btn.MouseButton1Click:Connect(function()
                        selected[name] = not selected[name]
                        refresh()
                        emit()
                    end)
                    refresh()
                end
                emit()
                function dropdown:SetValue(new_selected)
                    selected = {}
                    if type(new_selected) == "table" then
                        for k, v in pairs(new_selected) do
                            if v then selected[k] = true end
                        end
                    end
                    dropdown.value = selected
                    for name, btn in pairs(dropdown.buttons) do
                        btn.Text = (selected[name] and "[x] " or "[ ] ") .. name
                    end
                    emit()
                end
                dropdown.value = selected
                if id then
                    registry.dropdowns[id] = dropdown
                end
                return dropdown
            end

            local row = add_row(24)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -120, 1, 0)
            label.Font = UI_FONT
            label.TextSize = 20
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "dropdown"
            label.Parent = row

            local button = Instance.new("TextButton")
            button.Size = UDim2.fromOffset(100, 22)
            button.Position = UDim2.new(1, -100, 0, 1)
            button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            button.BorderColor3 = Color3.fromRGB(70, 70, 70)
            button.Font = UI_FONT
            button.TextSize = 13
            button.TextColor3 = Color3.fromRGB(230, 230, 230)
            button.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            button.TextStrokeTransparency = 0.5
            button.Parent = row

            local dropdown = {}
            local values = opts.Values or {}
            local index = 1
            if type(opts.Default) == "number" and values[opts.Default] then
                index = opts.Default
            elseif type(opts.Default) == "string" then
                for i = 1, #values do
                    if values[i] == opts.Default then index = i break end
                end
            end
            local function set_index(i)
                index = i
                local value = values[index]
                button.Text = tostring(value)
                dropdown.value = value
                if opts.Callback then opts.Callback(value) end
            end
            button.MouseButton1Click:Connect(function()
                if #values == 0 then return end
                local next_index = index + 1
                if next_index > #values then next_index = 1 end
                set_index(next_index)
            end)
            if #values > 0 then
                set_index(index)
            end
            function dropdown:SetValue(value)
                for i = 1, #values do
                    if values[i] == value then
                        set_index(i)
                        return
                    end
                end
            end
            function dropdown:SetValues(new_values)
                values = new_values or {}
                index = 1
                if #values > 0 then
                    set_index(1)
                else
                    button.Text = "None"
                    dropdown.value = nil
                end
            end
            if id then
                registry.dropdowns[id] = dropdown
            end
            return dropdown
        end

        function section:AddList(id, opts)
            local row = add_row(28)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -12, 0, 20)
            label.Font = UI_FONT
            label.TextSize = 18
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "list"
            label.Parent = row

            local list_frame = Instance.new("Frame")
            list_frame.BackgroundTransparency = 1
            list_frame.Position = UDim2.fromOffset(0, 22)
            list_frame.Size = UDim2.new(1, 0, 0, 0)
            list_frame.Parent = row

            local layout = Instance.new("UIListLayout")
            layout.Padding = UDim.new(0, 4)
            layout.Parent = list_frame

            layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                list_frame.Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y)
                row.Size = UDim2.new(1, 0, 0, layout.AbsoluteContentSize.Y + 24)
            end)

            local list = { buttons = {}, value = nil }
            local values = opts.Values or {}

            local function clear_buttons()
                for _, child in pairs(list_frame:GetChildren()) do
                    if child:IsA("TextButton") then
                        child:Destroy()
                    end
                end
                list.buttons = {}
            end

            local function set_selected(name)
                list.value = name
                for val, btn in pairs(list.buttons) do
                    if val == name then
                        btn.BackgroundColor3 = Color3.fromRGB(50, 70, 110)
                    else
                        btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                    end
                end
                if opts.Callback then opts.Callback(name) end
            end

            local function render()
                clear_buttons()
                for i = 1, #values do
                    local name = values[i]
                    local btn = Instance.new("TextButton")
                    btn.Size = UDim2.new(1, 0, 0, 24)
                    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                    btn.BorderColor3 = Color3.fromRGB(70, 70, 70)
                    btn.Font = UI_FONT
                    btn.TextSize = 16
                    btn.TextColor3 = Color3.fromRGB(230, 230, 230)
                    btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                    btn.TextStrokeTransparency = 0.5
                    btn.Text = name
                    btn.Parent = list_frame
                    list.buttons[name] = btn
                    btn.MouseButton1Click:Connect(function()
                        set_selected(name)
                    end)
                end
                if list.value and list.buttons[list.value] then
                    set_selected(list.value)
                elseif values[1] then
                    set_selected(values[1])
                end
            end

            function list:SetValues(new_values)
                values = new_values or {}
                render()
            end
            function list:SetValue(value)
                if not value then return end
                set_selected(value)
            end

            render()
            if id then
                registry.lists = registry.lists or {}
                registry.lists[id] = list
            end
            return list
        end

        function section:AddColorPicker(_, _)
            return {}
        end

        function section:AddKeyPicker(id, opts, toggle_ref)
            local row = add_row(24)
            local label = Instance.new("TextLabel")
            label.BackgroundTransparency = 1
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Size = UDim2.new(1, -120, 1, 0)
            label.Font = UI_FONT
            label.TextSize = 20
            label.TextColor3 = Color3.fromRGB(200, 200, 200)
            label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            label.TextStrokeTransparency = 0.5
            label.Text = opts.Text or "keybind"
            label.Parent = row

            local button = Instance.new("TextButton")
            button.Size = UDim2.fromOffset(100, 22)
            button.Position = UDim2.new(1, -100, 0, 1)
            button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            button.BorderColor3 = Color3.fromRGB(70, 70, 70)
            button.Font = UI_FONT
            button.TextSize = 13
            button.TextColor3 = Color3.fromRGB(230, 230, 230)
            button.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            button.TextStrokeTransparency = 0.5
            button.Parent = row

            local bind = {
                text = opts.Text or "keybind",
                key = nil,
                key_name = "None",
                mode = opts.Mode or "Toggle",
                callback = opts.Callback,
                active = false,
                no_ui = opts.NoUI,
                sync_toggle = opts.SyncToggleState,
                toggle = toggle_ref,
                button = button
            }
            function bind:SetKey(name)
                if name == "None" then
                    bind.key = nil
                    bind.key_name = "None"
                    button.Text = bind.key_name
                    update_bind_label(bind)
                    return
                end
                local kc = name and Enum.KeyCode[name] or nil
                if kc then
                    bind.key = kc
                    bind.key_name = kc.Name
                else
                    bind.key = nil
                    bind.key_name = "None"
                end
                button.Text = bind.key_name
                update_bind_label(bind)
            end
            local def = opts.Default
            if type(def) == "string" and def ~= "None" then
                local kc = Enum.KeyCode[def]
                if kc then
                    bind.key = kc
                    bind.key_name = kc.Name
                end
            elseif typeof(def) == "EnumItem" then
                bind.key = def
                bind.key_name = def.Name
            end
            button.Text = bind.key_name
            button.MouseButton1Click:Connect(function()
                listening = bind
                button.Text = "..."
            end)
            register_bind(bind)
            if toggle_ref then
                toggle_ref._binds = toggle_ref._binds or {}
                toggle_ref._binds[#toggle_ref._binds + 1] = bind
                bind.active = toggle_ref.value and true or false
                update_bind_label(bind)
            end
            if id then
                registry.keybinds[id] = bind
            end
        end

        function section:AddDependencyBox()
            return section
        end

        return section
    end

    local tabs = {}
    local current_tab = nil

    local function show_tab(tab)
        for _, t in pairs(tabs) do
            t.frame.Visible = (t == tab)
        end
        current_tab = tab
    end

    local window = {}
    function window:AddTab(name)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.fromOffset(90, 24)
        btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        btn.BorderColor3 = Color3.fromRGB(70, 70, 70)
        btn.Font = UI_FONT_BOLD
        btn.TextSize = 14
        btn.TextColor3 = Color3.fromRGB(230, 230, 230)
        btn.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        btn.TextStrokeTransparency = 0.5
        btn.Text = name
        btn.Parent = tabbar

        local frame = Instance.new("ScrollingFrame")
        frame.BackgroundTransparency = 1
        frame.Size = UDim2.new(1, 0, 1, 0)
        frame.CanvasSize = UDim2.new(0, 0, 0, 0)
        frame.ScrollBarThickness = 6
        frame.Parent = content

        local layout = Instance.new("UIListLayout")
        layout.Padding = UDim.new(0, 8)
        layout.Parent = frame

        layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            frame.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 10)
        end)

        local tab = {
            frame = frame,
            AddLeftTabbox = function(self)
                local obj = {}
                function obj:AddTab(title_text)
                    return create_section(frame, title_text)
                end
                return obj
            end,
            AddRightTabbox = function(self)
                local obj = {}
                function obj:AddTab(title_text)
                    return create_section(frame, title_text)
                end
                return obj
            end,
            AddLeftGroupbox = function(self, title_text)
                return create_section(frame, title_text)
            end
        }
        tabs[#tabs + 1] = tab
        btn.MouseButton1Click:Connect(function()
            show_tab(tab)
        end)
        if not current_tab then
            show_tab(tab)
        else
            frame.Visible = false
        end
        return tab
    end

    local lib = {}
    lib.ScreenGui = sg
    lib.RootFrame = root
    lib.KeybindFrame = keybinds
    lib.Registry = registry
    function lib:CreateWindow(_) return window end
    function lib:ToggleUI() root.Visible = not root.Visible end
    function lib:Toggle() root.Visible = not root.Visible end
    return lib, {}, {}
end

cheat.Library, cheat.Toggles, cheat.Options = create_simple_library()
cheat.ThemeManager = { SetOptionsTEMP = noop, SetLibrary = noop, ApplyToGroupbox = noop, SetFolder = noop }
cheat.SaveManager = { SetOptionsTEMP = noop, SetLibrary = noop, IgnoreThemeSettings = noop, SetFolder = noop, BuildConfigSection = noop }
local ui = {
    window = cheat.Library:CreateWindow({
        Title=string.format(
            SWG_Title,
            SWG_Version,
            SWG_FullName
        ),
    Center=true,AutoShow=true,TabPadding=8})
}
do
    local function get_library_screengui(lib)
        if lib.RootFrame and type_custom(lib.RootFrame) == "Instance" then
            return lib.RootFrame
        end
        local candidates = {
            lib.ScreenGui,
            lib.GUI,
            lib.Main,
            lib.MainFrame,
            lib.Root
        }
        for i = 1, #candidates do
            local obj = candidates[i]
            if type_custom(obj) == "Instance" then
                if obj:IsA("ScreenGui") then
                    return obj
                end
                local sg = obj:FindFirstAncestorOfClass("ScreenGui")
                if sg then
                    return sg
                end
            end
        end
        return nil
    end
    local function safe_toggle(lib)
        local sg = get_library_screengui(lib)
        if sg then
            if sg:IsA("ScreenGui") then
                sg.Enabled = not sg.Enabled
            else
                sg.Visible = not sg.Visible
            end
        end
    end
    local function toggle_ui()
        local lib = cheat.Library
        if not lib then return end
        local ok = false
        if type(lib.ToggleUI) == "function" then
            ok = pcall(function() lib:ToggleUI() end)
        end
        if not ok and type(lib.Toggle) == "function" then
            ok = pcall(function() lib:Toggle() end)
        end
        if not ok then
            safe_toggle(lib)
        end
    end
    do
        local lib = cheat.Library
        if lib then
            if type(lib.Toggle) == "function" then
                lib._swim_old_toggle = lib.Toggle
                lib.Toggle = function(self)
                    safe_toggle(self or lib)
                end
            end
            if type(lib.ToggleUI) == "function" then
                lib._swim_old_toggleui = lib.ToggleUI
                lib.ToggleUI = function(self)
                    safe_toggle(self or lib)
                end
            end
        end
    end
    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Enum.KeyCode.RightShift then
            toggle_ui()
        end
    end)
end

local _CFramenew = CFrame.new
local _Vector2new = Vector2.new
local _Vector3new = Vector3.new
local _IsDescendantOf = game.IsDescendantOf
local _FindFirstChild = game.FindFirstChild
local _FindFirstChildOfClass = game.FindFirstChildOfClass
local _Raycast = workspace.Raycast
local _IsKeyDown = UserInputService.IsKeyDown
local _WorldToViewportPoint = Camera.WorldToViewportPoint
local _Vector3zeromin = Vector3.zero.Min
local _Vector2zeromin = Vector2.zero.Min
local _Vector3zeromax = Vector3.zero.Max
local _Vector2zeromax = Vector2.zero.Max
local _IsA = game.IsA
local tablecreate = table.create
local mathfloor = math.floor
local mathround = math.round
local mathclamp = math.clamp
local tostring = tostring
local unpack = unpack
local getupvalues = debug.getupvalues
local getupvalue = debug.getupvalue
local setupvalue = debug.setupvalue
local getconstants = debug.getconstants
local getconstant = debug.getconstant
local setconstant = debug.setconstant
local getstack = debug.getstack
local setstack = debug.setstack
local getinfo = debug.getinfo
local rawget = rawget

ui.tabs = {
    combat = ui.window:AddTab('combat'),
    visuals = ui.window:AddTab('visuals'),
    misc = ui.window:AddTab('misc'),
    config = ui.window:AddTab('config'),
}
ui.box = {
    aimbot = ui.tabs.combat:AddLeftTabbox(),
    esp = ui.tabs.visuals:AddLeftTabbox(),
    cheatvis = ui.tabs.visuals:AddRightTabbox(),
    world = ui.tabs.visuals:AddRightTabbox(),
    move = ui.tabs.misc:AddLeftTabbox(),
    atvfly = ui.tabs.misc:AddLeftTabbox(),
    misc = ui.tabs.misc:AddRightTabbox(),
    themeconfig = ui.tabs.config:AddLeftGroupbox('theme config'),
}

local trident = {
    loaded = false,
    lastpos = nil,
    middlepart = nil,
    tcp = nil,
    original_model = nil
}
--[[
-- no recoil
debug.setconstant(debug.getupvalue(trident.recoil, 10), 2, rawget(rawget(trident.classes, "InputManager"), "InputDevice"))
-- jump shoot

-- no spread / silent
local old; old = hookmetamethod(Random.new(), "__namecall", newcclosure(function(self, ...)
    local args = {...}
    if args[1] == -100 and args[2] == 100 then
        print('nospread')
        return old(self, -1, 1)
    end
    return old(self, ...)
end))
]]
repeat if not pcall(function()
    trident.middlepart = workspace.Const.Ignore.LocalCharacter.Middle
    trident.original_model = game:GetService("ReplicatedStorage").Shared.entities.Player.Model
    trident.tcp = LocalPlayer.TCP
end) then task.wait(0.5) end until trident.middlepart and trident.original_model and trident.tcp

cheat.EspLibrary = {}; LPH_NO_VIRTUALIZE(function()
    local esp_table = {}
    local workspace = cloneref(game:GetService("Workspace"))
    local rservice = cloneref(game:GetService("RunService"))
    local plrs = cloneref(game:GetService("Players"))
    local lplr = plrs.LocalPlayer
    local container = Instance.new("Folder", game:GetService("CoreGui").RobloxGui)
    esp_table = {
        __loaded = false,
        main_settings = {
            textSize = 15,
            textFont = Drawing.Fonts.Monospace,
            distancelimit = false,
            maxdistance = 200,
            useteamcolor = false,
            teamcheck = false,
            sleepcheck = false,
            simplecalc = false
        },
        main_object_settings = {
            textSize = 15,
            textFont = Drawing.Fonts.Monospace,
            distancelimit = false,
            maxdistance = 200,
            useteamcolor = false,
            teamcheck = false,
            sleepcheck = false,
            allowed = {}
        },
        settings = {
            enemy = {
                enabled = false,
    
                box = false,
                box_fill = false,
                realname = false,
                dist = false,
                weapon = false,
                skeleton = false,
    
                box_outline = false,
                realname_outline = false,
                dist_outline = false,
                weapon_outline = false,
    
                box_color = { Color3.new(1, 1, 1), 1 },
                box_fill_color = { Color3.new(1, 0, 0), 0.3 },
                realname_color = { Color3.new(1, 1, 1), 1 },
                dist_color = { Color3.new(1, 1, 1), 1 },
                weapon_color = { Color3.new(1, 1, 1), 1 },
                skeleton_color = { Color3.new(1, 1, 1), 1 },
    
                box_outline_color = { Color3.new(), 1 },
                realname_outline_color = Color3.new(),
                dist_outline_color = Color3.new(),
                weapon_outline_color = Color3.new(),
    
                chams = false,
                chams_visible_only = false,
                chams_fill_color = { Color3.new(1, 1, 1), 0.5 },
                chamsoutline_color = { Color3.new(1, 1, 1), 0 }
            },
            object = {
                enabled = false,

                realname = false,
                realname_outline = false,

                realname_color = { Color3.new(1, 1, 1), 1 },
                realname_outline_color = Color3.new(),

                chams = false,
                chams_visible_only = false,
                chams_fill_color = { Color3.new(1, 1, 1), 0.5 },
                chamsoutline_color = { Color3.new(1, 1, 1), 0 }
            }
        }
    }
    local loaded_plrs = {}
    -- (please update me) vars
    local camera = workspace.CurrentCamera

    -- constants
    local VERTICES = {
        _Vector3new(-1, -1, -1),
        _Vector3new(-1, 1, -1),
        _Vector3new(-1, 1, 1),
        _Vector3new(-1, -1, 1),
        _Vector3new(1, -1, -1),
        _Vector3new(1, 1, -1),
        _Vector3new(1, 1, 1),
        _Vector3new(1, -1, 1)
    }
    local skeleton_order = {
        ["LeftFoot"] = "LeftLowerLeg",
        ["LeftLowerLeg"] = "LeftUpperLeg",
        ["LeftUpperLeg"] = "LowerTorso",
    
        ["RightFoot"] = "RightLowerLeg",
        ["RightLowerLeg"] = "RightUpperLeg",
        ["RightUpperLeg"] = "LowerTorso",
    
        ["LeftHand"] = "LeftLowerArm",
        ["LeftLowerArm"] = "LeftUpperArm",
        ["LeftUpperArm"] = "Torso",
    
        ["RightHand"] = "RightLowerArm",
        ["RightLowerArm"] = "RightUpperArm",
        ["RightUpperArm"] = "Torso",
    
        ["LowerTorso"] = "Torso",
        ["Torso"] = "Head"
    }
    -- functions
    local esp = {}
    esp.create_obj = function(type, args)
        local obj = Drawing.new(type)
        for i, v in args do
            obj[i] = v
        end
        return obj
    end
    local function isBodyPart(name)
        return name == "Head" or name:find("Torso") or name:find("Leg") or name:find("Arm")
    end
    local function getBoundingBox(parts)
        local min, max
        for i = 1, #parts do
            local part = parts[i]
            local cframe, size = part.CFrame, part.Size
    
            min = _Vector3zeromin(min or cframe.Position, (cframe - size * 0.5).Position)
            max = _Vector3zeromax(max or cframe.Position, (cframe + size * 0.5).Position)
        end
    
        local center = (min + max) * 0.5
        local front = _Vector3new(center.X, center.Y, max.Z)
        return _CFramenew(center, front), max - min
    end
    local function worldToScreen(world)
        local screen, inBounds = _WorldToViewportPoint(camera, world)
        return _Vector2new(screen.X, screen.Y), inBounds, screen.Z
    end
    
    local function calculateCorners(cframe, size)
        local corners = tablecreate(#VERTICES)
        for i = 1, #VERTICES do
            corners[i] = worldToScreen((cframe + size * 0.5 * VERTICES[i]).Position)
        end
    
        local min = _Vector2zeromin(camera.ViewportSize, unpack(corners))
        local max = _Vector2zeromax(Vector2.zero, unpack(corners))
        return {
            corners = corners,
            topLeft = _Vector2new(mathfloor(min.X), mathfloor(min.Y)),
            topRight = _Vector2new(mathfloor(max.X), mathfloor(min.Y)),
            bottomLeft = _Vector2new(mathfloor(min.X), mathfloor(max.Y)),
            bottomRight = _Vector2new(mathfloor(max.X), mathfloor(max.Y))
        }
    end

    local function calculateCornersSimple(head, hrp)
        --[[
            auto head_position = roblox::WorldToScreen(vector3_sub(head.GetPartPosition(), { 0, -0.5, 0 }), dimensions, viewmatrix);
			auto leg_position = roblox::WorldToScreen(vector3_sub(rootpart.GetPartPosition(), { 0, 3.5, 0 }), dimensions, viewmatrix);
            float height = leg_position.y - head_position.y;
			float width = height / 3.6f;
            corners = {
			    {
			        static_cast<int>(round(head_position.x - width)),
			        static_cast<int>(round(head_position.y))
			    }, // up left corner
				{
			        static_cast<int>(round(head_position.x - width)),
			        static_cast<int>(round(leg_position.y))
			    }, // down left corner
				{
			        static_cast<int>(round(head_position.x + width)),
			        static_cast<int>(round(head_position.y))
			    }, // up right corner
			    {
			        static_cast<int>(round(head_position.x + width)),
			        static_cast<int>(round(leg_position.y))
			    } // down right corner
			};
        ]]
        local head_position = worldToScreen(head.Position - Vector3.yAxis * 0.5)
        local leg_position = worldToScreen(hrp.Position - Vector3.yAxis * 3.5)
        local headx, heady = head_position.X, head_position.Y
        local legx, legy = leg_position.X, leg_position.Y
        local height = legy - heady;
        local width = height / 3.6
        return {
            topLeft = _Vector2new(headx - width, heady),
            topRight = _Vector2new(headx - width, legy),
            bottomLeft = _Vector2new(headx + width, heady),
            bottomRight =_Vector2new(headx + width, legy)
        }
    end

    local enttiyidentification = {}
    for i, v in game:GetService("ReplicatedStorage").Shared.entities:GetChildren() do
        local model = _FindFirstChild(v, "Model")
        if model and model.PrimaryPart then
            enttiyidentification[v.Name] = {
                CollisionGroup = model.PrimaryPart.CollisionGroup,
                Material = model.PrimaryPart.Material,
                Color = model.PrimaryPart.Color
            }
        end
    end
    local function identify_model(model)
        if model.ClassName ~= "Model" then return false, false end
        if _FindFirstChildOfClass(model, "MeshPart") and _FindFirstChildOfClass(model, "MeshPart").MeshId == "rbxassetid://12939036056" then
            if #model:GetChildren() == 1 then
                return "Stone", model:GetChildren()[1]
            else
                for _, part in model:GetChildren() do
                    if part.Color == Color3.fromRGB(248, 248, 248) then
                        return "Nitrate", part
                    elseif part.Color == Color3.fromRGB(199, 172, 120) then
                        return "Iron", part
                    end
                end
            end
        end
        if not model.PrimaryPart then return end
        local primpart = model.PrimaryPart
        for name, entity in enttiyidentification do
            if entity.Color == primpart.Color and entity.Material == primpart.Material and entity.CollisionGroup == primpart.CollisionGroup then
                return name, primpart
            end
        end
        return false, false
    end
    local function get_sleep_flag(model, name)
        local v = model:FindFirstChild(name, true)
        if v and v.ClassName == "BoolValue" then
            return v.Value
        end
        return false
    end
    local function is_sleeping(model)
        if not model then return false end
        if model:GetAttribute("Sleeping") == true or model:GetAttribute("IsSleeping") == true or model:GetAttribute("Asleep") == true or model:GetAttribute("Sleep") == true then
            return true
        end
        local lower = _FindFirstChild(model, "LowerTorso")
        if lower then
            local rootrig = _FindFirstChild(lower, "RootRig")
            if rootrig and typeof(rootrig.CurrentAngle) == "number" and rootrig.CurrentAngle ~= 0 then
                return true
            end
        end
        if get_sleep_flag(model, "Sleeping") or get_sleep_flag(model, "IsSleeping") or get_sleep_flag(model, "Asleep") or get_sleep_flag(model, "Sleep") then
            return true
        end
        local hum = _FindFirstChildOfClass(model, "Humanoid")
        if hum then
            if hum:GetAttribute("Sleeping") == true or hum:GetAttribute("IsSleeping") == true or hum:GetAttribute("Asleep") == true or hum:GetAttribute("Sleep") == true then
                return true
            end
            if hum.GetState and hum:GetState() == Enum.HumanoidStateType.Sleeping then
                return true
            end
        end
        local parent = model.Parent
        if parent and parent.GetAttribute then
            if parent:GetAttribute("Sleeping") == true or parent:GetAttribute("IsSleeping") == true or parent:GetAttribute("Asleep") == true or parent:GetAttribute("Sleep") == true then
                return true
            end
        end
        for _, inst in pairs(model:GetDescendants()) do
            local name = inst.Name and inst.Name:lower() or ""
            if name:find("sleep") then
                if inst.ClassName == "BoolValue" and inst.Value == true then
                    return true
                end
                if inst.ClassName == "StringValue" and tostring(inst.Value):lower():find("sleep") then
                    return true
                end
                if inst.GetAttribute then
                    if inst:GetAttribute("Sleeping") == true or inst:GetAttribute("IsSleeping") == true or inst:GetAttribute("Asleep") == true or inst:GetAttribute("Sleep") == true then
                        return true
                    end
                end
            end
        end
        if hum and (hum.Sit or hum.PlatformStand) then
            return true
        end
        return false
    end
    cheat.is_sleeping = is_sleeping

    local function deepcopy(original)	
        local copy = {}
        for key, value in original do
            copy[key] = type(value) == "table" and deepcopy(value) or value
        end
        return copy
    end

    -- MAINN
    local function create_esp(model)
        local head = model and _FindFirstChild(model, "Head")
        local lowertorso = model and (_FindFirstChild(model, "LowerTorso") or _FindFirstChild(model, "HumanoidRootPart") or _FindFirstChild(model, "Torso"))
        if model and head and lowertorso then
            local settings = esp_table.settings.enemy
            loaded_plrs[model] = {
                obj = {
                    box_fill = esp.create_obj("Square", { Filled = true, Visible = false }),
                    box_outline = esp.create_obj("Square", { Filled = false, Thickness = 3, Visible = false, ZIndex = -1}),
                    box = esp.create_obj("Square", { Filled = false, Thickness = 1, Visible = false }),
                    realname = esp.create_obj("Text", { Center = true, Visible = false }),
                    dist = esp.create_obj("Text", { Center = true, Visible = false }),
                    weapon = esp.create_obj("Text", { Center = true, Visible = false }),
                },
                chams_object = Instance.new("Highlight", container),
            }
            for required, _ in next, skeleton_order do
                loaded_plrs[model].obj["skeleton_" .. required] = esp.create_obj("Line", { Visible = false })
            end

            local character = model

            local plr = loaded_plrs[model]
            local obj = plr.obj

            local cham = plr.chams_object
            local box = obj.box
            local box_outline = obj.box_outline
            local box_fill = obj.box_fill
            local realname = obj.realname
            local dist = obj.dist
            local weapon = obj.weapon

            local main_settings = esp_table.main_settings
            local settings = esp_table.settings.enemy
            local setvis_cache = false

            function plr:forceupdate()
                cham.DepthMode = settings.chams_visible_only and Enum.HighlightDepthMode.Occluded or not settings.chams_visible_only and Enum.HighlightDepthMode.AlwaysOnTop 
                cham.FillColor = settings.chams_fill_color[1]
                cham.FillTransparency = settings.chams_fill_color[2]
                cham.OutlineColor = settings.chamsoutline_color[1]
                cham.OutlineTransparency = settings.chamsoutline_color[2]

                box.Transparency = settings.box_color[2]
                box.Color = settings.box_color[1]
                box_outline.Transparency = settings.box_outline_color[2]
                box_outline.Color = settings.box_outline_color[1]
                box_fill.Color = settings.box_fill_color[1]
                box_fill.Transparency = settings.box_fill_color[2]

                realname.Size = main_settings.textSize
                realname.Font = main_settings.textFont
                realname.Color = settings.realname_color[1]
                realname.Outline = settings.realname_outline
                realname.OutlineColor = settings.realname_outline_color
                realname.Transparency = settings.realname_color[2]

                dist.Size = main_settings.textSize
                dist.Font = main_settings.textFont
                dist.Color = settings.dist_color[1]
                dist.Outline = settings.dist_outline
                dist.OutlineColor = settings.dist_outline_color
                dist.Transparency = settings.dist_color[2]

                weapon.Size = main_settings.textSize
                weapon.Font = main_settings.textFont
                weapon.Color = settings.weapon_color[1]
                weapon.Outline = settings.weapon_outline
                weapon.OutlineColor = settings.weapon_outline_color
                weapon.Transparency = settings.weapon_color[2]

                local visible = setvis_cache
                cham.Enabled = visible and settings.chams
                box.Visible = visible and settings.box
                box_outline.Visible = visible and settings.box_outline
                box_fill.Visible = visible and settings.box_fill
                realname.Visible = visible and settings.realname
                dist.Visible = visible and settings.dist
                weapon.Visible = visible and settings.weapon

                for required, _ in next, skeleton_order do
                    local skeletonobj = obj["skeleton_" .. required]
                    if (skeletonobj) then
                        skeletonobj.Color = settings.skeleton_color[1]
                        skeletonobj.Transparency = settings.skeleton_color[2]
                        skeletonobj.Visible = visible and settings.skeleton
                    end
                end
            end

            function plr:togglevis(bool)
                if setvis_cache ~= bool then
                    setvis_cache = bool
                    if not bool then
                        for _, v in pairs(obj) do v.Visible = false end
                        cham.Enabled = false
                    else
                        cham.Enabled = settings.chams
                        box.Visible = settings.box
                        box_outline.Visible = settings.box_outline
                        box_fill.Visible = settings.box_fill
                        realname.Visible = settings.realname
                        dist.Visible = settings.dist
                        weapon.Visible = settings.weapon
                        for required, _ in next, skeleton_order do
                            local skeletonobj = obj["skeleton_" .. required]
                            if (skeletonobj) then
                                skeletonobj.Visible = settings.skeleton
                            end
                        end
                    end
                end
            end

            plr.connection = cheat.utility.new_renderstepped(function(delta)
                if not (
                    settings.enabled and
                    head and
                    character
                ) then
                    return plr:togglevis(false)
                end
                if main_settings.sleepcheck == true and is_sleeping(character) then
                    return plr:togglevis(false)
                end
                local _, onScreen = worldToScreen(head.Position)
                if not onScreen then
                    return plr:togglevis(false)
                end

                local distance = (camera.CFrame.p - head.Position).Magnitude

                local corners if main_settings.simplecalc then
                    corners = calculateCornersSimple(head, lowertorso)
                else
                    local cache = {}
                    local children = character:GetChildren()
                    for i = 1, #children do
                        local part = children[i]
                        if _IsA(part, "BasePart") and part ~= character.PrimaryPart and isBodyPart(part.Name) then
                            cache[#cache + 1] = part
                        end
                    end
                    corners = calculateCorners(getBoundingBox(cache))
                end

                if not corners then
                    return plr:togglevis(false)
                end

                plr:togglevis(true)

                cham.Adornee = character
                do
                    local pos = corners.topLeft
                    local size = corners.bottomRight - corners.topLeft
                    box.Position = pos
                    box.Size = size
                    box_outline.Position = pos + Vector2.one
                    box_outline.Size = size - Vector2.one
                    box_fill.Position = pos
                    box_fill.Size = size
                end

                do
                    realname.Text = "Player"
                    realname.Position = (corners.topLeft + corners.topRight) * 0.5 -
                        Vector2.yAxis * realname.TextBounds.Y - _Vector2new(0, 2)
                end

                do
                    local bottom = (corners.bottomLeft + corners.bottomRight) * 0.5
                    dist.Text = tostring(mathround(distance)) .. " studs"
                    dist.Position = bottom
                    weapon.Text = "unknown"
                    weapon.Position = bottom + (dist.Visible and Vector2.yAxis * dist.TextBounds.Y - _Vector2new(0, 2) or Vector2.zero)
                end

                if settings.skeleton then
                    for _, part in next, character:GetChildren() do
                        local skeletonobj = obj["skeleton_" .. part.Name]
                        local parent_part = skeleton_order[part.Name] and _FindFirstChild(character, skeleton_order[part.Name])
                        if skeletonobj and parent_part then
                            local part_position, _ = _WorldToViewportPoint(camera, part.Position)
                            local parent_part_position, _ = _WorldToViewportPoint(
                                camera, parent_part.CFrame.p
                            )
                            skeletonobj.From = _Vector2new(part_position.X, part_position.Y)
                            skeletonobj.To = _Vector2new(parent_part_position.X, parent_part_position.Y)
                        end
                    end
                end
            end)

            plr:forceupdate()
        else
            local espname, mainpart = identify_model(model)
            if not (espname and mainpart) then return end
            loaded_plrs[model] = {
                obj = {
                    name = esp.create_obj("Text", { Center = true, Visible = false, Text = espname }),
                }
            }
            local plr = loaded_plrs[model]
            local obj = plr.obj

            local realname = obj.name

            local setvis_cache = false
            local main_settings = esp_table.main_object_settings
            local settings = esp_table.settings.object
            local allowedobjs = main_settings.allowed

            function plr:forceupdate()
                realname.Size = main_settings.textSize
                realname.Font = main_settings.textFont
                realname.Color = settings.realname_color[1]
                realname.Outline = settings.realname_outline
                realname.OutlineColor = settings.realname_outline_color
                realname.Transparency = settings.realname_color[2]
            end

            function plr:togglevis(bool)
                if setvis_cache ~= bool then
                    for _, v in pairs(obj) do v.Visible = bool end
                    setvis_cache = bool
                end
            end

            plr.connection = cheat.utility.new_heartbeat(function(delta)
                local plr = loaded_plrs[model]
                if not (settings.enabled and mainpart and allowedobjs[espname]) then
                    return plr:togglevis(false)
                end
                local position, onscreen = worldToScreen(mainpart.Position)
                if not onscreen then
                    return plr:togglevis(false)
                end
                plr:togglevis(true)
                realname.Position = position
            end)

            plr:forceupdate()
        end
    end
    local function destroy_esp(model)
        local plr_object = loaded_plrs[model]
        if not plr_object then return end
        plr_object.connection:Disconnect()
        for i, v in pairs(plr_object.obj) do
            v:Remove()
        end
        if plr_object.chams_object then
            plr_object.chams_object:Destroy()
        end
        loaded_plrs[model] = nil
    end

    function esp_table.load()
        assert(not esp_table.__loaded, "[ESP] already loaded");
    
        for i, v in next, workspace:GetChildren() do
           create_esp(v)
        end
    
        esp_table.playerAdded = workspace.ChildAdded:Connect(create_esp);
        esp_table.playerRemoving = workspace.ChildRemoved:Connect(destroy_esp);
        esp_table.__loaded = true;
    end
    
    function esp_table.unload()
        assert(esp_table.__loaded, "[ESP] not loaded yet");
    
        for i, v in next, workspace:GetChildren() do
            destroy_esp(v)
        end
    
        esp_table.playerAdded:Disconnect();
        esp_table.playerRemoving:Disconnect();
        esp_table.__loaded = false;
    end
    
    function esp_table.icaca()
        for _, v in pairs(loaded_plrs) do
            task.spawn(function() v:forceupdate() end)
        end
    end

    cheat.EspLibrary = esp_table
end)();

local validcharacters = {} do
    local function addtovc(obj)
        if not obj then return end
        local has_head = obj:FindFirstChild("Head") ~= nil
        local has_torso = obj:FindFirstChild("LowerTorso") ~= nil or obj:FindFirstChild("HumanoidRootPart") ~= nil or obj:FindFirstChild("Torso") ~= nil
        if not has_head or not has_torso then return end
        validcharacters[obj] = obj
    end

    local function removefromvc(obj)
        if not validcharacters[obj] then return end
        validcharacters[obj] = nil
    end

    for i, v in next, workspace:GetChildren() do addtovc(v) end
    workspace.ChildAdded:Connect(addtovc);
    workspace.ChildRemoved:Connect(removefromvc);
end

local aimbot = {
    enabled = false,
    camera = false,
    silent = false, -- camera, silent
    sleep_check = false,
    team_check = false,
    part = "Head",
    manipulation = false,
    manipulation_range = 5,
    fov = false,
    fov_show = false,
    fov_color = Color3.new(1, 1, 1),
    fov_outline = false,
    fov_outline_color = Color3.new(0, 0, 0),
    fov_size = 100,
    indicator = false,
    indicator_text = "",
    jumpshoot = false,
    noslowdown = false,
    nospread = false,
    forcehead = false,
    invis = false,
    mathhuge = false,
    hitboxes = false,
    hbbypass = false,
    instant = false,
    fly = false,
    silentwalk = false
}

local function get_closest_target(usefov, fov_size)
    local part, spos = nil, nil
    local maximum_distance = usefov and fov_size or math.huge
    local center_screen = _Vector2new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local run = LPH_JIT_MAX or function(f) return f end
    run(function()
        for _, character in validcharacters do
            local sleeping = cheat.EspLibrary.main_settings.sleepcheck == true and cheat.is_sleeping and cheat.is_sleeping(character)
            if not sleeping then
                local hitpart = _FindFirstChild(character, "LowerTorso")
                if hitpart then
                    local position, onscreen = _WorldToViewportPoint(Camera, hitpart.Position)
                    local distance = (_Vector2new(position.X, position.Y) - center_screen).Magnitude
                    if (usefov and onscreen or not usefov) and distance < maximum_distance then
                        part = hitpart
                        maximum_distance = distance
                        spos = _Vector2new(position.X, position.Y)
                    end
                end
            end
        end
    end)()
    return part, spos
end
do
    local magicsize, domagic, magicsee, snapline = 0.5, false, false, false
    local fov, fov_show, fov_color, fov_outline, fov_size = false, false, Color3.new(1, 1, 1), false, 100

    local CircleOutline = cheat.utility.new_drawing("Circle", {
        Thickness = 3,
        Color = Color3.new(),
        ZIndex = 1
    })
    local CircleInline = cheat.utility.new_drawing("Circle", {
        Transparency = 1,
        Thickness = 1,
        ZIndex = 2
    })
    local snaplinedrawing = cheat.utility.new_drawing("Line", {
        Transparency = 1,
        Thickness = 1,
        ZIndex = 1,
        Color = Color3.new(1, 1, 1),
        Visible = false
    })
    local function update_fov()
        CircleInline.Radius = fov_size
        CircleInline.Color = fov_color
        CircleInline.Visible = fov and fov_show
        CircleOutline.Radius = fov_size
        CircleOutline.Visible = (fov and fov_show and fov_outline)
    end
    local function find_special(_v)
        if not _v then return end
        for i, v in _v:GetChildren() do if v.Name == "Head" and v.Material == Enum.Material.Neon then
            return v
        end end
        local new_instance = Instance.new("Part")
        new_instance.Parent = _v
        new_instance.Name = "Head"
        new_instance.Anchored = true
        new_instance.Material = Enum.Material.Neon
        new_instance.CollisionGroup = "Players"
        new_instance.Transparency = 1
        new_instance.Size = _Vector3new(5, 1, 5)
        return new_instance
    end

    local magicbullet = ui.box.aimbot:AddTab("player redirection")
    magicbullet:AddToggle('aimbot_ultraexploit',{Text = 'player redirection',Default = false,Callback = function(v)
        domagic = v
    end}):AddKeyPicker('aimbot_ultraexploit_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'player redirection',NoUI = false})
    magicbullet:AddToggle('aimbot_ultraexploit_snapline', {Text = 'snapline to target',Default = false,Callback = function(Value)
        snapline = Value
    end})
    magicbullet:AddToggle('aimbot_fov', {Text = 'use fov',Default = false,Callback = function(Value)
        fov = Value; update_fov()
    end})
    local Depbox1 = magicbullet:AddDependencyBox();
    Depbox1:AddToggle('aimbot_fov_show', {Text = 'show fov',Default = false,Callback = function(Value)
        fov_show = Value; update_fov()
    end}):AddColorPicker('aimbot_fov_color',{Default = Color3.new(1, 1, 1),Title = 'fov color',Transparency = 0,Callback = function(Value)
        fov_color = Value; update_fov()
    end})
    Depbox1:AddToggle('aimbot_fov_outline', {Text = 'fov outline',Default = false,Callback = function(Value)
        fov_outline = Value; update_fov()
    end})
    Depbox1:AddSlider('aimbot_fov_size',{Text = 'target fov',Default = 100,Min = 10,Max = 1000,Rounding = 0,Compact = true,Callback = function(State)
        fov_size = State; update_fov()
    end})
    local target, spos, cachedtarget;
    cheat.utility.new_renderstepped(function()
        if cachedtarget and (not cachedtarget.Parent or (cheat.EspLibrary.main_settings.sleepcheck == true and cheat.is_sleeping and cheat.is_sleeping(cachedtarget.Parent))) then
            cachedtarget = nil
            target = nil
            spos = nil
            snaplinedrawing.Visible = false
        end
        if not cachedtarget then
            target, spos = get_closest_target(fov, fov_size)
        end
        if cheat.EspLibrary.main_settings.sleepcheck == true and target and target.Parent and cheat.is_sleeping and cheat.is_sleeping(target.Parent) then
            target = nil
            spos = nil
            snaplinedrawing.Visible = false
        elseif target and spos and target.Parent and validcharacters[target.Parent] then
            local maxdist = cheat.EspLibrary.main_settings.maxdistance
            local use_dist = cheat.EspLibrary.main_settings.distancelimit
            local dist_ok = true
            if use_dist and maxdist then
                dist_ok = (Camera.CFrame.p - target.Position).Magnitude <= maxdist
            end
            if cheat.EspLibrary.main_settings.sleepcheck == true and cheat.is_sleeping and cheat.is_sleeping(target.Parent) then
                dist_ok = false
            end
            local screen_pos, on_screen = _WorldToViewportPoint(Camera, target.Position)
            snaplinedrawing.Visible = snapline and dist_ok and on_screen
            if snaplinedrawing.Visible then
                snaplinedrawing.From = _Vector2new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                snaplinedrawing.To = _Vector2new(screen_pos.X, screen_pos.Y)
            end
        else
            snaplinedrawing.Visible = false
        end
        CircleOutline.Position = _Vector2new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        CircleInline.Position = _Vector2new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    end)
    do
        local function addtovc(obj)
            if not obj then return end
            if not obj:FindFirstChild("whiz") then return end
            if not domagic then return end
            local confirmed = false
            obj:GetPropertyChangedSignal("CFrame"):Connect(function()
                if not confirmed and (Camera.CFrame.p - obj.CFrame.p).Magnitude < 1 then
                    confirmed = true
                end
                if confirmed and (cachedtarget or target) then
                    if not cachedtarget then cachedtarget = target end
                    --local magicpart = find_special(cachedtarget.Parent)
                    local bulletpos = obj.CFrame.Position
                    --magicpart.Position = _Vector3new(bulletpos.X, cachedtarget.Position.Y + 4, bulletpos.Z)
                    cachedtarget.Parent.PrimaryPart.CFrame = _CFramenew(_Vector3new(bulletpos.X, cachedtarget.Position.Y, bulletpos.Z))
                end
            end)
            cheat.utility.new_heartbeat(function()
                if not obj or not obj.Parent then
                    cachedtarget = false
                end
            end)
        end
        workspace.Const.Ignore.ChildAdded:Connect(addtovc);
    end
end
do
    local hbc, original_size, hbsize = nil, trident.original_model.Head.Size, _Vector3new(0.5, 1, 0.5)
    local dynamic, alwayshead = false, false
    local hitboxheadsizex, hitboxheadsizey, hitboxheadtransparency, cancollide = 10, 10, 0.5, false
    local function change_size(_v)
        for i, v in _v:GetChildren() do if v.Name == "Head" and v.Material == Enum.Material.Plastic then
            v.Size = hbsize
            v.Transparency = hitboxheadtransparency
            v.CanCollide = cancollide
            return
        end end
    end
    local function restore_original(_v)
        for i, v in _v:GetChildren() do if v.Name == "Head" and v.Material == Enum.Material.Plastic then
            v.Size = hbsize
            v.Transparency = hitboxheadtransparency
            v.CanCollide = cancollide
            return
        end end
    end
    local hbb = ui.box.aimbot:AddTab("hitbox")
    hbb:AddToggle('hitbox_enabled', {
        Text = 'hitbox expander',
        Default = false,
        Callback = function(value)
            aimbot.hitboxes = value
            if hbc then hbc:Disconnect() end
            if value then
                hbc = cheat.utility.new_heartbeat(function()
                    for _, _v in validcharacters do change_size(_v) end
                end)
            else
                if hbc then hbc:Disconnect() end
                for i, _v in validcharacters do restore_original(_v) end
            end
        end
    })
    hbb:AddToggle('hitbox_cancollide',{Text = 'can collide',Default = false,Callback = function(v)
        cancollide = v
    end})
    hbb:AddSlider('hitbox_head_transparency', { Text = 'transparency', Default = 0.5, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(State)
        hitboxheadtransparency = State
    end)
    hbb:AddSlider('hitbox_head_size_x', { Text = 'size x', Default = 10, Min = 1, Max = 15, Rounding = 1, Compact = false }):OnChanged(function(State)
        hitboxheadsizex = State
        hbsize = _Vector3new(hitboxheadsizex, hitboxheadsizey, hitboxheadsizex)
    end)
    hbb:AddSlider('hitbox_head_size_y', { Text = 'size y', Default = 10, Min = 1, Max = 15, Rounding = 1, Compact = false }):OnChanged(function(State)
        hitboxheadsizey = State
        hbsize = _Vector3new(hitboxheadsizex, hitboxheadsizey, hitboxheadsizex)
    end)
end
do
    local espb = ui.box.esp:AddTab("player esp")
    local es = cheat.EspLibrary.settings.enemy
    espb:AddDropdown('espfont', {Values = { 'UI', 'System', 'Plex', 'Monospace' },Default = 1,Multi = false,Text = 'esp font',Tooltip = 'select font',Callback = function(Value)
        cheat.EspLibrary.main_settings.textFont = Drawing.Fonts[Value]
        cheat.EspLibrary.icaca()
    end})
    espb:AddSlider('espfontsize', { Text = 'esp font size', Default = 13, Min = 1, Max = 30, Rounding = 0, Compact = true }):OnChanged(function(State)
        cheat.EspLibrary.main_settings.textSize = State
        cheat.EspLibrary.icaca()
    end)
    espb:AddToggle('espsimplecalc', {
        Text = 'simpler corner calc (fps)',
        Default = false,
        Callback = function(first)
            cheat.EspLibrary.main_settings.simplecalc = first
            cheat.EspLibrary.icaca()
        end
    })
    espb:AddToggle('espswitch', {
        Text = 'enable esp',
        Default = false,
        Callback = function(first)
            es.enabled = first
            cheat.EspLibrary.icaca()
        end
    })
    espb:AddToggle('espteamswitch', {
        Text = 'team/ai check',
        Default = false,
        Callback = function(first)
            cheat.EspLibrary.main_settings.teamcheck = first
            cheat.EspLibrary.icaca()
        end
    })
    espb:AddToggle('espsleeperswitch', {
        Text = 'sleeper check',
        Default = false,
        Callback = function(first)
            cheat.EspLibrary.main_settings.sleepcheck = first
            cheat.EspLibrary.icaca()
        end
    })
    ----------------------------------------------------------
    espb:AddToggle('espbox', {
        Text = 'box esp',
        Default = false,
        Callback = function(first)
            es.box = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espboxcolor', {
        Default = Color3.new(1, 1, 1),
        Title = 'box color',
        Transparency = 0,
        Callback = function(Value)
            es.box_color[1] = Value
            cheat.EspLibrary.icaca()
        end
    })
    ---
    espb:AddToggle('espboxfill', {
        Text = 'box fill',
        Default = false,
        Callback = function(first)
            es.box_fill = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espboxfillcolor',
        {
            Default = Color3.new(1, 1, 1),
            Title = 'box fill color',
            Transparency = 0,
            Callback = function(Value)
                es.box_fill_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    ---
    espb:AddToggle('espoutlinebox', {
        Text = 'box outline',
        Default = false,
        Callback = function(first)
            es.box_outline = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espboxoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'box outline color',
            Transparency = 0,
            Callback = function(Value)
                es.box_outline_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    ---
    espb:AddSlider('espboxtransparency',
        { Text = 'box transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.box_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    espb:AddSlider('espoutlineboxtransparency',
        { Text = 'box outline transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.box_outline_color[2] = State
        cheat.EspLibrary.icaca()
    end)
    espb:AddSlider('espboxfilltransparency',
        { Text = 'box fill transparency', Default = 0.5, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.box_fill_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    ----------------------------------------------------------
    espb:AddToggle('esprealname', {
        Text = 'name esp',
        Default = false,
        Callback = function(first)
            es.realname = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('esprealnamecolor',
        {
            Default = Color3.new(1, 1, 1),
            Title = 'name color',
            Transparency = 0,
            Callback = function(Value)
                es.realname_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    espb:AddSlider('esprealnametransparency',
        { Text = 'name transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.realname_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    ---
    espb:AddToggle('esprealnameoutline', {
        Text = 'name outline',
        Default = false,
        Callback = function(first)
            es.realname_outline = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('esprealnameoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'name outline color',
            Transparency = 0,
            Callback = function(Value)
                es.realname_outline_color = Value
                cheat.EspLibrary.icaca()
            end
        })

    ----------------------------------------------------------
    espb:AddToggle('espdistance', {
        Text = 'distance esp',
        Default = false,
        Callback = function(first)
            es.dist = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espdistancecolor',
        {
            Default = Color3.new(1, 1, 1),
            Title = 'distance color',
            Transparency = 0,
            Callback = function(Value)
                es.dist_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    espb:AddSlider('espdistancetransparency',
        { Text = 'distance transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.dist_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    ---
    espb:AddToggle('espdistanceoutline', {
        Text = 'distance outline',
        Default = false,
        Callback = function(first)
            es.dist_outline = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espdistanceoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'distance outline color',
            Transparency = 0,
            Callback = function(Value)
                es.dist_outline_color = Value
                cheat.EspLibrary.icaca()
            end
        })
    ----------------------------------------------------------
    espb:AddToggle('espweapon', {
        Text = 'weapon esp',
        Default = false,
        Callback = function(first)
            es.weapon = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espweaponcolor',
        {
            Default = Color3.new(1, 1, 1),
            Title = 'weapon color',
            Transparency = 0,
            Callback = function(Value)
                es.weapon_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    espb:AddSlider('espweapontransparency',
        { Text = 'weapon transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.weapon_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    ---
    espb:AddToggle('espweaponoutline', {
        Text = 'weapon outline',
        Default = false,
        Callback = function(first)
            es.weapon_outline = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('espweaponoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'weapon outline color',
            Transparency = 0,
            Callback = function(Value)
                es.weapon_outline_color = Value
                cheat.EspLibrary.icaca()
            end
        })
    ----------------------------------------------------------
    espb:AddToggle('espskeleton', {Text = 'skeleton esp',Default = false,Callback = function(first)
        es.skeleton = first
        cheat.EspLibrary.icaca()
    end}):AddColorPicker('espskeletoncolor', {Default = Color3.new(1, 1, 1),Title = 'skeleton color',Transparency = 0,Callback = function(Value)
        es.skeleton_color[1] = Value
        cheat.EspLibrary.icaca()
    end})
    espb:AddSlider('espskeletontransparency', { Text = 'skeleton transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(State)
        es.skeleton_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    ----------------------------------------------------------
    espb:AddToggle('espchams', {
        Text = 'chams',
        Default = false,
        Callback = function(first)
            es.chams = first
            cheat.EspLibrary.icaca()
        end
    })
    espb:AddToggle('espchamsvisibleonly', {
        Text = 'chams visible only',
        Default = false,
        Callback = function(first)
            es.chams_visible_only = first
            cheat.EspLibrary.icaca()
        end
    })
    ---
    espb:AddLabel("chams fill color"):AddColorPicker('espchamsfillcolor',
        {
            Default = Color3.new(),
            Title = 'chams fill color',
            Transparency = 0,
            Callback = function(Value)
                es.chams_fill_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    espb:AddLabel("chams outline color"):AddColorPicker('espchamsoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'chams outline color',
            Transparency = 0,
            Callback = function(Value)
                es.chamsoutline_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    ---
    espb:AddSlider('espchamsfilltransparency',
        { Text = 'fill transparency', Default = 0.5, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.chams_fill_color[2] = State
        cheat.EspLibrary.icaca()
    end)
    espb:AddSlider('espchamsoutlinetransparency',
        { Text = 'outline transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.chamsoutline_color[2] = State
        cheat.EspLibrary.icaca()
    end)
    ----------------------------------------------------------
end
do
    local espb = ui.box.esp:AddTab("object esp")
    local es = cheat.EspLibrary.settings.object
    espb:AddDropdown('objectespfont', {Values = { 'UI', 'System', 'Plex', 'Monospace' },Default = 1,Multi = false,Text = 'esp font',Tooltip = 'select font',Callback = function(Value)
        cheat.EspLibrary.main_object_settings.textFont = Drawing.Fonts[Value]
        cheat.EspLibrary.icaca()
    end})
    espb:AddSlider('objectespfontsize', { Text = 'esp font size', Default = 13, Min = 1, Max = 30, Rounding = 0, Compact = true }):OnChanged(function(State)
        cheat.EspLibrary.main_object_settings.textSize = State
        cheat.EspLibrary.icaca()
    end)
    espb:AddDropdown('objectespallowed', {Values = {
        'ATV', 'Stone', 'Nitrate', 'Iron', 'Backpack',
        'Tree1', 'Tree2', 'Tree3', 'Tree4',
        'TeslaPylon', 'GasTrap', 'ClaimTotem'
    },Default = 0,Multi = true,Text = 'objects',Tooltip = 'select objects thats gonna show up',Callback = function(Value)
        cheat.EspLibrary.main_object_settings.allowed = Value
        cheat.EspLibrary.icaca()
    end})
    espb:AddToggle('objectespswitch', {
        Text = 'enable esp',
        Default = false,
        Callback = function(first)
            es.enabled = first
            cheat.EspLibrary.icaca()
        end
    })
    espb:AddToggle('objectesprealname', {
        Text = 'name esp',
        Default = false,
        Callback = function(first)
            es.realname = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('objectesprealnamecolor',
        {
            Default = Color3.new(1, 1, 1),
            Title = 'name color',
            Transparency = 0,
            Callback = function(Value)
                es.realname_color[1] = Value
                cheat.EspLibrary.icaca()
            end
        })
    espb:AddSlider('objectesprealnametransparency',
        { Text = 'name transparency', Default = 0, Min = 0, Max = 1, Rounding = 1, Compact = false }):OnChanged(function(
        State)
        es.realname_color[2] = 1-State
        cheat.EspLibrary.icaca()
    end)
    espb:AddToggle('objectesprealnameoutline', {
        Text = 'name outline',
        Default = false,
        Callback = function(first)
            es.realname_outline = first
            cheat.EspLibrary.icaca()
        end
    }):AddColorPicker('objectesprealnameoutlinecolor',
        {
            Default = Color3.new(),
            Title = 'name outline color',
            Transparency = 0,
            Callback = function(Value)
                es.realname_outline_color = Value
                cheat.EspLibrary.icaca()
            end
        })
end
local canuseimages = pcall(function()
    cheat.utility.new_drawing("Image", {}):Remove()
end) and pcall(function()
    local a = cheat.utility.new_drawing("Image", {})
    rawget(a, "_frame").Image = ""
    a:Remove()
end)
do
    local enabled, dynamic = false, false;
    local color1, color2 = Color3.new(1,1,1), Color3.new();
    local watermarktab = ui.box.cheatvis:AddTab("watermark")
    local watermarktoggle = watermarktab:AddToggle('watermark_enabled', {Text = 'enabled',Default = false,Callback = function(first)
        enabled = first
    end})
    watermarktoggle:AddColorPicker('watermark_color1',{Default = Color3.new(),Title = canuseimages and 'color left' or 'color',Transparency = 0,Callback = function(Value)
        color1 = Value
        if not canuseimages then color2 = Value end
    end})
    if canuseimages then watermarktoggle:AddColorPicker('watermark_color2',{Default = Color3.new(),Title = 'color right',Transparency = 0,Callback = function(Value)
        color2 = Value
    end}); end
    watermarktab:AddToggle('watermark_rainbowcolor', {Text = 'rainbow',Default = false,Callback = function(first)
        dynamic = first
    end})
    local leftcolor, rightcolor, watertext = 
    Color3.new(0.000000, 0.666667, 0.333333), 
    Color3.new(0.349020, 0.000000, 1.000000),
    "swimhub.xyz canary | Jul 28 2024 | fps: 63 ";
    local waterpos = Vector2.new(10, 10);
    local text = cheat.utility.new_drawing("Text", {
        ZIndex = 4,
        Visible = true,
        Transparency = 1,
        Position = waterpos + Vector2.new(6, 5),
        Color = Color3.new(1, 1, 1),
        Outline = true,
        OutlineColor = Color3.new(),
        Font = 0,
        Size = 14,
        Text = watertext
    });
    local gradr, gradl = cheat.utility.new_drawing(canuseimages and "Image" or "Square", {
        ZIndex = 2,
        Visible = true,
        Transparency = 1,
        Position = waterpos,
        Size = Vector2.new(text.TextBounds.X + 10, text.TextBounds.Y + 10),
        Color = rightcolor
    }), cheat.utility.new_drawing(canuseimages and "Image" or "Square", {
        ZIndex = 2,
        Visible = true,
        Transparency = 1,
        Position = waterpos,
        Size = Vector2.new(text.TextBounds.X + 10, text.TextBounds.Y + 10),
        Color = leftcolor
    });
    local gradbackground = cheat.utility.new_drawing("Square", {
        ZIndex = 1,
        Visible = true,
        Transparency = 1,
        Position = waterpos,
        Size = Vector2.new(text.TextBounds.X + 10, text.TextBounds.Y + 10),
        Color = leftcolor:Lerp(rightcolor, 0.5),
        Filled = true
    });
    local textbackground = cheat.utility.new_drawing("Square", {
        ZIndex = 3,
        Visible = true,
        Transparency = 0.337,
        Position = waterpos + Vector2.new(2, 2),
        Size = Vector2.new(text.TextBounds.X + 6, text.TextBounds.Y + 6),
        Color = Color3.new(0,0,0),
        Filled = true,
        Thickness = 0,
    });
    if canuseimages then rawget(gradr, "_frame").Image = getcustomasset("swimhub/new/files/grad90r.png"); end
    if canuseimages then rawget(gradl, "_frame").Image = getcustomasset("swimhub/new/files/grad90l.png"); end
    local hue1, hue2, fpstimer, fps, finalfps = 0, 0.15, tick(), 0, 60;
    cheat.utility.new_renderstepped(LPH_JIT_MAX(function(delta)
        fps = fps + 1;
        if fpstimer + 1 <= tick() then
            fpstimer = tick();
            finalfps = fps;
            fps = 0;
        end;
        hue1, hue2 = tick() % 1, tick() % 1 + 0.15;
        if hue1 >= 1 then hue1 = 0 end if hue2 >= 1 then hue2 = 0 end
        rightcolor = dynamic and Color3.fromHSV(hue1, 1, 1) or color2;
        leftcolor = dynamic and Color3.fromHSV(hue2, 1, 1) or color1;
        watertext = ("swimhub %s | %s | %s | %s fps"):format(SWG_Version, SWG_ShortName, os.date("%b %d %Y"), tostring(finalfps));
        gradr.Color = rightcolor;
        gradl.Color = leftcolor;
        gradbackground.Color = gradr.Color:Lerp(gradl.Color, 0.5);
        textbackground.Size = Vector2.new(text.TextBounds.X + 7, text.TextBounds.Y + 6);
        textbackground.Position = waterpos + Vector2.new(2, 2);
        gradbackground.Size = Vector2.new(text.TextBounds.X + 11, text.TextBounds.Y + 10);
        gradbackground.Position = waterpos;
        gradl.Position = waterpos;
        gradl.Size = Vector2.new(text.TextBounds.X + 11, text.TextBounds.Y + 10);
        gradr.Position = waterpos;
        gradr.Size = Vector2.new(text.TextBounds.X + 11, text.TextBounds.Y + 10);
        text.Position = waterpos + Vector2.new(6, 5);
        text.Text = watertext;

        text.Visible = enabled;
        gradl.Visible = enabled;
        gradr.Visible = enabled;
        gradbackground.Visible = enabled;
        textbackground.Visible = enabled;
    end))
end

do
    local WorldTab = ui.box.world:AddTab("world visuals")
    local time = 12
    local timechanger = false
    WorldTab:AddToggle('enabletimechanger', {Text = 'enable time changer',Default = false,Callback = function(first)
        timechanger = first
    end})
    WorldTab:AddSlider('timechanger',{ Text = 'time changer', Default = mathround(Lighting.ClockTime), Min = 0, Max = 24, Rounding = 1, Compact = false }):OnChanged(function(State)
        time = State
    end)
    cheat.utility.new_heartbeat(function()
        if timechanger then
            Lighting.ClockTime = time
        end
    end)
end

do
    local cursor = {
        Enabled = false,
        CustomPos = false,
        Position = _Vector2new(0, 0),
        Speed = 5,
        Radius = 25,
        Color = Color3.fromRGB(180, 50, 255),
        Thickness = 1.7,
        Outline = false,
        Resize = false,
        Dot = false,
        Gap = 10,
        TheGap = false,
        Font = Drawing.Fonts.Monospace,
        Text = {
            Logo = false,
            LogoColor = Color3.new(1, 1, 1),
            Name = false,
            NameColor = Color3.new(1, 1, 1),
            LogoFadingOffset = 0,
        }
    }
    local CrosshairTab = ui.box.world:AddTab("crosshair")
    cursor.rainbow = false
    cursor.sussy = false
    CrosshairTab:AddDropdown('espfont', {Values = { 'UI', 'System', 'Plex', 'Monospace' },Default = 1,Multi = false,Text = 'esp font',Tooltip = 'select font',Callback = function(Value)
        cursor.Font = Drawing.Fonts[Value]
    end})
    CrosshairTab:AddToggle('crosshairenable', {Text = 'enable crosshair',Default = false,Callback = function(first)
        cursor.Enabled = first
    end}):AddColorPicker('crosshaircolor', {Default = Color3.new(1, 1, 1),Title = 'crosshair color',Transparency = 0,Callback = function(Value)
        cursor.Color = Value
    end})
    CrosshairTab:AddSlider('crosshairspeed', {Text = 'speed',Default = 3,Min = 0.1,Max = 15,Rounding = 1,Compact = true}):OnChanged(function(State)
        cursor.Speed = State / 10
    end)
    CrosshairTab:AddSlider('crosshairradius', {Text = 'radius',Default = 25,Min = 0.1,Max = 100,Rounding = 1,Compact = true,}):OnChanged(function(State)
        cursor.Radius = State
    end)
    CrosshairTab:AddSlider('crosshairthickness', {Text = 'thickness',Default = 1.5,Min = 0.1,Max = 10,Rounding = 1,Compact = true,}):OnChanged(function(State)
        cursor.Thickness = State
    end)
    CrosshairTab:AddSlider('crosshairgapsize', {Text = 'gap',Default = 5,Min = 0,Max = 50,Rounding = 1,Compact = true,}):OnChanged(function(State)
        cursor.Gap = State
    end)
    CrosshairTab:AddToggle('crosshairenablegap', {Text = 'math divide gap',Default = false,Callback = function(first)
        cursor.TheGap = first
    end})
    CrosshairTab:AddToggle('crosshairenableoutline', {Text = 'outline',Default = false,Callback = function(first)
        cursor.Outline = first
    end})
    CrosshairTab:AddToggle('crosshairenableresize', {Text = 'resize animation',Default = false,Callback = function(first)
        cursor.Resize = first
    end})
    CrosshairTab:AddToggle('crosshairenabledot', {Text = 'dot',Default = false,Callback = function(first)
        cursor.Dot = first
    end})
    CrosshairTab:AddToggle('crosshairenablenazi', {Text = 'sussy',Default = false,Callback = function(first)
        cursor.sussy = first
        end})
        CrosshairTab:AddToggle('crosshairenablefaggot', {Text = 'rainbow',Default = false,Callback = function(first)
        cursor.rainbow = first
    end})
    CrosshairTab:AddToggle('crosshairtextLogo', {Text = 'text logo',Default = false,Callback = function(first)
        cursor.Text.Logo = first
    end}):AddColorPicker('crosshairlogocolor', {Default = Color3.new(1, 1, 1),Title = 'logo color',Transparency = 0,Callback = function(Value)
        cursor.Text.LogoColor = Value
    end})
    CrosshairTab:AddToggle('crosshairtextName', {Text = 'text name',Default = false,Callback = function(first)
        cursor.Text.Name = first
    end}):AddColorPicker('crosshairtextcolor', {Default = Color3.new(1, 1, 1),Title = 'text color',Transparency = 0,Callback = function(Value)
        cursor.Text.NameColor = Value
    end})
    CrosshairTab:AddSlider('crosshairlogooffset', {Text = 'logo fade offset',Default = 0,Min = 0,Max = 5,Rounding = 1,Compact = true}):OnChanged(function(State)
        cursor.Text.LogoFadingOffset = State
    end)

    -- // Initilisation
    local lines = {}
    -- // Drawings
    local outline = cheat.utility.new_drawing("Square", {
        Visible = true,
        Size = _Vector2new(4, 4),
        Color = Color3.fromRGB(0, 0, 0),
        Filled = true,
        ZIndex = 1,
        Transparency = 1
    })
    --
    local dot = cheat.utility.new_drawing("Square", {
        Visible = true,
        Size = _Vector2new(2, 2),
        Color = cursor.Color,
        Filled = true,
        ZIndex = 2,
        Transparency = 1
    })
    --
    local logotext = cheat.utility.new_drawing("Text", {
        Visible = false,
        Font = cursor.Font,
        Size = 13,
        Color = Color3.fromRGB(138, 128, 255),
        ZIndex = 3,
        Transparency = 1,
        Text = "swimhub.xyz",
        Center = true,
        Outline = true,
    })
    for i = 1, 4 do
        local line_outline = cheat.utility.new_drawing("Line", {
            Visible = true,
            From = _Vector2new(200, 500),
            To = _Vector2new(200, 500),
            Color = Color3.fromRGB(0, 0, 0),
            Thickness = cursor.Thickness + 2.5,
            ZIndex = 1,
            Transparency = 1
        })
        local line = cheat.utility.new_drawing("Line", {
            Visible = true,
            From = _Vector2new(200, 500),
            To = _Vector2new(200, 500),
            Color = cursor.Color,
            Thickness = cursor.Thickness,
            ZIndex = 2,
            Transparency = 1
        })
        local naziline = cheat.utility.new_drawing("Line", {
            Visible = true,
            From = _Vector2new(200, 500),
            To = _Vector2new(200, 500),
            Color = cursor.Color,
            Thickness = cursor.Thickness,
            ZIndex = 2,
            Transparency = 1
        })
        lines[i] = { line, line_outline, naziline }
    end
    local angle = 0
    local transp = 0
    local reverse = false
    local function setreverse(value)
        if reverse ~= value then
            reverse = value
        end
    end
    --
    local pos, rainbow, rotationdegree, color = Vector2.zero, 0, 0, Color3.new()
    local math_cos, math_atan, math_pi, math_sin = math.cos, math.atan, math.pi, math.sin
    local function DEG2RAD(x) return x * math_pi / 180 end
    local function RAD2DEG(x) return x * 180 / math_pi end
    cheat.utility.new_renderstepped(LPH_NO_VIRTUALIZE(function(delta)
        if cursor.Enabled then
            rainbow = rainbow + (delta * 0.5)
            if rainbow > 1.0 then rainbow = 0.0 end
            color = Color3.fromHSV(rainbow, 1, 1)
            if cursor.CustomPos then pos = cursor.Position else pos = _Vector2new(
                Mouse.X,
                Mouse.Y + GuiInset.Y) end
            if cursor.rainbow then color = Color3.fromHSV(rainbow, 1, 1) else color = cursor.Color end
            if transp <= 1.5 + cursor.Text.LogoFadingOffset and not reverse then
                transp = transp + (((cursor.Speed == 0 and 1 or cursor.Speed) * 10) * delta)
                if transp >= 1.5 + cursor.Text.LogoFadingOffset then setreverse(true) end
            elseif reverse then
                transp = transp - (((cursor.Speed == 0 and 1 or cursor.Speed) * 10) * delta)
                if transp <= 0 - cursor.Text.LogoFadingOffset then setreverse(false) end
            end
            logotext.Position = _Vector2new(pos.X, (pos + _Vector2new(0, cursor.Radius + 5)).Y)
            logotext.Transparency = transp
            logotext.Visible = cursor.Text.Logo
            logotext.Color = cursor.Text.LogoColor
            logotext.Font = cursor.Font

            if cursor.sussy then
                local frametime = delta
                local a = cursor.Radius - 10
                local gamma = math_atan(a / a)

                if rotationdegree >= 90 then rotationdegree = 0 end

                for i = 1, 4 do
                    local p_0 = (a * math_sin(DEG2RAD(rotationdegree + (i * 90))))
                    local p_1 = (a * math_cos(DEG2RAD(rotationdegree + (i * 90))))
                    local p_2 = ((a / math_cos(gamma)) * math_sin(DEG2RAD(rotationdegree + (i * 90) + RAD2DEG(gamma))))
                    local p_3 = ((a / math_cos(gamma)) * math_cos(DEG2RAD(rotationdegree + (i * 90) + RAD2DEG(gamma))))


                    lines[i][1].From = _Vector2new(pos.X, pos.Y)
                    lines[i][1].To = _Vector2new(pos.X + p_0, pos.Y - p_1)
                    lines[i][1].Color = color
                    lines[i][1].Thickness = cursor.Thickness
                    lines[i][1].Visible = true
                    lines[i][3].From = _Vector2new(pos.X + p_0, pos.Y - p_1)
                    lines[i][3].To = _Vector2new(pos.X + p_2, pos.Y - p_3)
                    lines[i][3].Color = color
                    lines[i][3].Thickness = cursor.Thickness
                    lines[i][3].Visible = true
                end
                rotationdegree = rotationdegree + ((cursor.Speed * frametime) * 1000)
            else
                angle = (cursor.Speed == 0 and 0 or angle + ((cursor.Speed * 10) * delta))

                if angle >= 90 then
                    angle = 0
                end

                --
                dot.Visible = cursor.Dot
                dot.Color = color
                dot.Position = _Vector2new(pos.X - 1, pos.Y - 1)
                --
                outline.Visible = cursor.Outline and cursor.Dot
                outline.Position = _Vector2new(pos.X - 2, pos.Y - 2)
                --

                --
                for index, line in pairs(lines) do
                    index = index
                    local x, y = {}, {}
                    local x1, y1 = {}, {}
                    if cursor.Resize then
                        x = { pos.X +
                        (math.cos(angle + (index * (math.pi / 2))) * (cursor.Radius + ((cursor.Radius * math.sin(angle)) / 9))),
                            pos.X +
                            (math.cos(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20) - (cursor.TheGap and (((cursor.Radius - 20) * math.cos(angle)) / 4) or (((cursor.Radius - 20) * math.cos(angle)) - 4)))) }
                        y = { pos.Y +
                        (math.sin(angle + (index * (math.pi / 2))) * (cursor.Radius + ((cursor.Radius * math.sin(angle)) / 9))),
                            pos.Y +
                            (math.sin(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20) - (cursor.TheGap and (((cursor.Radius - 20) * math.cos(angle)) / 4) or (((cursor.Radius - 20) * math.cos(angle)) - 4)))) }
                        x1 = { pos.X + (math.cos(angle + (index * (math.pi / 2))) * (cursor.Radius + 1)), pos
                        .X +
                        (math.cos(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20 + 1) - (cursor.TheGap and ((cursor.Radius - 20 + 1) / cursor.Gap) or ((cursor.Radius - 20 + 1) - cursor.Gap)))) }
                        y1 = { pos.Y + (math.sin(angle + (index * (math.pi / 2))) * (cursor.Radius + 1)), pos
                        .Y +
                        (math.sin(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20 + 1) - (cursor.TheGap and ((cursor.Radius - 20 + 1) / cursor.Gap) or ((cursor.Radius - 20 + 1) - cursor.Gap)))) }
                    else
                        x = { pos.X + (math.cos(angle + (index * (math.pi / 2))) * (cursor.Radius)), pos.X +
                        (math.cos(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20) - (cursor.TheGap and ((cursor.Radius - 20) / cursor.Gap) or ((cursor.Radius - 20) - cursor.Gap)))) }
                        y = { pos.Y + (math.sin(angle + (index * (math.pi / 2))) * (cursor.Radius)), pos.Y +
                        (math.sin(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20) - (cursor.TheGap and ((cursor.Radius - 20) / cursor.Gap) or ((cursor.Radius - 20) - cursor.Gap)))) }
                        x1 = { pos.X + (math.cos(angle + (index * (math.pi / 2))) * (cursor.Radius + 1)), pos
                        .X +
                        (math.cos(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20 + 1) - (cursor.TheGap and ((cursor.Radius - 20 + 1) / cursor.Gap) or ((cursor.Radius - 20 + 1) - cursor.Gap)))) }
                        y1 = { _Vector2new(pos.Y + (math.sin(angle + (index * (math.pi / 2))) * (cursor.Radius + 1)), pos
                        .Y +
                        (math.sin(angle + (index * (math.pi / 2))) * ((cursor.Radius - 20 + 1) - (cursor.TheGap and ((cursor.Radius - 20 + 1) / cursor.Gap) or ((cursor.Radius - 20 + 1) - cursor.Gap))))) }
                    end
                    --
                    line[1].Visible = true
                    line[1].Color = color
                    line[1].From = _Vector2new(x[2], y[2])
                    line[1].To = _Vector2new(x[1], y[1])
                    line[1].Thickness = cursor.Thickness
                    --
                    line[2].Visible = cursor.Outline
                    line[2].From = _Vector2new(x1[2], y1[2])
                    line[2].To = _Vector2new(x1[1], y1[1])
                    line[2].Thickness = cursor.Thickness + 2.5

                    line[3].Visible = false
                end
            end
        else
            dot.Visible = false
            outline.Visible = false
            logotext.Visible = false
            --
            for index, line in pairs(lines) do
                line[1].Visible = false
                line[2].Visible = false
                line[3].Visible = false
            end
        end
    end))
end

do
    local mvb = ui.box.move:AddTab('speedhack')
    local bhop_enabled, bhop_silent, bhop_silent_enabled, speed = false, false, false, 55
    local downcliff_mode, downcliff_start, downcliff_speed, downcliff_accel, downcliff_fall = false, 50, 150, 50, 50
    local jetpackabuse, abuseupspeed, abusedownspeed = false, 55, 0
    local forcesprint = false
    local slidin = false
    mvb:AddToggle('speedhack_forcesprint', {Text = 'forcesprint',Default = false,Callback = function(first)
        forcesprint = first
    end})
    mvb:AddToggle('jetpackabuse', {Text = 'jetpack abuse',Default = false,Callback = function(first)
        jetpackabuse = first
    end}):AddKeyPicker('jetpackabuse_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'jetpack abuse',NoUI = false})
    mvb:AddSlider('jetpackabuse_upspeed',{ Text = 'up speed', Default = 55, Min = 10, Max = 500, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        abuseupspeed = State
    end)
    mvb:AddSlider('jetpackabuse_downspeed',{ Text = 'down speed', Default = 55, Min = 10, Max = 500, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        abusedownspeed = State
    end)
    mvb:AddLabel("hold space to go up")
    mvb:AddLabel("hold shift to go down")
    
    mvb:AddToggle('speedhack_enabled', {Text = 'speedhack enabled',Default = false,Callback = function(first)
        bhop_enabled = first
    end})
    mvb:AddToggle('speedhack_silent', {Text = 'silent speed',Default = false,Callback = function(first)
        bhop_silent = first
    end}):AddKeyPicker('speedhack_silentbind', {Default = 'None',SyncToggleState = false,Mode = 'Toggle',Text = 'silent speed',NoUI = false,Callback=function(first)
        bhop_silent_enabled = first
        if slidin then
            trident.tcp:FireServer(3, false)
            trident.tcp:FireServer(2, false)
            slidin = false
        end
    end})
    mvb:AddSlider('speedhack_speed',{ Text = 'speed', Default = 55, Min = 55, Max = 70, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        speed = State
    end)
    mvb:AddLabel("hold shift and C to speed")
    mvb:AddToggle('downcliff_mode',{ Text = 'downcliff mode',Default = false,Callback = function(first)
        downcliff_mode = first
    end})
    mvb:AddSlider('downcliff_accel',{ Text = 'acceleration', Default = 55, Min = 1, Max = 250, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        downcliff_accel = State
    end)
    mvb:AddSlider('downcliff_fall',{ Text = 'fall speed', Default = 55, Min = 10, Max = 200, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        downcliff_fall = State
    end)
    mvb:AddLabel("hold space to go up")
    
    local niga, wtf = speed, 0
    local nigasilent, wtfsilent, heightdeviationsilent = speed, 0, 6
    local dc_buildup = downcliff_speed
    local middle = workspace.Const.Ignore.LocalCharacter.Middle
    local bottom = workspace.Const.Ignore.LocalCharacter.Bottom
    local top = workspace.Const.Ignore.LocalCharacter.Top
    local oldtick = tick()
    cheat.utility.new_heartbeat(LPH_JIT_MAX(function(delta)
        if bhop_enabled and bhop_silent and bhop_silent_enabled and middle then

            local cameralook = Camera.CFrame.LookVector
            local direction = Vector3.zero
            cameralook = _Vector3new(cameralook.X, 0, cameralook.Z)
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.W) and direction + cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.S) and direction - cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.D) and direction + _Vector3new(- cameralook.Z, 0, cameralook.X) or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.A) and direction + _Vector3new(cameralook.Z, 0, - cameralook.X) or direction;
            if direction ~= Vector3.zero then direction = direction.Unit end

            if heightdeviationsilent > 0 then
                nigasilent = math.clamp(nigasilent-delta*20, 17, speed)
            else
                nigasilent = math.clamp(nigasilent-delta*150, 17, speed)
            end
            heightdeviationsilent = wtfsilent < 0.85 and 6 or math.clamp(heightdeviationsilent-delta*15, 0, 6)
            if wtfsilent == 0 then
                trident.tcp:FireServer(3, true, Vector3.xAxis)
                trident.tcp:FireServer(2, true)
                slidin = true
                nigasilent = speed
            end

            local oldmdcf, oldbmcf, oldtpcf = middle.CFrame, bottom.CFrame, top.CFrame
            middle.CFrame = oldmdcf + _Vector3new(0, heightdeviationsilent, 0)
            bottom.CFrame = oldbmcf + _Vector3new(0, heightdeviationsilent, 0)
            top.CFrame = oldtpcf + _Vector3new(0, heightdeviationsilent, 0)
            RunService.RenderStepped:Wait()
            if middle then
                middle.CFrame = oldmdcf
                bottom.CFrame = oldbmcf
                top.CFrame = oldtpcf
                middle.AssemblyLinearVelocity = direction * nigasilent
                top.AssemblyLinearVelocity = direction * nigasilent
                bottom.AssemblyLinearVelocity = direction * nigasilent
            end

            wtfsilent = wtfsilent + delta

            if wtfsilent > 1.5 then
                trident.tcp:FireServer(3, false)
                trident.tcp:FireServer(2, false)
                slidin = false
                wtfsilent = 0
            end
        else
            nigasilent = speed
            wtfsilent = 0
            heightdeviationsilent = 6
        end
    end))
    cheat.utility.new_renderstepped(LPH_JIT_MAX(function(delta)
        local shiftpressed = _IsKeyDown(UserInputService, Enum.KeyCode.LeftShift)
        local cpressed = _IsKeyDown(UserInputService, Enum.KeyCode.C)
        local spacedown = _IsKeyDown(UserInputService, Enum.KeyCode.Space)
        local direction if middle and (cpressed or spacedown or shiftpressed or forcesprint or jetpackabuse) then
            local cameralook = Camera.CFrame.LookVector
            cameralook = _Vector3new(cameralook.X, 0, cameralook.Z)
            direction = Vector3.zero
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.W) and direction + cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.S) and direction - cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.D) and direction + _Vector3new(- cameralook.Z, 0, cameralook.X) or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.A) and direction + _Vector3new(cameralook.Z, 0, - cameralook.X) or direction;
        end
        if bhop_silent then return end
        if bhop_enabled and not downcliff_mode and middle and cpressed and shiftpressed then
            if not (direction == Vector3.zero) then
                direction = direction.Unit
            end
            niga = math.clamp(niga-delta*20, 17, speed)
            if wtf == 0 then
                local tpcf, mdcf, bmcf = top.CFrame, middle.CFrame, bottom.CFrame
                middle.CFrame = mdcf + _Vector3new(0, 6, 0)
                bottom.CFrame = bmcf + _Vector3new(0, 6, 0)
                top.CFrame = tpcf + _Vector3new(0, 6, 0)
            end
            middle.AssemblyLinearVelocity = _Vector3new(
                direction.X * niga,
                wtf < 0.85 and 0 or -7,
                direction.Z * niga
            )
            bottom.AssemblyLinearVelocity = _Vector3new(
                direction.X * niga,
                wtf < 0.85 and 0 or -7,
                direction.Z * niga
            )
            top.AssemblyLinearVelocity = _Vector3new(
                direction.X * niga,
                wtf < 0.85 and 0 or -7,
                direction.Z * niga
            )
            wtf = wtf + delta
        elseif bhop_enabled and downcliff_mode and middle and cpressed and shiftpressed then
            if not (direction == Vector3.zero) then
                direction = direction.Unit
            end
            if spacedown and wtf == 0 then
                local tpcf, mdcf, bmcf = top.CFrame, middle.CFrame, bottom.CFrame
                middle.CFrame = mdcf + _Vector3new(0, 6, 0)
                bottom.CFrame = bmcf + _Vector3new(0, 6, 0)
                top.CFrame = tpcf + _Vector3new(0, 6, 0)
                wtf = wtf + delta
            end
            dc_buildup = math.clamp(spacedown and dc_buildup-delta*25 or dc_buildup+delta*downcliff_accel, 17, 250)
            middle.AssemblyLinearVelocity = _Vector3new(
                direction.X * dc_buildup,
                spacedown and -7 or -downcliff_fall,
                direction.Z * dc_buildup
            )
            bottom.AssemblyLinearVelocity = _Vector3new(
                direction.X * dc_buildup,
                spacedown and -7 or -downcliff_fall,
                direction.Z * dc_buildup
            )
            top.AssemblyLinearVelocity = _Vector3new(
                direction.X * dc_buildup,
                spacedown and -7 or -downcliff_fall,
                direction.Z * dc_buildup
            )
        elseif jetpackabuse and middle then
            if not (direction == Vector3.zero) then
                direction = direction.Unit
            end
            local yvelo = spacedown and abuseupspeed or shiftpressed and -abusedownspeed or (not shiftpressed and not spacedown) and 0
            middle.AssemblyLinearVelocity = _Vector3new(
                direction.X * 18,
                yvelo,
                direction.Z * 18
            )
            top.AssemblyLinearVelocity = _Vector3new(
                direction.X * 18,
                yvelo,
                direction.Z * 18
            )
            bottom.AssemblyLinearVelocity = _Vector3new(
                direction.X * 18,
                yvelo,
                direction.Z * 18
            )
        else
            if forcesprint and middle then
                if not (direction == Vector3.zero) then
                    direction = direction.Unit
                end
                middle.AssemblyLinearVelocity = _Vector3new(
                    direction.X * 18,
                    middle.AssemblyLinearVelocity.Y,
                    direction.Z * 18
                )
            end
            niga = speed
            dc_buildup = 55
            wtf = 0
        end
    end))
end

do
    local mvb = ui.box.move:AddTab('exploits')
    local enabled, speed = false, 55
    local fakecrouch_timer = tick()
    local freecamoffset = Vector3.zero
    local middle = workspace.Const.Ignore.LocalCharacter.Middle
    local bottom = workspace.Const.Ignore.LocalCharacter.Bottom
    local top = workspace.Const.Ignore.LocalCharacter.Top
    local originalprismcframe = top and top:FindFirstChild("Prism1") and top.Prism1.CFrame or nil
    mvb:AddToggle('fakecrouch', {Text = 'fake crouch',Default = false,Callback = function(first)
        aimbot.silentwalk = first
    end}):AddKeyPicker('silentwalk_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'fake crouch',NoUI = false})
    mvb:AddToggle('longneck', {Text = 'long neck',Default = false,Callback = function(first)
        if not top then return end
        local prism = top:FindFirstChild("Prism1")
        if not prism then return end
        if not originalprismcframe then
            originalprismcframe = prism.CFrame
        end
        prism.CFrame = first and originalprismcframe - Vector3.yAxis * 5 or originalprismcframe
    end}):AddKeyPicker('longneck_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'long neck',NoUI = false})
    local mdpos, bmpos, tppos = middle.CFrame, bottom.CFrame, top.CFrame
    mvb:AddToggle('freecam_enabled', {Text = 'freecam enabled',Default = false,Callback = function(first)
        enabled = first
        middle.CanCollide = not first
        bottom.CanCollide = not first
        top.CanCollide = not first
    end}):AddKeyPicker('freecam_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'freecam',NoUI = false})
    mvb:AddSlider('freecam_speed',{ Text = 'speed', Default = 10, Min = 1, Max = 150, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        speed = State
    end)
    mvb:AddDropdown('freecam_part', {Values={"middle", "bottom", "top"},Default = 1,Multi = false,Text = 'freecam part',Callback=function(Value)
        part = Value
    end})
    cheat.utility.new_heartbeat(LPH_JIT_MAX(function(delta)
        if enabled and middle then
            if part == "middle" then middle.CFrame = mdpos end
            if part == "bottom" then bottom.CFrame = bmpos end
            if part == "top" then top.CFrame = tppos end
            RunService.RenderStepped:Wait()
            if middle then
                local cameralook = Camera.CFrame.LookVector
                local direction = Vector3.zero
                direction = _IsKeyDown(UserInputService, Enum.KeyCode.W) and direction + cameralook or direction;
                direction = _IsKeyDown(UserInputService, Enum.KeyCode.S) and direction - cameralook or direction;
                direction = _IsKeyDown(UserInputService, Enum.KeyCode.D) and direction + _Vector3new(- cameralook.Z, 0, cameralook.X) or direction;
                direction = _IsKeyDown(UserInputService, Enum.KeyCode.A) and direction + _Vector3new(cameralook.Z, 0, - cameralook.X) or direction;
                if not direction == Vector3.zero then
                    direction = direction.Unit
                end
                freecamoffset = freecamoffset + (direction * delta * speed)
                if part == "middle" then middle.CFrame = mdpos + freecamoffset end
                if part == "bottom" then bottom.CFrame = bmpos + freecamoffset end
                if part == "top" then top.CFrame = tppos + freecamoffset end
                middle.AssemblyLinearVelocity = Vector3.zero
                bottom.AssemblyLinearVelocity = Vector3.zero
                top.AssemblyLinearVelocity = Vector3.zero
            end
        elseif middle then
            freecamoffset = Vector3.zero
            mdpos, bmpos, tppos = middle.CFrame, bottom.CFrame, top.CFrame
        end
    end))
end

do
    local mvb = ui.box.atvfly:AddTab('atv fly')
    local carfly_enabled, speed, accel, upspeed = false, 55, 100, 15
    mvb:AddToggle('carfly_enabled', {Text = 'car fly enabled',Default = false,Callback = function(first)
        carfly_enabled = first
    end}):AddKeyPicker('carfly_bind', {Default = 'None',SyncToggleState = true,Mode = 'Toggle',Text = 'car fly',NoUI = false})
    mvb:AddSlider('carfly_speed',{ Text = 'speed', Default = 150, Min = 50, Max = 300, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        speed = State
    end)
    mvb:AddSlider('carfly_upspeed',{ Text = 'up speed', Default = 15, Min = 5, Max = 100, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        upspeed = State
    end)
    mvb:AddSlider('carfly_accel',{ Text = 'acceleration', Default = 100, Min = 10, Max = 300, Rounding = 0, Suffix = "sps", Compact = false }):OnChanged(function(State)
        accel = State
    end)
    mvb:AddLabel("hold V to go up")
    mvb:AddLabel("hold B to go down")
    local car, dist = nil, 50
    local findcar = function()
        car, dist = nil, 50
        for i,v in pairs(workspace:GetChildren()) do
            if v:FindFirstChild("Seat") and v:FindFirstChild("Frame") then
                if (v.Frame.Position - trident.middlepart.Position).Magnitude < dist then
                    car = v
                    dist = (v.Frame.Position - trident.middlepart.Position).Magnitude
                end
            end
        end
    end
    findcar()
    local buildup = 0
    local lastdir = _Vector3new(1,0,0)
    cheat.utility.new_renderstepped(LPH_JIT_MAX(function(delta)
        if carfly_enabled and car and car:FindFirstChild("Frame") and (car.Frame.CFrame.p - Camera.CFrame.p).Magnitude <= 50 then
            local cameralook = Camera.CFrame.LookVector
            cameralook = _Vector3new(cameralook.X, 0, cameralook.Z)
            local direction = Vector3.zero
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.W) and direction + cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.S) and direction - cameralook or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.D) and direction + _Vector3new(- cameralook.Z, 0, cameralook.X) or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.A) and direction + _Vector3new(cameralook.Z, 0, - cameralook.X) or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.V) and direction + Vector3.yAxis or direction;
            direction = _IsKeyDown(UserInputService, Enum.KeyCode.B) and direction - Vector3.yAxis or direction;
            if direction ~= Vector3.zero then
                direction = direction.Unit
                if direction ~= Vector3.yAxis and -direction ~= Vector3.yAxis then
                    buildup = math.clamp(buildup + delta * accel, 0, speed)
                    lastdir = direction
                end
            else
                direction = lastdir
                buildup = math.clamp(buildup - delta * 150, 0, speed)
            end
            for i,v in pairs(car:GetChildren()) do
                v.AssemblyLinearVelocity = _Vector3new(direction.X * buildup, direction.Y * upspeed, direction.Z * buildup)
                --v.AssemblyLinearVelocity = direction * SPEED + _Vector3new(0, 0.05, 0)
                --v.CFrame = _CFramenew(v.CFrame.Position) * CFrame.Angles(0, y+(math.pi/2), 0)
            end
        elseif not car or car and car:FindFirstChild("Frame") and (car.Frame.CFrame.p - Camera.CFrame.p).Magnitude > 50 then
            findcar()
            buildup = 0
        else
            buildup = 0
        end
    end))
end
loadswimhubfile("chat_spam.lua")(cheat.Library, ui.box.misc:AddTab("chat spam"), function(word)
    trident.tcp:FireServer(23, word, "Global")
end, 25, 100)

do
    local registry = cheat.Library.Registry or {}
    local config_tabbox = ui.tabs.config:AddRightTabbox()
    local config_tab = config_tabbox:AddTab("config")
    local config_folder = "swimhub/configs"
    if isfolder and not isfolder(config_folder) then
        makefolder(config_folder)
    end

    local function list_configs()
        local configs = {}
        if listfiles then
            for _, path in pairs(listfiles(config_folder)) do
                local name = path:match("([^/\\]+)$") or path
                if name:sub(-5) == ".json" then
                    configs[#configs + 1] = name:sub(1, -6)
                end
            end
        end
        table.sort(configs)
        return configs
    end

    local selected_config = nil
    local name_input = config_tab:AddInput("config_name", { Text = "config name", Default = "" })
    local list_dropdown = config_tab:AddList("config_list", {
        Values = list_configs(),
        Default = 1,
        Multi = false,
        Text = "config list",
        Callback = function(val)
            selected_config = val
        end
    })

    local function get_config_name(prefer_selected)
        local name = name_input and name_input:GetValue() or ""
        if name == "" and prefer_selected then
            name = selected_config or ""
        end
        if name == "" then return nil end
        return name
    end

    local function read_config(name)
        if not name or not isfile then return nil end
        local path = config_folder .. "/" .. name .. ".json"
        if not isfile(path) then return nil end
        local ok, data = pcall(readfile, path)
        if not ok or not data then return nil end
        local ok_decode, decoded = pcall(HttpService.JSONDecode, HttpService, data)
        if not ok_decode then return nil end
        return decoded
    end

    local function write_config(name, data)
        if not name or not writefile then return false end
        local path = config_folder .. "/" .. name .. ".json"
        local payload = HttpService:JSONEncode(data)
        writefile(path, payload)
        return true
    end
    local function delete_config(name)
        if not name or not delfile then return false end
        local path = config_folder .. "/" .. name .. ".json"
        if isfile and not isfile(path) then return false end
        delfile(path)
        return true
    end

    local function collect_config()
        local data = { toggles = {}, sliders = {}, dropdowns = {}, keybinds = {} }
        for id, toggle in pairs(registry.toggles or {}) do
            data.toggles[id] = toggle.value and true or false
        end
        for id, slider in pairs(registry.sliders or {}) do
            local val = slider.value
            if type(val) ~= "number" then
                val = tonumber(val)
            end
            if val == nil and slider.value_text then
                local raw = tostring(slider.value_text.Text or ""):gsub("[^%d%.%-]", "")
                val = tonumber(raw)
            end
            if val == nil then
                val = slider.default or slider.min or 0
            end
            if val ~= nil then
                data.sliders[id] = val
            end
        end
        for id, dropdown in pairs(registry.dropdowns or {}) do
            if dropdown.kind == "multi" then
                local selected = {}
                for k, v in pairs(dropdown.value or {}) do
                    if v then selected[k] = true end
                end
                data.dropdowns[id] = selected
            else
                data.dropdowns[id] = dropdown.value
            end
        end
        for id, bind in pairs(registry.keybinds or {}) do
            data.keybinds[id] = bind.key and bind.key.Name or "None"
        end
        return data
    end

    local function parse_number(val)
        if type(val) == "number" then return val end
        if type(val) == "string" then
            local raw = val:gsub("[^%d%.%-]", "")
            return tonumber(raw)
        end
        if type(val) == "table" then
            if type(val.value) == "number" then return val.value end
            if type(val.value) == "string" then
                local raw = val.value:gsub("[^%d%.%-]", "")
                return tonumber(raw)
            end
        end
        return nil
    end

    local function apply_config(data)
        if not data then return end
        for id, val in pairs(data.toggles or {}) do
            local toggle = registry.toggles and registry.toggles[id]
            if toggle and toggle.SetValue then
                toggle:SetValue(val)
            end
        end
        for id, val in pairs(data.sliders or {}) do
            local slider = registry.sliders and registry.sliders[id]
            if slider and slider.SetValue then
                local num = parse_number(val)
                if num then
                    slider:SetValue(num)
                end
            end
        end
        for id, val in pairs(data.dropdowns or {}) do
            local dropdown = registry.dropdowns and registry.dropdowns[id]
            if dropdown and dropdown.SetValue then
                dropdown:SetValue(val)
            end
        end
        for id, val in pairs(data.keybinds or {}) do
            local bind = registry.keybinds and registry.keybinds[id]
            if bind and bind.SetKey then
                if type(val) == "table" and val.Name then
                    bind:SetKey(val.Name)
                elseif type(val) == "string" then
                    bind:SetKey(val)
                end
            end
        end
        task.defer(function()
            for id, val in pairs(data.sliders or {}) do
                local slider = registry.sliders and registry.sliders[id]
                if slider and slider.SetValue then
                    local num = parse_number(val)
                    if num then
                        slider:SetValue(num)
                    end
                end
            end
        end)
    end

    local function refresh_list()
        local configs = list_configs()
        if list_dropdown and list_dropdown.SetValues then
            list_dropdown:SetValues(configs)
        end
        selected_config = configs[1]
        if list_dropdown and list_dropdown.SetValue then
            list_dropdown:SetValue(selected_config)
        end
    end

    config_tab:AddButton("config_save", {
        Text = "save new",
        Callback = function()
            local name = get_config_name(false)
            if not name then return end
            write_config(name, collect_config())
            refresh_list()
            if list_dropdown and list_dropdown.SetValue then
                list_dropdown:SetValue(name)
            end
        end
    })
    config_tab:AddButton("config_load", {
        Text = "load",
        Callback = function()
            local name = get_config_name(true)
            if not name then return end
            local data = read_config(name)
            apply_config(data)
        end
    })
    config_tab:AddButton("config_overwrite", {
        Text = "overwrite",
        Callback = function()
            local name = get_config_name(true)
            if not name then return end
            write_config(name, collect_config())
            refresh_list()
            if list_dropdown and list_dropdown.SetValue then
                list_dropdown:SetValue(name)
            end
        end
    })
    config_tab:AddButton("config_refresh", {
        Text = "refresh list",
        Callback = function()
            refresh_list()
        end
    })
    config_tab:AddButton("config_delete", {
        Text = "delete",
        Callback = function()
            local name = get_config_name(true)
            if not name then return end
            if delete_config(name) then
                refresh_list()
            end
        end
    })
end

ui.box.themeconfig:AddToggle('keybindshoww', {Text = 'show keybinds',Default = false,Callback = function(first)cheat.Library.KeybindFrame.Visible = first end})
cheat.ThemeManager:SetOptionsTEMP(cheat.Options, cheat.Toggles)
cheat.SaveManager:SetOptionsTEMP(cheat.Options, cheat.Toggles)
cheat.ThemeManager:SetLibrary(cheat.Library)
cheat.SaveManager:SetLibrary(cheat.Library)
cheat.SaveManager:IgnoreThemeSettings()
cheat.ThemeManager:SetFolder('swimhub')
cheat.SaveManager:SetFolder('swimhub')
cheat.SaveManager:BuildConfigSection(ui.tabs.config)
cheat.ThemeManager:ApplyToGroupbox(ui.box.themeconfig)

cheat.EspLibrary.load()
