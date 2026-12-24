local LIB_URL = "https://raw.githubusercontent.com/Nothing5211/Exclusive/main/XXOO_WindUI_Single.lua"
local INDEX_URL = "https://raw.githubusercontent.com/Nothing5211/Exclusive/main/scripts.json"

local Loader = { screens = {}, conns = {}, tasks = {}, drawings = {}, globals = {} }
local WindUI, Layer

local function cleanup()
    for _, c in ipairs(Loader.conns) do pcall(function() c:Disconnect() end) end
    Loader.conns = {}
    for _, t in ipairs(Loader.tasks) do pcall(function() task.cancel(t) end) end
    Loader.tasks = {}
    for _, d in ipairs(Loader.drawings) do pcall(function() d:Remove() end) end
    Loader.drawings = {}
    for _, s in ipairs(Loader.screens) do pcall(function() s:Destroy() end) end
    Loader.screens = {}

    if WindUI then
        for _, gui in ipairs({ WindUI.ScreenGui, WindUI.NotificationGui, WindUI.DropdownGui, WindUI.TooltipGui }) do
            pcall(function() if gui then gui:Destroy() end end)
        end
        if WindUI.Window and WindUI.Window.Destroy then pcall(function() WindUI.Window:Destroy() end) end
    end

    for k in pairs(Loader.globals) do _G[k] = nil end
    Loader.globals = {}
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
                }
            end
        end
    end
end
if #scripts == 0 then
    scripts = {
        { Id = "jnkie1", Name = "XXOO 主脚本", Desc = "JnkIE 脚本", Url = "https://api.jnkie.com/api/v1/luascripts/public/a1e27bf590451002ab741a81b06f35798e7d3731b9339d1ce45dceecb680e1d9/download", Type = "jnkie" },
    }
end

Layer.Splash(nil, {
    Title = "XXOO",
    Monogram = "XO",
    Subtitle = "正在加载脚本加载器",
    Welcome = "欢迎使用 XXOO",
    Duration = 2.0,
    ShowWindow = false,
    OnComplete = function()
        local win = WindUI:CreateWindow({
            Title = "XXOO_Loader",
            Size = UDim2.fromOffset(560, 440),
            Theme = "XXOO_Neon",
            Transparent = true,
        })
        Loader.screens[#Loader.screens + 1] = win._screen
        Loader.globals["XXOO_LOADER"] = true

        local mainTab = win:Tab({ Title = "主页" })
        local aboutSec = mainTab:Section({ Title = "关于", Opened = true })
        aboutSec:Paragraph({ Title = "作者", Desc = "Nothing" })
        aboutSec:Divider()
        aboutSec:Paragraph({ Title = "XXOO_Loader", Desc = "脚本加载器" })
        aboutSec:Divider()
        aboutSec:Paragraph({ Title = "QQ群", Desc = "待定" })

        local noticeTab = win:Tab({ Title = "公告" })
        local noticeSec = noticeTab:Section({ Title = "更新公告", Opened = true })
        noticeSec:Paragraph({ Title = "更新记录", Desc = "（待补充：更新了哪个服务器脚本、功能说明）" })
        noticeSec:Divider()
        noticeSec:Paragraph({ Title = "说明", Desc = "目前为示例加载器，尚无正式脚本。" })

        local home = win:Tab({ Title = "脚本列表" })
        local listSec = home:Section({ Title = "选择要注入的脚本", Opened = true })

        local selected = nil
        local cardButtons = {}
        local function selectScript(s)
            selected = s
            for id, btn in pairs(cardButtons) do
                local bf = btn and btn.ButtonFrame
                if bf and bf.Highlight then
                    pcall(function() bf.Highlight(id == s.Id) end)
                end
            end
        end

        for _, s in ipairs(scripts) do
            local row = listSec:Button({ Title = s.Name .. "  —  " .. s.Desc, Callback = function() selectScript(s) end })
            cardButtons[s.Id] = row
        end

        local actSec = home:Section({ Title = "操作", Opened = true })
        actSec:Paragraph({ Title = "提示", Desc = "选中脚本后点下面按钮：先清理加载器自身，再注入脚本。" })
        local injectBtn = actSec:Button({
            Title = "注入所选",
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
                        WindUI:Notify({ Title = "XXOO", Content = "请先在「设置」里填写密钥", Duration = 3 })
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
        local setSec = setTab:Section({ Title = "密钥", Opened = true })
        local savedKey = getgenv().__XXOO_LOADER_KEY or getgenv().SCRIPT_KEY or ""
        local keyInput = setSec:Input({
            Title = "密钥（JnkIE）",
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
        local setSec2 = setTab:Section({ Title = "界面", Opened = true })
        setSec2:Button({ Title = "一键关闭（完全清理加载器）", Callback = function()
            cleanup()
        end })

        pcall(function() Layer.Theme("XXOO_Neon") end)
        pcall(function() Layer.Apply(win) end)
        pcall(function() Layer.EdgeGlow(win, { Thickness = 2.5, Speed = 0.45 }) end)
        pcall(function() Layer.OpenButtonSkin(win) end)
        pcall(function() Layer.ControlHover(win) end)
        pcall(function() Layer.TitleGradient(win) end)
        pcall(function() Layer.ClickParticles(win) end)
        pcall(function() win:EditOpenButton({ Title = "XXOO_Loader", Icon = "crown", Draggable = true, OnlyMobile = false }) end)

        Loader.win = win
    end,
})

print("[XXOO_Loader] 脚本加载器已加载（实例）")
