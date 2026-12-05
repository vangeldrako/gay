local UI_CONFIG = {
    WindowWidth = 500,
    DesktopHeight = 440,
    TouchHeight = 580,
    ScreenPadding = 12,
    DragThreshold = 8,
    SliderThreshold = 10,
    TouchRowHeight = 44,
    TouchDropdownRowHeight = 44,
}

local SiltUI = {}

local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local Players          = game:GetService("Players")
local HttpService       = game:GetService("HttpService")
local LocalPlayer      = Players.LocalPlayer

local T = {
    Bg           = Color3.fromRGB(10, 10, 13),
    Surface      = Color3.fromRGB(14, 15, 19),
    Card         = Color3.fromRGB(19, 20, 26),
    CardHover    = Color3.fromRGB(25, 26, 34),
    Border       = Color3.fromRGB(33, 35, 46),
    BorderLight  = Color3.fromRGB(48, 51, 65),
    Accent       = Color3.fromRGB(139, 92, 246),
    AccentDark   = Color3.fromRGB(109, 40, 217),
    AccentLight  = Color3.fromRGB(167, 139, 250),
    AccentGlow   = Color3.fromRGB(139, 92, 246),
    AccentSoft   = Color3.fromRGB(40, 20, 80),
    Text         = Color3.fromRGB(228, 230, 240),
    TextMuted    = Color3.fromRGB(133, 138, 158),
    TextDim      = Color3.fromRGB(95, 101, 122),
    Success      = Color3.fromRGB(52, 211, 153),
    Warn         = Color3.fromRGB(251, 191, 36),
    Danger       = Color3.fromRGB(248, 100, 100),
    ToggleOff    = Color3.fromRGB(24, 26, 35),
    ToggleOn     = Color3.fromRGB(139, 92, 246),
    SliderTrack  = Color3.fromRGB(24, 26, 34),
    SliderFill   = Color3.fromRGB(139, 92, 246),
    Input        = Color3.fromRGB(16, 17, 23),
    Sidebar      = Color3.fromRGB(7, 7, 9),
    Topbar       = Color3.fromRGB(10, 10, 13),
    GridDot      = Color3.fromRGB(28, 22, 45),
    GridDotBright= Color3.fromRGB(70, 15, 30),
}

local function tw(obj, props, dur, style, dir)
    TweenService:Create(obj,
        TweenInfo.new(dur or 0.18,
            style or Enum.EasingStyle.Quart,
            dir   or Enum.EasingDirection.Out),
        props):Play()
end

local function twSpring(obj, props, dur)
    tw(obj, props, dur or 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
end

local _Icons = {
    ["activity"]        = "rbxassetid://94212016861936",
    ["alert-triangle"]  = "rbxassetid://125920361880643",
    ["camera"]          = "rbxassetid://79950339943067",
    ["check"]           = "rbxassetid://93898873302694",
    ["crosshair"]       = "rbxassetid://134242818164054",
    ["eye"]             = "rbxassetid://100033680381365",
    ["flame"]           = "rbxassetid://98218034436456",
    ["gamepad"]         = "rbxassetid://121607283959010",
    ["info"]            = "rbxassetid://124560466474914",
    ["layout-dashboard"]= "rbxassetid://139929981863901",
    ["list"]            = "rbxassetid://113179976918783",
    ["log-in"]          = "rbxassetid://103768533135201",
    ["minus"]           = "rbxassetid://118026365011536",
    ["monitor"]         = "rbxassetid://72664649203050",
    ["palette"]         = "rbxassetid://86350350950064",
    ["scan"]            = "rbxassetid://123104789658180",
    ["settings"]        = "rbxassetid://80758916183665",
    ["shield"]          = "rbxassetid://110987169760162",
    ["sparkles"]        = "rbxassetid://138635884129147",
    ["sword"]           = "rbxassetid://124448418211665",
    ["swords"]          = "rbxassetid://81872698913435",
    ["target"]          = "rbxassetid://87563802520297",
    ["toggle-left"]     = "rbxassetid://85887872573050",
    ["user"]            = "rbxassetid://81589895647169",
    ["wand"]            = "rbxassetid://114580617777835",
    ["wrench"]          = "rbxassetid://112148279212860",
    ["x"]               = "rbxassetid://110786993356448",
    ["zap"]             = "rbxassetid://130551565616516",
}
local _sectionIconMap = {
    combat   = "crosshair", fight = "swords", attack = "sword",
    visual   = "eye",       esp   = "scan",   camera = "camera",
    setting  = "settings",  misc  = "list",   config = "wrench",
    player   = "user",      skin  = "palette",post   = "sparkles",
    flash    = "zap",       black = "zap",    todo   = "gamepad",
}
local function getIcon(name)
    if not name then return _Icons["layout-dashboard"] end
    local id = _Icons[name:lower()]
    if id then return id end
    local low = name:lower()
    for kw, ico in pairs(_sectionIconMap) do
        if low:find(kw, 1, true) then return _Icons[ico] end
    end
    return _Icons["layout-dashboard"]
end

local function IconImg(parent, iconName, size, color, zidx)
    local img = Instance.new("ImageLabel")
    img.Size = UDim2.new(0, size or 18, 0, size or 18)
    img.BackgroundTransparency = 1
    img.Image = getIcon(iconName)
    img.ImageColor3 = color or T.TextMuted
    img.ZIndex = zidx or 14
    img.Parent = parent
    return img
end

local function New(class, props)
    local inst = Instance.new(class)
    if class == "TextLabel" then inst.TextTruncate = Enum.TextTruncate.AtEnd end
    for k, v in pairs(props) do
        if k ~= "Children" then
            pcall(function() inst[k] = v end)
        end
    end
    if props.Children then
        for _, child in ipairs(props.Children) do
            if child then pcall(function() child.Parent = inst end) end
        end
    end
    return inst
end

local function Corner(r)  return New("UICorner",  { CornerRadius = UDim.new(0, r or 8) }) end
local function Stroke(c, t) return New("UIStroke", { Color = c or T.Border, Thickness = t or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }) end
local function Pad(l, r, top, b)
    return New("UIPadding", {
        PaddingLeft   = UDim.new(0, l or 8),
        PaddingRight  = UDim.new(0, r ~= nil and r or (l or 8)),
        PaddingTop    = UDim.new(0, top ~= nil and top or (l or 8)),
        PaddingBottom = UDim.new(0, b ~= nil and b or (top ~= nil and top or (l or 8))),
    })
end
local function List(dir, spacing, halign, valign)
    return New("UIListLayout", {
        FillDirection       = dir or Enum.FillDirection.Vertical,
        HorizontalAlignment = halign or Enum.HorizontalAlignment.Left,
        VerticalAlignment   = valign or Enum.VerticalAlignment.Top,
        SortOrder           = Enum.SortOrder.LayoutOrder,
        Padding             = UDim.new(0, spacing or 0),
    })
end

local pointerClaims = setmetatable({}, { __mode = "k" })

local function IsVisible(object)
    while object do
        if object:IsA("GuiObject") and not object.Visible then return false end
        if object:IsA("ScreenGui") and not object.Enabled then return false end
        object = object.Parent
    end
    return true
end

local function ContainsPoint(object, position)
    local p, s = object.AbsolutePosition, object.AbsoluteSize
    return position.X >= p.X and position.X <= p.X + s.X
        and position.Y >= p.Y and position.Y <= p.Y + s.Y
end

local function HitTest(object, position)
    if not IsVisible(object) or not ContainsPoint(object, position) then return false end
    local ancestor = object.Parent
    while ancestor do
        if ancestor:IsA("GuiObject") and ancestor.ClipsDescendants and not ContainsPoint(ancestor, position) then return false end
        ancestor = ancestor.Parent
    end
    return true
end

local function RenderPath(object)
    local path = {}
    while object do
        if object:IsA("GuiObject") then
            local index = object.Parent and table.find(object.Parent:GetChildren(), object) or 0
            table.insert(path, 1, { object.ZIndex, index })
        end
        object = object.Parent
    end
    return path
end

local function IsAbove(first, second)
    local a, b = RenderPath(first), RenderPath(second)
    for i = 1, math.min(#a, #b) do
        if a[i][1] ~= b[i][1] then return a[i][1] > b[i][1] end
        if a[i][2] ~= b[i][2] then return a[i][2] > b[i][2] end
    end
    return #a > #b
end

local touchTargets = {}
local touchRouter
local function RegisterTouchTarget(handle, begin)
    touchTargets[handle] = begin
    if not touchRouter then
        touchRouter = UserInputService.TouchStarted:Connect(function(input)
            local target
            for candidate in pairs(touchTargets) do
                if HitTest(candidate, input.Position) and (not target or IsAbove(candidate, target)) then target = candidate end
            end
            if target then touchTargets[target](input) end
        end)
    end
    return function()
        touchTargets[handle] = nil
        if not next(touchTargets) and touchRouter then touchRouter:Disconnect(); touchRouter = nil end
    end
end

local function BindPointer(handle, callbacks)
    local owner, claimKey, lastPosition, stateConnection
    local connections = {}
    local disposed = false
    local binding = {}
    local function connect(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(connections, connection)
        return connection
    end
    local function finish(cancelled)
        if not owner then return end
        local input, position = owner, lastPosition
        pointerClaims[claimKey] = nil
        owner, claimKey = nil, nil
        if stateConnection then stateConnection:Disconnect(); stateConnection = nil end
        if callbacks.End then callbacks.End(input, position, cancelled) end
    end
    local function isOwner(input, moving)
        if not owner then return false end
        if owner.UserInputType == Enum.UserInputType.Touch then return input == owner end
        return input.UserInputType == (moving and Enum.UserInputType.MouseMovement or Enum.UserInputType.MouseButton1)
    end
    local function begin(input)
        local kind = input.UserInputType
        if disposed or owner or not IsVisible(handle) then return end
        if callbacks.TouchOnly and kind ~= Enum.UserInputType.Touch then return end
        if kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseButton1 then return end
        if input.UserInputState ~= Enum.UserInputState.Begin then return end
        local key = kind == Enum.UserInputType.Touch and input or Enum.UserInputType.MouseButton1
        if pointerClaims[key] then return end
        owner, claimKey, lastPosition = input, key, input.Position
        pointerClaims[key] = handle
        stateConnection = input:GetPropertyChangedSignal("UserInputState"):Connect(function()
            if input.UserInputState == Enum.UserInputState.Cancel then
                finish(true)
            elseif input.UserInputState == Enum.UserInputState.End then
                if kind == Enum.UserInputType.Touch then lastPosition = input.Position end
                finish(not IsVisible(handle))
            end
        end)
        if callbacks.Begin and callbacks.Begin(input) == false then finish(true) end
    end
    local unregisterTouch = RegisterTouchTarget(handle, begin)
    connect(handle.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then begin(input) end
    end)
    connect(UserInputService.InputChanged, function(input)
        if not isOwner(input, true) then return end
        if not IsVisible(handle) then finish(true); return end
        lastPosition = input.Position
        if callbacks.Move then callbacks.Move(input, lastPosition) end
    end)
    connect(UserInputService.InputEnded, function(input)
        if not isOwner(input, false) then return end
        if input.UserInputType == Enum.UserInputType.Touch then lastPosition = input.Position end
        finish(input.UserInputState == Enum.UserInputState.Cancel or not IsVisible(handle))
    end)
    connect(UserInputService.WindowFocusReleased, function() finish(true) end)
    local function dispose()
        if disposed then return end
        disposed = true
        binding.Disposed = true
        unregisterTouch()
        finish(true)
        for _, connection in ipairs(connections) do connection:Disconnect() end
        table.clear(connections)
    end
    connect(handle.Destroying, dispose)
    binding.Cancel = function() finish(true) end
    binding.Destroy = dispose
    return binding
end

local function ClampPosition(mover, x, y)
    local parentSize = mover.Parent.AbsoluteSize
    local size = Vector2.new(mover.Size.X.Scale * parentSize.X + mover.Size.X.Offset,
        mover.Size.Y.Scale * parentSize.Y + mover.Size.Y.Offset)
    local pad = UI_CONFIG.ScreenPadding
    local maxX = math.max(0, parentSize.X - size.X - pad)
    local maxY = math.max(0, parentSize.Y - size.Y - pad)
    return UDim2.fromOffset(math.clamp(x, math.min(pad, maxX), maxX), math.clamp(y, math.min(pad, maxY), maxY))
end

local function MakeDraggable(handle, mover, onTap, onMove)
    local startPointer, startPosition, moved
    handle.Active = true
    return BindPointer(handle, {
        Begin = function(input)
            if not handle:IsA("GuiButton") then
                for _, child in ipairs(handle:GetDescendants()) do
                    if child:IsA("GuiButton") and IsVisible(child) and ContainsPoint(child, input.Position) then return false end
                end
            end
            startPointer = input.Position
            startPosition = mover.AbsolutePosition - mover.Parent.AbsolutePosition
            moved = false
        end,
        Move = function(_, position)
            local delta = position - startPointer
            if delta.Magnitude >= UI_CONFIG.DragThreshold then moved = true end
            if moved then
                if onMove then onMove() end
                mover.Position = ClampPosition(mover, startPosition.X + delta.X, startPosition.Y + delta.Y)
            end
        end,
        End = function(_, position, cancelled)
            if not cancelled and startPointer and not moved and (position - startPointer).Magnitude < UI_CONFIG.DragThreshold
                and ContainsPoint(handle, position) and onTap then
                onTap()
            end
        end,
    })
end

local function BindSlider(handle, scroll, callbacks)
    local startPosition, startCanvas, mode, scrollEnabled
    local function restoreScroll()
        if scrollEnabled ~= nil then scroll.ScrollingEnabled = scrollEnabled; scrollEnabled = nil end
    end
    return BindPointer(handle, {
        Begin = function(input)
            startPosition, startCanvas = input.Position, scroll.CanvasPosition
            mode = input.UserInputType == Enum.UserInputType.Touch and "pending" or "slider"
            if mode == "slider" then callbacks.Set(input.Position) end
        end,
        Move = function(_, position)
            local delta = position - startPosition
            if mode == "pending" then
                local dx, dy = math.abs(delta.X), math.abs(delta.Y)
                if dy >= UI_CONFIG.SliderThreshold and dy >= dx then
                    mode = "scroll"
                elseif dx >= UI_CONFIG.SliderThreshold and dx > dy * 1.25 then
                    mode = "slider"
                    scrollEnabled = scroll.ScrollingEnabled
                    scroll.ScrollingEnabled = false
                    scroll.CanvasPosition = startCanvas
                end
            end
            if mode == "slider" then callbacks.Set(position) end
        end,
        End = function(_, position, cancelled)
            if not cancelled and mode == "pending" and (position - startPosition).Magnitude < UI_CONFIG.SliderThreshold
                and (scroll.CanvasPosition - startCanvas).Magnitude < 2 and ContainsPoint(handle, position) then
                callbacks.Set(position)
            end
            restoreScroll()
            if callbacks.End then callbacks.End() end
            mode = nil
        end,
    })
end


local function CreateGridPattern(parent, w, h)
    local gridContainer = New("Frame", {
        Name             = "GridPattern",
        Size             = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex           = 9,
        Parent           = parent,
    })
    New("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0,    0),
            NumberSequenceKeypoint.new(0.25, 0.1),
            NumberSequenceKeypoint.new(0.55, 0.6),
            NumberSequenceKeypoint.new(0.85, 0.92),
            NumberSequenceKeypoint.new(1,    1),
        }),
        Rotation = 135,
        Parent   = gridContainer,
    })

    local cellSize = 28
    local cols = math.ceil((w or 460) / cellSize) + 1
    local rows = math.ceil((h or 400) / cellSize) + 1

    for col = 0, cols do
        New("Frame", {
            Size             = UDim2.new(0, 1, 1, 0),
            Position         = UDim2.new(0, col * cellSize, 0, 0),
            BackgroundColor3 = T.GridDot,
            BackgroundTransparency = 0.55,
            BorderSizePixel  = 0,
            ZIndex           = 11,
            Parent           = gridContainer,
        })
    end
    for row = 0, rows do
        New("Frame", {
            Size             = UDim2.new(1, 0, 0, 1),
            Position         = UDim2.new(0, 0, 0, row * cellSize),
            BackgroundColor3 = T.GridDot,
            BackgroundTransparency = 0.55,
            BorderSizePixel  = 0,
            ZIndex           = 11,
            Parent           = gridContainer,
        })
    end

    for _ = 1, math.floor(cols * rows * 0.08) do
        local cx = math.random(0, cols) * cellSize
        local cy = math.random(0, rows) * cellSize
        local bright = New("Frame", {
            Size             = UDim2.new(0, 4, 0, 4),
            Position         = UDim2.new(0, cx - 2, 0, cy - 2),
            BackgroundColor3 = T.AccentLight,
            BackgroundTransparency = 0.3,
            BorderSizePixel  = 0,
            ZIndex           = 12,
            Parent           = gridContainer,
        })
        New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = bright })
        task.spawn(function()
            task.wait(math.random() * 4)
            while bright and bright.Parent do
                tw(bright, { BackgroundTransparency = 0.8 }, 1.8 + math.random(), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(1.8 + math.random())
                tw(bright, { BackgroundTransparency = 0.2 }, 1.8 + math.random(), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(1.8 + math.random())
            end
        end)
    end

    return gridContainer
end

local function CreateShimmerSweep(parent, height, zidx)
    local shimmer = New("Frame", {
        Name             = "Shimmer",
        Size             = UDim2.new(0.4, 0, 0, height or 2),
        Position         = UDim2.new(-0.4, 0, 1, -(height or 2)),
        BackgroundColor3 = T.AccentLight,
        BackgroundTransparency = 0.15,
        BorderSizePixel  = 0,
        ZIndex           = zidx or 22,
        Parent           = parent,
    })
    New("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.3, 0.2),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(0.7, 0.2),
            NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = shimmer,
    })

    task.spawn(function()
        while shimmer and shimmer.Parent do
            shimmer.Position = UDim2.new(-0.45, 0, 1, -(height or 2))
            tw(shimmer, { Position = UDim2.new(1.05, 0, 1, -(height or 2)) }, 2.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
            task.wait(5)
        end
    end)

    return shimmer
end

local function CreateGlowPulse(parent, zidx)
    local stroke = New("UIStroke", {
        Color         = T.Accent,
        Thickness     = 1.5,
        Transparency  = 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Parent        = parent,
    })
    local glowFrame = New("ImageLabel", {
        Name             = "BorderGlow",
        Size             = UDim2.new(1, 100, 1, 100),
        Position         = UDim2.new(0, -50, 0, -50),
        BackgroundTransparency = 1,
        Image            = "rbxassetid://5028857084",
        ImageColor3      = T.Accent,
        ImageTransparency = 0.82,
        ScaleType        = Enum.ScaleType.Slice,
        SliceCenter      = Rect.new(24, 24, 276, 276),
        ZIndex           = (zidx or 9),
        Parent           = parent,
    })
    task.spawn(function()
        while stroke and stroke.Parent do
            tw(stroke, { Transparency = 0.2, Thickness = 2, Color = T.AccentLight }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            tw(glowFrame, { ImageTransparency = 0.7 }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(2)
            tw(stroke, { Transparency = 0.6, Thickness = 1, Color = T.AccentDark }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            tw(glowFrame, { ImageTransparency = 0.9 }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(2)
        end
    end)
    return stroke, glowFrame
end

local function CreateFloatingParticles(parent, count, zidx)
    local container = New("Frame", {
        Name             = "Particles",
        Size             = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex           = zidx or 11,
        Parent           = parent,
    })
    for i = 1, (count or 8) do
        local sz = math.random(3, 7)
        local startX = math.random(5, 95) / 100
        local startY = math.random(20, 90) / 100
        local p = New("Frame", {
            Size             = UDim2.new(0, sz, 0, sz),
            Position         = UDim2.new(startX, 0, startY, 0),
            BackgroundColor3 = T.Accent,
            BackgroundTransparency = 0.35,
            BorderSizePixel  = 0,
            ZIndex           = zidx or 11,
            Parent           = container,
        })
        New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = p })
        task.spawn(function()
            task.wait(math.random() * 3)
            while p and p.Parent do
                local dur = 4 + math.random() * 4
                local dx  = (math.random() - 0.5) * 0.2
                local dy  = -math.random(15, 40) / 100
                local nx  = math.clamp(startX + dx, 0.02, 0.98)
                local ny  = math.clamp(startY + dy, 0.05, 0.95)
                tw(p, { Position = UDim2.new(nx, 0, ny, 0), BackgroundTransparency = 0.15, Size = UDim2.new(0, sz + 2, 0, sz + 2) }, dur / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(dur / 2)
                tw(p, { Position = UDim2.new(startX, 0, startY, 0), BackgroundTransparency = 0.6, Size = UDim2.new(0, sz, 0, sz) }, dur / 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                task.wait(dur / 2)
            end
        end)
    end
    return container
end

local function CreateAccentTopLine(parent, zidx)
    local line = New("Frame", {
        Name             = "AccentLine",
        Size             = UDim2.new(0.6, 0, 0, 3),
        Position         = UDim2.new(0.2, 0, 0, 0),
        BackgroundColor3 = T.Accent,
        BackgroundTransparency = 0,
        BorderSizePixel  = 0,
        ZIndex           = zidx or 25,
        Parent           = parent,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 2), Parent = line })
    New("UIGradient", {
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.15, 0),
            NumberSequenceKeypoint.new(0.85, 0),
            NumberSequenceKeypoint.new(1, 1),
        }),
        Parent = line,
    })
    task.spawn(function()
        while line and line.Parent do
            tw(line, { Size = UDim2.new(0.7, 0, 0, 3), Position = UDim2.new(0.15, 0, 0, 0), BackgroundTransparency = 0 }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(2)
            tw(line, { Size = UDim2.new(0.45, 0, 0, 3), Position = UDim2.new(0.275, 0, 0, 0), BackgroundTransparency = 0.15 }, 2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
            task.wait(2)
        end
    end)
    return line
end

local Screen = New("ScreenGui", {
    Name            = "SiltUI",
    ResetOnSpawn    = false,
    ZIndexBehavior  = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset  = true,
    DisplayOrder    = 999,
    Parent          = (pcall(function() return gethui() end) and gethui and gethui())
                      or game:GetService("CoreGui"),
})

pcall(function()
    Screen.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
    Screen.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
end)
local Root = New("Frame", {
    Name = "SiltCanvas",
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    Parent = Screen,
})

local function PopupBounds(anchor, width, height)
    local pad = UI_CONFIG.ScreenPadding
    local area = Root.AbsoluteSize
    width = math.min(width, math.max(1, area.X - pad * 2))
    height = math.min(height, math.max(1, area.Y - pad * 2))
    local position = anchor.AbsolutePosition - Root.AbsolutePosition
    local below = position.Y + anchor.AbsoluteSize.Y + 4
    local above = position.Y - height - 4
    local y = below
    if below + height > area.Y - pad and above >= pad then y = above end
    local maxX, maxY = math.max(0, area.X - width - pad), math.max(0, area.Y - height - pad)
    return UDim2.fromOffset(math.clamp(position.X, math.min(pad, maxX), maxX),
        math.clamp(y, math.min(pad, maxY), maxY)), Vector2.new(width, height)
end

local NotifContainer = New("Frame", {
    Name                = "Notifs",
    Size                = UDim2.new(0, 290, 1, -20),
    Position            = UDim2.new(1, -300, 0, 10),
    BackgroundTransparency = 1,
    ZIndex              = 500,
    Parent              = Root,
})
local function ResizeNotifications()
    local width = math.min(310, math.max(0, Root.AbsoluteSize.X - UI_CONFIG.ScreenPadding * 2))
    NotifContainer.Size = UDim2.new(0, width, 1, -UI_CONFIG.ScreenPadding * 2)
    NotifContainer.Position = UDim2.new(1, -width - UI_CONFIG.ScreenPadding, 0, UI_CONFIG.ScreenPadding)
end
local notificationResize = Root:GetPropertyChangedSignal("AbsoluteSize"):Connect(ResizeNotifications)
Root.Destroying:Connect(function() notificationResize:Disconnect() end)
ResizeNotifications()
local notifLayout = List(Enum.FillDirection.Vertical, 6)
notifLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
notifLayout.Parent = NotifContainer

local ICONS = {
    info            = "ℹ",
    ["alert-triangle"] = "⚠",
    ["log-in"]      = "⇢",
    trash           = "✕",
    flame           = "◈",
    crosshair       = "◎",
    check           = "✓",
    warning         = "⚠",
    star            = "★",
}

local function Notify(cfg)
    cfg = cfg or {}
    local dur    = cfg.Duration or 4
    local iconName = cfg.Icon or "info"
    local isErr  = cfg.Icon == "alert-triangle"
    local accCol = isErr and T.Warn or T.Accent

    local card = New("Frame", {
        Size                   = UDim2.new(1, 0, 0, 70),
        BackgroundColor3       = T.Card,
        BackgroundTransparency = 0,
        ClipsDescendants       = true,
        ZIndex                 = 501,
        Parent                 = NotifContainer,
        Children               = { Corner(2), Stroke(T.Border, 1) }
    })
    local notifGrad = New("Frame", {
        Size                   = UDim2.new(1, 0, 1, 0),
        BackgroundColor3       = accCol,
        BackgroundTransparency = 0.92,
        BorderSizePixel        = 0,
        ZIndex                 = 501,
        Parent                 = card,
        Children               = { Corner(2) }
    })
    New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,   Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(1,   Color3.new(0, 0, 0)),
        }),
        Rotation = 0,
        Parent = notifGrad,
    })
    New("Frame", {
        Size             = UDim2.new(0, 3, 1, 0),
        BackgroundColor3 = accCol,
        BorderSizePixel  = 0,
        ZIndex           = 502,
        Parent           = card,
        Children         = { Corner(2) }
    })
    local pBar = New("Frame", {
        Size             = UDim2.new(1, 0, 0, 2),
        Position         = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = accCol,
        BorderSizePixel  = 0,
        ZIndex           = 502,
        Parent           = card,
        Children         = { Corner(1) }
    })
    New("ImageLabel", {
        Size                 = UDim2.new(0, 18, 0, 18),
        Position             = UDim2.new(0, 14, 0.5, -9),
        BackgroundTransparency = 1,
        Image                = getIcon(iconName),
        ImageColor3          = accCol,
        ZIndex               = 503,
        Parent               = card,
    })
    New("TextLabel", {
        Size                 = UDim2.new(1, -56, 0, 22),
        Position             = UDim2.new(0, 46, 0, 13),
        BackgroundTransparency = 1,
        Text                 = cfg.Title or "",
        TextColor3           = T.Text,
        TextSize             = 13,
        Font                 = Enum.Font.GothamBold,
        TextXAlignment       = Enum.TextXAlignment.Left,
        ZIndex               = 503,
        Parent               = card,
    })
    New("TextLabel", {
        Size                 = UDim2.new(1, -56, 0, 26),
        Position             = UDim2.new(0, 46, 0, 35),
        BackgroundTransparency = 1,
        Text                 = cfg.Desc or "",
        TextColor3           = T.TextMuted,
        TextSize             = 11,
        Font                 = Enum.Font.Gotham,
        TextXAlignment       = Enum.TextXAlignment.Left,
        TextWrapped          = true,
        ZIndex               = 503,
        Parent               = card,
    })

    card.Size = UDim2.new(1, 0, 0, 0)
    card.BackgroundTransparency = 1
    twSpring(card, { Size = UDim2.new(1, 0, 0, 70), BackgroundTransparency = 0 }, 0.3)

    tw(pBar, { Size = UDim2.new(0, 0, 0, 2) }, dur, Enum.EasingStyle.Linear)

    task.delay(dur, function()
        tw(card, { Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1 }, 0.22)
        task.delay(0.25, function() pcall(function() card:Destroy() end) end)
    end)
end

SiltUI.Notify = Notify

function SiltUI:CreateWindow(cfg)
    cfg = cfg or {}
    local title   = cfg.Title  or "SiltUI"
    local isMobi  = UserInputService.TouchEnabled
    local connections, gestures, floating, dismissers = {}, {}, {}, {}
    local destroyed = false
    local OpenBtn, openLabel
    local function Connect(signal, callback)
        for i = #connections, 1, -1 do
            if not connections[i].Connected then table.remove(connections, i) end
        end
        local connection = signal:Connect(callback)
        table.insert(connections, connection)
        return connection
    end
    local function TrackGesture(gesture)
        for i = #gestures, 1, -1 do
            if gestures[i].Disposed then table.remove(gestures, i) end
        end
        table.insert(gestures, gesture)
        return gesture
    end
    local function Activate(button, callback)
        local origin, moved, scrolling
        TrackGesture(BindPointer(button, {
            Begin = function(input)
                origin, moved, scrolling = input.Position, false, {}
                local ancestor = button.Parent
                while ancestor do
                    if ancestor:IsA("ScrollingFrame") then scrolling[ancestor] = ancestor.CanvasPosition end
                    ancestor = ancestor.Parent
                end
            end,
            Move = function(_, position)
                if (position - origin).Magnitude >= UI_CONFIG.DragThreshold then moved = true end
            end,
            End = function(_, position, cancelled)
                if cancelled or moved or (position - origin).Magnitude >= UI_CONFIG.DragThreshold or not HitTest(button, position) then return end
                for scroll, start in pairs(scrolling) do
                    if (scroll.CanvasPosition - start).Magnitude >= 2 then return end
                end
                callback()
            end,
        }))
        local activationConnection = Connect(button.Activated, function(input)
            if input and input.UserInputType ~= Enum.UserInputType.Touch and input.UserInputType ~= Enum.UserInputType.MouseButton1 then callback() end
        end)
        button.Destroying:Connect(function() activationConnection:Disconnect() end)
    end
    local function DismissPopups()
        for _, dismiss in ipairs(dismissers) do dismiss() end
    end
    local function CancelGestures()
        for _, gesture in ipairs(gestures) do gesture.Cancel() end
    end

    local bounds = Root.AbsoluteSize
    local laidOut = bounds.X > 0 and bounds.Y > 0
    local W = math.min(UI_CONFIG.WindowWidth, math.max(1, bounds.X - UI_CONFIG.ScreenPadding * 2))
    local H = math.min(isMobi and UI_CONFIG.TouchHeight or UI_CONFIG.DesktopHeight,
        math.max(1, bounds.Y - UI_CONFIG.ScreenPadding * 2))
    local winX = UDim2.fromOffset(math.max(0, (bounds.X - W) / 2), math.max(0, (bounds.Y - H) / 2))

    local Win = New("Frame", {
        Name             = "SiltWindow",
        Size             = UDim2.new(0, W, 0, H),
        Position         = winX,
        BackgroundColor3 = T.Bg,
        BorderSizePixel  = 0,
        ClipsDescendants = true,
        ZIndex           = 10,
        Parent           = Root,
        Active           = true,
        Children         = { Corner(8), Stroke(T.BorderLight, 1) }
    })

    TrackGesture(BindPointer(Win, { TouchOnly = true }))
    local TopH = isMobi and 44 or 38
    local Topbar = New("Frame", {
        Name             = "Topbar",
        Size             = UDim2.new(1, 0, 0, TopH),
        BackgroundColor3 = T.Bg,
        BorderSizePixel  = 0,
        ZIndex           = 20,
        Parent           = Win,
    })
    New("Frame", {
        Size             = UDim2.new(1, 0, 0, 1),
        Position         = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
        ZIndex           = 21,
        Parent           = Topbar,
    })
    TrackGesture(MakeDraggable(Topbar, Win, nil, DismissPopups))

    New("Frame", {
        Size = UDim2.new(0, 24, 0, 2),
        Position = UDim2.new(0, 14, 1, -2),
        BackgroundColor3 = T.Accent,
        BorderSizePixel = 0,
        ZIndex = 22,
        Parent = Topbar,
    })

    local titleLabel = New("TextLabel", {
        Size                 = UDim2.new(1, -62, 1, 0),
        Position             = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1,
        Text                 = title,
        TextColor3           = T.Text,
        TextSize             = 13,
        TextTruncate         = Enum.TextTruncate.AtEnd,
        Font                 = Enum.Font.GothamBold,
        TextXAlignment       = Enum.TextXAlignment.Left,
        ZIndex               = 22,
        Parent               = Topbar,
    })

    local minimize = New("TextButton", {
        Size = UDim2.fromOffset(40, TopH),
        Position = UDim2.new(1, -40, 0, 0),
        BackgroundTransparency = 1,
        Text = "−",
        TextColor3 = T.TextMuted,
        TextSize = 22,
        Font = Enum.Font.GothamMedium,
        AutoButtonColor = false,
        ZIndex = 24,
        Parent = Topbar,
    })
    local minimized = false
    local Body
    local function ToggleWindow()
        if destroyed then return end
        Win.Visible = not Win.Visible
        if Win.Visible then
            Win.BackgroundTransparency = 1
            tw(Win, { BackgroundTransparency = 0 }, 0.18)
        end
    end
    Activate(minimize, function()
        minimized = not minimized
        Body.Visible = not minimized
        minimize.Text = minimized and "+" or "−"
        Win.Size = UDim2.fromOffset(W, minimized and TopH or H)
        Win.Position = ClampPosition(Win, Win.Position.X.Offset, Win.Position.Y.Offset)
        CancelGestures()
        DismissPopups()
    end)

    local SideW = 92
    Body = New("Frame", {
        Size                 = UDim2.new(1, 0, 1, -TopH),
        Position             = UDim2.new(0, 0, 0, TopH),
        BackgroundTransparency = 1,
        ClipsDescendants     = true,
        ZIndex               = 10,
        Parent               = Win,
    })

    local SidebarWrap = New("Frame", {
        Name                 = "Sidebar",
        Size                 = UDim2.new(0, SideW, 1, 0),
        BackgroundColor3     = T.Sidebar,
        BorderSizePixel      = 0,
        ClipsDescendants     = true,
        ZIndex               = 14,
        Parent               = Body,
    })
    local sideBorder = New("Frame", {
        Size             = UDim2.new(0, 1, 1, 0),
        Position         = UDim2.new(1, 0, 0, 0),
        BackgroundColor3 = T.Border,
        BackgroundTransparency = 0.5,
        BorderSizePixel  = 0,
        ZIndex           = 16,
        Parent           = SidebarWrap,
    })
    local Sidebar = New("ScrollingFrame", {
        Name                   = "Sections",
        Size                   = UDim2.new(1, -1, 1, -52),
        BackgroundTransparency = 1,
        ScrollBarThickness     = 0,
        CanvasSize             = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize    = Enum.AutomaticSize.Y,
        ScrollingDirection     = Enum.ScrollingDirection.Y,
        ZIndex                 = 15,
        Parent                 = SidebarWrap,
    })

    -- Avatar + username at bottom of sidebar
    local userFrame = New("Frame", {
        Size             = UDim2.new(1, -1, 0, 48),
        Position         = UDim2.new(0, 0, 1, -48),
        BackgroundColor3 = T.Sidebar,
        BorderSizePixel  = 0,
        ZIndex           = 15,
        Parent           = SidebarWrap,
    })
    New("Frame", {
        Size             = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = T.Border,
        BackgroundTransparency = 0.5,
        BorderSizePixel  = 0,
        ZIndex           = 16,
        Parent           = userFrame,
    })
    local avatarImg = New("ImageLabel", {
        Size                 = UDim2.new(0, 28, 0, 28),
        Position             = UDim2.new(0, 8, 0.5, -14),
        BackgroundColor3     = T.Card,
        BackgroundTransparency = 0,
        Image                = "",
        ZIndex               = 16,
        Parent               = userFrame,
        Children             = { Corner(2) }
    })
    New("TextLabel", {
        Size                 = UDim2.new(1, -46, 0, 14),
        Position             = UDim2.new(0, 42, 0.5, -7),
        BackgroundTransparency = 1,
        Text                 = LocalPlayer.Name,
        TextColor3           = T.Text,
        TextSize             = 11,
        Font                 = Enum.Font.GothamBold,
        TextXAlignment       = Enum.TextXAlignment.Left,
        TextTruncate         = Enum.TextTruncate.AtEnd,
        ZIndex               = 16,
        Parent               = userFrame,
    })
    -- load avatar thumbnail async
    task.spawn(function()
        local ok, result = pcall(function()
            return game:GetService("Players"):GetUserThumbnailAsync(
                LocalPlayer.UserId,
                Enum.ThumbnailType.HeadShot,
                Enum.ThumbnailSize.Size48x48
            )
        end)
        if ok and result then
            avatarImg.Image = result
        end
    end)
    New("UIListLayout", {
        FillDirection       = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment   = Enum.VerticalAlignment.Top,
        SortOrder           = Enum.SortOrder.LayoutOrder,
        Padding             = UDim.new(0, 0),
        Parent              = Sidebar,
    })
    New("UIPadding", {
        PaddingTop    = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 8),
        PaddingLeft   = UDim.new(0, 0),
        PaddingRight  = UDim.new(0, 0),
        Parent        = Sidebar,
    })

    local ContentPane = New("Frame", {
        Size                 = UDim2.new(1, -SideW - 1, 1, 0),
        Position             = UDim2.new(0, SideW + 1, 0, 0),
        BackgroundTransparency = 1,
        ClipsDescendants     = true,
        ZIndex               = 14,
        Parent               = Body,
    })

    local TabH = isMobi and 44 or 34
    local TabStrip = New("Frame", {
        Size             = UDim2.new(1, 0, 0, TabH),
        BackgroundColor3 = T.Bg,
        BorderSizePixel  = 0,
        ClipsDescendants = true,
        ZIndex           = 16,
        Parent           = ContentPane,
    })
    New("Frame", {
        Size             = UDim2.new(1, 0, 0, 1),
        Position         = UDim2.new(0, 0, 1, -1),
        BackgroundColor3 = T.Border,
        BorderSizePixel  = 0,
        ZIndex           = 17,
        Parent           = TabStrip,
    })
    local TabStripScroll = New("ScrollingFrame", {
        Name                = "Tabs",
        Size                = UDim2.new(1, -16, 1, 0),
        Position            = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        ScrollBarThickness  = 0,
        CanvasSize          = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.X,
        ScrollingDirection  = Enum.ScrollingDirection.X,
        ZIndex              = 17,
        Parent              = TabStrip,
    })
    List(Enum.FillDirection.Horizontal, 4, Enum.HorizontalAlignment.Left, Enum.VerticalAlignment.Center).Parent = TabStripScroll
    Pad(0, 0, isMobi and 0 or 4, isMobi and 0 or 4).Parent = TabStripScroll

    local TabScroll = New("ScrollingFrame", {
        Name                = "Content",
        Size                = UDim2.new(1, -12, 1, -TabH),
        Position            = UDim2.new(0, 6, 0, TabH),
        BackgroundTransparency = 1,
        ScrollBarThickness  = isMobi and 3 or 2,
        ScrollBarImageColor3 = T.Accent,
        ScrollBarImageTransparency = 0.4,
        CanvasSize          = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollingDirection  = Enum.ScrollingDirection.Y,
        ZIndex              = 15,
        Parent              = ContentPane,
    })
    Pad(4, 8, 8, 16).Parent = TabScroll

    Connect(Win:GetPropertyChangedSignal("Visible"), function()
        if not Win.Visible then CancelGestures(); DismissPopups() end
    end)
    local function ResizeWindow()
        if destroyed or Root.AbsoluteSize.X < 1 or Root.AbsoluteSize.Y < 1 then return end
        CancelGestures()
        DismissPopups()
        local area = Root.AbsoluteSize
        local previous = Win.AbsolutePosition - Root.AbsolutePosition
        W = math.min(UI_CONFIG.WindowWidth, math.max(1, area.X - UI_CONFIG.ScreenPadding * 2))
        H = math.min(isMobi and UI_CONFIG.TouchHeight or UI_CONFIG.DesktopHeight,
            math.max(1, area.Y - UI_CONFIG.ScreenPadding * 2))
        if not laidOut then previous = Vector2.new((area.X - W) / 2, (area.Y - H) / 2) end
        laidOut = true
        Win.Size = UDim2.fromOffset(W, minimized and TopH or H)
        Win.Position = ClampPosition(Win, previous.X, previous.Y)
        SideW = math.clamp(math.floor(W * 0.22), 76, 104)
        SidebarWrap.Size = UDim2.new(0, SideW, 1, 0)
        ContentPane.Size = UDim2.new(1, -SideW - 1, 1, 0)
        ContentPane.Position = UDim2.fromOffset(SideW + 1, 0)
        if OpenBtn then
            local position = OpenBtn.AbsolutePosition - Root.AbsolutePosition
            local size = math.clamp(math.floor(math.min(area.X, area.Y) * 0.09), 52, 72)
            OpenBtn.Size = UDim2.fromOffset(size, size)
            openLabel.TextSize = math.clamp(math.floor(size * 0.22), 12, 16)
            OpenBtn.Position = ClampPosition(OpenBtn, position.X, position.Y)
        end
    end
    Connect(Root:GetPropertyChangedSignal("AbsoluteSize"), ResizeWindow)

    local WindowObj      = {}
    local _sections      = {}
    local _allTabs       = {}
    local _flagElems     = {}
    local _tabBtns       = {}
    local _activeSec     = nil
    local _activeTab     = nil

    local function ActivateTab(tab)
        if _activeTab == tab then return end
        CancelGestures()
        DismissPopups()
        _activeTab = tab

        for _, t in ipairs(_allTabs) do
            if t._frame then t._frame.Visible = (t == tab) end
        end
        for _, rec in ipairs(_tabBtns) do
            if rec.tab == tab then
                tw(rec.lb, { TextColor3 = T.Text }, 0.15)
                if rec.glow then tw(rec.glow, { BackgroundTransparency = 0 }, 0.15) end
            else
                tw(rec.lb, { TextColor3 = T.TextMuted }, 0.15)
                if rec.glow then tw(rec.glow, { BackgroundTransparency = 1 }, 0.15) end
            end
        end
        TabScroll.CanvasPosition = Vector2.zero
    end

    local function ActivateSection(sec)
        if _activeSec == sec then return end
        CancelGestures()
        DismissPopups()
        _activeSec = sec

        for _, s in ipairs(_sections) do
            if s._btnBg then
                if s == sec then
                    tw(s._btnBg, { BackgroundColor3 = T.Sidebar, BackgroundTransparency = 0 }, 0.18)
                    if s._textLb then tw(s._textLb, { TextColor3 = T.AccentLight }, 0.18) end
                    if s._indicator then tw(s._indicator, { BackgroundTransparency = 0 }, 0.22) end
                else
                    tw(s._btnBg, { BackgroundColor3 = T.Sidebar, BackgroundTransparency = 0 }, 0.18)
                    if s._textLb then tw(s._textLb, { TextColor3 = T.TextMuted }, 0.18) end
                    if s._indicator then tw(s._indicator, { BackgroundTransparency = 1 }, 0.18) end
                end
            end
        end

        for _, child in ipairs(TabStripScroll:GetChildren()) do
            if not child:IsA("UIListLayout") and not child:IsA("UIPadding") then
                child:Destroy()
            end
        end
        _tabBtns = {}

        for i, tab in ipairs(sec._tabs) do
            local first = (i == 1)
            local bg = New("Frame", {
                Size                 = UDim2.new(0, 0, 1, 0),
                AutomaticSize        = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                BorderSizePixel      = 0,
                ZIndex               = 16,
                Parent               = TabStripScroll,
            })
            local lb = New("TextLabel", {
                Size                 = UDim2.new(0, 0, 1, 0),
                AutomaticSize        = Enum.AutomaticSize.X,
                BackgroundTransparency = 1,
                Text                 = tab._title,
                TextColor3           = first and T.Text or T.TextMuted,
                TextSize             = 11,
                Font                 = Enum.Font.GothamBold,
                ZIndex               = 17,
                Parent               = bg,
            })
            Pad(10, 10, 0, 0).Parent = lb

            local tabGlow = New("Frame", {
                Size             = UDim2.new(1, 0, 0, 2),
                Position         = UDim2.new(0, 0, 1, -2),
                BackgroundColor3 = T.Accent,
                BackgroundTransparency = first and 0 or 1,
                BorderSizePixel  = 0,
                ZIndex           = 17,
                Parent           = bg,
            })

            table.insert(_tabBtns, { tab = tab, bg = bg, lb = lb, glow = tabGlow })

            local hitbox = New("TextButton", {
                Size                 = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1,
                Text                 = "",
                ZIndex               = 18,
                Parent               = bg,
            })
            Activate(hitbox, function() ActivateTab(tab) end)
        end

        if #sec._tabs > 0 then ActivateTab(sec._tabs[1]) end
    end

    function WindowObj:Section(sCfg)
        sCfg = sCfg or {}
        local secTitle = sCfg.Title or "Section"
        local secIcon  = sCfg.Icon  or secTitle

        local sec   = { _title = secTitle, _tabs = {} }

        local btnBg = New("Frame", {
                Size                 = UDim2.new(1, 0, 0, isMobi and UI_CONFIG.TouchRowHeight or 32),
            BackgroundTransparency = 1,
            BorderSizePixel      = 0,
            ZIndex               = 13,
            Parent               = Sidebar,
        })
        local indicatorBar = New("Frame", {
            Size             = UDim2.new(0, 2, 1, 0),
            Position         = UDim2.new(0, 0, 0, 0),
            BackgroundColor3 = T.Accent,
            BackgroundTransparency = 1,
            BorderSizePixel  = 0,
            ZIndex           = 14,
            Parent           = btnBg,
        })
        local iconImg = New("Frame", {
            Size                 = UDim2.new(0, 0, 0, 0),
            BackgroundTransparency = 1,
            ZIndex               = 14,
            Parent               = btnBg,
        })
        New("TextLabel", {
            Size                 = UDim2.new(1, -16, 1, 0),
            Position             = UDim2.new(0, 12, 0, 0),
            BackgroundTransparency = 1,
            Text                 = secTitle:upper(),
            TextColor3           = T.TextMuted,
            TextSize             = 10,
            Font                 = Enum.Font.GothamMedium,
            TextXAlignment       = Enum.TextXAlignment.Left,
            TextTruncate         = Enum.TextTruncate.AtEnd,
            ZIndex               = 14,
            Parent               = btnBg,
        })
        local sectionHit = New("TextButton", {
            Size                 = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text                 = "",
            ZIndex               = 15,
            Parent               = btnBg,
        })
        Activate(sectionHit, function()
            ActivateSection(sec)
        end)

        sec._btnBg  = btnBg
        sec._btnLb  = iconImg
        sec._iconImg = iconImg
        sec._textLb  = btnBg:FindFirstChildOfClass("TextLabel")
        sec._indicator = indicatorBar
        table.insert(_sections, sec)

        if #_sections == 1 then
            task.defer(function() ActivateSection(sec) end)
        end

        function sec:Tab(tCfg)
            tCfg = tCfg or {}
            local tabTitle = tCfg.Title or "Tab"

            local tab = { _title = tabTitle }

            local tabFrame = New("Frame", {
                Name                 = "Tab_" .. tabTitle,
                Size                 = UDim2.new(1, 0, 0, 0),
                AutomaticSize        = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                Visible              = false,
                ZIndex               = 13,
                Parent               = TabScroll,
            })
            List(Enum.FillDirection.Vertical, isMobi and 6 or 4).Parent = tabFrame

            tab._frame = tabFrame
            table.insert(sec._tabs, tab)
            table.insert(_allTabs, tab)


            local function RegFlag(flag, elem)
                if flag and flag ~= "" then _flagElems[flag] = elem end
            end

            local function BaseCard(h, parent)
                local card = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, isMobi and math.max(h or 38, UI_CONFIG.TouchRowHeight) or (h or 38)),
                    BackgroundColor3 = T.Card,
                    BackgroundTransparency = 0.3,
                    BorderSizePixel  = 0,
                    ZIndex           = 14,
                    Parent           = parent or tabFrame,
                    Children         = { Corner(4) },
                })
                return card
            end

            function tab:Section(hCfg)
                hCfg = hCfg or {}
                local wrap = New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, 22),
                    BackgroundTransparency = 1,
                    ZIndex               = 14,
                    Parent               = tabFrame,
                })
                New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 0, 14),
                    Position             = UDim2.new(0, 0, 0, 4),
                    BackgroundTransparency = 1,
                    Text                 = (hCfg.Title or ""):upper(),
                    TextColor3           = T.Accent,
                    TextSize             = 9,
                    Font                 = Enum.Font.GothamBold,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    LetterSpacing        = 1,
                    ZIndex               = 15,
                    Parent               = wrap,
                })
                New("Frame", {
                    Size             = UDim2.new(1, 0, 0, 1),
                    Position         = UDim2.new(0, 0, 1, -1),
                    BackgroundColor3 = T.Border,
                    BackgroundTransparency = 0.5,
                    BorderSizePixel  = 0,
                    ZIndex           = 15,
                    Parent           = wrap,
                })
            end

            function tab:Space()
                New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, 3),
                    BackgroundTransparency = 1,
                    ZIndex               = 14,
                    Parent               = tabFrame,
                })
            end

            function tab:Toggle(cfg2)
                cfg2 = cfg2 or {}
                local val     = cfg2.Value ~= nil and cfg2.Value or false
                local cb      = cfg2.Callback
                local hasDesc = cfg2.Desc and cfg2.Desc ~= ""
                local cardH   = hasDesc and (isMobi and 68 or 52) or 36

                local card = BaseCard(cardH)
                Pad(14, 14, 0, 0).Parent = card

                local txtWrap = New("Frame", {
                    Size                 = UDim2.new(1, -56, 1, 0),
                    BackgroundTransparency = 1,
                    ZIndex               = 15,
                    Parent               = card,
                })
                New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 0, 16),
                    Position             = UDim2.new(0, 0, 0.5, hasDesc and -22 or -8),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.Text,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 15,
                    Parent               = txtWrap,
                })
                if hasDesc then
                    New("TextLabel", {
                        Size                 = UDim2.new(1, 0, 0, 28),
                        Position             = UDim2.new(0, 0, 0.5, -2),
                        BackgroundTransparency = 1,
                        Text                 = cfg2.Desc,
                        TextColor3           = T.TextMuted,
                        TextSize             = 11,
                        Font                 = Enum.Font.Gotham,
                        TextXAlignment       = Enum.TextXAlignment.Left,
                        TextWrapped          = true,
                        ZIndex               = 15,
                        Parent               = txtWrap,
                    })
                end

                local pill = New("Frame", {
                    Size             = UDim2.new(0, 16, 0, 16),
                    Position         = UDim2.new(1, -16, 0.5, -8),
                    BackgroundColor3 = val and T.ToggleOn or T.ToggleOff,
                    BorderSizePixel  = 0,
                    ZIndex           = 15,
                    Parent           = card,
                    Children         = { Corner(2), Stroke(val and T.Accent or T.Border, 1) }
                })
                local pillGlow = New("Frame", {
                    Size             = UDim2.new(0, 16, 0, 16),
                    Position         = UDim2.new(1, -16, 0.5, -8),
                    BackgroundTransparency = 1,
                    BorderSizePixel  = 0,
                    ZIndex           = 14,
                    Parent           = card,
                })
                local knob = New("Frame", {
                    Size             = UDim2.new(0, 8, 0, 8),
                    Position         = UDim2.new(0.5, -4, 0.5, -4),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BackgroundTransparency = val and 0 or 1,
                    BorderSizePixel  = 0,
                    ZIndex           = 16,
                    Parent           = pill,
                    Children         = { Corner(1) }
                })

                local elem = { _val = val }
                local function apply(v, fromConfig)
                    elem._val = v
                    tw(pill, { BackgroundColor3 = v and T.ToggleOn or T.ToggleOff }, 0.15)
                    tw(knob, { BackgroundTransparency = v and 0 or 1 }, 0.15)
                    local s = pill:FindFirstChildOfClass("UIStroke")
                    if s then tw(s, { Color = v and T.Accent or T.Border }, 0.15) end
                    if cb then pcall(cb, v) end
                end

                function elem:Set(v) apply(v ~= nil and v or false, true) end

                local hit = New("TextButton", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 17,
                    Parent               = card,
                })
                Activate(hit, function() apply(not elem._val, false) end)
                hit.MouseEnter:Connect(function() tw(card, { BackgroundTransparency = 0.1 }, 0.15) end)
                hit.MouseLeave:Connect(function() tw(card, { BackgroundTransparency = 0.3 }, 0.15) end)

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Slider(cfg2)
                cfg2 = cfg2 or {}
                local vCfg   = cfg2.Value or {}
                local mn     = vCfg.Min     or 0
                local mx     = vCfg.Max     or 100
                if mx < mn then mn, mx = mx, mn end
                local range  = mx - mn
                local step   = math.abs(cfg2.Step or 1)
                if step == 0 then step = 1 end
                local cb     = cfg2.Callback
                local cur

                local function snap(v)
                    return math.clamp(math.floor((v - mn) / step + 0.5) * step + mn, mn, mx)
                end
                cur = snap(math.clamp(vCfg.Default or mn, mn, mx))

                local card = BaseCard(isMobi and 72 or 58)
                card.Name = "Slider_" .. (cfg2.Title or "")
                Pad(14, 14, 8, isMobi and 18 or 12).Parent = card

                local titleRow = New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, 18),
                    BackgroundTransparency = 1,
                    ZIndex               = 15,
                    Parent               = card,
                })
                New("TextLabel", {
                    Size                 = UDim2.new(1, -55, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.Text,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 15,
                    Parent               = titleRow,
                })
                local valLbl = New("TextLabel", {
                    Size                 = UDim2.new(0, 55, 1, 0),
                    Position             = UDim2.new(1, -55, 0, 0),
                    BackgroundTransparency = 1,
                    Text                 = tostring(cur),
                    TextColor3           = T.AccentLight,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Right,
                    ZIndex               = 15,
                    Parent               = titleRow,
                })

                local track = New("Frame", {
                    Name             = "Track",
                    Size             = UDim2.new(1, 0, 0, isMobi and 4 or 3),
                    Position         = UDim2.new(0, 0, 1, -4),
                    BackgroundColor3 = T.SliderTrack,
                    BorderSizePixel  = 0,
                    ZIndex           = 15,
                    Parent           = card,
                    Children         = { Corner(3) }
                })
                local pct0 = range > 0 and (cur - mn) / range or 0
                local thumbSize = isMobi and 14 or 10
                local thumbHalf = thumbSize / 2
                local fill = New("Frame", {
                    Size             = UDim2.new(pct0, 0, 1, 0),
                    BackgroundColor3 = T.SliderFill,
                    BorderSizePixel  = 0,
                    ZIndex           = 16,
                    Parent           = track,
                    Children         = { Corner(3) }
                })
                local thumb = New("Frame", {
                    Size             = UDim2.fromOffset(thumbSize, thumbSize),
                    Position         = UDim2.new(pct0, -thumbHalf, 0.5, -thumbHalf),
                    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    BorderSizePixel  = 0,
                    ZIndex           = 17,
                    Parent           = track,
                    Children         = { Corner(5) }
                })
                local thumbGlow = New("Frame", {
                    Size             = UDim2.fromOffset(thumbSize, thumbSize),
                    Position         = UDim2.new(pct0, -thumbHalf, 0.5, -thumbHalf),
                    BackgroundTransparency = 1,
                    BorderSizePixel  = 0,
                    ZIndex           = 16,
                    Parent           = track,
                })

                local elem = { _val = cur }
                local function setVal(v, fromCfg)
                    v = snap(math.clamp(v, mn, mx))
                    if v == cur and not fromCfg then return end
                    elem._val = v
                    cur = v
                    local p = range > 0 and (v - mn) / range or 0
                    tw(fill,  { Size     = UDim2.new(p, 0, 1, 0)       }, 0.07)
                    tw(thumb, { Position = UDim2.new(p, -thumbHalf, 0.5, -thumbHalf) }, 0.07)
                    tw(thumbGlow, { Position = UDim2.new(p, -thumbHalf, 0.5, -thumbHalf) }, 0.07)
                    valLbl.Text = string.format("%.6g", v)
                    if cb then pcall(cb, v) end
                end
                function elem:Set(v) setVal(tonumber(v) or cur, true) end

                local function posToVal(inputPos)
                    local rx = math.clamp((inputPos.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
                    return mn + rx * (mx - mn)
                end
                local hitbox = New("TextButton", {
                    Name                 = "SliderInput",
                    Size                 = UDim2.new(1, 8, 0, isMobi and 36 or 24),
                    Position             = UDim2.new(0, -4, 0.5, isMobi and -18 or -12),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 18,
                    Parent               = track,
                })
                TrackGesture(BindSlider(hitbox, TabScroll, {
                    Set = function(position) setVal(posToVal(position)) end,
                }))

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Button(cfg2)
                cfg2 = cfg2 or {}
                local cb    = cfg2.Callback
                local color = cfg2.Color or T.Accent

                local card = BaseCard(32)

                local inner = New("Frame", {
                    Size                 = UDim2.new(1, 0, 1, -4),
                    Position             = UDim2.new(0, 0, 0, 2),
                    BackgroundColor3     = color,
                    BackgroundTransparency = 0.7,
                    BorderSizePixel      = 0,
                    ZIndex               = 15,
                    Parent               = card,
                    Children             = { Corner(2) }
                })
                New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "Button",
                    TextColor3           = T.Text,
                    TextSize             = 13,
                    Font                 = Enum.Font.GothamBold,
                    TextXAlignment       = cfg2.Justify == "Center" and Enum.TextXAlignment.Center or Enum.TextXAlignment.Center,
                    ZIndex               = 16,
                    Parent               = inner,
                })
                local hit = New("TextButton", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 17,
                    Parent               = inner,
                })
                Activate(hit, function()
                    tw(inner, { BackgroundTransparency = 0.5 }, 0.07)
                    task.delay(0.14, function() tw(inner, { BackgroundTransparency = 0.15 }, 0.15) end)
                    if cb then pcall(cb) end
                end)
                hit.MouseEnter:Connect(function() tw(inner, { BackgroundTransparency = 0    }, 0.12) end)
                hit.MouseLeave:Connect(function() tw(inner, { BackgroundTransparency = 0.15 }, 0.12) end)

                return {}
            end

            function tab:Dropdown(cfg2)
                cfg2 = cfg2 or {}
                local vals  = cfg2.Values or {}
                local cur   = cfg2.Value or (vals[1] or "")
                local cb    = cfg2.Callback
                local open  = false

                local rowHeight = isMobi and UI_CONFIG.TouchDropdownRowHeight or 30
                local card = New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, isMobi and 64 or 52),
                    BackgroundColor3     = T.Card,
                    BackgroundTransparency = 0.3,
                    Children             = { Corner(4) },
                    BorderSizePixel      = 0,
                    ClipsDescendants     = false,
                    ZIndex               = 20,
                    Parent               = tabFrame,
                })
                Pad(14, 14, 6, 6).Parent = card

                New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.TextMuted,
                    TextSize             = 11,
                    Font                 = Enum.Font.Gotham,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 21,
                    Parent               = card,
                })
                local selRow = New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, 22),
                    Position             = UDim2.new(0, 0, 1, -22),
                    BackgroundTransparency = 1,
                    ZIndex               = 21,
                    Parent               = card,
                })
                local selLbl = New("TextLabel", {
                    Size                 = UDim2.new(1, -22, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cur,
                    TextColor3           = T.AccentLight,
                    TextSize             = 13,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 21,
                    Parent               = selRow,
                })
                local chevron = New("TextLabel", {
                    Size                 = UDim2.new(0, 22, 1, 0),
                    Position             = UDim2.new(1, -22, 0, 0),
                    BackgroundTransparency = 1,
                    Text                 = "⌄",
                    TextColor3           = T.TextMuted,
                    TextSize             = 13,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Center,
                    ZIndex               = 21,
                    Parent               = selRow,
                })

                local panel = New("ScrollingFrame", {
                    Name                       = "SiltDropdown",
                    Size                       = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3           = T.Card,
                    BorderSizePixel            = 0,
                    ClipsDescendants           = true,
                    ZIndex                     = 100,
                    Visible                    = false,
                    ScrollingDirection         = Enum.ScrollingDirection.Y,
                    AutomaticCanvasSize        = Enum.AutomaticSize.Y,
                    CanvasSize                 = UDim2.new(0, 0, 0, 0),
                    ScrollBarThickness         = 3,
                    ScrollBarImageColor3       = T.AccentSoft,
                    ScrollBarImageTransparency = 0.3,
                    ElasticBehavior            = Enum.ElasticBehavior.Never,
                    Parent                     = Root,
                    Children                   = { Corner(3), Stroke(T.BorderLight, 1) }
                })
                table.insert(floating, panel)
                TrackGesture(BindPointer(panel, { TouchOnly = true }))
                local panelList = List(Enum.FillDirection.Vertical, 0)
                panelList.Parent = panel

                local function closePanel()
                    open = false
                    panel.Visible = false
                    chevron.Rotation = 0
                end
                table.insert(dismissers, closePanel)
                Connect(TabScroll:GetPropertyChangedSignal("CanvasPosition"), closePanel)
                local elem = { _val = cur }

                local function rebuildPanel(v2)
                    for _, c in ipairs(panel:GetChildren()) do
                        if c:IsA("TextButton") then c:Destroy() end
                    end
                    for i, opt in ipairs(v2) do
                        local isSel = opt == cur
                        local row2 = New("TextButton", {
                            Size                 = UDim2.new(1, 0, 0, rowHeight),
                            BackgroundColor3     = isSel and T.AccentDark or T.Card,
                            BackgroundTransparency = isSel and 0.5 or 0.95,
                            Text                 = opt,
                            TextColor3           = isSel and T.AccentLight or T.Text,
                            TextSize             = 12,
                            Font                 = Enum.Font.GothamMedium,
                            TextXAlignment       = Enum.TextXAlignment.Left,
                            ZIndex               = 101,
                            Parent               = panel,
                            Children             = { Pad(12, 4, 0, 0) }
                        })
                        if i == #v2 then
                            New("UICorner", {CornerRadius=UDim.new(0,2)}).Parent = row2
                        end
                        Activate(row2, function()
                            cur = opt; elem._val = opt
                            selLbl.Text = opt
                            closePanel()
                            rebuildPanel(vals)
                            if cb then pcall(cb, opt) end
                        end)
                        row2.MouseEnter:Connect(function()
                            if opt ~= cur then tw(row2, {BackgroundTransparency=0.6}, 0.1) end
                        end)
                        row2.MouseLeave:Connect(function()
                            if opt ~= cur then tw(row2, {BackgroundTransparency=0.9}, 0.1) end
                        end)
                    end
                end

                rebuildPanel(vals)

                local hit = New("TextButton", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 22,
                    Parent               = card,
                })
                Activate(hit, function()
                    if open then closePanel(); return end
                    DismissPopups()
                    open = true
                    local position, size = PopupBounds(card, card.AbsoluteSize.X, math.min(#vals * rowHeight, isMobi and 200 or 150))
                    panel.Position = position
                    panel.Size = UDim2.fromOffset(size.X, 0)
                    panel.CanvasPosition = Vector2.zero
                    panel.Visible = true
                    tw(panel, { Size = UDim2.fromOffset(size.X, size.Y) }, 0.18)
                    tw(chevron, { Rotation = 180 }, 0.18)
                end)
                Connect(UserInputService.InputBegan, function(input)
                    if not open then return end
                    local kind = input.UserInputType
                    if kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseButton1 then return end
                    if not ContainsPoint(panel, input.Position) and not ContainsPoint(card, input.Position) then closePanel() end
                end)

                function elem:Set(v)
                    cur = tostring(v or ""); elem._val = cur
                    selLbl.Text = cur
                    rebuildPanel(vals)
                    if cb then pcall(cb, cur) end
                end
                function elem:Refresh(newVals)
                    closePanel()
                    vals = newVals or {}
                    rebuildPanel(vals)
                end

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Input(cfg2)
                cfg2 = cfg2 or {}
                local cb  = cfg2.Callback

                local card = BaseCard(isMobi and 82 or 72)
                Pad(14, 14, 8, 8).Parent = card

                New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.TextMuted,
                    TextSize             = 11,
                    Font                 = Enum.Font.Gotham,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 15,
                    Parent               = card,
                })
                local inputWrap = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, isMobi and 40 or 30),
                    Position         = UDim2.new(0, 0, 1, isMobi and -40 or -30),
                    BackgroundColor3 = T.Input,
                    BorderSizePixel  = 0,
                    ZIndex           = 15,
                    Parent           = card,
                    Children         = { Corner(3), Stroke(T.Border, 1) }
                })
                local tb = New("TextBox", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Value or "",
                    PlaceholderText      = cfg2.Placeholder or cfg2.Desc or "Enter value...",
                    TextColor3           = T.Text,
                    PlaceholderColor3    = T.TextDim,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ClearTextOnFocus     = false,
                    ZIndex               = 16,
                    Parent               = inputWrap,
                })
                Pad(10, 10, 0, 0).Parent = tb

                local elem = { _val = tb.Text }
                tb.Focused:Connect(function()
                    tw(inputWrap, { BackgroundColor3 = Color3.fromRGB(22, 23, 30) }, 0.15)
                    Stroke(T.Accent, 1).Parent = inputWrap
                end)
                tb.FocusLost:Connect(function(enter)
                    tw(inputWrap, { BackgroundColor3 = T.Input }, 0.15)
                    local s = inputWrap:FindFirstChildOfClass("UIStroke")
                    if s then s:Destroy() end
                    Stroke(T.Border, 1).Parent = inputWrap
                    elem._val = tb.Text
                    if cb then pcall(cb, tb.Text) end
                end)

                function elem:Set(v)
                    tb.Text = tostring(v or "")
                    elem._val = tb.Text
                    if cb then pcall(cb, tb.Text) end
                end

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Keybind(cfg2)
                cfg2 = cfg2 or {}
                local cb      = cfg2.Callback
                local cur     = tostring(cfg2.Value or "None")
                local waiting = false
                local conn

                local card = BaseCard(30)
                Pad(14, 14, 0, 0).Parent = card

                New("TextLabel", {
                    Size                 = UDim2.new(1, -88, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.Text,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 15,
                    Parent               = card,
                })
                local bindWrap = New("Frame", {
                    Size             = UDim2.new(0, 78, 0, isMobi and 36 or 26),
                    Position         = UDim2.new(1, -78, 0.5, isMobi and -18 or -13),
                    BackgroundColor3 = T.Input,
                    BorderSizePixel  = 0,
                    ZIndex           = 15,
                    Parent           = card,
                    Children         = { Corner(3), Stroke(T.Border, 1) }
                })
                local bindLbl = New("TextLabel", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cur,
                    TextColor3           = T.AccentLight,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Center,
                    ZIndex               = 16,
                    Parent               = bindWrap,
                })
                local bindBtn = New("TextButton", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 17,
                    Parent               = bindWrap,
                })

                local elem -- forward declare so capture closure can write _val

                Activate(bindBtn, function()
                    if waiting then return end
                    waiting = true
                    bindLbl.Text       = "..."
                    bindLbl.TextColor3 = T.Warn
                    tw(bindWrap, { BackgroundColor3 = Color3.fromRGB(34, 32, 10) }, 0.12)

                    task.defer(function()
                        if destroyed then return end
                        conn = Connect(UserInputService.InputBegan, function(inp)
                            local name
                            if inp.UserInputType == Enum.UserInputType.Keyboard then
                                if inp.KeyCode ~= Enum.KeyCode.Unknown then
                                    name = inp.KeyCode.Name
                                end
                            elseif inp.UserInputType == Enum.UserInputType.MouseButton2 then
                                name = "MouseButton2"
                            elseif inp.UserInputType == Enum.UserInputType.MouseButton3 then
                                name = "MouseButton3"
                            end
                            if name then
                                cur = name
                                if elem then elem._val = name end
                                bindLbl.Text = name
                                bindLbl.TextColor3 = T.AccentLight
                                tw(bindWrap, { BackgroundColor3 = T.Input }, 0.15)
                                waiting = false
                                conn:Disconnect()
                                if cb then pcall(cb, name) end
                            end
                        end)
                    end)
                end)

                elem = { _val = cur }
                function elem:Set(v)
                    cur = tostring(v or "None"); elem._val = cur
                    bindLbl.Text = cur
                    if cb then pcall(cb, cur) end
                end

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Colorpicker(cfg2)
                cfg2 = cfg2 or {}
                local cb     = cfg2.Callback
                local cur    = cfg2.Default or Color3.fromRGB(255,255,255)
                local h, s, v = Color3.toHSV(cur)
                local open   = false

                local card = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, isMobi and UI_CONFIG.TouchRowHeight or 36),
                    BackgroundColor3 = T.Card,
                    BackgroundTransparency = 0.3,
                    Children         = { Corner(4) },
                    BorderSizePixel  = 0,
                    ClipsDescendants = false,
                    ZIndex           = 18,
                    Parent           = tabFrame,
                })
                Pad(14, 14, 0, 0).Parent = card

                New("TextLabel", {
                    Size                 = UDim2.new(1, -54, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = cfg2.Title or "",
                    TextColor3           = T.Text,
                    TextSize             = 12,
                    Font                 = Enum.Font.GothamMedium,
                    TextXAlignment       = Enum.TextXAlignment.Left,
                    ZIndex               = 19,
                    Parent               = card,
                })
                local swatch = New("Frame", {
                    Size             = UDim2.new(0, 28, 0, 16),
                    Position         = UDim2.new(1, -28, 0.5, -8),
                    BackgroundColor3 = cur,
                    BorderSizePixel  = 0,
                    ZIndex           = 19,
                    Parent           = card,
                    Children         = { Corner(3), Stroke(T.Border, 1) }
                })

                -- popup parented to Root so it floats above everything
                local popup = New("Frame", {
                    Name             = "SiltColorpicker",
                    Size             = UDim2.new(0, 0, 0, 0),
                    Position         = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3 = T.Surface,
                    BorderSizePixel  = 0,
                    ClipsDescendants = true,
                    ZIndex           = 200,
                    Visible          = false,
                    Parent           = Root,
                    Children         = { Corner(2), Stroke(T.BorderLight, 1) }
                })
                Pad(10, 10, 10, 10).Parent = popup

                table.insert(floating, popup)
                TrackGesture(BindPointer(popup, { TouchOnly = true }))
                local elem, hexTb
                local popW = isMobi and 224 or 184
                local svHeight = isMobi and 132 or 100
                local hueHeight = isMobi and 24 or 16
                local hueY = svHeight + 12
                local hexY = hueY + hueHeight + 10
                local hexHeight = isMobi and 40 or 26
                local popH = hexY + hexHeight + 20

                local function closePopup()
                    open = false
                    popup.Visible = false
                end
                table.insert(dismissers, closePopup)
                Connect(TabScroll:GetPropertyChangedSignal("CanvasPosition"), closePopup)

                local function updateColor()
                    cur = Color3.fromHSV(h, s, v)
                    swatch.BackgroundColor3 = cur
                    if hexTb then hexTb.Text = string.format("#%02X%02X%02X", math.floor(cur.R * 255 + 0.5), math.floor(cur.G * 255 + 0.5), math.floor(cur.B * 255 + 0.5)) end
                    if elem then elem._val = cur end
                    if cb then pcall(cb, cur) end
                end

                -- SV square: hue background
                local svSquare = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, svHeight),
                    Position         = UDim2.new(0, 0, 0, 0),
                    BackgroundColor3 = Color3.fromHSV(h, 1, 1),
                    BorderSizePixel  = 0,
                    ZIndex           = 201,
                    Parent           = popup,
                    Children         = { Corner(2) }
                })
                -- white overlay: left=opaque white, right=transparent (shows hue)
                local svWhite = New("Frame", {
                    Size             = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel  = 0,
                    ZIndex           = 202,
                    Parent           = svSquare,
                    Children         = { Corner(2) }
                })
                New("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(1, 1),
                    }),
                    Parent = svWhite,
                })
                -- black overlay: top=transparent, bottom=opaque black
                local svDark = New("Frame", {
                    Size             = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Color3.new(0, 0, 0),
                    BorderSizePixel  = 0,
                    ZIndex           = 203,
                    Parent           = svSquare,
                    Children         = { Corner(2) }
                })
                New("UIGradient", {
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0),
                    }),
                    Rotation = 90,
                    Parent = svDark,
                })
                -- SV cursor (above overlays)
                local svCursor = New("Frame", {
                    Size             = UDim2.new(0, 10, 0, 10),
                    Position         = UDim2.new(s, -5, 1-v, -5),
                    BackgroundColor3 = Color3.new(1, 1, 1),
                    BorderSizePixel  = 0,
                    ZIndex           = 204,
                    Parent           = svSquare,
                    Children         = { New("UICorner", {CornerRadius=UDim.new(1,0)}), Stroke(Color3.new(0,0,0), 1) }
                })

                -- Hue bar
                local hueBar = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, hueHeight),
                    Position         = UDim2.new(0, 0, 0, hueY),
                    BorderSizePixel  = 0,
                    ZIndex           = 201,
                    Parent           = popup,
                    Children         = { Corner(2) }
                })
                New("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0,    Color3.fromHSV(0,    1, 1)),
                        ColorSequenceKeypoint.new(0.17, Color3.fromHSV(0.17, 1, 1)),
                        ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
                        ColorSequenceKeypoint.new(0.5,  Color3.fromHSV(0.5,  1, 1)),
                        ColorSequenceKeypoint.new(0.67, Color3.fromHSV(0.67, 1, 1)),
                        ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
                        ColorSequenceKeypoint.new(1,    Color3.fromHSV(1,    1, 1)),
                    }),
                    Parent = hueBar,
                })
                local hueCursor = New("Frame", {
                    Size             = UDim2.new(0, 4, 1, 4),
                    Position         = UDim2.new(h, -2, 0, -2),
                    BackgroundColor3 = Color3.new(1,1,1),
                    BorderSizePixel  = 0,
                    ZIndex           = 202,
                    Parent           = hueBar,
                    Children         = { Corner(2), Stroke(Color3.new(0,0,0), 1) }
                })

                -- Hex input
                local hexWrap = New("Frame", {
                    Size             = UDim2.new(1, 0, 0, hexHeight),
                    Position         = UDim2.new(0, 0, 0, hexY),
                    BackgroundColor3 = T.Input,
                    BorderSizePixel  = 0,
                    ZIndex           = 201,
                    Parent           = popup,
                    Children         = { Corner(2), Stroke(T.Border, 1) }
                })
                hexTb = New("TextBox", {
                    Size                 = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    Text                 = string.format("#%02X%02X%02X", math.floor(cur.R * 255 + 0.5), math.floor(cur.G * 255 + 0.5), math.floor(cur.B * 255 + 0.5)),
                    PlaceholderText      = "#RRGGBB",
                    TextColor3           = T.Text,
                    PlaceholderColor3    = T.TextDim,
                    TextSize             = 11,
                    Font                 = Enum.Font.GothamMedium,
                    ClearTextOnFocus     = false,
                    ZIndex               = 202,
                    Parent               = hexWrap,
                })
                Pad(8,8,0,0).Parent = hexTb
                hexTb.FocusLost:Connect(function()
                    local txt = hexTb.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
                    if txt then
                        local c2 = Color3.fromRGB(tonumber(txt:sub(1,2),16), tonumber(txt:sub(3,4),16), tonumber(txt:sub(5,6),16))
                        h, s, v = Color3.toHSV(c2)
                        svSquare.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        svCursor.Position = UDim2.new(s, -5, 1-v, -5)
                        hueCursor.Position = UDim2.new(h, -2, 0, -2)
                    end
                    updateColor()
                end)

                -- SV drag
                local svHitbox = New("TextButton", {
                    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 205, Parent = svSquare
                })
                local function setSV(position)
                    local rx = math.clamp((position.X - svSquare.AbsolutePosition.X) / math.max(1, svSquare.AbsoluteSize.X), 0, 1)
                    local ry = math.clamp((position.Y - svSquare.AbsolutePosition.Y) / math.max(1, svSquare.AbsoluteSize.Y), 0, 1)
                    s, v = rx, 1 - ry
                    svCursor.Position = UDim2.new(rx, -5, ry, -5)
                    updateColor()
                end
                TrackGesture(BindPointer(svHitbox, {
                    Begin = function(input) setSV(input.Position) end,
                    Move = function(_, position) setSV(position) end,
                }))
                local hueHitbox = New("TextButton", {
                    Size = UDim2.new(1, 0, 1, 8), Position = UDim2.fromOffset(0, -4),
                    BackgroundTransparency = 1, Text = "", ZIndex = 203, Parent = hueBar
                })
                local function setHue(position)
                    h = math.clamp((position.X - hueBar.AbsolutePosition.X) / math.max(1, hueBar.AbsoluteSize.X), 0, 1)
                    hueCursor.Position = UDim2.new(h, -2, 0, -2)
                    svSquare.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                    updateColor()
                end
                TrackGesture(BindPointer(hueHitbox, {
                    Begin = function(input) setHue(input.Position) end,
                    Move = function(_, position) setHue(position) end,
                }))
                Connect(UserInputService.InputBegan, function(input)
                    if not open then return end
                    local kind = input.UserInputType
                    if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then return end
                    if not ContainsPoint(popup, input.Position) and not ContainsPoint(swatch, input.Position) then closePopup() end
                end)

                local swBtn = New("TextButton", {
                    Size                 = isMobi and UDim2.new(1, 16, 0, 40) or UDim2.fromScale(1, 1),
                    Position             = isMobi and UDim2.new(0, -8, 0.5, -20) or UDim2.fromOffset(0, 0),
                    BackgroundTransparency = 1, Text = "",
                    ZIndex               = 20,
                    Parent               = swatch,
                })
                Activate(swBtn, function()
                    if open then closePopup(); return end
                    DismissPopups()
                    open = true
                    local position, size = PopupBounds(card, popW, popH)
                    popup.Position = position
                    popup.Size = UDim2.fromOffset(size.X, 0)
                    popup.Visible = true
                    tw(popup, { Size = UDim2.fromOffset(size.X, size.Y) }, 0.18)
                end)

                elem = { _val = cur }
                function elem:Set(c2)
                    if typeof(c2) == "Color3" then
                        cur = c2; elem._val = c2
                        h, s, v = Color3.toHSV(c2)
                        swatch.BackgroundColor3 = c2
                        svSquare.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                        svCursor.Position = UDim2.new(s, -5, 1-v, -5)
                        hueCursor.Position = UDim2.new(h, -2, 0, -2)
                        hexTb.Text = string.format("#%02X%02X%02X", math.floor(c2.R * 255 + 0.5), math.floor(c2.G * 255 + 0.5), math.floor(c2.B * 255 + 0.5))
                        if cb then pcall(cb, c2) end
                    end
                end

                RegFlag(cfg2.Flag, elem)
                return elem
            end

            function tab:Group(_gCfg)
                local groupWrap = New("Frame", {
                    Size                 = UDim2.new(1, 0, 0, 0),
                    AutomaticSize        = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    ZIndex               = 14,
                    Parent               = tabFrame,
                })
                List(Enum.FillDirection.Horizontal, 6).Parent = groupWrap

                local g = {}
                function g:Button(bCfg)
                    bCfg = bCfg or {}
                    local cb    = bCfg.Callback
                    local color = bCfg.Color or T.Accent
                    local btn = New("TextButton", {
                        Size                 = UDim2.new(0.5, -3, 0, isMobi and UI_CONFIG.TouchRowHeight or 32),
                        BackgroundColor3     = color,
                        BackgroundTransparency = 0.15,
                        Text                 = bCfg.Title or "Button",
                        TextColor3           = T.Text,
                        TextSize             = 13,
                        Font                 = Enum.Font.GothamBold,
                        ZIndex               = 15,
                        Parent               = groupWrap,
                        Children             = { Corner(3) }
                    })
                    Activate(btn, function()
                        tw(btn, {BackgroundTransparency=0.5},0.07)
                        task.delay(0.14, function() tw(btn,{BackgroundTransparency=0.15},0.15) end)
                        if cb then pcall(cb) end
                    end)
                    btn.MouseEnter:Connect(function() tw(btn,{BackgroundTransparency=0},0.1) end)
                    btn.MouseLeave:Connect(function() tw(btn,{BackgroundTransparency=0.15},0.1) end)
                    return {}
                end
                function g:Space()
                    New("Frame",{Size=UDim2.new(0,4,0,4),BackgroundTransparency=1,Parent=groupWrap})
                end
                return g
            end

            return tab
        end -- :Tab

        return sec
    end -- :Section

    local function Cleanup()
        if destroyed then return end
        destroyed = true
        for _, gesture in ipairs(gestures) do gesture.Destroy() end
        for _, connection in ipairs(connections) do connection:Disconnect() end
        for _, object in ipairs(floating) do object:Destroy() end
        if OpenBtn then OpenBtn:Destroy() end
        table.clear(gestures)
        table.clear(connections)
        table.clear(floating)
        table.clear(dismissers)
    end
    Win.Destroying:Connect(Cleanup)
    function WindowObj:Destroy()
        if destroyed then return end
        Cleanup()
        tw(Win, { Size = UDim2.fromOffset(W, 0), BackgroundTransparency = 1 }, 0.22, Enum.EasingStyle.Quart)
        task.delay(0.28, function() pcall(function() Win:Destroy() end) end)
    end

    local FOLDER    = "SiltUI"
    local SUBFOLDER = FOLDER .. "/Silt"
    local CFGFOLDER = SUBFOLDER .. "/config"

    local function ensureFolders()
        if not makefolder then return end
        pcall(function()
            if not isfolder(FOLDER)    then makefolder(FOLDER)    end
            if not isfolder(SUBFOLDER) then makefolder(SUBFOLDER) end
            if not isfolder(CFGFOLDER) then makefolder(CFGFOLDER) end
        end)
    end

    local CM = {}

    function CM:Config(name)
        local c = {}
        function c:Save()
            ensureFolders()
            local ok = pcall(function()
                local data = {}
                for flag, elem in pairs(_flagElems) do
                    if elem._val ~= nil then
                        local v = elem._val
                        if typeof(v) == "Color3" then
                            data[flag] = { __type="Color3", r=v.R, g=v.G, b=v.B }
                        else
                            data[flag] = v
                        end
                    end
                end
                writefile(CFGFOLDER .. "/" .. name .. ".json", HttpService:JSONEncode(data))
            end)
            return ok
        end
        function c:Load()
            local ok = pcall(function()
                if not isfile then return end
                local path = CFGFOLDER .. "/" .. name .. ".json"
                if not isfile(path) then return end
                local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
                if not ok or type(data) ~= "table" then return end
                task.defer(function()
                    for flag, val in pairs(data) do
                        local elem = _flagElems[flag]
                        if elem then
                            pcall(function()
                                if type(val) == "table" and val.__type == "Color3" then
                                    elem:Set(Color3.new(val.r, val.g, val.b))
                                else
                                    elem:Set(val)
                                end
                            end)
                        end
                    end
                end)
            end)
            return ok
        end
        function c:Delete()
            local ok = pcall(function()
                local path = CFGFOLDER .. "/" .. name .. ".json"
                if isfile and isfile(path) then delfile(path) end
            end)
            return ok
        end
        return c
    end

    function CM:AllConfigs()
        local list = {}
        pcall(function()
            if not (listfiles and isfolder) then return end
            if not isfolder(CFGFOLDER) then return end
            for _, f in ipairs(listfiles(CFGFOLDER)) do
                local n = f:match("([^/\\]+)%.json$")
                if n then table.insert(list, n) end
            end
        end)
        return list
    end

    WindowObj.ConfigManager  = CM
    WindowObj.CurrentConfig  = nil
    WindowObj._flagElems     = _flagElems

    if cfg.OpenButton and cfg.OpenButton.Enabled ~= false then
        local ob = cfg.OpenButton
        local visible = ob.OnlyMobile ~= true or isMobi

        local _vp = Root.AbsoluteSize
        local _btnSize = math.clamp(math.floor(math.min(_vp.X, _vp.Y) * 0.09), 52, 72)
        local _txtSize = math.clamp(math.floor(_btnSize * 0.22), 12, 16)

        OpenBtn = New("Frame", {
            Name                   = "SiltOpenBtn",
            Size                   = UDim2.new(0, _btnSize, 0, _btnSize),
            Position               = UDim2.new(ob.X or 0.85, 0, ob.Y or 0.5, 0),
            BackgroundColor3       = Color3.fromRGB(12, 12, 16),
            BackgroundTransparency = 0,
            ZIndex                 = 200,
            Visible                = visible,
            Parent                 = Root,
            Children               = {
                New("UICorner", { CornerRadius = UDim.new(1, 0) }),
                New("UIStroke", { Color = T.Accent, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }),
            }
        })
        openLabel = New("TextLabel", {
            Size                 = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text                 = ob.Title or "S",
            TextColor3           = T.Accent,
            TextSize             = _txtSize,
            Font                 = Enum.Font.GothamBold,
            TextXAlignment       = Enum.TextXAlignment.Center,
            ZIndex               = 201,
            Parent               = OpenBtn,
        })
        local oBtnClick = New("TextButton", {
            Name                 = "OpenButtonInput",
            Size                 = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Text                 = "",
            ZIndex               = 202,
            Parent               = OpenBtn,
        })

        TrackGesture(MakeDraggable(oBtnClick, OpenBtn, ToggleWindow))
    end

    ResizeWindow()
    Win.BackgroundTransparency = 1
    tw(Win, { BackgroundTransparency = 0 }, 0.22)

    local toggleKey = cfg.ToggleKey or Enum.KeyCode.RightShift
    local toggleIsMouseBtn = false

    function WindowObj:SetToggleKey(key)
        if typeof(key) == "EnumItem" then
            toggleKey = key
            toggleIsMouseBtn = key.EnumType == Enum.UserInputType
        end
    end

    WindowObj:SetToggleKey(toggleKey)
    Connect(UserInputService.InputBegan, function(input, gameProcessed)
        if gameProcessed or UserInputService:GetFocusedTextBox() then return end
        local match = toggleIsMouseBtn and input.UserInputType == toggleKey
            or not toggleIsMouseBtn and input.KeyCode == toggleKey
        if match then ToggleWindow() end
    end)

    return WindowObj
end

function SiltUI:Notify(cfg2)
    Notify(cfg2)
end

return SiltUI
