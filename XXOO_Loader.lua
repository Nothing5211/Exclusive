-- 9002e986
local K=191
local S=7
local function D(c)
local x=bit32.bor(bit32.rshift(bit32.band(c,255),S),bit32.lshift(bit32.band(c,255),8-S))
return bit32.band(bit32.bxor(x,K),255)
end
local function E(s)
local o={}
local i=1
local L=#s
while i<=L do
local c=s:byte(i)
if c==92 then
local n=0
i=i+1
while i<=L do
local d=s:byte(i)
if d>=48 and d<=57 then
n=n*10+(d-48)
i=i+1
else
break
end
end
o[#o+1]=string.char(D(n))
else
o[#o+1]=string.char(D(c))
i=i+1
end
end
return table.concat(o)
end

local v1 = E("\235\229\229\231\102\194\72\72\230\111\100\200\108\107\229\235\101\238\101\102\109\230\110\104\232\229\109\232\229\200\110\104\105\72\248\104\229\235\107\232\108\69\198\71\71\72\125\227\110\233\101\102\107\228\109\72\105\111\107\232\72\243\243\120\120\112\116\107\232\237\117\123\112\118\107\232\108\233\109\200\233\101\111")
local v2 = E("\235\229\229\231\102\194\72\72\230\111\100\200\108\107\229\235\101\238\101\102\109\230\110\104\232\229\109\232\229\200\110\104\105\72\248\104\229\235\107\232\108\69\198\71\71\72\125\227\110\233\101\102\107\228\109\72\105\111\107\232\72\102\110\230\107\231\229\102\200\234\102\104\232")
local v3 = { screens = {}, conns = {}, tasks = {}, drawings = {}, globals = {} }
local v4, v5
local function v6()
    for v2f, v2g in ipairs(v3.conns) do pcall(function() v2g:Disconnect() end) end
    v3.conns = {}
    for v2f, v2h in ipairs(v3.tasks) do pcall(function() task.cancel(v2h) end) end
    v3.tasks = {}
    for v2f, v2i in ipairs(v3.drawings) do pcall(function() v2i:Remove() end) end
    v3.drawings = {}
    for v2f, v2j in ipairs(v3.screens) do pcall(function() v2j:Destroy() end) end
    v3.screens = {}
    if v4 then
        for v2f, v2k in ipairs({ v4.ScreenGui, v4.NotificationGui, v4.DropdownGui, v4.TooltipGui }) do
            pcall(function() if v2k then v2k:Destroy() end end)
        end
        if v4.Window and v4.Window.Destroy then task.spawn(function() pcall(function() v4.Window:Destroy() end) end) end
    end
    for v2l in pairs(v3.globals) do _G[v2l] = nil end
    v3.globals = {}
end
local v7, v8 = pcall(function() return game:HttpGet(v1, true) end)
if not v7 or type(v8) ~= E("\102\229\230\107\232\108") or #v8 < 1000 then
    warn(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\172\26\27\45\24\148\207\117\123\207\45\130\22\45\141\7\171\133\13\194\207") .. tostring(v8))
    return
end
local v9, va = loadstring(v8)
if not v9 then warn(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\117\123\207\45\130\22\44\129\148\171\8\23\45\141\7\171\133\13\194\207") .. tostring(va)); return end
local vb
vb, v4 = pcall(v9)
if not vb or not v4 then warn(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\117\123\207\45\130\22\171\0\151\171\15\153\45\141\7\171\133\13\194\207") .. tostring(v4)); return end
v5 = v4.Layer
local vc = {}
local vd = {}
local ve = E("")
local vf, vg = pcall(function() return game:HttpGet(v2, true) end)
if vf and type(vg) == E("\102\229\230\107\232\108") and #vg > 10 then
    local vh, vi = pcall(function() return game:GetService(E("\251\229\229\231\118\109\230\228\107\110\109")):JSONDecode(vg) end)
    if vh and type(vi) == E("\229\111\238\233\109") then
        local vj = vi
        if vi.Scripts and type(vi.Scripts) == E("\229\111\238\233\109") then
            vj = vi.Scripts
            if type(vi.Notices) == E("\229\111\238\233\109") then vd = vi.Notices end
            if type(vi.NoticesUrl) == E("\102\229\230\107\232\108") and vi.NoticesUrl ~= E("") then ve = vi.NoticesUrl end
        end
        if ve == E("") then ve = E("\235\229\229\231\102\194\72\72\230\111\100\200\108\107\229\235\101\238\101\102\109\230\110\104\232\229\109\232\229\200\110\104\105\72\248\104\229\235\107\232\108\69\198\71\71\72\125\227\110\233\101\102\107\228\109\72\105\111\107\232\72\232\104\229\107\110\109\102\200\234\102\104\232") end
        for v2f, v2j in ipairs(vj) do
            if type(v2j) == E("\229\111\238\233\109") and type(v2j.Url) == E("\102\229\230\107\232\108") then
                local vk = v2j.Url
                if vk:sub(1, 4) == E("\238\196\197\194") then
                    local vl = nil
                    pcall(function()
                        if type(v2m) == E("\236\101\232\110\229\107\104\232") then vl = v2m(vk:sub(5))
                        elseif type(v2n) == E("\236\101\232\110\229\107\104\232") then vl = v2n(vk:sub(5))
                        elseif type(v2o) == E("\229\111\238\233\109") and type(v2o.decode) == E("\236\101\232\110\229\107\104\232") then vl = v2o.decode(vk:sub(5)) end
                    end)
                    if type(vl) == E("\102\229\230\107\232\108") and vl ~= E("") then vk = vl end
                end
                v2j = { Id = v2j.Id, Name = v2j.Name, Desc = v2j.Desc, Url = vk, Type = v2j.Type, Icon = v2j.Icon, PlaceId = v2j.PlaceId, UniverseId = v2j.UniverseId }
                vc[#vc + 1] = {
                    Id = tostring(v2j.Id or v2j.Name or (#vc + 1)),
                    Name = tostring(v2j.Name or (E("\171\157\146\172\145\137\207") .. (#vc + 1))),
                    Desc = tostring(v2j.Desc or E("")),
                    Url = v2j.Url,
                    Type = tostring(v2j.Type or (string.find(v2j.Url, E("\234\232\106\107\109\200\110\104\105"), 1, true) and E("\234\232\106\107\109") or E("\230\111\100"))),
                    Icon = type(v2j.Icon) == E("\102\229\230\107\232\108") and v2j.Icon or E(""),
                    PlaceId = tonumber(v2j.PlaceId) or 0,
                    UniverseId = tonumber(v2j.UniverseId) or 0,
                }
            end
        end
    end
end
if #vc == 0 then
    vc = {
        { Id = E("\110\230\107\105\107\232\111\233\107\229\99"), Name = E("\44\154\8\44\1\138\43\30\1\45\131\158\40\129\155\126\230\107\105\107\232\111\233\107\229\99\40\129\27"), Desc = E("\125\118\247\207\74\207\171\28\138\44\144\157\40\129\155\234\232\106\107\109\40\129\27"), Url = E("\235\229\229\231\102\194\72\72\111\231\107\200\234\232\106\107\109\200\110\104\105\72\111\231\107\72\228\71\72\233\101\111\102\110\230\107\231\229\102\72\231\101\238\233\107\110\72\198\199\236\198\109\110\236\236\196\198\71\111\238\69\197\236\111\237\109\67\197\110\110\69\69\237\109\110\110\109\238\110\236\198\196\110\68\197\197\110\197\237\111\111\111\69\109\237\198\109\70\69\109\110\109\199\195\69\69\195\196\237\71\197\72\237\104\100\232\233\104\111\237"), Type = E("\234\232\106\107\109"), Icon = E(""), PlaceId = 0, UniverseId = 1494262959 },
    }
end
local vm = pcall(function()
    v4:AddTheme({
        Name = E("\243\243\120\120\112\118\106\99\254\233\101\109"),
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
v5.Splash(nil, {
    Title = E("\243\243\120\120"),
    Monogram = E("\243\120"),
    Subtitle = E("\172\9\14\45\145\139\45\154\143\171\1\1\171\157\146\172\145\137\45\154\143\171\1\1\45\19\139"),
    Welcome = E("\172\137\142\171\0\152\173\1\0\44\149\139\207\243\243\120\120"),
    Duration = 2.0,
    ShowWindow = false,
    OnComplete = function()
        local vn = v4:CreateWindow({
            Title = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230"),
            Size = UDim2.fromOffset(560, 440),
            Theme = E("\243\243\120\120\112\118\106\99\254\233\101\109"),
            Transparent = true,
        })
        v3.screens[#v3.screens + 1] = vn._screen
        v3.globals[E("\243\243\120\120\112\249\120\127\253\125\246")] = true
                                local vo = vn:Tab({ Title = E("\173\131\2\43\15\5") })
        local vp = vo:Section({ Title = E("\45\29\6\173\130\152"), Opened = true })
        local vq = vo.ContainerFrame and vo.ContainerFrame:FindFirstChildOfClass(E("\118\110\230\104\233\233\107\232\108\252\230\111\105\109"))
        local vr = vq
        if vr then
            local vs = Instance.new(E("\252\230\111\105\109"))
            vs.Name = E("\243\243\127\101\229\235\104\230\126\111\230\237")
            vs.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            vs.BorderSizePixel = 0
            vs.Size = UDim2.new(1, 0, 0, 72)
            vs.Parent = vr
            local vt = Instance.new(E("\117\123\126\104\230\232\109\230")); vt.CornerRadius = UDim.new(0, 8); vt.Parent = vs
            local vu = Instance.new(E("\117\123\118\229\230\104\106\109")); vu.Color = Color3.fromRGB(125, 211, 252); vu.Thickness = 1.5; vu.Transparency = 0.3; vu.Parent = vs
            local vv = Instance.new(E("\252\230\111\105\109"))
            vv.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
            vv.BorderSizePixel = 0
            vv.Size = UDim2.new(0, 48, 0, 48)
            vv.Position = UDim2.new(0, 12, 0.5, -24)
            vv.Parent = vs
            local vw = Instance.new(E("\117\123\126\104\230\232\109\230")); vw.CornerRadius = UDim.new(1, 0); vw.Parent = vv
            local vx = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vx.BackgroundTransparency = 1
            vx.Size = UDim2.new(1, 0, 1, 0)
            vx.Text = E("\248")
            vx.TextColor3 = Color3.fromRGB(255, 255, 255)
            vx.TextSize = 22
            vx.Font = Enum.Font.GothamBold
            vx.Parent = vv
            local vy = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vy.BackgroundTransparency = 1
            vy.Size = UDim2.new(1, -80, 0, 20)
            vy.Position = UDim2.new(0, 70, 0, 14)
            vy.Text = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230")
            vy.TextColor3 = Color3.fromRGB(12, 74, 110)
            vy.TextSize = 16
            vy.Font = Enum.Font.GothamBold
            vy.TextXAlignment = Enum.TextXAlignment.Left
            vy.Parent = vs
            local vz = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vz.BackgroundTransparency = 1
            vz.Size = UDim2.new(1, -80, 0, 16)
            vz.Position = UDim2.new(0, 70, 0, 38)
            vz.Text = E("\173\1\145\171\159\29\207\190\4\207\248\104\229\235\107\232\108")
            vz.TextColor3 = Color3.fromRGB(90, 140, 170)
            vz.TextSize = 12
            vz.Font = Enum.Font.Gotham
            vz.TextXAlignment = Enum.TextXAlignment.Left
            vz.Parent = vs
            local v10 = Instance.new(E("\252\230\111\105\109"))
            v10.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            v10.BorderSizePixel = 0
            v10.Size = UDim2.new(1, 0, 0, 44)
            v10.Parent = vr
            local v11 = Instance.new(E("\117\123\126\104\230\232\109\230")); v11.CornerRadius = UDim.new(0, 8); v11.Parent = v10
            local v12 = Instance.new(E("\117\123\118\229\230\104\106\109")); v12.Color = Color3.fromRGB(125, 211, 252); v12.Thickness = 1; v12.Transparency = 0.4; v12.Parent = v10
            local v13 = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            v13.BackgroundTransparency = 1
            v13.Size = UDim2.new(1, -20, 1, 0)
            v13.Position = UDim2.new(0, 10, 0, 0)
            v13.Text = E("\119\119\44\128\141\40\129\146\45\128\29\45\136\146")
            v13.TextColor3 = Color3.fromRGB(12, 74, 110)
            v13.TextSize = 12
            v13.Font = Enum.Font.Gotham
            v13.TextXAlignment = Enum.TextXAlignment.Left
            v13.Parent = v10
        end
local v14 = vn:Tab({ Title = E("\45\29\137\45\23\154") })
        local v15 = v14:Section({ Title = E("\45\131\131\43\11\2\43\159\146\44\16\13\45\153\130"), Opened = true })
        local v16 = {}
        if type(ve) == E("\102\229\230\107\232\108") and ve ~= E("") then
            local v17, rawN = pcall(function() return game:HttpGet(ve, true) end)
            if v17 and type(v2p) == E("\102\229\230\107\232\108") and #v2p > 1 then
                local v18, decN = pcall(function() return game:GetService(E("\251\229\229\231\118\109\230\228\107\110\109")):JSONDecode(v2p) end)
                if v18 then
                    if type(v2q) == E("\102\229\230\107\232\108") then
                        v16[#v16 + 1] = { Title = E("\43\159\146\44\16\13"), Desc = v2q }
                    elseif type(v2q) == E("\229\111\238\233\109") then
                        if v2q.Items and type(v2q.Items) == E("\229\111\238\233\109") then decN = v2q.Items end
                        if type(v2q.Title) == E("\102\229\230\107\232\108") or type(v2q.Content) == E("\102\229\230\107\232\108") or type(v2q.Desc) == E("\102\229\230\107\232\108") then
                            v16[#v16 + 1] = v2q
                        else
                            for v2f, v2r in ipairs(v2q) do
                                if type(v2r) == E("\102\229\230\107\232\108") then v16[#v16 + 1] = { Title = E("\43\159\146\44\16\13"), Desc = v2r }
                                elseif type(v2r) == E("\229\111\238\233\109") then v16[#v16 + 1] = v2r end
                            end
                        end
                    end
                end
            end
        end
        if #v16 == 0 then
            v16[1] = { Title = E("\43\159\146\44\16\13"), Desc = E("\172\137\142\171\0\152\173\1\0\44\149\139\207\243\243\120\120") }
        end
        for v2f, v2s in ipairs(v16) do
            local v19 = (type(v2s.Title) == E("\102\229\230\107\232\108") and v2s.Title) or E("\43\159\146\44\16\13")
            local v1a = (type(v2s.Content) == E("\102\229\230\107\232\108") and v2s.Content) or (type(v2s.Desc) == E("\102\229\230\107\232\108") and v2s.Desc) or E("")
            v15:Paragraph({ Title = v19, Desc = v1a })
        end
                local v1b = v14:Section({ Title = E("\45\4\134\172\149\8\172\153\31\44\146\157\172\145\25\45\154\15\45\19\139"), Opened = true })
        if #vd > 0 then
            for v2f, v2s in ipairs(vd) do
                if type(v2s) == E("\229\111\238\233\109") and type(v2s.Title) == E("\102\229\230\107\232\108") then
                    v1b:Paragraph({ Title = v2s.Title, Desc = tostring(v2s.Desc or E("")) })
                end
            end
        else
            for v2f, v2t in ipairs(vc) do
                v1b:Paragraph({ Title = v2t.Name, Desc = (v2t.Desc ~= E("") and v2t.Desc) or E("\172\145\25\45\154\15\45\19\139\171\157\146\172\145\137") })
            end
            if #vc == 0 then
                v1b:Paragraph({ Title = E("\172\18\133\45\141\146\172\145\25\45\154\15\45\19\139"), Desc = E("\43\19\156\44\2\9\172\18\133\172\148\135\173\131\9\200\200\200") })
            end
        end

local v1c = vn:Tab({ Title = E("\173\1\0\44\149\139\172\148\3\45\129\24") })
        local v1d = v1c:Section({ Title = E("\173\131\27\172\9\13\173\1\0\44\149\139"), Opened = true })
        v1d:Paragraph({ Title = E("\71\200\207\45\15\10\45\8\156\43\150\13"), Desc = E("\45\145\139\46\159\153\45\8\156\43\150\13\171\128\22\45\29\13\46\159\25\245\111\238\207\45\15\10\45\29\13\173\1\143\44\146\157\207\243\120\112\122\109\99") })
        v1d:Divider()
        v1d:Paragraph({ Title = E("\198\200\207\43\159\27\171\157\146\172\145\137"), Desc = E("\45\145\139\46\159\153\172\145\25\45\154\15\45\19\139\43\159\27\172\26\11\46\159\25\245\111\238\207\44\158\3\45\28\2\171\140\31\172\6\139\45\29\13\44\146\157\171\157\146\172\145\137\45\25\15\44\27\28") })
        v1d:Divider()
        v1d:Paragraph({ Title = E("\70\200\207\172\6\139\45\29\13"), Desc = E("\44\158\3\46\159\153\172\6\139\45\29\13\172\27\159\43\159\27\46\159\25\40\129\153\45\154\143\171\1\1\45\19\139\173\129\146\171\28\138\45\154\139\172\131\29\44\151\156\45\3\132\45\154\143\171\1\1\171\157\146\172\145\137") })
        local v1e = vn:Tab({ Title = E("\45\8\156\43\150\13\171\128\22\45\29\13") })
        local v1f = v1e:Section({ Title = E("\45\8\156\43\150\13"), Opened = true })
        local v1g = getgenv().__XXOO_LOADER_KEY or getgenv().SCRIPT_KEY or E("")
        local v1h = v1f:Input({
            Title = E("\243\120\112\122\109\99"),
            Placeholder = E("\171\128\22\45\29\13\45\8\156\43\150\13"),
            Default = v1g,
            OnChanged = function(v2u)
                getgenv().__XXOO_LOADER_KEY = v2u
                if v2u ~= E("") then getgenv().SCRIPT_KEY = v2u end
            end,
            Callback = function(v2u)
                getgenv().SCRIPT_KEY = v2u
                getgenv().__XXOO_LOADER_KEY = v2u
                v4:Notify({ Title = E("\243\243\120\120"), Content = E("\45\8\156\43\150\13\45\4\134\173\0\17\45\9\147"), Duration = 2 })
            end,
        })
        v3.keyInput = v1h
                                local v1i = vn:Tab({ Title = E("\172\145\25\45\154\15\45\19\139\43\159\27\172\26\11") })
        local v1j = v1i:Section({ Title = E("\43\159\27\172\26\11\171\140\31\172\6\139\45\29\13\44\146\157\171\157\146\172\145\137"), Opened = true })
        local v1k = nil
        local v1l = {}
        local function v1m(v2t)
            selected = v2t
            for v2v, v1t in pairs(v1l) do
                local v1n = (v2v == v2t.Id)
                local v1o = v1t:FindFirstChild(E("\243\243\126\111\230\237\118\229\230\104\106\109"))
                if v1o then
                    v1o.Color = v1n and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(125, 211, 252)
                    v1o.Thickness = v1n and 2 or 1
                    v1o.Transparency = v1n and 0 or 0.5
                end
                local v1p = v1t:FindFirstChild(E("\243\243\126\111\230\237\254\111\237\108\109"))
                if v1p then
                    v1p.Text = v1n and E("\174\145\22\207\45\4\134\43\159\27") or E("\172\145\138\43\159\27")
                    v1p.TextColor3 = v1n and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(90, 140, 170)
                end
            end
        end
        local v1q = v1i.ContainerFrame and v1i.ContainerFrame:FindFirstChildOfClass(E("\118\110\230\104\233\233\107\232\108\252\230\111\105\109"))
        local v1r = v1q
        local v1s = 0
        for v2f, v2t in ipairs(vc) do
            if v1r then
                created = v1s + 1
                local v1t = Instance.new(E("\252\230\111\105\109"))
                v1t.Name = E("\243\243\126\111\230\237\112") .. tostring(v2t.Id)
                v1t.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
                v1t.BorderSizePixel = 0
                v1t.Size = UDim2.new(1, 0, 0, 56)
                v1t.Parent = v1r
                local v1u = Instance.new(E("\117\123\126\104\230\232\109\230")); v1u.CornerRadius = UDim.new(0, 8); v1u.Parent = v1t
                local v1o = Instance.new(E("\117\123\118\229\230\104\106\109")); v1o.Name = E("\243\243\126\111\230\237\118\229\230\104\106\109"); v1o.Color = Color3.fromRGB(125, 211, 252); v1o.Thickness = 1; v1o.Transparency = 0.5; v1o.Parent = v1t
                local v1v = Instance.new(E("\252\230\111\105\109"))
                v1v.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
                v1v.BorderSizePixel = 0
                v1v.Size = UDim2.new(0, 40, 0, 40)
                v1v.Position = UDim2.new(0, 8, 0.5, -20)
                v1v.Parent = v1t
                local v1w = Instance.new(E("\117\123\126\104\230\232\109\230")); v1w.CornerRadius = UDim.new(0, 8); v1w.Parent = v1v
                local v1x = E("")
                if type(v2t.Icon) == E("\102\229\230\107\232\108") and v2t.Icon ~= E("") then imgUrl = v2t.Icon
                elseif tonumber(v2t.PlaceId) and tonumber(v2t.PlaceId) > 0 then imgUrl = E("\230\238\227\229\235\101\105\238\194\72\72\229\99\231\109\65\124\111\105\109\123\110\104\232\204\107\237\65") .. tostring(v2t.PlaceId) .. E("\204\100\65\71\69\199\204\235\65\71\69\199")
                elseif tonumber(v2t.UniverseId) and tonumber(v2t.UniverseId) > 0 then
                    local v1y, bodyU = pcall(function() return game:HttpGet(E("\235\229\229\231\102\194\72\72\229\235\101\105\238\232\111\107\233\102\200\230\104\238\233\104\227\200\110\104\105\72\228\71\72\108\111\105\109\102\72\107\110\104\232\102\64\101\232\107\228\109\230\102\109\123\237\102\65") .. tostring(v2t.UniverseId) .. E("\204\230\109\229\101\230\232\247\104\233\107\110\99\65\247\233\111\110\109\251\104\233\237\109\230\204\102\107\226\109\65\71\69\199\227\71\69\199\204\236\104\230\105\111\229\65\247\232\108\204\107\102\126\107\230\110\101\233\111\230\65\236\111\233\102\109"), true) end)
                    if v1y and type(v2w) == E("\102\229\230\107\232\108") then
                        local v1z, dataU = pcall(function() return game:GetService(E("\251\229\229\231\118\109\230\228\107\110\109")):JSONDecode(v2w) end)
                        if v1z and v2x and v2x.data and v2x.data[1] and v2x.data[1].imageUrl then imgUrl = v2x.data[1].imageUrl end
                    end
                end
                if v1x ~= E("") then
                    local v20 = Instance.new(E("\123\105\111\108\109\249\111\238\109\233"))
                    v20.BackgroundTransparency = 1
                    v20.Size = UDim2.new(1, 0, 1, 0)
                    v20.Image = v1x
                    v20.ScaleType = Enum.ScaleType.Crop
                    v20.Parent = v1v
                    local v21 = Instance.new(E("\117\123\126\104\230\232\109\230")); v21.CornerRadius = UDim.new(0, 8); v21.Parent = v20
                    v1v.BackgroundTransparency = 1
                else
                    local v22 = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                    v22.BackgroundTransparency = 1
                    v22.Size = UDim2.new(1, 0, 1, 0)
                    v22.Text = E("\243\120")
                    v22.TextColor3 = Color3.fromRGB(255, 255, 255)
                    v22.TextSize = 14
                    v22.Font = Enum.Font.GothamBold
                    v22.Parent = v1v
                end
                local v19 = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v19.BackgroundTransparency = 1
                v19.Size = UDim2.new(1, -120, 0, 18)
                v19.Position = UDim2.new(0, 56, 0, 8)
                v19.Text = tostring(v2t.Name or E(""))
                v19.TextColor3 = Color3.fromRGB(12, 74, 110)
                v19.TextSize = 13
                v19.Font = Enum.Font.GothamBold
                v19.TextXAlignment = Enum.TextXAlignment.Left
                v19.Parent = v1t
                local v1a = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v1a.BackgroundTransparency = 1
                v1a.Size = UDim2.new(1, -120, 0, 16)
                v1a.Position = UDim2.new(0, 56, 0, 30)
                v1a.Text = tostring(v2t.Desc or E(""))
                v1a.TextColor3 = Color3.fromRGB(90, 140, 170)
                v1a.TextSize = 11
                v1a.Font = Enum.Font.Gotham
                v1a.TextXAlignment = Enum.TextXAlignment.Left
                v1a.Parent = v1t
                local v1p = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v1p.Name = E("\243\243\126\111\230\237\254\111\237\108\109")
                v1p.BackgroundTransparency = 1
                v1p.Size = UDim2.new(0, 52, 1, 0)
                v1p.Position = UDim2.new(1, -56, 0, 0)
                v1p.Text = E("\172\145\138\43\159\27")
                v1p.TextColor3 = Color3.fromRGB(90, 140, 170)
                v1p.TextSize = 11
                v1p.Font = Enum.Font.GothamBold
                v1p.TextXAlignment = Enum.TextXAlignment.Right
                v1p.Parent = v1t
                local v23 = Instance.new(E("\245\109\227\229\254\101\229\229\104\232"))
                v23.BackgroundTransparency = 1
                v23.Size = UDim2.new(1, 0, 1, 0)
                v23.Text = E("")
                v23.Parent = v1t
                v23.MouseButton1Click:Connect(function() v1m(v2t) end)
                v1l[v2t.Id] = v1t
            end
        end
local v24 = v1i:Section({ Title = E("\172\22\25\173\1\145"), Opened = true })
        v24:Paragraph({ Title = E("\172\24\151\44\141\130"), Desc = E("\43\159\27\172\26\11\45\13\1\45\151\152\44\158\3\45\28\2\172\6\139\45\29\13\45\25\6\45\24\8") })
        local v25 = v24:Button({
            Title = E("\172\6\139\45\29\13"),
            Callback = function()
                if not v1k then return end
                if v1k.Url == E("") then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\44\141\130\173\128\26\171\157\146\172\145\137\172\20\143\45\145\135\45\17\159\40\129\153\171\8\4\43\29\25\44\1\136\207\102\110\230\107\231\229\102\200\234\102\104\232"), Duration = 3 })
                    return
                end
                local v26 = v1k.Type or E("\230\111\100")
                if v26 == E("\234\232\106\107\109") then
                    local v27 = nil
                    local v28 = v3.keyInput
                    if v28 and (v28.GetValue or v28._value) then
                        local v29, kv = pcall(function() return v28.GetValue and v28:GetValue() or v28._value end)
                        if v29 and type(v2y) == E("\102\229\230\107\232\108") and v2y ~= E("") then key = v2y end
                    end
                    key = v27 or getgenv().SCRIPT_KEY or getgenv().__XXOO_LOADER_KEY
                    if type(v27) ~= E("\102\229\230\107\232\108") or v27 == E("") then
                        v4:Notify({ Title = E("\243\243\120\120"), Content = E("\171\8\4\45\29\155\45\145\139\46\159\153\45\8\156\43\150\13\171\128\22\45\29\13\46\159\25\43\28\153\45\15\10\45\156\19\207\243\120\112\122\109\99"), Duration = 3 })
                        return
                    end
                    getgenv().SCRIPT_KEY = v27
                end
                local v2a, src = pcall(function() return game:HttpGet(v1k.Url, true) end)
                if not v2a or type(v2z) ~= E("\102\229\230\107\232\108") or #v2z < 10 then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\172\26\27\45\24\148\171\157\146\172\145\137\45\141\7\171\133\13"), Duration = 3 })
                    return
                end
                local v2b, sErr = loadstring(v2z)
                if not v2b then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\171\157\146\172\145\137\44\129\148\171\8\23\45\141\7\171\133\13\194\207") .. tostring(v30), Duration = 4 })
                    return
                end
                v6()
                local v2c, runErr = pcall(v2b)
                if not v2c then warn(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\171\157\146\172\145\137\171\0\151\171\15\153\45\141\7\171\133\13\194\207") .. tostring(v31)) end
            end,
        })
        local v2d = vn:Tab({ Title = E("\171\136\128\44\1\136") })
        local v2e = v2d:Section({ Title = E("\44\21\153\43\17\142"), Opened = true })
        v2e:Button({ Title = E("\173\131\159\43\149\136\45\29\6\43\20\9\40\129\155\45\136\153\45\29\139\172\131\29\44\151\156\45\154\143\171\1\1\45\19\139\40\129\27"), Callback = function()
            v6()
        end })
        pcall(function() v5.Theme(E("\243\243\120\120\112\118\106\99\254\233\101\109")) end)
        pcall(function() v5.Apply(vn) end)
        pcall(function() v5.EdgeGlow(vn, { Thickness = 2.5, Speed = 0.45 }) end)
        pcall(function() v5.OpenButtonSkin(vn) end)
        pcall(function() v5.ControlHover(vn) end)
        pcall(function() v5.TitleGradient(vn) end)
        pcall(function() v5.ClickParticles(vn) end)
        pcall(function() vn:EditOpenButton({ Title = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230"), Icon = E("\110\230\104\100\232"), Draggable = true, OnlyMobile = false }) end)
        v3.win = vn
    end,
})
print(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\171\157\146\172\145\137\45\154\143\171\1\1\45\19\139\45\4\134\45\154\143\171\1\1\40\129\155\45\136\144\173\128\26\40\129\27"))
