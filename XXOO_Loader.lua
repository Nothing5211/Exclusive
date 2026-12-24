local LIB_URL = "https://raw.githubusercontent.com/Nothing5211/Exclusive/main/XXOO_WindUI_Single.lua"
local INDEX_URL = "https://raw.githubusercontent.com/Nothing5211/Exclusive/main/scripts.json"

local Loader = { screens = {}, conns = {}, tasks = {}, drawings = {}, globals = {} }
local WindUI, Layer

local function cleanup()
    print("[DBG-C] conns")
    for _, c in ipairs(Loader.conns) do pcall(function() c:Disconnect() end) end
    Loader.conns = {}
    print("[DBG-C] tasks")
    for _, t in ipairs(Loader.tasks) do pcall(function() task.cancel(t) end) end
    Loader.tasks = {}
    print("[DBG-C] drawings")
    for _, d in ipairs(Loader.drawings) do pcall(function() d:Remove() end) end
    Loader.drawings = {}
    print("[DBG-C] screens")
    for _, s in ipairs(Loader.screens) do pcall(function() s:Destroy() end) end
    Loader.screens = {}
    print("[DBG-C] windui")
    if WindUI then
        for _, gui in ipairs({ WindUI.ScreenGui, WindUI.NotificationGui, WindUI.DropdownGui, WindUI.TooltipGui }) do
            pcall(function() if gui then gui:Destroy() end end)
        end
        print("[DBG-C] windui window")
        if WindUI.Window and WindUI.Window.Destroy then task.spawn(function() pcall(function() WindUI.Window:Destroy() end) end) end
    end
    print("[DBG-C] globals")
    for k in pairs(Loader.globals) do _G[k] = nil end
    Loader.globals = {}
    print("[DBG-C] done")
end

local ok, source = pcall(function() return game:HttpGet(LIB_URL, true) end)
if not ok or type(source) ~= "string" or #source < 1000 then
    warn("[XXOO_Loader] 拉取 UI 库失败: " .. tostring(source))
    return
end
local fn, err = loadstring(source)
if not fn then warn("[XXOO_Loader] UI 库编译失败: " .. tostring(err)); return end
local ok2
ok2, WindUI = pcall(fn)
if not ok2 or not WindUI then warn("[XXOO_Loader] UI 库运行失败: " .. tostring(WindUI)); return end
Layer = WindUI.Layer

local scripts = {}
local okIdx, rawIdx = pcall(function() return game:HttpGet(INDEX_URL, true) end)
if okIdx and type(rawIdx) == "string" and #rawIdx > 10 then
    local okDec, decoded = pcall(function() return game:GetService("HttpService"):JSONDecode(rawIdx) end)
    if okDec and type(decoded) == "table" then
        for _, s in ipairs(decoded) do
            if type(s) == "table" and type(s.Url) == "string" then
                scripts[#scripts + 1] = {
                    Id = tostring(s.Id or s.Name or (#scripts + 1)),
                    Name = tostring(s.Name or ("脚本 " .. (#scripts + 1))),
                    Desc = tostring(s.Desc or ""),
                    Url = s.Url,
                    Type = tostring(s.Type or (string.find(s.Url, "jnkie.com", 1, true) and "jnkie" or "raw")),
                    Icon = type(s.Icon) == "string" and s.Icon or "",
                    PlaceId = tonumber(s.PlaceId) or 0,
                }
            end
        end
    end
end
if #scripts == 0 then
    scripts = {
        { Id = "jnkie1", Name = "XXOO 主脚本", Desc = "XO_Key 脚本", Url = "https://api.jnkie.com/api/v1/luascripts/public/a1e27bf590451002ab741a81b06f35798e7d3731b9339d1ce45dceecb680e1d9/download", Type = "jnkie", Icon = "", PlaceId = 0 },
    }
end

local okTheme = pcall(function()
    WindUI:AddTheme({
        Name = "XXOO_SkyBlue",
        Accent = Color3.fromRGB(56, 189, 248),
        Dialog = Color3.fromRGB(224, 242, 254),
        Outline = Color3.fromRGB(125, 211, 252),
        Text = Color3.fromRGB(12, 74, 110),
        Placeholder = Color3.fromRGB(90, 140, 170),
        Background = Color3.fromRGB(240, 249, 255),
        Button = Color3.fromRGB(56, 189, 248),
        Icon = Color3.fromRGB(56, 189, 248),
        Toggle = Color3.fromRGB(56, 189, 248),
        Slider = Color3.fromRGB(56, 189, 248),
        Checkbox = Color3.fromRGB(56, 189, 248),
        White = Color3.fromRGB(255, 255, 255),
        Black = Color3.fromRGB(0, 0, 0),
        WindowBackground = Color3.fromRGB(240, 249, 255),
        WindowShadow = Color3.new(0, 0, 0),
        WindowTopbarTitle = Color3.fromRGB(12, 74, 110),
        WindowTopbarIcon = Color3.fromRGB(56, 189, 248),
        TabText = Color3.fromRGB(12, 74, 110),
        TabTitle = Color3.fromRGB(12, 74, 110),
        TabIcon = Color3.fromRGB(56, 189, 248),
        TabBackground = Color3.fromRGB(224, 242, 254),
        TabBackgroundHover = Color3.fromRGB(224, 242, 254),
        TabBackgroundActive = Color3.fromRGB(56, 189, 248),
        TabBackgroundActiveTransparency = 0.85,
        ElementBackground = Color3.fromRGB(224, 242, 254),
        ElementTitle = Color3.fromRGB(12, 74, 110),
        ElementDesc = Color3.fromRGB(12, 74, 110),
        ElementIcon = Color3.fromRGB(56, 189, 248),
        PopupBackground = Color3.fromRGB(240, 249, 255),
        PopupTitle = Color3.fromRGB(12, 74, 110),
        PopupContent = Color3.fromRGB(12, 74, 110),
        PopupIcon = Color3.fromRGB(56, 189, 248),
        DialogBackground = Color3.fromRGB(224, 242, 254),
        DialogTitle = Color3.fromRGB(12, 74, 110),
        DialogContent = Color3.fromRGB(12, 74, 110),
        DialogIcon = Color3.fromRGB(56, 189, 248),
        ToggleBar = Color3.fromRGB(255, 255, 255),
        CheckboxIcon = Color3.fromRGB(255, 255, 255),
        CheckboxBorder = Color3.fromRGB(125, 211, 252),
        SliderThumb = Color3.fromRGB(255, 255, 255),
        ProgressBar = Color3.fromRGB(56, 189, 248),
        ProgressBarTrack = Color3.fromRGB(12, 74, 110),
        ProgressBarText = Color3.fromRGB(12, 74, 110),
        Tooltip = Color3.fromRGB(40, 40, 40),
        TooltipText = Color3.fromRGB(255, 255, 255),
        TooltipSecondary = Color3.fromRGB(56, 189, 248),
        TooltipSecondaryText = Color3.fromRGB(255, 255, 255),
        SectionIcon = Color3.fromRGB(56, 189, 248),
        Hover = Color3.fromRGB(224, 242, 254),
    })
end)
Layer.Splash(nil, {
    Title = "XXOO",
    Monogram = "XO",
    Subtitle = "正在加载脚本加载器",
    Welcome = "欢迎使用 XXOO",
    Duration = 2.0,
    ShowWindow = false,
    OnComplete = function()
        local win = WindUI:CreateWindow({
            Title = "XXOO_HubLoader",
            Size = UDim2.fromOffset(560, 440),
            Theme = "XXOO_SkyBlue",
            Transparent = true,
        })
        Loader.screens[#Loader.screens + 1] = win._screen
        Loader.globals["XXOO_LOADER"] = true

                                local mainTab = win:Tab({ Title = "主页" })
        local aboutSec = mainTab:Section({ Title = "关于", Opened = true })
        local mainSF = mainTab.ContainerFrame and mainTab.ContainerFrame:FindFirstChildOfClass("ScrollingFrame")
        local aboutContent = mainSF
        if aboutContent then
            local authorCard = Instance.new("Frame")
            authorCard.Name = "XXAuthorCard"
            authorCard.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            authorCard.BorderSizePixel = 0
            authorCard.Size = UDim2.new(1, 0, 0, 72)
            authorCard.Parent = aboutContent
            local ac1 = Instance.new("UICorner"); ac1.CornerRadius = UDim.new(0, 8); ac1.Parent = authorCard
            local acs = Instance.new("UIStroke"); acs.Color = Color3.fromRGB(125, 211, 252); acs.Thickness = 1.5; acs.Transparency = 0.3; acs.Parent = authorCard
            local avatar = Instance.new("Frame")
            avatar.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
            avatar.BorderSizePixel = 0
            avatar.Size = UDim2.new(0, 48, 0, 48)
            avatar.Position = UDim2.new(0, 12, 0.5, -24)
            avatar.Parent = authorCard
            local avc = Instance.new("UICorner"); avc.CornerRadius = UDim.new(1, 0); avc.Parent = avatar
            local avt = Instance.new("TextLabel")
            avt.BackgroundTransparency = 1
            avt.Size = UDim2.new(1, 0, 1, 0)
            avt.Text = "N"
            avt.TextColor3 = Color3.fromRGB(255, 255, 255)
            avt.TextSize = 22
            avt.Font = Enum.Font.GothamBold
            avt.Parent = avatar
            local authorName = Instance.new("TextLabel")
            authorName.BackgroundTransparency = 1
            authorName.Size = UDim2.new(1, -80, 0, 20)
            authorName.Position = UDim2.new(0, 70, 0, 14)
            authorName.Text = "XXOO_HubLoader"
            authorName.TextColor3 = Color3.fromRGB(12, 74, 110)
            authorName.TextSize = 16
            authorName.Font = Enum.Font.GothamBold
            authorName.TextXAlignment = Enum.TextXAlignment.Left
            authorName.Parent = authorCard
            local authorDesc = Instance.new("TextLabel")
            authorDesc.BackgroundTransparency = 1
            authorDesc.Size = UDim2.new(1, -80, 0, 16)
            authorDesc.Position = UDim2.new(0, 70, 0, 38)
            authorDesc.Text = "作者 · Nothing"
            authorDesc.TextColor3 = Color3.fromRGB(90, 140, 170)
            authorDesc.TextSize = 12
            authorDesc.Font = Enum.Font.Gotham
            authorDesc.TextXAlignment = Enum.TextXAlignment.Left
            authorDesc.Parent = authorCard
            local qqCard = Instance.new("Frame")
            qqCard.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            qqCard.BorderSizePixel = 0
            qqCard.Size = UDim2.new(1, 0, 0, 44)
            qqCard.Parent = aboutContent
            local qc = Instance.new("UICorner"); qc.CornerRadius = UDim.new(0, 8); qc.Parent = qqCard
            local qs = Instance.new("UIStroke"); qs.Color = Color3.fromRGB(125, 211, 252); qs.Thickness = 1; qs.Transparency = 0.4; qs.Parent = qqCard
            local ql = Instance.new("TextLabel")
            ql.BackgroundTransparency = 1
            ql.Size = UDim2.new(1, -20, 1, 0)
            ql.Position = UDim2.new(0, 10, 0, 0)
            ql.Text = "QQ群：待定"
            ql.TextColor3 = Color3.fromRGB(12, 74, 110)
            ql.TextSize = 12
            ql.Font = Enum.Font.Gotham
            ql.TextXAlignment = Enum.TextXAlignment.Left
            ql.Parent = qqCard
        end

local noticeTab = win:Tab({ Title = "公告" })
        local noticeSec = noticeTab:Section({ Title = "已支持的服务器", Opened = true })
        noticeSec:Paragraph({ Title = "XXOO 主脚本", Desc = "XO_Key 脚本 · 全 UI 界面示例" })
        noticeSec:Paragraph({ Title = "更多服务器", Desc = "陆续更新中..." })

        local helpTab = win:Tab({ Title = "使用方式" })
        local helpSec = helpTab:Section({ Title = "三步使用", Opened = true })
        helpSec:Paragraph({ Title = "1. 填密钥", Desc = "在「密钥输入」Tab 填入你的 XO_Key" })
        helpSec:Divider()
        helpSec:Paragraph({ Title = "2. 选脚本", Desc = "在「服务器选择」Tab 点击要注入的脚本卡片" })
        helpSec:Divider()
        helpSec:Paragraph({ Title = "3. 注入", Desc = "点「注入所选」，加载器会自动清理并加载脚本" })

        local keyTab = win:Tab({ Title = "密钥输入" })
        local keySec = keyTab:Section({ Title = "密钥", Opened = true })
        local savedKey = getgenv().__XXOO_LOADER_KEY or getgenv().SCRIPT_KEY or ""
        local keyInput = keySec:Input({
            Title = "XO_Key",
            Placeholder = "输入密钥",
            Default = savedKey,
            OnChanged = function(v)
                getgenv().__XXOO_LOADER_KEY = v
                if v ~= "" then getgenv().SCRIPT_KEY = v end
            end,
            Callback = function(v)
                getgenv().SCRIPT_KEY = v
                getgenv().__XXOO_LOADER_KEY = v
                WindUI:Notify({ Title = "XXOO", Content = "密钥已保存", Duration = 2 })
            end,
        })
        Loader.keyInput = keyInput

                                local home = win:Tab({ Title = "服务器选择" })
        local listSec = home:Section({ Title = "选择要注入的脚本", Opened = true })
        local selected = nil
        local cardButtons = {}
        local function selectScript(sc)
            selected = sc
            for id, card in pairs(cardButtons) do
                local on = (id == sc.Id)
                local stroke = card:FindFirstChild("XXCardStroke")
                if stroke then
                    stroke.Color = on and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(125, 211, 252)
                    stroke.Thickness = on and 2 or 1
                    stroke.Transparency = on and 0 or 0.5
                end
                local badge = card:FindFirstChild("XXCardBadge")
                if badge then
                    badge.Text = on and "✓ 已选" or "未选"
                    badge.TextColor3 = on and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(90, 140, 170)
                end
            end
        end

        local homeSF = home.ContainerFrame and home.ContainerFrame:FindFirstChildOfClass("ScrollingFrame")
        local listContent = homeSF
        print("[DBG] listContent=", tostring(listContent ~= nil), "scripts=", #scripts)
        local created = 0
        for _, sc in ipairs(scripts) do
            if listContent then
                created = created + 1
                local card = Instance.new("Frame")
                card.Name = "XXCard_" .. tostring(sc.Id)
                card.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
                card.BorderSizePixel = 0
                card.Size = UDim2.new(1, 0, 0, 56)
                card.Parent = listContent
                local cc = Instance.new("UICorner"); cc.CornerRadius = UDim.new(0, 8); cc.Parent = card
                local stroke = Instance.new("UIStroke"); stroke.Name = "XXCardStroke"; stroke.Color = Color3.fromRGB(125, 211, 252); stroke.Thickness = 1; stroke.Transparency = 0.5; stroke.Parent = card
                local iconBox = Instance.new("Frame")
                iconBox.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
                iconBox.BorderSizePixel = 0
                iconBox.Size = UDim2.new(0, 40, 0, 40)
                iconBox.Position = UDim2.new(0, 8, 0.5, -20)
                iconBox.Parent = card
                local ic = Instance.new("UICorner"); ic.CornerRadius = UDim.new(0, 8); ic.Parent = iconBox
                local imgUrl = ""
                if type(sc.Icon) == "string" and sc.Icon ~= "" then imgUrl = sc.Icon
                elseif tonumber(sc.PlaceId) and tonumber(sc.PlaceId) > 0 then imgUrl = "rbxthumb://type=GameIcon&id=" .. tostring(sc.PlaceId) .. "&w=150&h=150" end
                if imgUrl ~= "" then
                    local img = Instance.new("ImageLabel")
                    img.BackgroundTransparency = 1
                    img.Size = UDim2.new(1, 0, 1, 0)
                    img.Image = imgUrl
                    img.ScaleType = Enum.ScaleType.Crop
                    img.Parent = iconBox
                    local ic2 = Instance.new("UICorner"); ic2.CornerRadius = UDim.new(0, 8); ic2.Parent = img
                    iconBox.BackgroundTransparency = 1
                else
                    local il = Instance.new("TextLabel")
                    il.BackgroundTransparency = 1
                    il.Size = UDim2.new(1, 0, 1, 0)
                    il.Text = "XO"
                    il.TextColor3 = Color3.fromRGB(255, 255, 255)
                    il.TextSize = 14
                    il.Font = Enum.Font.GothamBold
                    il.Parent = iconBox
                end
                local title = Instance.new("TextLabel")
                title.BackgroundTransparency = 1
                title.Size = UDim2.new(1, -120, 0, 18)
                title.Position = UDim2.new(0, 56, 0, 8)
                title.Text = tostring(sc.Name or "")
                title.TextColor3 = Color3.fromRGB(12, 74, 110)
                title.TextSize = 13
                title.Font = Enum.Font.GothamBold
                title.TextXAlignment = Enum.TextXAlignment.Left
                title.Parent = card
                local desc = Instance.new("TextLabel")
                desc.BackgroundTransparency = 1
                desc.Size = UDim2.new(1, -120, 0, 16)
                desc.Position = UDim2.new(0, 56, 0, 30)
                desc.Text = tostring(sc.Desc or "")
                desc.TextColor3 = Color3.fromRGB(90, 140, 170)
                desc.TextSize = 11
                desc.Font = Enum.Font.Gotham
                desc.TextXAlignment = Enum.TextXAlignment.Left
                desc.Parent = card
                local badge = Instance.new("TextLabel")
                badge.Name = "XXCardBadge"
                badge.BackgroundTransparency = 1
                badge.Size = UDim2.new(0, 52, 1, 0)
                badge.Position = UDim2.new(1, -56, 0, 0)
                badge.Text = "未选"
                badge.TextColor3 = Color3.fromRGB(90, 140, 170)
                badge.TextSize = 11
                badge.Font = Enum.Font.GothamBold
                badge.TextXAlignment = Enum.TextXAlignment.Right
                badge.Parent = card
                local click = Instance.new("TextButton")
                click.BackgroundTransparency = 1
                click.Size = UDim2.new(1, 0, 1, 0)
                click.Text = ""
                click.Parent = card
                click.MouseButton1Click:Connect(function() selectScript(sc) end)
                cardButtons[sc.Id] = card
            end
        end
        print("[DBG] cards created=", created)

local actSec = home:Section({ Title = "操作", Opened = true })
        actSec:Paragraph({ Title = "提示", Desc = "选择好后点击注入即可" })
        local injectBtn = actSec:Button({
            Title = "注入",
            Callback = function()
                if not selected then return end
                if selected.Url == "" then
                    WindUI:Notify({ Title = "XXOO", Content = "示例脚本无地址，请配置 scripts.json", Duration = 3 })
                    return
                end
                local stype = selected.Type or "raw"
                if stype == "jnkie" then
                    local key = nil
                    local ki = Loader.keyInput
                    if ki and (ki.GetValue or ki._value) then
                        local okv, kv = pcall(function() return ki.GetValue and ki:GetValue() or ki._value end)
                        if okv and type(kv) == "string" and kv ~= "" then key = kv end
                    end
                    key = key or getgenv().SCRIPT_KEY or getgenv().__XXOO_LOADER_KEY
                    if type(key) ~= "string" or key == "" then
                        WindUI:Notify({ Title = "XXOO", Content = "请先在「密钥输入」里填写 XO_Key", Duration = 3 })
                        return
                    end
                    getgenv().SCRIPT_KEY = key
                end
                local okSrc, src = pcall(function() return game:HttpGet(selected.Url, true) end)
                if not okSrc or type(src) ~= "string" or #src < 10 then
                    WindUI:Notify({ Title = "XXOO", Content = "拉取脚本失败", Duration = 3 })
                    return
                end
                local sfn, sErr = loadstring(src)
                if not sfn then
                    WindUI:Notify({ Title = "XXOO", Content = "脚本编译失败: " .. tostring(sErr), Duration = 4 })
                    return
                end
                cleanup()
                local okRun, runErr = pcall(sfn)
                if not okRun then warn("[XXOO_Loader] 脚本运行失败: " .. tostring(runErr)) end
            end,
        })

        local setTab = win:Tab({ Title = "设置" })
        local setSec = setTab:Section({ Title = "界面", Opened = true })
        setSec:Button({ Title = "一键关闭（完全清理加载器）", Callback = function()
            cleanup()
        end })

        pcall(function() Layer.Theme("XXOO_SkyBlue") end)
        pcall(function() Layer.Apply(win) end)
        pcall(function() Layer.EdgeGlow(win, { Thickness = 2.5, Speed = 0.45 }) end)
        pcall(function() Layer.OpenButtonSkin(win) end)
        pcall(function() Layer.ControlHover(win) end)
        pcall(function() Layer.TitleGradient(win) end)
        pcall(function() Layer.ClickParticles(win) end)
        pcall(function() win:EditOpenButton({ Title = "XXOO_HubLoader", Icon = "crown", Draggable = true, OnlyMobile = false }) end)

        Loader.win = win
    end,
})

print("[XXOO_Loader] 脚本加载器已加载（实例）")
