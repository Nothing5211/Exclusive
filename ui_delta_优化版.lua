if not game:IsLoaded() then game.Loaded:Wait() end
if writefile then writefile = nil end

local UI_URLS = {
    "https://cdn.jsdelivr.net/gh/Nothing5211/XOXO@main/WindUI_dist.lua",
    "https://cdn.gh-proxy.org/https://raw.githubusercontent.com/Nothing5211/XOXO/main/WindUI_dist.lua",
    "https://raw.githubusercontent.com/Nothing5211/XOXO/refs/heads/main/WindUI_dist.lua",
}

local BG_IMG = "https://cdn.jsdelivr.net/gh/Nothing5211/Photo@main/5211.jpg"

local SERVER_NAME = "delta"
local HUB_NAME = "XXOO_Hub"
local UI_TITLE = "XXOO_" .. SERVER_NAME
local VERSION = "V1.0"

do
   pcall(function()
      if _G.XXOO_ESP_CLEANUP then _G.XXOO_ESP_CLEANUP() end
      _G.XXOO_ESP_CLEANUP = nil
   end)
   pcall(function()
      game:GetService("RunService"):UnbindFromRenderStep("XXOO_AimStep")
   end)
   pcall(function()
      if _G.XXOO_NV and _G.XXOO_NV.on then
         local L = game:GetService("Lighting")
         local s = _G.XXOO_NV.saved
         if s then for k, v in pairs(s) do pcall(function() L[k] = v end) end end
         _G.XXOO_NV.on = false
         _G.XXOO_NV.saved = nil
      end
   end)
   pcall(function()
      local targets = {}
      local cg = game:GetService("CoreGui")
      if cg then for _, g in ipairs(cg:GetChildren()) do targets[#targets + 1] = g end end
      local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
      if pg then for _, g in ipairs(pg:GetChildren()) do targets[#targets + 1] = g end end
      for _, g in ipairs(targets) do
         if g:IsA("ScreenGui") and (g.Name == "XXOO_delta_Labels" or g.Name == "XXOO_ESP") then
            g:Destroy()
         end
      end
   end)
end
getgenv().XXOO_RUN_ID = (getgenv().XXOO_RUN_ID or 0) + 1
local XXOO_RUN_ID = getgenv().XXOO_RUN_ID

local function pullUI()
    local errs = {}
    for i, u in ipairs(UI_URLS) do
        local ok, s = pcall(game.HttpGet, game, u, true)
        if ok and type(s) == "string" and #s > 200 and s:sub(1,1) ~= "<" then
            local fn, lerr = loadstring(s)
            if fn then
                local ok2, lib = pcall(fn)
                if ok2 and lib then return lib, u end
                table.insert(errs, ("[%d] 执行失败: %s"):format(i, tostring(lib)))
            else
                table.insert(errs, ("[%d] 编译失败: %s"):format(i, tostring(lerr)))
            end
        else
            table.insert(errs, ("[%d] 拉取失败"):format(i))
        end
        task.wait(0.1)
    end
    warn("[XXOO_" .. SERVER_NAME .. "] WindUI 全部源失败\n" .. table.concat(errs, "\n"))
    error("[XXOO_" .. SERVER_NAME .. "] UI 无法加载")
end

local WindUI, usedUrl = pullUI()
print("[XXOO_" .. SERVER_NAME .. "] UI 加载自: " .. usedUrl)

pcall(function() WindUI.Transparent = true end)
pcall(function() WindUI.TransparencyValue = 0.15 end)
pcall(function() WindUI:ToggleTransparency(true) end)
pcall(function() WindUI:SetTheme("Midnight") end)
pcall(function() WindUI.Config.Notice = 1 end)

local THEME_LIST = { "Dark", "Midnight", "Violet", "Emerald", "Rose", "Monokai Pro" }

local themeData = {
    ["Dark"]        = { Name="Dark",        Accent=Color3.fromHex("#18181b"), Dialog=Color3.fromHex("#161616"), Outline=Color3.fromHex("#FFFFFF"), Text=Color3.fromHex("#FFFFFF"), Placeholder=Color3.fromHex("#7a7a7a"), Background=Color3.fromHex("#101010"), Button=Color3.fromHex("#52525b"), Icon=Color3.fromHex("#a1a1aa"), Toggle=Color3.fromHex("#33C759"), Slider=Color3.fromHex("#0091FF"), Checkbox=Color3.fromHex("#0091FF") },
    ["Midnight"]    = { Name="Midnight",    Accent=Color3.fromHex("#1e3a8a"), Dialog=Color3.fromHex("#0c1e42"), Outline=Color3.fromHex("#bfdbfe"), Text=Color3.fromHex("#dbeafe"), Placeholder=Color3.fromHex("#2f74d1"), Background=Color3.fromHex("#0a0f1e"), Button=Color3.fromHex("#2563eb"), Icon=Color3.fromHex("#3b82f6"), Toggle=Color3.fromHex("#2563eb"), Slider=Color3.fromHex("#3b82f6"), Checkbox=Color3.fromHex("#3b82f6") },
    ["Violet"]      = { Name="Violet",      Accent=Color3.fromHex("#6d28d9"), Dialog=Color3.fromHex("#3c1361"), Outline=Color3.fromHex("#ddd6fe"), Text=Color3.fromHex("#faf5ff"), Placeholder=Color3.fromHex("#8f7ee0"), Background=Color3.fromHex("#1e0a3e"), Button=Color3.fromHex("#7c3aed"), Icon=Color3.fromHex("#8b5cf6"), Toggle=Color3.fromHex("#7c3aed"), Slider=Color3.fromHex("#8b5cf6"), Checkbox=Color3.fromHex("#8b5cf6") },
    ["Emerald"]     = { Name="Emerald",     Accent=Color3.fromHex("#047857"), Dialog=Color3.fromHex("#022c22"), Outline=Color3.fromHex("#a7f3d0"), Text=Color3.fromHex("#ecfdf5"), Placeholder=Color3.fromHex("#3fbf8f"), Background=Color3.fromHex("#011411"), Button=Color3.fromHex("#059669"), Icon=Color3.fromHex("#10b981"), Toggle=Color3.fromHex("#059669"), Slider=Color3.fromHex("#10b981"), Checkbox=Color3.fromHex("#10b981") },
    ["Rose"]        = { Name="Rose",        Accent=Color3.fromHex("#be185d"), Dialog=Color3.fromHex("#4c0519"), Outline=Color3.fromHex("#fecdd3"), Text=Color3.fromHex("#fdf2f8"), Placeholder=Color3.fromHex("#d67aa6"), Background=Color3.fromHex("#1f0308"), Button=Color3.fromHex("#e11d48"), Icon=Color3.fromHex("#fb7185"), Toggle=Color3.fromHex("#e11d48"), Slider=Color3.fromHex("#fb7185"), Checkbox=Color3.fromHex("#fb7185") },
    ["Monokai Pro"] = { Name="Monokai Pro", Accent=Color3.fromHex("#fc9867"), Dialog=Color3.fromHex("#1e1e1e"), Outline=Color3.fromHex("#78dce8"), Text=Color3.fromHex("#fcfcfa"), Placeholder=Color3.fromHex("#6f6f6f"), Background=Color3.fromHex("#191622"), Button=Color3.fromHex("#ab9df2"), Icon=Color3.fromHex("#a9dc76"), Toggle=Color3.fromHex("#a9dc76"), Slider=Color3.fromHex("#ab9df2"), Checkbox=Color3.fromHex("#ab9df2") },
}

local GRADIENT = {
    Enabled = true,
    ColorTop = Color3.fromHex("#1a1a2e"),
    ColorBot = Color3.fromHex("#16213e"),
    Rotation = 45,
    Transparency = 0.35,
}

local function makeDraggable(window, dragTarget)
    if not dragTarget then return false end
    local UIS = game:GetService("UserInputService")
    local dragging, dragStart, startPos = false, nil, nil
    dragTarget.InputBegan:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1
           and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local barTop = dragTarget.AbsolutePosition.Y
        local barH = dragTarget.AbsoluteSize.Y
        local relY = input.Position.Y - barTop
        if relY < 0 or relY > math.min(barH, 32) then return end
        dragging = true
        dragStart = input.Position
        startPos = window.Position
    end)
    UIS.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement
           and input.UserInputType ~= Enum.UserInputType.Touch then return end
        local delta = input.Position - dragStart
        if math.abs(delta.X) < 3 and math.abs(delta.Y) < 3 then return end
        window.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
           or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return true
end

local function findWindowParts(sg)
    local mainFrame, topbar = nil, nil
    local tagged = false
    for _, d in ipairs(sg:GetDescendants()) do
        if d:IsA("TextLabel") and d.Text == HUB_NAME then
            tagged = true
        end
        if d:IsA("Frame") or d:IsA("TextButton") then
            if d.Name == "Main" then mainFrame = mainFrame or d end
            if d.Name == "Topbar" or d.Name == "MainBar" or d.Name == "Titlebar" then
                topbar = topbar or d
            end
        end
    end
    if not tagged then return nil, nil end
    return mainFrame, topbar
end

local function applyGradient(container)
    if not GRADIENT.Enabled then return false end
    for _, obj in ipairs(container:GetDescendants()) do
        if obj:IsA("Frame") and (obj.Name == "Main" or obj.Name == "WindowBackground" or obj.Name == "Background") then
            local g = obj:FindFirstChild("WantedGradient")
            if g then
                g.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, GRADIENT.ColorTop),
                    ColorSequenceKeypoint.new(1, GRADIENT.ColorBot),
                })
                g.Rotation = GRADIENT.Rotation
                g.Transparency = NumberSequence.new(GRADIENT.Transparency)
            else
                local grad = Instance.new("UIGradient")
                grad.Name = "WantedGradient"
                grad.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, GRADIENT.ColorTop),
                    ColorSequenceKeypoint.new(1, GRADIENT.ColorBot),
                })
                grad.Rotation = GRADIENT.Rotation
                grad.Transparency = NumberSequence.new(GRADIENT.Transparency)
                grad.Parent = obj
            end
            return true
        end
    end
    return false
end

local Confirmed = false

WindUI:Popup({
    Title = UI_TITLE,
    IconThemed = true,
    Icon = "crown",
    Content = "欢迎使用 XXOO_Hub\n你的支持是我们更新的动力",
    Buttons = {
        { Title = "取消", Callback = function() end, Variant = "Secondary" },
        { Title = "执行", Icon = "arrow-right",
          Callback = function() Confirmed = true; createUI() end, Variant = "Primary" },
    },
})

_G.XXOO_NV = _G.XXOO_NV or { on = false, saved = nil }

local DAY_KEYS = {
   "ClockTime", "Brightness", "Ambient", "OutdoorAmbient", "GlobalShadows",
   "EnvironmentDiffuseScale", "EnvironmentSpecularScale", "ExposureCompensation",
   "FogStart", "FogEnd", "FogColor",
}

local function daySave()
   local L = game:GetService("Lighting")
   local s = { props = {}, children = {} }
   for _, k in ipairs(DAY_KEYS) do
      local ok, v = pcall(function() return L[k] end)
      if ok then s.props[k] = v end
   end
   for _, c in ipairs(L:GetChildren()) do
      local t = c.ClassName
      if t == "ColorCorrectionEffect" or t == "BlurEffect" or t == "BloomEffect" or t == "DepthOfFieldEffect" or t == "SunRaysEffect" or t == "Atmosphere" or t == "Sky" then
         local entry = {}
         if c:IsA("PostEffect") then
            local okE, vE = pcall(function() return c.Enabled end)
            if okE then entry.Enabled = vE end
         end
         if c:IsA("Atmosphere") then
            entry.Density = c.Density; entry.Glare = c.Glare; entry.Haze = c.Haze; entry.Visibility = c.Visibility
         end
         s.children[c] = entry
      end
   end
   return s
end

local function dayApply()
   local L = game:GetService("Lighting")
   pcall(function()
      L.ClockTime = 12
      L.Brightness = 3
      L.Ambient = Color3.fromRGB(160, 160, 160)
      L.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
      L.GlobalShadows = false
      L.EnvironmentDiffuseScale = 1
      L.EnvironmentSpecularScale = 0.5
      L.ExposureCompensation = 0.4
      L.FogStart = 100000
      L.FogEnd = 200000
      for _, c in ipairs(L:GetChildren()) do
         if c:IsA("ColorCorrectionEffect") and (c.Name == "NVGColorCorrection" or c.Name == "Fullbright" or c.Name == "PostEffects" or c.Name == "LowHealthEffect") then
            pcall(function() c.Enabled = false end)
         elseif c:IsA("BlurEffect") then
            pcall(function() c.Enabled = false end)
         elseif c:IsA("Atmosphere") then
            pcall(function() c.Density = 0; c.Haze = 0; c.Glare = 0 end)
         end
      end
      local fb = L:FindFirstChild("Fullbright")
      if fb and fb:IsA("ColorCorrectionEffect") then
         fb.Enabled = true
         fb.Brightness = 0.15
         fb.Contrast = 0.1
         fb.Saturation = 0.05
      end
   end)
end

local function dayRestore()
   local L = game:GetService("Lighting")
   local s = _G.XXOO_NV.saved
   if not s then return end
   if s.props then
      for k, v in pairs(s.props) do pcall(function() L[k] = v end) end
   end
   if s.children then
      for c, entry in pairs(s.children) do
         if c and c.Parent then
            pcall(function()
               if entry.Enabled ~= nil then c.Enabled = entry.Enabled end
               if entry.Density then c.Density = entry.Density end
               if entry.Haze then c.Haze = entry.Haze end
               if entry.Glare then c.Glare = entry.Glare end
               if entry.Visibility then c.Visibility = entry.Visibility end
            end)
         end
      end
   end
end

local function setNightVision(on)
   local nv = _G.XXOO_NV
   if on then
      if not nv.on then nv.saved = daySave() end
      nv.on = true
      dayApply()
   else
      if nv.on then dayRestore() end
      nv.on = false
      nv.saved = nil
   end
end

_G.XXOO_NV_TOGGLE = setNightVision

local function nvSync()
   local cfg = _G.XXOO_CFG
   local want = (cfg and cfg.NightVision and true or false)
   local nv = _G.XXOO_NV
   if want then
      if not nv.on then nv.saved = daySave(); nv.on = true end
      pcall(dayApply)
   elseif nv.on then
      pcall(dayRestore)
      nv.on = false
      nv.saved = nil
   end
end

local recoilHooked = false
local function ensureRecoilHook()
   if recoilHooked then return end
   local ok, fps = pcall(function() return require(game.ReplicatedStorage.Modules.FPS) end)
   if not ok or type(fps) ~= "table" or type(fps.updateClient) ~= "function" then return end
   vanilla_updateClient = fps.updateClient
   fps.updateClient = function(self, dt)
      local cfg = _G.XXOO_CFG
      if cfg and cfg.NoRecoil and self and self.springs then
         local sp = self.springs
         for _, nm in ipairs({"recoilRot", "recoilPos", "cameraRecoil"}) do
            local s = sp[nm]
            if s then
               s.Position = Vector3.new(0, 0, 0)
               s.Velocity = Vector3.new(0, 0, 0)
            end
         end
      end
      return vanilla_updateClient(self, dt)
   end
   recoilHooked = true
end
_G.XXOO_RECOIL_ENSURE = ensureRecoilHook

_G.XXOO_AIM = _G.XXOO_AIM or { conn = nil, enabled = false }

local lastWepFire = 0
local _touchFire = false
local _touchScoped = false
do
   local UIS = game:GetService("UserInputService")
   local touches = {}
   UIS.TouchStarted:Connect(function(t, gp)
      touches[t] = t
   end)
   UIS.TouchEnded:Connect(function(t)
      touches[t] = nil
   end)
   local RS = game:GetService("RunService")
   RS.Heartbeat:Connect(function()
      local cnt = 0
      local rightSide = false
      local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
      for _, t in pairs(touches) do
         cnt = cnt + 1
         local p = t.Position
         if p.X > vp.X * 0.6 and p.Y > vp.Y * 0.45 then rightSide = true end
      end
      _touchFire = rightSide
      _touchScoped = cnt >= 2 and not rightSide
   end)
   local lastAmmo = nil
   local lastW = nil
   RS.Heartbeat:Connect(function()
      local ch = game.Players.LocalPlayer.Character
      if not ch then return end
      for _, c in ipairs(ch:GetChildren()) do
         if c:IsA("Model") and c:GetAttribute("Ammo_Server") ~= nil then
            if c ~= lastW then lastW = c; lastAmmo = nil end
            local ammo = c:GetAttribute("Ammo_Server")
            if type(ammo) == "number" and lastAmmo and ammo < lastAmmo then lastWepFire = os.clock() end
            if type(ammo) == "number" then lastAmmo = ammo end
         end
      end
   end)
end

local function getHoldKey(keyName)
   local UIS = game:GetService("UserInputService")
   if keyName == "RightButton" then
      return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
   elseif keyName == "LeftButton" then
      return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
   elseif keyName ~= nil then
      local ok, kc = pcall(function()
         return Enum.KeyCode[keyName]
      end)
      if ok and kc then return UIS:IsKeyDown(kc) end
   end
   return false
end


local fpsCache = { mod = nil, weapons = nil, at = 0 }
local function getActiveWeaponObj()
    local ch = game.Players.LocalPlayer.Character
    if not ch then return nil end
    if fpsCache.weapons and os.clock() - fpsCache.at < 3 then
        for _, w in pairs(fpsCache.weapons) do
            local ok, inst = pcall(function() return w.character end)
            if ok and inst == ch then
                local eq = true
                local okEq, vEq = pcall(function() return w.isEquipped end)
                if okEq and vEq == false then eq = false end
                if eq then return w end
            end
        end
    end
    local okReq, fpsMod = pcall(function() return require(game.ReplicatedStorage.Modules.FPS) end)
    if not okReq or type(fpsMod) ~= "table" then return nil end
    fpsCache.mod = fpsMod
    fpsCache.at = os.clock()
    local weps = {}
    local okGc, gcList = pcall(function() return getgc(true) end)
    if okGc and type(gcList) == "table" then
        for _, v in ipairs(gcList) do
            if type(v) == "table" and rawget(v, "springs") ~= nil and rawget(v, "isAiming") ~= nil and rawget(v, "character") ~= nil then
                if rawget(v, "character") == ch then weps[#weps + 1] = v end
            end
        end
    end
    fpsCache.weapons = weps
    for _, w in ipairs(weps) do
        local eq = true
        local okEq, vEq = pcall(function() return w.isEquipped end)
        if okEq and vEq == false then eq = false end
        if eq then return w end
    end
    return nil
end

local SCOPE_ATTRS = { "isAiming", "Aiming", "AimDown", "Scoped", "Aim", "ADS", "AltLook" }
local SCOPE_VALUES = { "AimDown", "Aiming", "Aim", "Scoped", "isAiming", "ADS" }

local function anyAttrTrue(obj)
   if not obj then return false end
   for _, nm in ipairs(SCOPE_ATTRS) do
      local ok, v = pcall(function() return obj:GetAttribute(nm) end)
      if ok and v == true then return true end
   end
   return false
end

local function toolScoped(ch)
   if not ch then return false end
   for _, tool in ipairs(ch:GetChildren()) do
      if tool:IsA("Tool") then
         if anyAttrTrue(tool) then return true end
         local vals = tool:FindFirstChild("Values")
         if vals then
            for _, nm in ipairs(SCOPE_VALUES) do
               local b = vals:FindFirstChild(nm)
               if b and b.Value == true then return true end
            end
         end
      end
   end
   return false
end

local function isScoped(ch)
   if not ch then return false end
   local w = getActiveWeaponObj()
   if w then
      local okA, vA = pcall(function() return w.isAiming end)
      if okA and vA == true then return true end
   end
   if anyAttrTrue(ch) then return true end
   local hum = ch:FindFirstChildOfClass("Humanoid")
   if anyAttrTrue(hum) then return true end
   if toolScoped(ch) then return true end
   local UIS = game:GetService("UserInputService")
   local ok, pressed = pcall(function()
      return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
   end)
   if ok and pressed then return true end
   return _touchScoped == true
end

local function isFiringNow(ch)
   if os.clock() - lastWepFire < 0.15 then return true end
   local w = getActiveWeaponObj()
   if w then
      local okF, vF = pcall(function() return w._FireRequest end)
      if okF and vF == true then return true end
   end
   local UIS = game:GetService("UserInputService")
   local ok, pressed = pcall(function()
      return UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
   end)
   if ok and pressed then return true end
   if _touchFire == true then return true end
   if ch then
      local tool = ch:FindFirstChildOfClass("Tool")
      if tool then
         if tool:GetAttribute("Firing") == true then return true end
         local vals = tool:FindFirstChild("Values")
         if vals then
            for _, nm in ipairs({ "Firing", "Trigger", "Shooting", "Fire" }) do
               local b = vals:FindFirstChild(nm)
               if b and b.Value == true then return true end
            end
         end
      end
   end
   return false
end

local function aimTriggerActive(cfg)
   local mode = cfg.AimbotTrigger or "HoldKey"
   local plr = game.Players.LocalPlayer
   local ch = plr.Character
   if mode == "Fire" then
      return isFiringNow(ch)
   elseif mode == "Aim" then
      return isScoped(ch)
   elseif mode == "FireAim" then
      return isFiringNow(ch) or isScoped(ch)
   elseif mode == "Always" then
      return true
   end
   return getHoldKey(cfg.AimbotKey)
end
local function aimFindTarget(cam, myPos)
   local cfg = _G.XXOO_CFG
   if not cfg then return nil end
   local fov = cfg.AimbotFOV or 120
   local partName = cfg.AimbotPart or "Head"
   local wallCheck = cfg.AimbotWallCheck == true
   local vp = cam.ViewportSize
   local center = Vector2.new(vp.X / 2, vp.Y / 2)

   local best = nil
   local bestDist = fov

   local myChar = game.Players.LocalPlayer.Character
   local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
   local myWorldPos = myRoot and myRoot.Position
   local maxDist = cfg.AimbotMaxDist or 500

   local function consider(char, isPlayer)
      local hum = char:FindFirstChildOfClass("Humanoid")
      if not hum or hum.Health <= 0 then return end
      local part = char:FindFirstChild(partName) or char:FindFirstChild("Head") or char:FindFirstChild("UpperTorso")
      if not part or not part:IsA("BasePart") then return end

      if myWorldPos then
         local dist3d = (part.Position - myWorldPos).Magnitude
         if dist3d > maxDist then return end
      end
      local sp, on = cam:WorldToViewportPoint(part.Position)
      if not on or sp.Z <= 0 then return end
      local screenDist = (Vector2.new(sp.X, sp.Y) - center).Magnitude
      if screenDist >= bestDist then return end

      if wallCheck then
         local params = RaycastParams.new()
         params.FilterType = Enum.RaycastFilterType.Exclude
         local myChar = game.Players.LocalPlayer.Character
         params.FilterDescendantsInstances = { myChar, cam }
         local ray = workspace:Raycast(cam.CFrame.Position, part.Position - cam.CFrame.Position, params)
         if ray and ray.Instance ~= part and not ray.Instance:IsDescendantOf(char) then
            return
         end
      end
      bestDist = screenDist
      best = part
   end

   local wantPlayer = cfg.AimbotTargetPlayer == true
   local wantNpc = cfg.AimbotTargetNpc == true
   if not wantPlayer and not wantNpc then wantPlayer = true end

   if wantPlayer then
      for _, plr in ipairs(game:GetService("Players"):GetPlayers()) do
         if plr ~= game.Players.LocalPlayer and plr.Character then
            consider(plr.Character, true)
         end
      end
   end

   if wantNpc then
      local az = workspace:FindFirstChild("AiZones")
      if az then
         for _, zone in ipairs(az:GetChildren()) do
            for _, m in ipairs(zone:GetChildren()) do
               if m:IsA("Model") then consider(m, false) end
            end
         end
      end
   end

   return best
end

local fovCircle = nil
local function drawFovCircle(cam, cfg)
   if not cfg.AimbotDrawFOV then
      if fovCircle then fovCircle.Visible = false end
      return
   end
   if not fovCircle then
      local ok, c = pcall(function()
         local circ = Drawing.new("Circle")
         circ.Thickness = 1.5
         circ.NumSides = 60
         circ.Filled = false
         circ.Color = Color3.fromRGB(255, 120, 220)
         circ.Transparency = 0.8
         return circ
      end)
      if ok and c then fovCircle = c end
   end
   if not fovCircle then return end
   local vp = cam.ViewportSize
   pcall(function()
      fovCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
      fovCircle.Radius = cfg.AimbotFOV or 120
      fovCircle.Visible = true
   end)
end
_G.XXOO_DRAW_FOV = drawFovCircle

local function aimStep()
   local cfg = _G.XXOO_CFG
   if not cfg then return end
   local cam = workspace.CurrentCamera
   if not cam then return end
   if cfg.AimbotDrawFOV then
      pcall(drawFovCircle, cam, cfg)
   elseif fovCircle then
      fovCircle.Visible = false
   end
   if not cfg.Aimbot then return end
   if not aimTriggerActive(cfg) then return end

   local cam = workspace.CurrentCamera
   if not cam then return end
   local target, tVel, tDist = aimFindTarget(cam, nil)
   if not target or not target.Parent then return end

   local camPos = cam.CFrame.Position
   local aimPos = target.Position
   if cfg.AimbotPredictOn ~= false and (tonumber(cfg.AimbotPredict) or 0) > 0 and tVel then
      local lead = (tDist / 1800) * (tonumber(cfg.AimbotPredict) or 55) / 100
      aimPos = aimPos + tVel * lead
   end
   local delta = aimPos - camPos
   local mag = delta.Magnitude
   if mag < 0.1 or mag ~= mag then return end
   local dir = delta / mag
   local newCF = CFrame.lookAt(camPos, camPos + dir)
   local s = tonumber(cfg.AimbotSmooth) or 0.25
   local alpha = math.clamp(1 - math.exp(-math.max(1, s * 35) * 0.016), 0.03, 1)
   local lerped = cam.CFrame:Lerp(newCF, alpha)
   if lerped.Position.X == lerped.Position.X then
      cam.CFrame = lerped
   end
end

_G.XXOO_AIM_STEP = aimStep

local AIM_STEP_NAME = "XXOO_AimStep"
local aimConn = nil
local function aimSync()
   local cfg = _G.XXOO_CFG
   local on = cfg and cfg.Aimbot and true or false
   local RS = game:GetService("RunService")
   if on and not aimConn then
      local ok = pcall(function()
         RS:BindToRenderStep(AIM_STEP_NAME, Enum.RenderPriority.Camera.Value + 3, aimStep)
      end)
      if ok then
         aimConn = true
         _G.XXOO_AIM.conn = AIM_STEP_NAME
         _G.XXOO_AIM.enabled = true
      end
   elseif not on and aimConn then
      pcall(function() RS:UnbindFromRenderStep(AIM_STEP_NAME) end)
      aimConn = nil
      _G.XXOO_AIM.conn = nil
      _G.XXOO_AIM.enabled = false
   end
end
_G.XXOO_AIM_SYNC = aimSync

local function startESP()
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer
    local RS = game:GetService("RunService")
    local WS = workspace

    local ITEM_CN = {
       ["762x25AP"] = "7.62穿甲弹", ["AramidFabric"] = "芳纶纤维", ["Bandage"] = "绷带",
       ["Beans"] = "豆子罐头", ["BloxyCola"] = "Bloxy可乐", ["Bolts"] = "螺栓",
       ["CatfrogSoda"] = "猫蛙汽水", ["ChocolateBar"] = "巧克力棒", ["Cologne"] = "古龙水",
       ["CondensedMilk"] = "炼乳", ["CopperCoil"] = "铜线圈", ["DuctTape"] = "胶带",
       ["FuelingStationKey"] = "加油站钥匙", ["GoldenTicket"] = "黄金票", ["Jerky"] = "肉干",
       ["LightBulb"] = "灯泡", ["MatchBox"] = "火柴盒", ["NaCl"] = "食盐",
       ["Nails"] = "钉子", ["Nuts"] = "坚果", ["RPG7"] = "RPG-7",
       ["Rags"] = "破布", ["ResKola"] = "救援可乐", ["SSD"] = "固态硬盘",
       ["Soap"] = "肥皂", ["Teapot"] = "茶壶", ["VillageKey"] = "村庄钥匙",
       ["WaterBottle"] = "水瓶", ["Wrench"] = "扳手",
    }

    local CFG = _G.XXOO_CFG or {}
    _G.XXOO_CFG = CFG

    local skelCache, npcCache, itemCache, bagCache = {}, {}, {}, {}
    local conns = {}

    local gui = Instance.new("ScreenGui")
    gui.Name = "XXOO_delta_Labels"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999
    gui.Parent = game:GetService("CoreGui")

    local function newLabel(col, size)
       local lbl = Instance.new("TextLabel")
       lbl.BackgroundTransparency = 1
       lbl.TextColor3 = col
       lbl.TextStrokeTransparency = 1
       lbl.TextSize = size or 13
       lbl.Font = Enum.Font.SourceSansBold
       lbl.Text = ""
       lbl.Visible = false
       lbl.Size = UDim2.new(0, 160, 0, 16)
       lbl.Position = UDim2.new(0, -999, 0, -999)
       lbl.AnchorPoint = Vector2.new(0.5, 1)
       lbl.Parent = gui
       return lbl
    end

    local function getPlayerEntry(char)
       local e = skelCache[char]
       if not e then
          e = { lines = {}, labels = {}, _vis = false }
          for i = 1, 14 do
             local ln = Drawing.new("Line")
             ln.Thickness = 1; ln.Color = Color3.fromRGB(80,255,120); ln.Visible = false
             e.lines[i] = ln
          end
          local box = Drawing.new("Square")
          box.Thickness = 1.5; box.Filled = false; box.Color = Color3.fromRGB(80,255,120); box.Visible = false
          e.box = box
          e.labels.name = newLabel(Color3.fromRGB(255,255,255), 13)
          e.labels.dist = newLabel(Color3.fromRGB(200,200,200), 12)
          e.labels.hp   = newLabel(Color3.fromRGB(255,90,90), 12)
          skelCache[char] = e
       end
       return e
    end

    local function getNpcEntry(m)
       local e = npcCache[m]
       if not e then
          local box = Drawing.new("Square")
          box.Thickness = 1.5; box.Filled = false; box.Color = Color3.fromRGB(255,170,60); box.Visible = false
          e = { box = box, labels = {}, _vis = false }
          e.labels.name = newLabel(Color3.fromRGB(255,200,120), 13)
          e.labels.dist = newLabel(Color3.fromRGB(220,220,220), 12)
          e.labels.hp   = newLabel(Color3.fromRGB(255,90,90), 12)
          npcCache[m] = e
       end
       return e
    end

    local function getItemEntry(m)
       local e = itemCache[m]
       if not e then
          local dot = Drawing.new("Circle")
          dot.Radius = 2.5; dot.Thickness = 1; dot.Filled = true
          dot.Color = Color3.fromRGB(120,220,255); dot.Visible = false
          e = { dot = dot, labels = {}, _vis = false }
          e.labels.name = newLabel(Color3.fromRGB(150,220,255), 12)
          e.labels.dist = newLabel(Color3.fromRGB(160,190,210), 11)
          itemCache[m] = e
       end
       return e
    end

    local function getBagEntry(m)
       local e = bagCache[m]
       if not e then
          local dot = Drawing.new("Circle")
          dot.Radius = 3; dot.Thickness = 1; dot.Filled = true
          dot.Color = Color3.fromRGB(190,110,255); dot.Visible = false
          e = { dot = dot, labels = {} }
          e.labels.name = newLabel(Color3.fromRGB(200,150,255), 12)
          e.labels.dist = newLabel(Color3.fromRGB(180,160,220), 11)
          bagCache[m] = e
       end
       return e
    end

    local function vp(pos, cam)
       local p, on = cam:WorldToViewportPoint(pos)
       return p, on and p.Z > 0
    end

    local function setLabel(lbl, text, x, y, visible)
       if not visible then
          if lbl.Visible then lbl.Visible = false end
          return
       end
       if lbl.Text ~= text then lbl.Text = text end
       lbl.Position = UDim2.fromOffset(x, y)
       lbl.Visible = true
    end

    local BONES = {
       {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
       {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
       {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
       {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
       {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"},
    }

    local lastClean = os.clock()
    local function rebuildCheck()
        if os.clock() - lastClean < 1.5 then return end
        lastClean = os.clock()
        for k, e in pairs(skelCache) do
            if not k or not k.Parent then
                for _, ln in ipairs(e.lines) do pcall(function() ln:Remove() end) end
                if e.box then pcall(function() e.box:Remove() end) end
                for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
                skelCache[k] = nil
            end
        end
        for k, e in pairs(npcCache) do
            if not k or not k.Parent then
                pcall(function() e.box:Remove() end)
                for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
                npcCache[k] = nil
            end
        end
        for k, e in pairs(itemCache) do
            if not k or not k.Parent then
                pcall(function() e.dot:Remove() end)
                for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
                itemCache[k] = nil
            end
        end
        for k, e in pairs(bagCache) do
            if not k or not k.Parent then
                pcall(function() e.dot:Remove() end)
                for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
                bagCache[k] = nil
            end
        end
    end
    local function render()
       pcall(rebuildCheck)
       pcall(nvSync)
       pcall(aimSync)
       pcall(ensureRecoilHook)
       local cam = workspace.CurrentCamera
       if not cam then return end
       local myChar = LP.Character
       local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
       local myPos = myHRP and myHRP.Position

       for _, e in pairs(skelCache) do
          for i = 1, #e.lines do if e.lines[i].Visible then e.lines[i].Visible = false end end
          if e.box.Visible then e.box.Visible = false end
          if e.labels.name.Visible then e.labels.name.Visible = false end
          if e.labels.dist.Visible then e.labels.dist.Visible = false end
          if e.labels.hp.Visible then e.labels.hp.Visible = false end
       end
       for _, e in pairs(npcCache) do
          if e.box.Visible then e.box.Visible = false end
          if e.labels.name.Visible then e.labels.name.Visible = false end
          if e.labels.dist.Visible then e.labels.dist.Visible = false end
          if e.labels.hp.Visible then e.labels.hp.Visible = false end
       end
       for _, e in pairs(itemCache) do
          if e.dot.Visible then e.dot.Visible = false end
          if e.labels.name.Visible then e.labels.name.Visible = false end
          if e.labels.dist.Visible then e.labels.dist.Visible = false end
       end
       for _, e in pairs(bagCache) do
          if e.dot.Visible then e.dot.Visible = false end
          if e.labels.name.Visible then e.labels.name.Visible = false end
          if e.labels.dist.Visible then e.labels.dist.Visible = false end
       end
       if not myPos then return end
       local maxD = CFG.MaxDist or 5000

       for _, plr in ipairs(Players:GetPlayers()) do
          if plr ~= LP then
             local c = plr.Character
             local hum = c and c:FindFirstChildOfClass("Humanoid")
             if c and hum and hum.Health > 0 then
                local head = c:FindFirstChild("Head")
                local hrp = c:FindFirstChild("HumanoidRootPart")
                local d = hrp and (hrp.Position - myPos).Magnitude or 0
                if head and hrp and d <= maxD then
                   local e = getPlayerEntry(c)
                   if CFG.PlayerSkeleton then
                      for i, bp in ipairs(BONES) do
                         local a = c:FindFirstChild(bp[1]); local b = c:FindFirstChild(bp[2])
                         local ln = e.lines[i]
                         if ln and a and b and a:IsA("BasePart") and b:IsA("BasePart") then
                            local pa, oa = vp(a.Position, cam)
                            local pb, ob = vp(b.Position, cam)
                            if oa and ob then
                               ln.From = Vector2.new(pa.X, pa.Y)
                               ln.To = Vector2.new(pb.X, pb.Y)
                               ln.Visible = true
                            end
                         end
                      end
                   end
                   local hrpPos = hrp.Position
                   local headPos = head.Position
                   local lf = c:FindFirstChild("LeftFoot")
                   local rf = c:FindFirstChild("RightFoot")
                   local lowY = hrpPos.Y - 2.8
                   if lf then lowY = math.min(lowY, lf.Position.Y - (lf.Size and lf.Size.Y or 0.3) / 2) end
                   if rf then lowY = math.min(lowY, rf.Position.Y - (rf.Size and rf.Size.Y or 0.3) / 2) end
                   local topY = headPos.Y + (head.Size and head.Size.Y or 0.6) / 2 + 0.15
                   local topPos = Vector3.new(headPos.X, topY, headPos.Z)
                   local botPos = Vector3.new(hrpPos.X, lowY, hrpPos.Z)
                   local hp, oh = vp(topPos, cam)
                   local bp2, ob2 = vp(botPos, cam)
                   if oh and ob2 then
                      if CFG.PlayerBox then
                         local h = math.abs(bp2.Y - hp.Y)
                         local w = h * 0.62
                         e.box.Size = Vector2.new(w, h)
                         e.box.Position = Vector2.new(hp.X - w/2, hp.Y)
                         e.box.Visible = true
                      end
                      setLabel(e.labels.name, plr.Name, hp.X, hp.Y - 18, CFG.PlayerName)
                      setLabel(e.labels.hp, math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth), hp.X, hp.Y - 32, CFG.PlayerHealth)
                      setLabel(e.labels.dist, math.floor(d) .. "m", hp.X, bp2.Y + 16, CFG.PlayerDist)
                   end
                end
             end
          end
       end

       local az = WS:FindFirstChild("AiZones")
       if az then
          for _, zone in ipairs(az:GetChildren()) do
             for _, m in ipairs(zone:GetChildren()) do
                if m:IsA("Model") then
                   local hum = m:FindFirstChildOfClass("Humanoid")
                   if hum and hum.Health > 0 then
                      local head = m:FindFirstChild("Head")
                      local hrp = m:FindFirstChild("HumanoidRootPart")
                      local d = hrp and (hrp.Position - myPos).Magnitude or 0
                      if head and hrp and d <= maxD then
                         local e = getNpcEntry(m)
                         local hrpPos = hrp.Position
                         local headPos = head.Position
                         local lf = m:FindFirstChild("LeftFoot")
                         local rf = m:FindFirstChild("RightFoot")
                         local lowY = hrpPos.Y - 2.8
                         if lf then lowY = math.min(lowY, lf.Position.Y - (lf.Size and lf.Size.Y or 0.3) / 2) end
                         if rf then lowY = math.min(lowY, rf.Position.Y - (rf.Size and rf.Size.Y or 0.3) / 2) end
                         local topY = headPos.Y + (head.Size and head.Size.Y or 0.6) / 2 + 0.15
                         local topPos = Vector3.new(headPos.X, topY, headPos.Z)
                         local botPos = Vector3.new(hrpPos.X, lowY, hrpPos.Z)
                         local pt, ot = vp(topPos, cam)
                         local pb, ob = vp(botPos, cam)
                         if ot and ob then
                            if CFG.NpcBox then
                               local h = math.abs(pb.Y - pt.Y)
                               local w = h * 0.6
                               e.box.Size = Vector2.new(w, h)
                               e.box.Position = Vector2.new(pt.X - w/2, pt.Y)
                               e.box.Visible = true
                            end
                            setLabel(e.labels.name, "AI", pt.X, pt.Y - 18, CFG.NpcName)
                            setLabel(e.labels.hp, math.floor(hum.Health) .. "/" .. math.floor(hum.MaxHealth), pt.X, pt.Y - 32, CFG.NpcHealth)
                            setLabel(e.labels.dist, math.floor(d) .. "m", pt.X, pb.Y + 16, CFG.NpcDist)
                         end
                      end
                   end
                end
             end
          end
       end

       local di = WS:FindFirstChild("DroppedItems")
       if di then
          for _, m in ipairs(di:GetChildren()) do
             if m:IsA("Model") then
                local isItem = ITEM_CN[m.Name] ~= nil
                local isBag = #m:GetChildren() > 12
                local part = m:FindFirstChildWhichIsA("BasePart")
                if part then
                   local d = (part.Position - myPos).Magnitude
                   if d <= maxD then
                      local pt, ot = vp(part.Position, cam)
                      if ot then
                         if isBag then
                            if CFG.BagDot then
                               local e = getBagEntry(m)
                               e.dot.Position = Vector2.new(pt.X, pt.Y)
                               e.dot.Visible = true
                               setLabel(e.labels.name, m.Name, pt.X, pt.Y - 10, CFG.BagName)
                               setLabel(e.labels.dist, math.floor(d) .. "m", pt.X, pt.Y + 8, CFG.BagDist)
                            end
                         elseif isItem then
                            if CFG.ItemDot then
                               local e = getItemEntry(m)
                               e.dot.Position = Vector2.new(pt.X, pt.Y)
                               e.dot.Visible = true
                               setLabel(e.labels.name, ITEM_CN[m.Name], pt.X, pt.Y - 10, CFG.ItemName)
                               setLabel(e.labels.dist, math.floor(d) .. "m", pt.X, pt.Y + 8, CFG.ItemDist)
                            end
                         end
                      end
                   end
                end
             end
          end
       end

       for char, e in pairs(skelCache) do
          if not char.Parent then
             for _, ln in ipairs(e.lines) do pcall(function() ln:Remove() end) end
             if e.box then pcall(function() e.box:Remove() end) end
             for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
             skelCache[char] = nil
          end
       end
       for npc, e in pairs(npcCache) do
          if not npc.Parent then
             pcall(function() e.box:Remove() end)
             for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
             npcCache[npc] = nil
          end
       end
       for obj, e in pairs(itemCache) do
          if not obj.Parent then
             pcall(function() e.dot:Remove() end)
             for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
             itemCache[obj] = nil
          end
       end
       for obj, e in pairs(bagCache) do
          if not obj.Parent then
             pcall(function() e.dot:Remove() end)
             for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
             bagCache[obj] = nil
          end
       end
    end

    local renderAcc = 0
    table.insert(conns, RS.RenderStepped:Connect(function(dt)
       renderAcc = renderAcc + dt
       if renderAcc < 1/60 then return end
       renderAcc = 0
       pcall(render)
    end))

    local function cleanup()
   pcall(setNightVision, false)

   if fovCircle then
      pcall(function() fovCircle.Visible = false end)
      pcall(function() fovCircle:Remove() end)
      fovCircle = nil
   end
       for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end

       if aimConn then
          pcall(function() game:GetService("RunService"):UnbindFromRenderStep(AIM_STEP_NAME) end)
          aimConn = nil
       end
       if _G.XXOO_AIM then
          _G.XXOO_AIM.conn = nil
          _G.XXOO_AIM.enabled = false
       end
       for _, e in pairs(skelCache) do
          for _, ln in ipairs(e.lines) do pcall(function() ln:Remove() end) end
          if e.box then pcall(function() e.box:Remove() end) end
          for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
       end
       for _, e in pairs(npcCache) do
          pcall(function() e.box:Remove() end)
          for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
       end
       for _, e in pairs(itemCache) do
          pcall(function() e.dot:Remove() end)
          for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
       end
       for _, e in pairs(bagCache) do
          pcall(function() e.dot:Remove() end)
          for _, t in pairs(e.labels) do pcall(function() t:Destroy() end) end
       end
       pcall(function() gui:Destroy() end)
       skelCache, npcCache, itemCache, bagCache = {}, {}, {}, {}
    end

    _G.XXOO_ESP_CLEANUP = cleanup

end

function createUI()
    local Window = WindUI:CreateWindow({
        Title = UI_TITLE,
        Icon = "crown",
        IconThemed = true,
        Author = "Nothing",
        Folder = UI_TITLE,
        Size = UDim2.fromOffset(420, 320),
        Transparent = true,
        Theme = "Midnight",
        HideSearchBar = false,
        ScrollBarEnabled = true,
        Resizable = true,
        Background = BG_IMG,
        BackgroundImageTransparency = 0.45,
        User = {
            Enabled = true, Anonymous = false,
            Callback = function()
                WindUI:Notify({ Title = "点击了自己", Content = "没什么", Duration = 1, Icon = "4483362748" })
            end,
        },
        SideBarWidth = 250,
        Search = { Enabled = true, Placeholder = "搜索...",
                   Callback = function(t) print("搜索内容:", t) end },
        SidePanel = {
            Enabled = true,
            Content = {
                { Type = "Button", Text = "", Style = "Subtle", Size = UDim2.new(1, -20, 0, 30), Callback = function() end },
            },
        },
    })

    Window:EditOpenButton({
        Title = UI_TITLE,
        Icon = "crown",
        CornerRadius = UDim.new(0, 16),
        StrokeThickness = 4,
        Color = ColorSequence.new(Color3.fromHex("FF6B6B")),
        Draggable = true,
        OnlyMobile = false,
    })
    pcall(function() Window.IsPC = false end)
    pcall(function() Window.IsOpenButtonEnabled = true end)

    Window:Tag({ Title = HUB_NAME, Color = Color3.fromHex("#00008B") })
    Window:Tag({ Title = VERSION,  Color = Color3.fromHex("#32CD32") })

    task.spawn(function()
        while getgenv().XXOO_RUN_ID == XXOO_RUN_ID do
            for hue = 0, 1, 0.01 do
                if getgenv().XXOO_RUN_ID ~= XXOO_RUN_ID then break end
                local color = Color3.fromHSV(hue, 0.8, 1)
                pcall(function()
                    if Window.OpenButtonMain then
                        Window.OpenButtonMain:Edit({ Color = ColorSequence.new(color) })
                    end
                end)
                task.wait(0.04)
            end
        end
    end)

    task.defer(function()
        task.wait(0.6)
        local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
        if not pg then return end
        local applied = false
        for _, sg in ipairs(pg:GetChildren()) do
            if sg:IsA("ScreenGui") then
                local mainFrame, topbar = findWindowParts(sg)
                if mainFrame then
                    if topbar then
                        makeDraggable(mainFrame, topbar)
                        print("[XXOO_" .. SERVER_NAME .. "] 拖动已绑定到 Topbar: " .. topbar.Name)
                    else
                        makeDraggable(mainFrame, mainFrame)
                        print("[XXOO_" .. SERVER_NAME .. "] 未找到 Topbar，拖动绑到 Main")
                    end
                    if applyGradient(sg) then applied = true end
                    break
                end
            end
        end
        if not applied then
            for _, sg in ipairs(game:GetService("CoreGui"):GetChildren()) do
                if sg:IsA("ScreenGui") then
                    local mainFrame, topbar = findWindowParts(sg)
                    if mainFrame then
                        if topbar then
                            makeDraggable(mainFrame, topbar)
                        else
                            makeDraggable(mainFrame, mainFrame)
                        end
                        if applyGradient(sg) then applied = true end
                        break
                    end
                end
            end
        end
        print("[XXOO_" .. SERVER_NAME .. "] 背景渐变: " .. (applied and "已应用" or "未找到 Main Frame"))
    end)

    pcall(function() Window:OnClose(function() end) end)

    local homeTab = Window:Tab({ Title = "主页", Icon = "house" })
    local homeSection = homeTab:Section({ Title = "定制说明", Icon = "info", Opened = true })
    homeSection:Paragraph({ Title = "定制服务器", Desc = "项目三角洲", ThumbnailSize = 190 })
    homeSection:Divider()
    homeSection:Paragraph({ Title = "定制内容", Desc = "透视 / 自瞄 / 夜视 / 无后坐力", ThumbnailSize = 190 })
    homeSection:Divider()
    homeSection:Paragraph({ Title = "作者", Desc = "Nothing", ThumbnailSize = 190 })
    homeSection:Divider()
    homeSection:Paragraph({ Title = "QQ 群", Desc = "1044036638", ThumbnailSize = 190 })
    homeSection:Divider()
    homeSection:Button({
        Title = "复制群号",
        Callback = function()
            pcall(function() setclipboard("1044036638") end)
        end,
    })

    local updateTab = Window:Tab({ Title = "更新通知", Icon = "megaphone" })
    local v100 = updateTab:Section({ Title = "V1.0 定制版", Icon = "sparkles", Opened = true })
    v100:Paragraph({ Title = "透视", Desc = "玩家骨骼/方框/名字/血量/距离；人机框；掉落物中文名；死亡包", ThumbnailSize = 190 })
    v100:Divider()
    v100:Paragraph({ Title = "自瞄", Desc = "FOV/触发方式/平滑/遮挡检测/距离限制", ThumbnailSize = 190 })
    v100:Divider()
    v100:Paragraph({ Title = "功能", Desc = "夜视 / 无后坐力", ThumbnailSize = 190 })

    local espTab = Window:Tab({ Title = "透视", Icon = "eye" })

    local espPlayer = espTab:Section({ Title = "玩家", Icon = "user", Opened = true })
    espPlayer:Toggle({
        Title = "玩家骨骼",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.PlayerSkeleton = v end end,
    })
    espPlayer:Toggle({
        Title = "玩家方框",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.PlayerBox = v end end,
    })
    espPlayer:Toggle({
        Title = "玩家名字",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.PlayerName = v end end,
    })
    espPlayer:Toggle({
        Title = "玩家血量",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.PlayerHealth = v end end,
    })
    espPlayer:Toggle({
        Title = "玩家距离",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.PlayerDist = v end end,
    })

    local espNpc = espTab:Section({ Title = "人机", Icon = "bot", Opened = true })
    espNpc:Toggle({
        Title = "人机方框",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NpcBox = v end end,
    })
    espNpc:Toggle({
        Title = "人机名字",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NpcName = v end end,
    })
    espNpc:Toggle({
        Title = "人机血量",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NpcHealth = v end end,
    })
    espNpc:Toggle({
        Title = "人机距离",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NpcDist = v end end,
    })

    local espItem = espTab:Section({ Title = "掉落物", Icon = "package", Opened = true })
    espItem:Toggle({
        Title = "物品圆点",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.ItemDot = v end end,
    })
    espItem:Toggle({
        Title = "物品名称",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.ItemName = v end end,
    })
    espItem:Toggle({
        Title = "物品距离",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.ItemDist = v end end,
    })

    local espBag = espTab:Section({ Title = "死亡包", Icon = "skull", Opened = true })
    espBag:Toggle({
        Title = "死亡包圆点",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.BagDot = v end end,
    })
    espBag:Toggle({
        Title = "死亡包名字",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.BagName = v end end,
    })
    espBag:Toggle({
        Title = "死亡包距离",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.BagDist = v end end,
    })

    local espRange = espTab:Section({ Title = "范围", Icon = "ruler", Opened = true })
    espRange:Slider({
        Title = "最大距离",
        Value = { Min = 100, Max = 5000, Default = 5000 },
        Step = 100,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.MaxDist = v end end,
    })

    local aimTab = Window:Tab({ Title = "自瞄", Icon = "crosshair" })

    local aimMain = aimTab:Section({ Title = "自瞄", Icon = "crosshair", Opened = true })
    aimMain:Toggle({
        Title = "自瞄",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.Aimbot = v end end,
    })

    local aimTarget = aimTab:Section({ Title = "目标", Icon = "target", Opened = true })
    aimTarget:Toggle({
        Title = "瞄准玩家",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotTargetPlayer = v end end,
    })
    aimTarget:Toggle({
        Title = "瞄准人机",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotTargetNpc = v end end,
    })

    local aimTrigger = aimTab:Section({ Title = "触发方式（按键/开火/开镜/开镜+开火/始终）", Icon = "zap", Opened = true })
    aimTrigger:Dropdown({
        Title = "触发方式",
        Values = { "按键", "开火", "开镜", "开镜+开火" },
        Value = "按键",
        Callback = function(v)
            if not _G.XXOO_CFG then return end
            local map = { ["按键"] = "HoldKey", ["开火"] = "Fire", ["开镜"] = "Aim", ["开镜+开火"] = "FireAim", ["始终"] = "Always" }
            _G.XXOO_CFG.AimbotTrigger = map[v] or "HoldKey"
        end,
    })

    local aimKeys = aimTab:Section({ Title = "按键触发（选「按键」时生效）", Icon = "keyboard", Opened = true })
    aimKeys:Dropdown({
        Title = "触发按键",
        Values = { "右键", "左键", "E", "Q" },
        Value = "右键",
        Callback = function(v)
            if not _G.XXOO_CFG then return end
            local map = { ["右键"] = "RightButton", ["左键"] = "LeftButton", ["E"] = "E", ["Q"] = "Q" }
            _G.XXOO_CFG.AimbotKey = map[v] or "RightButton"
        end,
    })

    local aimParts = aimTab:Section({ Title = "瞄准部位", Icon = "crosshair", Opened = true })
    aimParts:Dropdown({
        Title = "部位",
        Values = { "Head", "UpperTorso", "HumanoidRootPart" },
        Value = "Head",
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotPart = v end end,
    })

    local aimParams = aimTab:Section({ Title = "参数", Icon = "sliders-horizontal", Opened = true })
    aimParams:Toggle({
        Title = "显示 FOV 圈",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotDrawFOV = v end end,
    })
    aimParams:Slider({
        Title = "FOV (像素)",
        Value = { Min = 20, Max = 400, Default = 120 },
        Step = 5,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotFOV = v end end,
    })
    aimParams:Slider({
        Title = "最大距离 (米)",
        Value = { Min = 20, Max = 2000, Default = 500 },
        Step = 10,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotMaxDist = v end end,
    })
    aimParams:Slider({
        Title = "平滑度",
        Value = { Min = 0, Max = 100, Default = 25 },
        Step = 1,
        Callback = function(v)
            if _G.XXOO_CFG then _G.XXOO_CFG.AimbotSmooth = (v or 25) / 100 end
        end,
    })
    aimParams:Toggle({
        Title = "遮挡检测",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.AimbotWallCheck = v end end,
    })

    local funcTab = Window:Tab({ Title = "功能", Icon = "zap" })

    local fnMisc = funcTab:Section({ Title = "视觉", Icon = "eye", Opened = true })
    fnMisc:Toggle({
        Title = "白天模式（黑天变白天）",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NightVision = v end end,
    })
    fnMisc:Toggle({
        Title = "无后坐力",
        Default = false,
        Callback = function(v) if _G.XXOO_CFG then _G.XXOO_CFG.NoRecoil = v end end,
    })

    local setTab = Window:Tab({ Title = "设置", Icon = "settings" })

    local uiSection = setTab:Section({ Title = "主题", Icon = "palette", Opened = true })
    uiSection:Paragraph({ Title = "选择主题" })

    for _, name in ipairs(THEME_LIST) do
        uiSection:Button({
            Title = name,
            Callback = function()
                pcall(function()
                    WindUI:AddTheme(themeData[name])
                    WindUI:SetTheme(name)
                end)
            end,
        })
    end

    local dangerSection = setTab:Section({ Title = "危险操作", Icon = "triangle-alert", Opened = true })
    dangerSection:Button({
        Title = "隐藏窗口",
        Callback = function() pcall(function() Window:Close() end) end,
    })
    dangerSection:Button({
        Title = "一键销毁 UI",
        Callback = function()

            getgenv().XXOO_RUN_ID = (getgenv().XXOO_RUN_ID or 0) + 1  -- 停掉彩色循环

            if _G.XXOO_ESP_CLEANUP then
                pcall(_G.XXOO_ESP_CLEANUP)
                _G.XXOO_ESP_CLEANUP = nil
            end

            pcall(function() Window:Destroy() end)
            pcall(function() WindUI.ScreenGui:Destroy() end)
            pcall(function() WindUI.NotificationGui:Destroy() end)
            pcall(function() WindUI.DropdownGui:Destroy() end)
            pcall(function() WindUI.TooltipGui:Destroy() end)

            pcall(function() getgenv().XXOO = nil end)
            pcall(function() _G.XXOO_CFG = nil end)
        end,
    })

    _G.XXOO_CFG = {
        PlayerBox = false,
        PlayerSkeleton = false,
        PlayerName = false,
        PlayerHealth = false,
        PlayerDist = false,
        NpcBox = false,
        NpcName = false,
        NpcHealth = false,
        NpcDist = false,
        ItemDot = false,
        ItemName = false,
        ItemDist = false,
        BagDot = false,
        BagName = false,
        BagDist = false,
        MaxDist = 5000,
        NightVision = false,
        Aimbot = false,
        AimbotKey = "RightButton",
        AimbotTrigger = "Fire",
        AimbotFOV = 120,
        AimbotMaxDist = 500,
        AimbotSmooth = 0.25,
        AimbotDrawFOV = false,
        AimbotPart = "Head",
        AimbotWallCheck = true,
        AimbotPredictOn = true,
        AimbotPredict = 55,
        AimbotTargetPlayer = false,
        AimbotTargetNpc = false,
        NoRecoil = false,
        Colors = {
            PlayerBox = Color3.fromRGB(80, 255, 120),
            PlayerSkeleton = Color3.fromRGB(80, 255, 120),
            PlayerName = Color3.fromRGB(255, 255, 255),
            NpcBox = Color3.fromRGB(255, 170, 60),
            ItemDot = Color3.fromRGB(120, 220, 255),
            BagDot = Color3.fromRGB(190, 110, 255),
        },
    }

    getgenv().XXOO = {
        Server = SERVER_NAME, Hub = HUB_NAME, Version = VERSION,
        Window = Window, WindUI = WindUI, Themes = THEME_LIST,
        Gradient = GRADIENT, Url = usedUrl,
    }
    if _G.XXOO_CFG then
        if _G.XXOO_ESP_CLEANUP then pcall(_G.XXOO_ESP_CLEANUP) end
        local ok, err = pcall(startESP)
        if not ok then warn("[XXOO_delta] ESP 启动失败: " .. tostring(err)) end
    end
    print("[XXOO_" .. SERVER_NAME .. "] 窗口已创建")
    return Window
end