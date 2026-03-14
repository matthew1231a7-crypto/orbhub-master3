--[[
    ⚡ Orb Hub | Master Hub v2
    Key: orbhub
    Discord: https://discord.gg/AG9bjcurht
    Credits: Made By Tox | Testers: TTV and Satoru
--]]

local Players          = game:GetService("Players")
local TweenService     = game:GetService("TweenService")
local CoreGui          = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local Lighting         = game:GetService("Lighting")
local HttpGet          = function(url) return game:HttpGet(url) end

local lp = Players.LocalPlayer

repeat task.wait() until game:IsLoaded()
task.wait(1)

pcall(function()
    for _, n in ipairs({"OrbHub_KeyUI","OrbHub_Master2"}) do
        local o = CoreGui:FindFirstChild(n)
        if o then o:Destroy() end
    end
end)

local VALID_KEY    = "orbhub"
local DISCORD_LINK = "https://discord.gg/AG9bjcurht"

local GAME_LIST = {
    { name="Blade Ball",     icon="⚔️", key="orbhub1", color=Color3.fromRGB(41,128,255),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub/refs/heads/main/OrbHub.lua" },
    { name="Swing Obby",     icon="🌀", key="orbhub",  color=Color3.fromRGB(52,211,153),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/swingobby-orbhub/refs/heads/main/SwingObby_OrbHub.lua" },
    { name="Driving Empire", icon="🚗", key="orbhub",  color=Color3.fromRGB(251,146,60),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/drivingempire-orbhub/refs/heads/main/DrivingEmpire_OrbHub.lua" },
    { name="Rivals",         icon="🥊", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/rivals-orbhub/refs/heads/main/Rivals_OrbHub.lua" },
    { name="Knockout",       icon="👊", key="orbhub",  color=Color3.fromRGB(168,85,247),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/orbhub-knockout/refs/heads/main/Knockout_OrbHub.lua" },
    { name="Fly Brainrots",  icon="✈️", key="orbhub",  color=Color3.fromRGB(6,182,212),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/flybrainrot-orbhub/refs/heads/main/FlyBrainrot_OrbHub.lua" },
    { name="Cut Grass",      icon="✂️", key="orbhub",  color=Color3.fromRGB(34,197,94),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/cutgrass-orbhub/refs/heads/main/CutGrass_OrbHub.lua" },
    { name="Steal Brainrot", icon="🧠", key="orbhub",  color=Color3.fromRGB(236,72,153),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/stealbrainrot-orbhub/refs/heads/main/StealBrainrot_OrbHub.lua" },
    { name="Bloxstrike",     icon="🔫", key="orbhub",  color=Color3.fromRGB(239,68,68),   url="https://raw.githubusercontent.com/matthew1231a7-crypto/bloxstrike-orbhub/refs/heads/main/Bloxstrike_OrbHub.lua" },
    { name="Sword Factory",  icon="🗡️", key="orbhub",  color=Color3.fromRGB(139,92,246),  url="https://raw.githubusercontent.com/matthew1231a7-crypto/swordfactory-orbhub/refs/heads/main/SwordFactory_OrbHub.lua" },
}

-------------------------------------------------------------------------
-- UTILITIES
-------------------------------------------------------------------------
local function new(class, props)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        if k ~= "Parent" then pcall(function() obj[k] = v end) end
    end
    if props.Parent then obj.Parent = props.Parent end
    return obj
end

local function drag(frame, handle)
    handle = handle or frame
    local d, ds, sp
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1
        or i.UserInputType == Enum.UserInputType.Touch then
            d=true; ds=i.Position; sp=frame.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then d=false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if d and (i.UserInputType==Enum.UserInputType.MouseMovement
        or i.UserInputType==Enum.UserInputType.Touch) then
            local delta = i.Position - ds
            frame.Position = UDim2.new(sp.X.Scale, sp.X.Offset+delta.X, sp.Y.Scale, sp.Y.Offset+delta.Y)
        end
    end)
end

-- Animated gradient helper
local function animateGradient(grad)
    task.spawn(function()
        local t = 0
        while true do
            t = t + 0.01
            grad.Offset = Vector2.new(math.sin(t) * 0.5, 0)
            task.wait(0.03)
        end
    end)
end

-------------------------------------------------------------------------
-- KEY SCREEN — Premium dark glass design
-------------------------------------------------------------------------
local KeyGui = new("ScreenGui",{Name="OrbHub_KeyUI",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=999,Parent=CoreGui})

local Blur = Instance.new("BlurEffect")
Blur.Size = 24; Blur.Parent = Lighting

-- Full dark overlay
new("Frame",{
    Size=UDim2.new(1,0,1,0),
    BackgroundColor3=Color3.fromRGB(3,5,10),
    BackgroundTransparency=0.1,
    BorderSizePixel=0,Parent=KeyGui,
})

-- Glowing orbs in background for atmosphere
for _, orb in ipairs({
    {pos=UDim2.new(0.2,0,0.3,0), color=Color3.fromRGB(41,128,255), size=180},
    {pos=UDim2.new(0.8,0,0.7,0), color=Color3.fromRGB(139,92,246), size=140},
    {pos=UDim2.new(0.5,0,0.5,0), color=Color3.fromRGB(6,182,212),  size=100},
}) do
    local glow = new("Frame",{
        Size=UDim2.new(0,orb.size,0,orb.size),
        Position=UDim2.new(orb.pos.X.Scale,-orb.size/2,orb.pos.Y.Scale,-orb.size/2),
        BackgroundColor3=orb.color,
        BackgroundTransparency=0.88,
        BorderSizePixel=0,Parent=KeyGui,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=glow})
end

-- Main key card
local KC = new("Frame",{
    Size=UDim2.new(0,360,0,320),
    Position=UDim2.new(0.5,-180,0.5,-160),
    BackgroundColor3=Color3.fromRGB(10,13,20),
    BackgroundTransparency=0,
    BorderSizePixel=0,Parent=KeyGui,
})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KC})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=KC})

-- Inner glow border
local kGlowStroke = new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.6,Parent=KC})

-- Top gradient bar
local KBar = new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=KC})
new("UICorner",{CornerRadius=UDim.new(0,16),Parent=KBar})
local kBarGrad = Instance.new("UIGradient",KBar)
kBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(41,128,255)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(139,92,246)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(236,72,153)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(41,128,255)),
})
animateGradient(kBarGrad)

-- Logo row
local KLogoRow = new("Frame",{
    Size=UDim2.new(0.88,0,0,50),Position=UDim2.new(0.06,0,0,14),
    BackgroundTransparency=1,Parent=KC,
})
new("TextLabel",{
    Size=UDim2.new(0.6,0,1,0),BackgroundTransparency=1,
    Text="⚡ Orb Hub",TextColor3=Color3.fromRGB(255,255,255),
    Font=Enum.Font.GothamBold,TextSize=26,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=KLogoRow,
})
-- Version badge
local KVer = new("Frame",{
    Size=UDim2.new(0,48,0,20),Position=UDim2.new(1,-50,0.5,-10),
    BackgroundColor3=Color3.fromRGB(41,128,255),BackgroundTransparency=0.75,Parent=KLogoRow,
})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=KVer})
new("TextLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="v2.0",TextColor3=Color3.fromRGB(41,128,255),Font=Enum.Font.GothamBold,TextSize=10,Parent=KVer})

-- Subtitle
new("TextLabel",{
    Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,64),
    BackgroundTransparency=1,Text=#GAME_LIST.." supported games  •  100% free",
    TextColor3=Color3.fromRGB(50,65,100),Font=Enum.Font.Gotham,TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=KC,
})

-- Thin divider
new("Frame",{
    Size=UDim2.new(0.88,0,0,1),Position=UDim2.new(0.06,0,0,88),
    BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,BorderSizePixel=0,Parent=KC,
})

-- Discord button
local KDiscord = new("TextButton",{
    Size=UDim2.new(0.88,0,0,36),Position=UDim2.new(0.06,0,0,98),
    BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.2,
    TextColor3=Color3.new(1,1,1),Text="📋  Copy Discord — Join for key",
    Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=KC,
})
new("UICorner",{CornerRadius=UDim.new(0,8),Parent=KDiscord})
KDiscord.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    KDiscord.Text="✅  Discord link copied!"; KDiscord.BackgroundColor3=Color3.fromRGB(34,197,94); KDiscord.BackgroundTransparency=0.2
    task.wait(2)
    KDiscord.Text="📋  Copy Discord — Join for key"; KDiscord.BackgroundColor3=Color3.fromRGB(88,101,242)
end)

-- Key input label
new("TextLabel",{
    Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,146),
    BackgroundTransparency=1,Text="KEY",
    TextColor3=Color3.fromRGB(41,128,255),Font=Enum.Font.GothamBold,TextSize=10,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=KC,
})

-- Key input box
local KBox = new("TextBox",{
    Size=UDim2.new(0.88,0,0,42),Position=UDim2.new(0.06,0,0,164),
    BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.96,
    TextColor3=Color3.fromRGB(255,255,255),
    PlaceholderText="Enter your key...",PlaceholderColor3=Color3.fromRGB(40,55,85),
    Text="",Font=Enum.Font.GothamBold,TextSize=15,
    ClearTextOnFocus=false,BorderSizePixel=0,Parent=KC,
})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KBox})
local kBoxStroke = new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Transparency=0.5,Parent=KBox})

-- Focus glow effect
KBox.Focused:Connect(function()
    TweenService:Create(kBoxStroke,TweenInfo.new(0.2),{Transparency=0,Thickness=2}):Play()
end)
KBox.FocusLost:Connect(function()
    TweenService:Create(kBoxStroke,TweenInfo.new(0.2),{Transparency=0.5,Thickness=1.5}):Play()
end)

-- Status
local KStatus = new("TextLabel",{
    Size=UDim2.new(0.88,0,0,18),Position=UDim2.new(0.06,0,0,212),
    BackgroundTransparency=1,Text="",
    TextColor3=Color3.fromRGB(239,68,68),Font=Enum.Font.GothamBold,TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=KC,
})

-- Submit button with gradient
local KSubmit = new("TextButton",{
    Size=UDim2.new(0.88,0,0,44),Position=UDim2.new(0.06,0,0,234),
    BackgroundColor3=Color3.fromRGB(41,128,255),
    TextColor3=Color3.new(1,1,1),Text="Unlock Hub  →",
    Font=Enum.Font.GothamBold,TextSize=15,BorderSizePixel=0,Parent=KC,
})
new("UICorner",{CornerRadius=UDim.new(0,9),Parent=KSubmit})
local submitGrad = Instance.new("UIGradient",KSubmit)
submitGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,   Color3.fromRGB(41,128,255)),
    ColorSequenceKeypoint.new(1,   Color3.fromRGB(99,60,220)),
})
submitGrad.Rotation = 90

-- Hover on submit
KSubmit.MouseEnter:Connect(function()
    TweenService:Create(KSubmit,TweenInfo.new(0.15),{BackgroundTransparency=0.1}):Play()
end)
KSubmit.MouseLeave:Connect(function()
    TweenService:Create(KSubmit,TweenInfo.new(0.15),{BackgroundTransparency=0}):Play()
end)

-- Credits at bottom of key card
new("TextLabel",{
    Size=UDim2.new(0.88,0,0,16),Position=UDim2.new(0.06,0,0,288),
    BackgroundTransparency=1,
    Text="Made by Tox  •  Testers: TTV & Satoru",
    TextColor3=Color3.fromRGB(30,42,68),Font=Enum.Font.GothamBold,TextSize=10,
    Parent=KC,
})

local keyPassed = false

local function shakeKC()
    local orig = KC.Position
    for i = 1,8 do
        KC.Position = orig + UDim2.new(0,(i%2==0 and 7 or -7),0,0)
        task.wait(0.04)
    end
    KC.Position = orig
end

local function checkKey()
    local entered = KBox.Text:lower():gsub("%s+","")
    if entered == VALID_KEY then
        keyPassed = true
        KStatus.TextColor3 = Color3.fromRGB(34,197,94)
        KStatus.Text = "✅  Access granted!"
        KSubmit.Text = "✅  Verified"
        TweenService:Create(KSubmit,TweenInfo.new(0.2),{BackgroundColor3=Color3.fromRGB(34,197,94)}):Play()
        TweenService:Create(KC,TweenInfo.new(0.35,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
            BackgroundTransparency=1,
            Position=UDim2.new(0.5,-180,1.5,0),
        }):Play()
        task.wait(0.4); Blur:Destroy(); KeyGui:Destroy()
    else
        shakeKC()
        KStatus.TextColor3 = Color3.fromRGB(239,68,68)
        KStatus.Text = "❌  Wrong key! Join Discord to get it."
        TweenService:Create(kGlowStroke,TweenInfo.new(0.1),{Color=Color3.fromRGB(239,68,68)}):Play()
        task.wait(0.5)
        TweenService:Create(kGlowStroke,TweenInfo.new(0.3),{Color=Color3.fromRGB(41,128,255)}):Play()
    end
end
KSubmit.MouseButton1Click:Connect(checkKey)
KBox.FocusLost:Connect(function(e) if e then checkKey() end end)
repeat task.wait(0.05) until keyPassed

-------------------------------------------------------------------------
-- MAIN HUB
-------------------------------------------------------------------------
local HubGui = new("ScreenGui",{
    Name="OrbHub_Master2",ResetOnSpawn=false,
    IgnoreGuiInset=true,DisplayOrder=1,
    Parent=CoreGui,
})

-- Small toggle button
local TogBtn = new("TextButton",{
    Size=UDim2.new(0,44,0,44),
    Position=UDim2.new(0,12,0.5,-22),
    BackgroundColor3=Color3.fromRGB(10,13,20),
    Text="⚡",TextSize=19,
    BorderSizePixel=0,Parent=HubGui,
})
new("UICorner",{CornerRadius=UDim.new(0,10),Parent=TogBtn})
new("UIStroke",{Color=Color3.fromRGB(41,128,255),Thickness=1.5,Parent=TogBtn})
drag(TogBtn)

-- Main window — wider, more premium
local Win = new("Frame",{
    Size=UDim2.new(0,420,0,540),
    Position=UDim2.new(0.5,-210,0.5,-270),
    BackgroundColor3=Color3.fromRGB(9,11,18),
    BorderSizePixel=0,Visible=true,
    Parent=HubGui,
})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=Win})
new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.92,Parent=Win})

-- Top gradient bar
local WBar = new("Frame",{Size=UDim2.new(1,0,0,4),BorderSizePixel=0,Parent=Win})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=WBar})
local wBarGrad = Instance.new("UIGradient",WBar)
wBarGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0,    Color3.fromRGB(41,128,255)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(139,92,246)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(236,72,153)),
    ColorSequenceKeypoint.new(1,    Color3.fromRGB(41,128,255)),
})
animateGradient(wBarGrad)

-- Header
local WHead = new("Frame",{
    Size=UDim2.new(1,0,0,60),
    BackgroundTransparency=1,Parent=Win,
})
drag(Win,WHead)

-- Logo left side
new("TextLabel",{
    Size=UDim2.new(0,160,0,32),Position=UDim2.new(0,16,0,12),
    BackgroundTransparency=1,Text="⚡ Orb Hub",
    TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=22,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead,
})
new("TextLabel",{
    Size=UDim2.new(0,200,0,16),Position=UDim2.new(0,16,0,42),
    BackgroundTransparency=1,Text="Select a game  •  "..#GAME_LIST.." scripts",
    TextColor3=Color3.fromRGB(38,52,82),Font=Enum.Font.GothamBold,TextSize=10,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=WHead,
})

-- Close button
local CloseBtn = new("TextButton",{
    Size=UDim2.new(0,28,0,28),Position=UDim2.new(1,-40,0,16),
    BackgroundColor3=Color3.fromRGB(239,68,68),BackgroundTransparency=0.7,
    TextColor3=Color3.fromRGB(239,68,68),Text="✕",
    Font=Enum.Font.GothamBold,TextSize=13,BorderSizePixel=0,Parent=WHead,
})
new("UICorner",{CornerRadius=UDim.new(0,7),Parent=CloseBtn})

-- Divider
new("Frame",{
    Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,0,60),
    BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.93,
    BorderSizePixel=0,Parent=Win,
})

-- Scrollable game list
local List = new("ScrollingFrame",{
    Size=UDim2.new(1,0,1,-132),Position=UDim2.new(0,0,0,62),
    BackgroundTransparency=1,BorderSizePixel=0,
    ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(41,128,255),
    AutomaticCanvasSize=Enum.AutomaticSize.Y,
    CanvasSize=UDim2.new(0,0,0,0),
    Parent=Win,
})
new("UIListLayout",{
    HorizontalAlignment=Enum.HorizontalAlignment.Center,
    Padding=UDim.new(0,5),Parent=List,
})
new("UIPadding",{PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,8),Parent=List})

-- Bottom credits + discord bar
local BotBar = new("Frame",{
    Size=UDim2.new(1,0,0,68),Position=UDim2.new(0,0,1,-68),
    BackgroundColor3=Color3.fromRGB(7,9,14),
    BorderSizePixel=0,Parent=Win,
})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=BotBar})
-- Credits line
new("TextLabel",{
    Size=UDim2.new(1,-24,0,18),Position=UDim2.new(0,12,0,8),
    BackgroundTransparency=1,
    Text="Made by Tox  •  Testers: TTV & Satoru",
    TextColor3=Color3.fromRGB(55,75,120),Font=Enum.Font.GothamBold,TextSize=11,
    TextXAlignment=Enum.TextXAlignment.Left,Parent=BotBar,
})
-- Discord copy in bottom bar
local BotDiscord = new("TextButton",{
    Size=UDim2.new(1,-24,0,26),Position=UDim2.new(0,12,0,30),
    BackgroundColor3=Color3.fromRGB(88,101,242),BackgroundTransparency=0.8,
    TextColor3=Color3.fromRGB(100,130,200),Text="📋  discord.gg/AG9bjcurht",
    Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,Parent=BotBar,
})
new("UICorner",{CornerRadius=UDim.new(0,6),Parent=BotDiscord})
BotDiscord.MouseButton1Click:Connect(function()
    pcall(function() setclipboard(DISCORD_LINK) end)
    BotDiscord.Text="✅  Copied!"
    BotDiscord.TextColor3=Color3.fromRGB(34,197,94)
    task.wait(2)
    BotDiscord.Text="📋  discord.gg/AG9bjcurht"
    BotDiscord.TextColor3=Color3.fromRGB(100,130,200)
end)

-- Divider above bottom bar
new("Frame",{
    Size=UDim2.new(1,0,0,1),Position=UDim2.new(0,0,1,-69),
    BackgroundColor3=Color3.fromRGB(255,255,255),BackgroundTransparency=0.94,
    BorderSizePixel=0,Parent=Win,
})

-- Loading overlay (inside Win — no overlap with loaded scripts)
local LoadPop = new("Frame",{
    Size=UDim2.new(1,0,1,-68),
    BackgroundColor3=Color3.fromRGB(9,11,18),
    BackgroundTransparency=0.05,
    Visible=false,ZIndex=5,Parent=Win,
})
new("UICorner",{CornerRadius=UDim.new(0,14),Parent=LoadPop})

-- Loading icon
new("TextLabel",{
    Size=UDim2.new(1,0,0,50),Position=UDim2.new(0,0,0.38,0),
    BackgroundTransparency=1,Text="⚡",TextSize=40,ZIndex=5,Parent=LoadPop,
})
local LoadTitle = new("TextLabel",{
    Size=UDim2.new(0.85,0,0,28),Position=UDim2.new(0.075,0,0.52,0),
    BackgroundTransparency=1,Text="Loading...",
    TextColor3=Color3.fromRGB(255,255,255),Font=Enum.Font.GothamBold,TextSize=18,
    ZIndex=5,Parent=LoadPop,
})
local LoadSub = new("TextLabel",{
    Size=UDim2.new(0.85,0,0,20),Position=UDim2.new(0.075,0,0.63,0),
    BackgroundTransparency=1,Text="Please wait...",
    TextColor3=Color3.fromRGB(50,68,105),Font=Enum.Font.Gotham,TextSize=13,
    ZIndex=5,Parent=LoadPop,
})

-- Loading progress bar
local ProgBG = new("Frame",{
    Size=UDim2.new(0.7,0,0,4),Position=UDim2.new(0.15,0,0.72,0),
    BackgroundColor3=Color3.fromRGB(20,28,45),BorderSizePixel=0,ZIndex=5,Parent=LoadPop,
})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=ProgBG})
local ProgFill = new("Frame",{
    Size=UDim2.new(0,0,1,0),BackgroundColor3=Color3.fromRGB(41,128,255),
    BorderSizePixel=0,ZIndex=5,Parent=ProgBG,
})
new("UICorner",{CornerRadius=UDim.new(1,0),Parent=ProgFill})

-------------------------------------------------------------------------
-- BUILD GAME ROWS
-------------------------------------------------------------------------
for i = 1, #GAME_LIST do
    local e      = GAME_LIST[i]
    local eName  = e.name
    local eIcon  = e.icon
    local eColor = e.color
    local eUrl   = e.url
    local eKey   = e.key

    local Row = new("TextButton",{
        Size=UDim2.new(0.9,0,0,62),
        BackgroundColor3=Color3.fromRGB(13,17,27),
        BorderSizePixel=0,Text="",Parent=List,
    })
    new("UICorner",{CornerRadius=UDim.new(0,10),Parent=Row})
    new("UIStroke",{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=0.95,Parent=Row})

    -- Left color bar
    local LBar = new("Frame",{
        Size=UDim2.new(0,3,0.6,0),Position=UDim2.new(0,0,0.2,0),
        BackgroundColor3=eColor,BorderSizePixel=0,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(0,3),Parent=LBar})

    -- Icon circle
    local IconCircle = new("Frame",{
        Size=UDim2.new(0,38,0,38),Position=UDim2.new(0,12,0.5,-19),
        BackgroundColor3=eColor,BackgroundTransparency=0.85,
        BorderSizePixel=0,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=IconCircle})
    new("UIStroke",{Color=eColor,Thickness=1,Transparency=0.5,Parent=IconCircle})
    new("TextLabel",{
        Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,
        Text=eIcon,TextSize=18,Parent=IconCircle,
    })

    -- Name
    new("TextLabel",{
        Size=UDim2.new(0.5,0,0,22),Position=UDim2.new(0,58,0,10),
        BackgroundTransparency=1,Text=eName,
        TextColor3=Color3.fromRGB(230,235,245),Font=Enum.Font.GothamBold,TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,Parent=Row,
    })

    -- Key pill
    local KeyPill = new("Frame",{
        Size=UDim2.new(0,58,0,16),Position=UDim2.new(0,58,0,35),
        BackgroundColor3=eColor,BackgroundTransparency=0.85,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(1,0),Parent=KeyPill})
    new("TextLabel",{
        Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,
        Text="🔑 "..eKey,TextColor3=eColor,Font=Enum.Font.GothamBold,TextSize=9,
        Parent=KeyPill,
    })

    -- Load button
    local LBtn = new("TextButton",{
        Size=UDim2.new(0,86,0,30),Position=UDim2.new(1,-96,0.5,-15),
        BackgroundColor3=eColor,BackgroundTransparency=0.15,
        TextColor3=Color3.new(1,1,1),Text="Load  →",
        Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0,Parent=Row,
    })
    new("UICorner",{CornerRadius=UDim.new(0,8),Parent=LBtn})

    -- Hover
    Row.MouseEnter:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(16,21,34)}):Play()
        TweenService:Create(LBtn,TweenInfo.new(0.15),{BackgroundTransparency=0}):Play()
    end)
    Row.MouseLeave:Connect(function()
        TweenService:Create(Row,TweenInfo.new(0.15),{BackgroundColor3=Color3.fromRGB(13,17,27)}):Play()
        TweenService:Create(LBtn,TweenInfo.new(0.15),{BackgroundTransparency=0.15}):Play()
    end)

    -- Load logic — hides hub, no overlap
    local function doLoad()
        LoadTitle.Text = eIcon.."  "..eName
        LoadSub.Text = "Downloading script..."
        LoadSub.TextColor3 = Color3.fromRGB(50,68,105)
        ProgFill.Size = UDim2.new(0,0,1,0)
        LoadPop.Visible = true

        task.spawn(function()
            -- Animate progress bar
            TweenService:Create(ProgFill,TweenInfo.new(0.6),{Size=UDim2.new(0.5,0,1,0)}):Play()
            task.wait(0.3)

            local src
            local ok1 = pcall(function() src = HttpGet(eUrl) end)

            if not ok1 or not src then
                LoadSub.Text = "❌  Download failed"
                LoadSub.TextColor3 = Color3.fromRGB(239,68,68)
                TweenService:Create(ProgFill,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(2.5); LoadPop.Visible=false
                return
            end

            TweenService:Create(ProgFill,TweenInfo.new(0.3),{Size=UDim2.new(0.85,0,1,0)}):Play()
            LoadSub.Text = "Running..."
            task.wait(0.2)

            -- Hide hub before running to avoid overlap
            Win.Visible = false
            LoadPop.Visible = false

            local ok2, err2 = pcall(function() loadstring(src)() end)

            if not ok2 then
                Win.Visible = true
                LoadPop.Visible = true
                LoadTitle.Text = "❌  Failed"
                LoadSub.Text = tostring(err2):sub(1,50)
                LoadSub.TextColor3 = Color3.fromRGB(239,68,68)
                TweenService:Create(ProgFill,TweenInfo.new(0.2),{Size=UDim2.new(0,0,1,0)}):Play()
                task.wait(3); LoadPop.Visible=false
            end
        end)
    end

    LBtn.MouseButton1Click:Connect(doLoad)
    Row.MouseButton1Click:Connect(doLoad)
end

-------------------------------------------------------------------------
-- TOGGLE + CLOSE
-------------------------------------------------------------------------
local isOpen = true

CloseBtn.MouseButton1Click:Connect(function()
    isOpen = false
    TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
        Size=UDim2.new(0,420,0,0),
        Position=UDim2.new(0.5,-210,0.5,0),
    }):Play()
    task.wait(0.25); Win.Visible=false
end)

TogBtn.MouseButton1Click:Connect(function()
    isOpen = not isOpen
    if isOpen then
        Win.Visible=true
        Win.Size=UDim2.new(0,420,0,0)
        Win.Position=UDim2.new(0.5,-210,0.5,0)
        TweenService:Create(Win,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
            Size=UDim2.new(0,420,0,540),
            Position=UDim2.new(0.5,-210,0.5,-270),
        }):Play()
    else
        TweenService:Create(Win,TweenInfo.new(0.25,Enum.EasingStyle.Quint,Enum.EasingDirection.In),{
            Size=UDim2.new(0,420,0,0),
            Position=UDim2.new(0.5,-210,0.5,0),
        }):Play()
        task.wait(0.25); Win.Visible=false
    end
end)

-- Open on start
Win.Size=UDim2.new(0,420,0,0)
Win.Position=UDim2.new(0.5,-210,0.5,0)
TweenService:Create(Win,TweenInfo.new(0.4,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{
    Size=UDim2.new(0,420,0,540),
    Position=UDim2.new(0.5,-210,0.5,-270),
}):Play()
