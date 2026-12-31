if not game:IsLoaded() then game.Loaded:Wait() end

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer       = Players.LocalPlayer

local SERVER_NAME = "fisch"
local HUB_NAME    = "XXOO_Hub"
local VERSION     = "V1.0"
local UI_TITLE    = "XXOO_" .. SERVER_NAME

pcall(function()
    local old = getgenv().XXOO
    if old then
        if old.Destroy then pcall(old.Destroy) end
        if old.Core and old.Core.Destroy then pcall(old.Core.Destroy) end
    end
    getgenv().XXOO = nil
end)

local LIB_URLS = {
    "https://raw.githubusercontent.com/Nothing5211/Exclusive/main/XXOO_WindUI_Single.lua",
    "https://cdn.jsdelivr.net/gh/Nothing5211/Exclusive@main/XXOO_WindUI_Single.lua",
}

local WindUI, usedUrl
local libErrs = {}
for i, u in ipairs(LIB_URLS) do
    local ok, s = pcall(game.HttpGet, game, u, true)
    if ok and type(s) == "string" and #s > 1000 then
        local fn, e1 = loadstring(s)
        if fn then
            local ok2, r = pcall(fn)
            if ok2 and type(r) == "table" then WindUI = r; usedUrl = u; break end
            libErrs[#libErrs+1] = ("[%d] run: %s"):format(i, tostring(r))
        else
            libErrs[#libErrs+1] = ("[%d] compile: %s"):format(i, tostring(e1))
        end
    else
        libErrs[#libErrs+1] = ("[%d] fetch fail"):format(i)
    end
    task.wait(0.05)
end
if not WindUI then
    error("[XXOO_fisch] UI 库拉取失败\n" .. table.concat(libErrs, "\n"))
end

local Layer = WindUI.Layer
print("[XXOO_" .. SERVER_NAME .. "] UI 库加载自: " .. usedUrl)

local UI_GATE = { done = false, failed = false }

local CFG = {
    Enabled = true,
    EspMaster = false,
    EspAbundance = false,
    EspRoamingCommon = false,
    EspRoamingRare = false,
    EspChest = false,
    EspMerchant = false,
    EspShipwright = false,
    EspInnkeeper = false,
    EspPlayer = false,
    EspDist = 1500,
    AutoFish = false,
    CastHoldTime = 1.3,
    ShakeDelay = 0.16,
    SpeedOn = false,
    WalkSpeed = 40,
}

local Core = nil
local Window = nil
local ThemeName = "XXOO_IceWhite"

local function applyCore()
    if not Core then return end
    for k, v in pairs(CFG) do
        if Core.CFG[k] ~= nil then Core.CFG[k] = v end
    end
end

local function getTpController()
    local ok, mod = pcall(function()
        return require(ReplicatedStorage.client.legacyControllers.TeleportController)
    end)
    return ok and mod or nil
end

local function buildUI()
    if not UI_GATE.done then return nil end
    local win = WindUI:CreateWindow({
        Title = UI_TITLE,
        Icon = "crown",
        IconThemed = true,
        Author = "Nothing",
        Size = UDim2.fromOffset(520, 400),
        Theme = ThemeName,
        Transparent = true,
    })

    local home = win:Tab({ Title = "主页", Icon = "house" })
    local about = home:Section({ Title = "关于", Icon = "info", Opened = true })
    about:Paragraph({ Title = "作者", Desc = "Nothing" })
    about:Divider()
    about:Paragraph({ Title = "版本", Desc = VERSION })
    about:Divider()
    about:Paragraph({ Title = "服务器", Desc = "菲什（Fisch）" })
    about:Divider()
    about:Paragraph({ Title = "QQ 群", Desc = "1044036638" })
    local tipSec = home:Section({ Title = "使用说明", Icon = "book", Opened = true })
    tipSec:Paragraph({ Title = "自动钓鱼用法", Desc = "站在水边面朝水面，背包里放好鱼竿，打开「启用自动钓鱼」即可自动装备、抛竿、抖饵、控杆。关闭开关会自动松开鼠标左键。" })

    local espTab = win:Tab({ Title = "ESP 透视", Icon = "eye" })
    local espSec = espTab:Section({ Title = "透视类型（自己勾选）", Icon = "eye", Opened = true })
    espSec:Toggle({ Title = "启用透视总开关", Default = CFG.EspMaster, Callback = function(v) CFG.EspMaster = v; applyCore() end })
    espSec:Toggle({ Title = "特殊鱼群海域（如 Isonade）", Default = CFG.EspAbundance, Callback = function(v) CFG.EspAbundance = v; applyCore() end })
    espSec:Toggle({ Title = "普通游动鱼群（小圆点）", Default = CFG.EspRoamingCommon, Callback = function(v) CFG.EspRoamingCommon = v; applyCore() end })
    espSec:Toggle({ Title = "稀有游动鱼群 Rare 及以上（小圆点）", Default = CFG.EspRoamingRare, Callback = function(v) CFG.EspRoamingRare = v; applyCore() end })
    espSec:Toggle({ Title = "宝箱", Default = CFG.EspChest, Callback = function(v) CFG.EspChest = v; applyCore() end })
    espSec:Toggle({ Title = "商人", Default = CFG.EspMerchant, Callback = function(v) CFG.EspMerchant = v; applyCore() end })
    espSec:Toggle({ Title = "船匠", Default = CFG.EspShipwright, Callback = function(v) CFG.EspShipwright = v; applyCore() end })
    espSec:Toggle({ Title = "旅店老板", Default = CFG.EspInnkeeper, Callback = function(v) CFG.EspInnkeeper = v; applyCore() end })
    espSec:Toggle({ Title = "玩家", Default = CFG.EspPlayer, Callback = function(v) CFG.EspPlayer = v; applyCore() end })
    espSec:Slider({
        Title = "透视最大距离",
        Value = { Min = 100, Max = 5000, Default = CFG.EspDist },
        Step = 50,
        Callback = function(v) CFG.EspDist = v; applyCore() end,
    })

    local afTab = win:Tab({ Title = "自动钓鱼", Icon = "fish" })
    local afSec = afTab:Section({ Title = "自动钓鱼", Icon = "fish", Opened = true })
    afSec:Toggle({ Title = "启用自动钓鱼", Default = CFG.AutoFish, Callback = function(v) CFG.AutoFish = v; applyCore() end })
    afSec:Slider({
        Title = "抛竿蓄力时间（秒）",
        Value = { Min = 0.2, Max = 3, Default = CFG.CastHoldTime },
        Step = 0.05,
        Callback = function(v) CFG.CastHoldTime = v; applyCore() end,
    })
    afSec:Slider({
        Title = "抖饵点击间隔（秒）",
        Value = { Min = 0.08, Max = 0.6, Default = CFG.ShakeDelay },
        Step = 0.01,
        Callback = function(v) CFG.ShakeDelay = v; applyCore() end,
    })
    local afInfo = afSec:Paragraph({ Title = "实时状态", Desc = "未开启" })
    task.spawn(function()
        while getgenv().XXOO and getgenv().XXOO.Window == win do
            task.wait(0.5)
            if Core and Core.State and afInfo and afInfo.SetDesc then
                pcall(function() afInfo:SetDesc(tostring(Core.State.AFStatus or "未开启")) end)
            end
        end
    end)

    local mvTab = win:Tab({ Title = "移动传送", Icon = "send" })
    local spSec = mvTab:Section({ Title = "移动加速", Icon = "zap", Opened = true })
    spSec:Toggle({ Title = "开启移速加快", Default = CFG.SpeedOn, Callback = function(v) CFG.SpeedOn = v; applyCore() end })
    spSec:Slider({
        Title = "移动速度",
        Value = { Min = 16, Max = 160, Default = CFG.WalkSpeed },
        Step = 2,
        Callback = function(v) CFG.WalkSpeed = v; applyCore() end,
    })
    local tpSec = mvTab:Section({ Title = "岛屿传送", Icon = "map", Opened = true })
    local islands = { "Moosewood", "Roslit Bay", "Sunstone Island", "Terrapin Island", "Snowcap Island", "Mushgrove Swamp", "Statue Of Sovereignty", "Northern Summit", "Ancient Isle", "Castaway Cliffs", "Birch Cay", "The Arch" }
    local selIsland = CFG.TargetIsland or "Moosewood"
    tpSec:Dropdown({
        Title = "选择目标岛屿",
        Values = islands,
        Value = selIsland,
        Callback = function(v) CFG.TargetIsland = tostring(v or "Moosewood") end,
    })
    tpSec:Button({
        Title = "立即传送到所选岛屿",
        Desc = "使用游戏官方传送接口",
        Callback = function()
            local name = CFG.TargetIsland or "Moosewood"
            task.spawn(function()
                local tp = getTpController()
                if tp and tp.Request then
                    pcall(function() tp:Request(name) end)
                end
            end)
        end,
    })

    local setTab = win:Tab({ Title = "设置", Icon = "settings" })
    local sUi = setTab:Section({ Title = "界面", Icon = "layout", Opened = true })
    sUi:Button({
        Title = "切换主题",
        Desc = ThemeName,
        Callback = function(btn)
            local themes = { "XXOO_IceWhite", "XXOO_SkyBlue", "XXOO_Lavender" }
            local idx = 1
            for i, t in ipairs(themes) do if t == ThemeName then idx = i % #themes + 1 break end end
            ThemeName = themes[idx]
            pcall(function() Layer.Theme(ThemeName) end)
            pcall(function() Layer.Apply(win) end)
            pcall(function() win:SetTheme(ThemeName) end)
            if btn and btn.SetDesc then pcall(function() btn:SetDesc(ThemeName) end) end
        end,
    })

    local sDanger = setTab:Section({ Title = "其他", Icon = "shield", Opened = true })
    sDanger:Button({
        Title = "一键关闭",
        Desc = "销毁脚本创建的 UI 与 ESP（不动游戏界面）",
        Callback = function()
            if getgenv().XXOO and getgenv().XXOO.Destroy then pcall(getgenv().XXOO.Destroy) end
        end,
    })

    return win
end

local XXOO_DestroyAll
XXOO_DestroyAll = function()
    pcall(function() if Core and Core.Destroy then Core.Destroy() end end)
    pcall(function() if Window and Window.Destroy then Window:Destroy() end end)
    pcall(function() if Layer and Layer.Destroy then Layer.Destroy() end end)
    local g = getgenv()
    if g.XXOO then g.XXOO.Window = nil; g.XXOO.Core = nil end
end

local function __XXOO_LoadCore()
    local src = [==[
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CollectionService = game:GetService("CollectionService")
local Workspace = workspace
local LocalPlayer = Players.LocalPlayer
local Net = require(ReplicatedStorage.packages.Net)

local CFG = {
    Enabled = true,
    EspMaster = false,
    EspAbundance = false,
    EspRoamingCommon = false,
    EspRoamingRare = false,
    EspChest = false,
    EspMerchant = false,
    EspShipwright = false,
    EspInnkeeper = false,
    EspPlayer = false,
    EspDist = 1500,
    AutoFish = false,
    CastHoldTime = 1.3,
    ShakeDelay = 0.16,
    SpeedOn = false,
    WalkSpeed = 40,
}

local State = {
    Render = false,
    ScreenGui = nil,
    Canvas = nil,
    Labels = {},
    Boxes = {},
    Dots = {},
    CacheList = {},
    CacheAt = 0,
    AFStatus = "未开启",
    AFLastShake = 0,
    AFLastCast = 0,
    AFMouseDown = false,
    AFNextScan = 0,
    AFShakeBtn = nil,
    AFReelBar = nil,
    AFReelFish = nil,
    AFReelInst = nil,
}

local VIM = game:GetService("VirtualInputManager")
local useTouchInput = false
local touchIdSeq = 1
local curTouchId = 0

local function getSafeTouchPoint()
    local vp = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
    return math.floor(vp.X * 0.35), math.floor(vp.Y * 0.72)
end

local function sendTouch(stateType)
    local x, y = getSafeTouchPoint()
    local ok = pcall(function()
        VIM:SendTouchEvent(curTouchId, stateType, x, y)
    end)
    return ok
end

local function releaseMouse()
    if State.AFMouseDown then
        if useTouchInput then
            pcall(function() sendTouch(2) end)
        else
            pcall(function() if mouse1release then mouse1release() end end)
        end
        State.AFMouseDown = false
    end
end

local function pressMouse()
    if not State.AFMouseDown then
        if type(mouse1press) == "function" and type(mouse1release) == "function" and not useTouchInput then
            local ok = pcall(function() mouse1press() end)
            if ok then
                State.AFMouseDown = true
                return
            end
        end
        useTouchInput = true
        touchIdSeq = touchIdSeq + 1
        if touchIdSeq > 50 then touchIdSeq = 1 end
        curTouchId = touchIdSeq
        local okT = sendTouch(0)
        if okT then
            State.AFMouseDown = true
        end
    end
end

local function cam() return Workspace.CurrentCamera end

local function ensureGui()
    if State.ScreenGui and State.ScreenGui.Parent then return State.ScreenGui end
    local sg = Instance.new("ScreenGui")
    sg.Name = "XXOO_Fisch_ESP"
    sg.ResetOnSpawn = false
    sg.DisplayOrder = 50
    sg.IgnoreGuiInset = true
    pcall(function() sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling end)
    local ok = pcall(function() sg.Parent = game:GetService("CoreGui") end)
    if not ok or not sg.Parent then pcall(function() sg.Parent = LocalPlayer:WaitForChild("PlayerGui") end) end
    local cv = Instance.new("Frame")
    cv.Name = "Canvas"
    cv.BackgroundTransparency = 1
    cv.Size = UDim2.fromScale(1, 1)
    cv.Parent = sg
    State.ScreenGui = sg
    State.Canvas = cv
    return sg
end

local function getLabel(pool, key, color, size)
    local l = pool[key]
    if l and l.Parent then return l end
    if not State.Canvas then ensureGui() end
    local t = Instance.new("TextLabel")
    t.Name = "ESP_L"
    t.BackgroundTransparency = 1
    t.Size = UDim2.fromOffset(240, 18)
    t.AnchorPoint = Vector2.new(0.5, 0.5)
    t.Font = Enum.Font.GothamBold
    t.TextSize = size or 14
    t.TextColor3 = color
    t.TextStrokeTransparency = 0.35
    t.Visible = false
    t.Parent = State.Canvas
    pool[key] = t
    return t
end

local function getBox(key, color)
    local b = State.Boxes[key]
    if b and b.Parent then return b end
    if not State.Canvas then ensureGui() end
    local f = Instance.new("Frame")
    f.Name = "ESP_B"
    f.BackgroundTransparency = 1
    f.Visible = false
    f.Parent = State.Canvas
    local st = Instance.new("UIStroke")
    st.Thickness = 1.5
    st.Color = color or Color3.fromRGB(255, 80, 80)
    st.Parent = f
    State.Boxes[key] = f
    return f
end

local function getDot(key, color)
    local d = State.Dots[key]
    if d and d.Parent then return d end
    if not State.Canvas then ensureGui() end
    local f = Instance.new("Frame")
    f.Name = "ESP_D"
    f.Size = UDim2.fromOffset(10, 10)
    f.AnchorPoint = Vector2.new(0.5, 0.5)
    f.BackgroundColor3 = color
    f.BorderSizePixel = 0
    f.Visible = false
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(1, 0)
    c.Parent = f
    local st = Instance.new("UIStroke")
    st.Thickness = 1.2
    st.Color = Color3.fromRGB(20, 20, 20)
    st.Transparency = 0.2
    st.Parent = f
    f.Parent = State.Canvas
    State.Dots[key] = f
    return d
end

local function worldPosOf(obj)
    if obj:IsA("BasePart") then return obj.Position end
    if obj:IsA("Model") then
        local ok, p = pcall(function() return obj:GetPivot().Position end)
        if ok then return p end
        local pp = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
        if pp then return pp.Position end
    end
    return nil
end

local function collectEspItems()
    local now = os.clock()
    if now < State.CacheAt then return State.CacheList end
    State.CacheAt = now + 0.5
    local items = {}
    local seen = {}
    State.CacheList = {}
    local function add(item, kind, text, color, size, isBox)
        if item and not seen[item] then
            seen[item] = true
            items[#items + 1] = { obj = item, kind = kind, text = text, color = color, size = size or 14, isBox = isBox }
        end
    end
    if type(CollectionService.GetTagged) == "function" then
        local okD, dyn = pcall(function() return CollectionService:GetTagged("DynamicAbundance") end)
        local okE, evt = pcall(function() return CollectionService:GetTagged("EventAbundance") end)
        local function collectZone(list)
            if okD or type(list) == "table" then
                for _, part in ipairs(list or {}) do
                    if (part:IsA("BasePart") or part:IsA("Model")) and part:IsDescendantOf(Workspace) and part.Parent then
                        add(part, "abundance", "特殊鱼群: " .. part.Name, Color3.fromRGB(255, 215, 70), 13, true)
                    end
                end
            end
        end
        if type(dyn) == "table" then collectZone(dyn) end
        if type(evt) == "table" then collectZone(evt) end
        local okR, roams = pcall(function() return CollectionService:GetTagged("RoamingFishHitbox") end)
        if type(roams) == "table" then
            for _, part in ipairs(roams) do
                if part:IsA("BasePart") and part.Parent and part.Parent.Parent then
                    local fn = tostring(part:GetAttribute("FishName") or (part.Parent and part.Parent.Name) or "鱼群")
                    local tier = part.Parent.Parent.Name or ""
                    local isRare = (tier ~= "Common" and tier ~= "")
                    local kind = isRare and "roaming_rare" or "roaming_common"
                    local col = isRare and Color3.fromRGB(255, 190, 60) or Color3.fromRGB(90, 225, 255)
                    local prefix = isRare and ("[" .. tier .. "] ") or ""
                    local itIdx = #items + 1
                    add(part, kind, prefix .. fn, col, 12, true)
                end
            end
        end
    end
    local w = Workspace:FindFirstChild("world")
    if w then
        for _, fn in ipairs({ "ActiveChestsFolder", "chests" }) do
            local cf = w:FindFirstChild(fn)
            if cf then
                for _, m in ipairs(cf:GetChildren()) do
                    if m:IsA("Model") or m:IsA("BasePart") then
                        add(m, "chest", "宝箱", Color3.fromRGB(255, 180, 50), 15, true)
                    end
                end
            end
        end
        local npcs = w:FindFirstChild("npcs")
        if npcs then
            local npcKinds = { Merchants = { "merchant", Color3.fromRGB(110, 255, 160) }, SkinMerchants = { "merchant", Color3.fromRGB(110, 255, 160) }, Shipwrights = { "shipwright", Color3.fromRGB(255, 170, 90) }, InnKeepers = { "innkeeper", Color3.fromRGB(220, 190, 255) } }
            for fn, info in pairs(npcKinds) do
                local mf = npcs:FindFirstChild(fn)
                if mf then
                    for _, m in ipairs(mf:GetChildren()) do
                        if m:IsA("Model") then
                            add(m, info[1], m.Name, info[2], 13, false)
                        end
                    end
                end
            end
        end
    end
    local tm = Workspace:FindFirstChild("active")
    if tm then
        for _, d in ipairs(tm:GetChildren()) do
            if d.Name:lower():find("merchant") then add(d, "merchant", "旅行商人", Color3.fromRGB(110, 255, 160), 14, false) end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character.Parent then
            local hum = p.Character:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                add(p.Character, "player", p.Name, Color3.fromRGB(255, 100, 100), 14, true)
            end
        end
    end
    State.CacheList = items
    return items
end

local function updateESP()
    if not State.Canvas or not State.Canvas.Parent then ensureGui() end
    local c = cam()
    if not c then return end
    local camPos = c.CFrame.Position
    local maxD = CFG.EspDist or 1500
    local want = CFG.EspMaster and CFG.Enabled
    local seen = {}
    if want then
        for _, it in ipairs(collectEspItems()) do
            local isFish = (it.kind == "abundance" or it.kind == "roaming_common" or it.kind == "roaming_rare")
            local showKind = (it.kind == "abundance" and CFG.EspAbundance)
                or (it.kind == "roaming_common" and CFG.EspRoamingCommon)
                or (it.kind == "roaming_rare" and CFG.EspRoamingRare)
                or (it.kind == "chest" and CFG.EspChest)
                or (it.kind == "merchant" and CFG.EspMerchant)
                or (it.kind == "shipwright" and CFG.EspShipwright)
                or (it.kind == "innkeeper" and CFG.EspInnkeeper)
                or (it.kind == "player" and CFG.EspPlayer)
            if showKind and it.obj.Parent then
                local pos = worldPosOf(it.obj)
                if pos then
                    local dist = (pos - camPos).Magnitude
                    if dist <= maxD then
                        local sp, on = c:WorldToViewportPoint(pos)
                        if on and sp.Z > 0 then
                            seen[it.obj] = true
                            if isFish then
                                local dot = getDot(it.obj, it.color)
                                if dot then
                                    dot.BackgroundColor3 = it.color
                                    dot.Position = UDim2.fromOffset(sp.X, sp.Y)
                                    dot.Visible = true
                                end
                                local l = getLabel(State.Labels, it.obj, it.color, it.size)
                                if l then
                                    local txt = it.text .. " [" .. math.floor(dist) .. "m]"
                                    if l.Text ~= txt then l.Text = txt end
                                    l.TextColor3 = it.color
                                    l.Position = UDim2.fromOffset(sp.X, sp.Y - 13)
                                    l.Visible = true
                                end
                            else
                                local bh = math.clamp(4500 / sp.Z, 14, 300)
                                local l = getLabel(State.Labels, it.obj, it.color, it.size)
                                if l then
                                    local txt = it.text .. " [" .. math.floor(dist) .. "m]"
                                    if l.Text ~= txt then l.Text = txt end
                                    l.TextColor3 = it.color
                                    local ly = sp.Y - ((it.kind == "player" or it.kind == "chest") and (bh * 0.5 + 8) or 0)
                                    l.Position = UDim2.fromOffset(sp.X, ly)
                                    l.Visible = true
                                end
                                if it.kind == "player" or it.kind == "chest" then
                                    local b = getBox(it.obj, it.color)
                                    if b then
                                        local w = bh * 0.6
                                        b.Size = UDim2.fromOffset(w, bh)
                                        b.Position = UDim2.fromOffset(sp.X - w / 2, sp.Y - bh / 2)
                                        b.Visible = true
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    for k, l in pairs(State.Labels) do if not seen[k] and l.Parent then l.Visible = false end end
    for k, b in pairs(State.Boxes) do if not seen[k] and b.Parent then b.Visible = false end end
    for k, d in pairs(State.Dots) do if not seen[k] and d.Parent then d.Visible = false end end
end
local function findFishingRodTool()
    local ch = LocalPlayer.Character
    local held = ch and ch:FindFirstChildOfClass("Tool")
    if held and held.Name:lower():find("rod", 1, true) then return held, true end
    local bp = LocalPlayer:FindFirstChild("Backpack")
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and t.Name:lower():find("rod", 1, true) then return t, false end
        end
    end
    return nil, false
end

local function pressShakeButton(btn)
    local fired = false
    if type(getconnections) == "function" then
        local ok, conns = pcall(getconnections, btn.Activated)
        if ok and type(conns) == "table" and #conns > 0 then
            for _, cn in ipairs(conns) do
                if cn.Function then pcall(cn.Function) end
            end
            fired = true
        end
    end
    if not fired and type(firesignal) == "function" then
        pcall(firesignal, btn.Activated)
    end
end

local function scanFishingUI()
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    State.AFShakeBtn = nil
    State.AFReelBar = nil
    State.AFReelFish = nil
    if not pg then return end
    for _, sg in ipairs(pg:GetChildren()) do
        if sg:IsA("ScreenGui") and sg.Enabled then
            local low = sg.Name:lower()
            if low:find("shake", 1, true) then
                local safe = sg:FindFirstChild("safezone", true)
                local btn = (safe and safe:FindFirstChildWhichIsA("ImageButton", true)) or sg:FindFirstChildWhichIsA("ImageButton", true)
                if btn then State.AFShakeBtn = btn end
            end
            local bar = sg:FindFirstChild("playerbar", true)
            local fish = sg:FindFirstChild("fish", true)
            if bar and fish and bar:IsA("GuiObject") and fish:IsA("GuiObject") then
                local p = sg:FindFirstChild("bar", true)
                if (p and p.Visible) or bar.Visible then
                    State.AFReelBar = bar
                    State.AFReelFish = fish
                end
            end
        end
    end
end

local function findReelInstance()
    if type(getgc) ~= "function" then return nil end
    for _, v in ipairs(getgc(true)) do
        if type(v) == "table" and type(rawget(v, "barPosition")) == "number" and type(rawget(v, "fishPosition")) == "number" and type(rawget(v, "progress")) == "number" and rawget(v, "reel_bar") ~= nil then
            return v
        end
    end
    return nil
end

local castingNow = false
local function perfectCastRemote()
    local rf = Net:RemoteFunction("FishingRod/Cast")
    local ok1, r1 = pcall(function() return rf:InvokeServer(100, true) end)
    return ok1, r1
end

local function tryCast()
    if castingNow then return end
    castingNow = true
    task.spawn(function()
        local rod, equipped = findFishingRodTool()
        if not rod then
            State.AFStatus = "背包没有鱼竿（带 Rod 的装备）"
            castingNow = false
            return
        end
        if not equipped then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then pcall(function() hum:EquipTool(rod) end) end
            task.wait(0.6)
        end
        if not CFG.AutoFish then castingNow = false; return end
        State.AFStatus = "满蓄力抛竿(100)中"
        local ok, res = perfectCastRemote()
        if not ok then
            local rf = Net:RemoteFunction("FishingRod/Cast")
            pcall(function() rf:InvokeServer(100, false) end)
            task.wait(0.15)
            pcall(function() rf:InvokeServer(100, true) end)
            State.AFStatus = "重试抛竿"
        end
        State.AFLastCast = os.clock()
        castingNow = false
    end)
end
local function autoFishStep()
    if not (CFG.AutoFish and CFG.Enabled) then
        releaseMouse()
        State.AFStatus = "未开启"
        return
    end
    local now = os.clock()
    if now >= State.AFNextScan then
        State.AFNextScan = now + 0.05
        scanFishingUI()
    end
    if State.AFShakeBtn and State.AFShakeBtn.Parent then
        releaseMouse()
        if now - State.AFLastShake >= (tonumber(CFG.ShakeDelay) or 0.16) then
            State.AFLastShake = now
            State.AFStatus = "自动抖饵中"
            pressShakeButton(State.AFShakeBtn)
        end
        return
    end
    if State.AFReelBar and State.AFReelFish and State.AFReelBar.Parent and State.AFReelFish.Parent then
        State.AFStatus = "自动拉杆中"
        local inst = State.AFReelInst
        if not inst then
            inst = findReelInstance()
            State.AFReelInst = inst
        end
        if inst then
            local fishP = inst.fishPosition or 0
            local halfB = (tonumber(inst.barSize) or 0.5) * 0.5
            local lo = (tonumber(inst.minBarPosition) or 0) + halfB * 0.2
            local hi = (tonumber(inst.maxBarPosition) or 1) - halfB * 0.2
            inst.barPosition = math.clamp(fishP, lo, hi)
        end
        return
    else
        State.AFReelInst = nil
    end
    releaseMouse()
    if now - State.AFLastCast > 2.2 then
        State.AFStatus = "准备抛竿"
        tryCast()
    else
        State.AFStatus = "等待鱼上钩"
    end
end

local function speedStep()
    if CFG.SpeedOn and CFG.Enabled then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = tonumber(CFG.WalkSpeed) or 40 end
    end
end

local function startRender()
    if State.Render then return end
    State.Render = true
    RunService:UnbindFromRenderStep("XXOO_Fisch_ESP")
    RunService:UnbindFromRenderStep("XXOO_Fisch_Speed")
    RunService:UnbindFromRenderStep("XXOO_Fisch_AF")
    RunService:BindToRenderStep("XXOO_Fisch_ESP", Enum.RenderPriority.Last.Value, function()
        pcall(updateESP)
    end)
    RunService:BindToRenderStep("XXOO_Fisch_Speed", Enum.RenderPriority.Last.Value + 1, function()
        speedStep()
    end)
    RunService:BindToRenderStep("XXOO_Fisch_AF", Enum.RenderPriority.Last.Value + 2, function()
        pcall(autoFishStep)
    end)
end

local function stopRender()
    if not State.Render then return end
    State.Render = false
    for _, n in ipairs({ "XXOO_Fisch_ESP", "XXOO_Fisch_Speed", "XXOO_Fisch_AF" }) do
        pcall(function() RunService:UnbindFromRenderStep(n) end)
    end
    releaseMouse()
    for _, l in pairs(State.Labels) do if l.Parent then l:Destroy() end end
    for _, b in pairs(State.Boxes) do if b.Parent then b:Destroy() end end
    for _, d in pairs(State.Dots) do if d.Parent then d:Destroy() end end
    State.Labels, State.Boxes, State.Dots = {}, {}, {}
    if State.ScreenGui then pcall(function() State.ScreenGui:Destroy() end) end
    State.ScreenGui = nil
    State.Canvas = nil
end

local function forceAllOff()
    for k, v in pairs(CFG) do
        if type(v) == "boolean" and k ~= "Enabled" then CFG[k] = false end
    end
end

local Core = { CFG = CFG, State = State }
function Core.Init()
    forceAllOff()
    CFG.Enabled = true
    ensureGui()
    startRender()
end
function Core.Destroy()
    CFG.AutoFish = false
    releaseMouse()
    stopRender()
    CFG.Enabled = false
end
function Core.DebugInfo()
    return { status = State.AFStatus, hasShakeBtn = State.AFShakeBtn ~= nil, hasReel = State.AFReelBar ~= nil, cacheItems = #State.CacheList, screenGui = State.ScreenGui ~= nil }
end
return Core
]==]
    local fn, e = loadstring(src)
    if not fn then error("[XXOO_fisch] Core 编译失败: " .. tostring(e)) end
    local ok, mod = pcall(fn)
    if not ok then error("[XXOO_fisch] Core 运行失败: " .. tostring(mod)) end
    return mod
end

Core = __XXOO_LoadCore()
applyCore()
getgenv().XXOO = {
    Server = SERVER_NAME,
    Hub = HUB_NAME,
    Version = VERSION,
    Cfg = CFG,
    Core = Core,
    Window = nil,
    WindUI = WindUI,
    Destroy = XXOO_DestroyAll,
}

local createAfterSplash
local windowCreating = false
createAfterSplash = function()
    if windowCreating then return end
    windowCreating = true
    UI_GATE.done = true
    local ok, err = pcall(function()
        if not Core then Core = __XXOO_LoadCore() end
        applyCore()
        if Core.Init then Core.Init() end
        Window = buildUI()
        if not Window then error("buildUI returned nil") end
        getgenv().XXOO.Window = Window
        pcall(function() Window:Open() end)
        pcall(function() if WindUI then WindUI:Notify({ Title = "XXOO", Content = "已加载", Duration = 3 }) end end)
    end)
    windowCreating = false
    if not ok then
        print("[XXOO_fisch] window create retry: " .. tostring(err))
        task.delay(2, function()
            if not Window then
                Window = nil
                windowCreating = false
                createAfterSplash()
            end
        end)
    end
end

local splashOk = pcall(function()
    Layer.Splash(nil, {
        Title = "XXOO",
        Monogram = "XO",
        Subtitle = "菲什（Fisch）",
        Welcome = "欢迎使用 XXOO",
        Duration = 1.4,
        ShowWindow = false,
        OnComplete = function()
            pcall(createAfterSplash)
        end,
    })
end)
if not splashOk then
    UI_GATE.failed = true
end

task.delay(6, function()
    if not Window then
        createAfterSplash()
    end
end)

print("[XXOO_" .. SERVER_NAME .. "] v" .. VERSION .. " loaded")

return getgenv().XXOO
