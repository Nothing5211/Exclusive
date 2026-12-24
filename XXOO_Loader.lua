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
    print(E("\114\253\254\124\73\126\113\207\110\104\232\232\102"))
    for v28, v29 in ipairs(v3.conns) do pcall(function() v29:Disconnect() end) end
    v3.conns = {}
    print(E("\114\253\254\124\73\126\113\207\229\111\102\106\102"))
    for v28, v2a in ipairs(v3.tasks) do pcall(function() task.cancel(v2a) end) end
    v3.tasks = {}
    print(E("\114\253\254\124\73\126\113\207\237\230\111\100\107\232\108\102"))
    for v28, v2b in ipairs(v3.drawings) do pcall(function() v2b:Remove() end) end
    v3.drawings = {}
    print(E("\114\253\254\124\73\126\113\207\102\110\230\109\109\232\102"))
    for v28, v2c in ipairs(v3.screens) do pcall(function() v2c:Destroy() end) end
    v3.screens = {}
    print(E("\114\253\254\124\73\126\113\207\100\107\232\237\101\107"))
    if v4 then
        for v28, v2d in ipairs({ v4.ScreenGui, v4.NotificationGui, v4.DropdownGui, v4.TooltipGui }) do
            pcall(function() if v2d then v2d:Destroy() end end)
        end
        print(E("\114\253\254\124\73\126\113\207\100\107\232\237\101\107\207\100\107\232\237\104\100"))
        if v4.Window and v4.Window.Destroy then task.spawn(function() pcall(function() v4.Window:Destroy() end) end) end
    end
    print(E("\114\253\254\124\73\126\113\207\108\233\104\238\111\233\102"))
    for v2e in pairs(v3.globals) do _G[v2e] = nil end
    v3.globals = {}
    print(E("\114\253\254\124\73\126\113\207\237\104\232\109"))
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
local vd, ve = pcall(function() return game:HttpGet(v2, true) end)
if vd and type(ve) == E("\102\229\230\107\232\108") and #ve > 10 then
    local vf, vg = pcall(function() return game:GetService(E("\251\229\229\231\118\109\230\228\107\110\109")):JSONDecode(ve) end)
    if vf and type(vg) == E("\229\111\238\233\109") then
        for v28, v2c in ipairs(vg) do
            if type(v2c) == E("\229\111\238\233\109") and type(v2c.Url) == E("\102\229\230\107\232\108") then
                local vh = v2c.Url
                if vh:sub(1, 4) == E("\238\196\197\194") then
                    local vi = nil
                    pcall(function()
                        if type(v2f) == E("\236\101\232\110\229\107\104\232") then vi = v2f(vh:sub(5))
                        elseif type(v2g) == E("\236\101\232\110\229\107\104\232") then vi = v2g(vh:sub(5))
                        elseif type(v2h) == E("\229\111\238\233\109") and type(v2h.decode) == E("\236\101\232\110\229\107\104\232") then vi = v2h.decode(vh:sub(5)) end
                    end)
                    if type(vi) == E("\102\229\230\107\232\108") and vi ~= E("") then vh = vi end
                end
                v2c = { Id = v2c.Id, Name = v2c.Name, Desc = v2c.Desc, Url = vh, Type = v2c.Type, Icon = v2c.Icon, PlaceId = v2c.PlaceId, UniverseId = v2c.UniverseId }
                vc[#vc + 1] = {
                    Id = tostring(v2c.Id or v2c.Name or (#vc + 1)),
                    Name = tostring(v2c.Name or (E("\171\157\146\172\145\137\207") .. (#vc + 1))),
                    Desc = tostring(v2c.Desc or E("")),
                    Url = v2c.Url,
                    Type = tostring(v2c.Type or (string.find(v2c.Url, E("\234\232\106\107\109\200\110\104\105"), 1, true) and E("\234\232\106\107\109") or E("\230\111\100"))),
                    Icon = type(v2c.Icon) == E("\102\229\230\107\232\108") and v2c.Icon or E(""),
                    PlaceId = tonumber(v2c.PlaceId) or 0,
                    UniverseId = tonumber(v2c.UniverseId) or 0,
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
local vj = pcall(function()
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
        local vk = v4:CreateWindow({
            Title = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230"),
            Size = UDim2.fromOffset(560, 440),
            Theme = E("\243\243\120\120\112\118\106\99\254\233\101\109"),
            Transparent = true,
        })
        v3.screens[#v3.screens + 1] = vk._screen
        v3.globals[E("\243\243\120\120\112\249\120\127\253\125\246")] = true
                                local vl = vk:Tab({ Title = E("\173\131\2\43\15\5") })
        local vm = vl:Section({ Title = E("\45\29\6\173\130\152"), Opened = true })
        local vn = vl.ContainerFrame and vl.ContainerFrame:FindFirstChildOfClass(E("\118\110\230\104\233\233\107\232\108\252\230\111\105\109"))
        local vo = vn
        if vo then
            local vp = Instance.new(E("\252\230\111\105\109"))
            vp.Name = E("\243\243\127\101\229\235\104\230\126\111\230\237")
            vp.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            vp.BorderSizePixel = 0
            vp.Size = UDim2.new(1, 0, 0, 72)
            vp.Parent = vo
            local vq = Instance.new(E("\117\123\126\104\230\232\109\230")); vq.CornerRadius = UDim.new(0, 8); vq.Parent = vp
            local vr = Instance.new(E("\117\123\118\229\230\104\106\109")); vr.Color = Color3.fromRGB(125, 211, 252); vr.Thickness = 1.5; vr.Transparency = 0.3; vr.Parent = vp
            local vs = Instance.new(E("\252\230\111\105\109"))
            vs.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
            vs.BorderSizePixel = 0
            vs.Size = UDim2.new(0, 48, 0, 48)
            vs.Position = UDim2.new(0, 12, 0.5, -24)
            vs.Parent = vp
            local vt = Instance.new(E("\117\123\126\104\230\232\109\230")); vt.CornerRadius = UDim.new(1, 0); vt.Parent = vs
            local vu = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vu.BackgroundTransparency = 1
            vu.Size = UDim2.new(1, 0, 1, 0)
            vu.Text = E("\248")
            vu.TextColor3 = Color3.fromRGB(255, 255, 255)
            vu.TextSize = 22
            vu.Font = Enum.Font.GothamBold
            vu.Parent = vs
            local vv = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vv.BackgroundTransparency = 1
            vv.Size = UDim2.new(1, -80, 0, 20)
            vv.Position = UDim2.new(0, 70, 0, 14)
            vv.Text = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230")
            vv.TextColor3 = Color3.fromRGB(12, 74, 110)
            vv.TextSize = 16
            vv.Font = Enum.Font.GothamBold
            vv.TextXAlignment = Enum.TextXAlignment.Left
            vv.Parent = vp
            local vw = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            vw.BackgroundTransparency = 1
            vw.Size = UDim2.new(1, -80, 0, 16)
            vw.Position = UDim2.new(0, 70, 0, 38)
            vw.Text = E("\173\1\145\171\159\29\207\190\4\207\248\104\229\235\107\232\108")
            vw.TextColor3 = Color3.fromRGB(90, 140, 170)
            vw.TextSize = 12
            vw.Font = Enum.Font.Gotham
            vw.TextXAlignment = Enum.TextXAlignment.Left
            vw.Parent = vp
            local vx = Instance.new(E("\252\230\111\105\109"))
            vx.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
            vx.BorderSizePixel = 0
            vx.Size = UDim2.new(1, 0, 0, 44)
            vx.Parent = vo
            local vy = Instance.new(E("\117\123\126\104\230\232\109\230")); vy.CornerRadius = UDim.new(0, 8); vy.Parent = vx
            local vz = Instance.new(E("\117\123\118\229\230\104\106\109")); vz.Color = Color3.fromRGB(125, 211, 252); vz.Thickness = 1; vz.Transparency = 0.4; vz.Parent = vx
            local v10 = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
            v10.BackgroundTransparency = 1
            v10.Size = UDim2.new(1, -20, 1, 0)
            v10.Position = UDim2.new(0, 10, 0, 0)
            v10.Text = E("\119\119\44\128\141\40\129\146\45\128\29\45\136\146")
            v10.TextColor3 = Color3.fromRGB(12, 74, 110)
            v10.TextSize = 12
            v10.Font = Enum.Font.Gotham
            v10.TextXAlignment = Enum.TextXAlignment.Left
            v10.Parent = vx
        end
local v11 = vk:Tab({ Title = E("\45\29\137\45\23\154") })
        local v12 = v11:Section({ Title = E("\45\4\134\172\149\8\172\153\31\44\146\157\172\145\25\45\154\15\45\19\139"), Opened = true })
        v12:Paragraph({ Title = E("\44\154\8\44\1\138\43\30\1\45\131\158\40\129\155\126\230\107\105\107\232\111\233\107\229\99\40\129\27"), Desc = E("\125\118\247\207\74\207\171\28\138\44\144\157\207\190\4\207\44\154\8\44\1\138\44\152\28") })
        v12:Paragraph({ Title = E("\172\18\133\45\141\146\172\145\25\45\154\15\45\19\139"), Desc = E("\43\19\156\44\2\9\172\18\133\172\148\135\173\131\9\200\200\200") })
        local v13 = vk:Tab({ Title = E("\173\1\0\44\149\139\172\148\3\45\129\24") })
        local v14 = v13:Section({ Title = E("\173\131\27\172\9\13\173\1\0\44\149\139"), Opened = true })
        v14:Paragraph({ Title = E("\71\200\207\45\15\10\45\8\156\43\150\13"), Desc = E("\45\145\139\46\159\153\45\8\156\43\150\13\171\128\22\45\29\13\46\159\25\245\111\238\207\45\15\10\45\29\13\173\1\143\44\146\157\207\243\120\112\122\109\99") })
        v14:Divider()
        v14:Paragraph({ Title = E("\198\200\207\43\159\27\171\157\146\172\145\137"), Desc = E("\45\145\139\46\159\153\172\145\25\45\154\15\45\19\139\43\159\27\172\26\11\46\159\25\245\111\238\207\44\158\3\45\28\2\171\140\31\172\6\139\45\29\13\44\146\157\171\157\146\172\145\137\45\25\15\44\27\28") })
        v14:Divider()
        v14:Paragraph({ Title = E("\70\200\207\172\6\139\45\29\13"), Desc = E("\44\158\3\46\159\153\172\6\139\45\29\13\172\27\159\43\159\27\46\159\25\40\129\153\45\154\143\171\1\1\45\19\139\173\129\146\171\28\138\45\154\139\172\131\29\44\151\156\45\3\132\45\154\143\171\1\1\171\157\146\172\145\137") })
        local v15 = vk:Tab({ Title = E("\45\8\156\43\150\13\171\128\22\45\29\13") })
        local v16 = v15:Section({ Title = E("\45\8\156\43\150\13"), Opened = true })
        local v17 = getgenv().__XXOO_LOADER_KEY or getgenv().SCRIPT_KEY or E("")
        local v18 = v16:Input({
            Title = E("\243\120\112\122\109\99"),
            Placeholder = E("\171\128\22\45\29\13\45\8\156\43\150\13"),
            Default = v17,
            OnChanged = function(v2i)
                getgenv().__XXOO_LOADER_KEY = v2i
                if v2i ~= E("") then getgenv().SCRIPT_KEY = v2i end
            end,
            Callback = function(v2i)
                getgenv().SCRIPT_KEY = v2i
                getgenv().__XXOO_LOADER_KEY = v2i
                v4:Notify({ Title = E("\243\243\120\120"), Content = E("\45\8\156\43\150\13\45\4\134\173\0\17\45\9\147"), Duration = 2 })
            end,
        })
        v3.keyInput = v18
                                local v19 = vk:Tab({ Title = E("\172\145\25\45\154\15\45\19\139\43\159\27\172\26\11") })
        local v1a = v19:Section({ Title = E("\43\159\27\172\26\11\171\140\31\172\6\139\45\29\13\44\146\157\171\157\146\172\145\137"), Opened = true })
        local v1b = nil
        local v1c = {}
        local function v1d(v2j)
            selected = v2j
            for v2k, v1k in pairs(v1c) do
                local v1e = (id == v2j.Id)
                local v1f = v1k:FindFirstChild(E("\243\243\126\111\230\237\118\229\230\104\106\109"))
                if v1f then
                    v1f.Color = v1e and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(125, 211, 252)
                    v1f.Thickness = v1e and 2 or 1
                    v1f.Transparency = v1e and 0 or 0.5
                end
                local v1g = v1k:FindFirstChild(E("\243\243\126\111\230\237\254\111\237\108\109"))
                if v1g then
                    v1g.Text = v1e and E("\174\145\22\207\45\4\134\43\159\27") or E("\172\145\138\43\159\27")
                    v1g.TextColor3 = v1e and Color3.fromRGB(56, 189, 248) or Color3.fromRGB(90, 140, 170)
                end
            end
        end
        local v1h = v19.ContainerFrame and v19.ContainerFrame:FindFirstChildOfClass(E("\118\110\230\104\233\233\107\232\108\252\230\111\105\109"))
        local v1i = v1h
        print(E("\114\253\254\124\113\207\233\107\102\229\126\104\232\229\109\232\229\65"), tostring(v1i ~= nil), E("\102\110\230\107\231\229\102\65"), #vc)
        local v1j = 0
        for v28, v2j in ipairs(vc) do
            if v1i then
                created = v1j + 1
                local v1k = Instance.new(E("\252\230\111\105\109"))
                v1k.Name = E("\243\243\126\111\230\237\112") .. tostring(v2j.Id)
                v1k.BackgroundColor3 = Color3.fromRGB(224, 242, 254)
                v1k.BorderSizePixel = 0
                v1k.Size = UDim2.new(1, 0, 0, 56)
                v1k.Parent = v1i
                local v1l = Instance.new(E("\117\123\126\104\230\232\109\230")); v1l.CornerRadius = UDim.new(0, 8); v1l.Parent = v1k
                local v1f = Instance.new(E("\117\123\118\229\230\104\106\109")); v1f.Name = E("\243\243\126\111\230\237\118\229\230\104\106\109"); v1f.Color = Color3.fromRGB(125, 211, 252); v1f.Thickness = 1; v1f.Transparency = 0.5; v1f.Parent = v1k
                local v1m = Instance.new(E("\252\230\111\105\109"))
                v1m.BackgroundColor3 = Color3.fromRGB(56, 189, 248)
                v1m.BorderSizePixel = 0
                v1m.Size = UDim2.new(0, 40, 0, 40)
                v1m.Position = UDim2.new(0, 8, 0.5, -20)
                v1m.Parent = v1k
                local v1n = Instance.new(E("\117\123\126\104\230\232\109\230")); v1n.CornerRadius = UDim.new(0, 8); v1n.Parent = v1m
                local v1o = E("")
                if type(v2j.Icon) == E("\102\229\230\107\232\108") and v2j.Icon ~= E("") then imgUrl = v2j.Icon
                elseif tonumber(v2j.PlaceId) and tonumber(v2j.PlaceId) > 0 then imgUrl = E("\230\238\227\229\235\101\105\238\194\72\72\229\99\231\109\65\124\111\105\109\123\110\104\232\204\107\237\65") .. tostring(v2j.PlaceId) .. E("\204\100\65\71\69\199\204\235\65\71\69\199")
                elseif tonumber(v2j.UniverseId) and tonumber(v2j.UniverseId) > 0 then
                    local v1p, bodyU = pcall(function() return game:HttpGet(E("\235\229\229\231\102\194\72\72\229\235\101\105\238\232\111\107\233\102\200\230\104\238\233\104\227\200\110\104\105\72\228\71\72\108\111\105\109\102\72\107\110\104\232\102\64\101\232\107\228\109\230\102\109\123\237\102\65") .. tostring(v2j.UniverseId) .. E("\204\230\109\229\101\230\232\247\104\233\107\110\99\65\247\233\111\110\109\251\104\233\237\109\230\204\102\107\226\109\65\71\69\199\227\71\69\199\204\236\104\230\105\111\229\65\247\232\108\204\107\102\126\107\230\110\101\233\111\230\65\236\111\233\102\109"), true) end)
                    if v1p and type(v2l) == E("\102\229\230\107\232\108") then
                        local v1q, dataU = pcall(function() return game:GetService(E("\251\229\229\231\118\109\230\228\107\110\109")):JSONDecode(v2l) end)
                        if v1q and v2m and v2m.data and v2m.data[1] and v2m.data[1].imageUrl then imgUrl = v2m.data[1].imageUrl end
                    end
                end
                if v1o ~= E("") then
                    local v1r = Instance.new(E("\123\105\111\108\109\249\111\238\109\233"))
                    v1r.BackgroundTransparency = 1
                    v1r.Size = UDim2.new(1, 0, 1, 0)
                    v1r.Image = v1o
                    v1r.ScaleType = Enum.ScaleType.Crop
                    v1r.Parent = v1m
                    local v1s = Instance.new(E("\117\123\126\104\230\232\109\230")); v1s.CornerRadius = UDim.new(0, 8); v1s.Parent = v1r
                    v1m.BackgroundTransparency = 1
                else
                    local v1t = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                    v1t.BackgroundTransparency = 1
                    v1t.Size = UDim2.new(1, 0, 1, 0)
                    v1t.Text = E("\243\120")
                    v1t.TextColor3 = Color3.fromRGB(255, 255, 255)
                    v1t.TextSize = 14
                    v1t.Font = Enum.Font.GothamBold
                    v1t.Parent = v1m
                end
                local v1u = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v1u.BackgroundTransparency = 1
                v1u.Size = UDim2.new(1, -120, 0, 18)
                v1u.Position = UDim2.new(0, 56, 0, 8)
                v1u.Text = tostring(v2j.Name or E(""))
                v1u.TextColor3 = Color3.fromRGB(12, 74, 110)
                v1u.TextSize = 13
                v1u.Font = Enum.Font.GothamBold
                v1u.TextXAlignment = Enum.TextXAlignment.Left
                v1u.Parent = v1k
                local v1v = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v1v.BackgroundTransparency = 1
                v1v.Size = UDim2.new(1, -120, 0, 16)
                v1v.Position = UDim2.new(0, 56, 0, 30)
                v1v.Text = tostring(v2j.Desc or E(""))
                v1v.TextColor3 = Color3.fromRGB(90, 140, 170)
                v1v.TextSize = 11
                v1v.Font = Enum.Font.Gotham
                v1v.TextXAlignment = Enum.TextXAlignment.Left
                v1v.Parent = v1k
                local v1g = Instance.new(E("\245\109\227\229\249\111\238\109\233"))
                v1g.Name = E("\243\243\126\111\230\237\254\111\237\108\109")
                v1g.BackgroundTransparency = 1
                v1g.Size = UDim2.new(0, 52, 1, 0)
                v1g.Position = UDim2.new(1, -56, 0, 0)
                v1g.Text = E("\172\145\138\43\159\27")
                v1g.TextColor3 = Color3.fromRGB(90, 140, 170)
                v1g.TextSize = 11
                v1g.Font = Enum.Font.GothamBold
                v1g.TextXAlignment = Enum.TextXAlignment.Right
                v1g.Parent = v1k
                local v1w = Instance.new(E("\245\109\227\229\254\101\229\229\104\232"))
                v1w.BackgroundTransparency = 1
                v1w.Size = UDim2.new(1, 0, 1, 0)
                v1w.Text = E("")
                v1w.Parent = v1k
                v1w.MouseButton1Click:Connect(function() v1d(v2j) end)
                v1c[v2j.Id] = v1k
            end
        end
        print(E("\114\253\254\124\113\207\110\111\230\237\102\207\110\230\109\111\229\109\237\65"), v1j)
local v1x = v19:Section({ Title = E("\172\22\25\173\1\145"), Opened = true })
        v1x:Paragraph({ Title = E("\172\24\151\44\141\130"), Desc = E("\43\159\27\172\26\11\45\13\1\45\151\152\44\158\3\45\28\2\172\6\139\45\29\13\45\25\6\45\24\8") })
        local v1y = v1x:Button({
            Title = E("\172\6\139\45\29\13"),
            Callback = function()
                if not v1b then return end
                if v1b.Url == E("") then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\44\141\130\173\128\26\171\157\146\172\145\137\172\20\143\45\145\135\45\17\159\40\129\153\171\8\4\43\29\25\44\1\136\207\102\110\230\107\231\229\102\200\234\102\104\232"), Duration = 3 })
                    return
                end
                local v1z = v1b.Type or E("\230\111\100")
                if stype == E("\234\232\106\107\109") then
                    local v20 = nil
                    local v21 = v3.keyInput
                    if v21 and (v21.GetValue or v21._value) then
                        local v22, kv = pcall(function() return v21.GetValue and v21:GetValue() or v21._value end)
                        if v22 and type(v2n) == E("\102\229\230\107\232\108") and v2n ~= E("") then key = v2n end
                    end
                    key = v20 or getgenv().SCRIPT_KEY or getgenv().__XXOO_LOADER_KEY
                    if type(v20) ~= E("\102\229\230\107\232\108") or key == E("") then
                        v4:Notify({ Title = E("\243\243\120\120"), Content = E("\171\8\4\45\29\155\45\145\139\46\159\153\45\8\156\43\150\13\171\128\22\45\29\13\46\159\25\43\28\153\45\15\10\45\156\19\207\243\120\112\122\109\99"), Duration = 3 })
                        return
                    end
                    getgenv().SCRIPT_KEY = v20
                end
                local v23, src = pcall(function() return game:HttpGet(v1b.Url, true) end)
                if not v23 or type(v2o) ~= E("\102\229\230\107\232\108") or #v2o < 10 then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\172\26\27\45\24\148\171\157\146\172\145\137\45\141\7\171\133\13"), Duration = 3 })
                    return
                end
                local v24, sErr = loadstring(v2o)
                if not v24 then
                    v4:Notify({ Title = E("\243\243\120\120"), Content = E("\171\157\146\172\145\137\44\129\148\171\8\23\45\141\7\171\133\13\194\207") .. tostring(v2p), Duration = 4 })
                    return
                end
                v6()
                local v25, runErr = pcall(v24)
                if not v25 then warn(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\171\157\146\172\145\137\171\0\151\171\15\153\45\141\7\171\133\13\194\207") .. tostring(v2q)) end
            end,
        })
        local v26 = vk:Tab({ Title = E("\171\136\128\44\1\136") })
        local v27 = v26:Section({ Title = E("\44\21\153\43\17\142"), Opened = true })
        v27:Button({ Title = E("\173\131\159\43\149\136\45\29\6\43\20\9\40\129\155\45\136\153\45\29\139\172\131\29\44\151\156\45\154\143\171\1\1\45\19\139\40\129\27"), Callback = function()
            v6()
        end })
        pcall(function() v5.Theme(E("\243\243\120\120\112\118\106\99\254\233\101\109")) end)
        pcall(function() v5.Apply(vk) end)
        pcall(function() v5.EdgeGlow(vk, { Thickness = 2.5, Speed = 0.45 }) end)
        pcall(function() v5.OpenButtonSkin(vk) end)
        pcall(function() v5.ControlHover(vk) end)
        pcall(function() v5.TitleGradient(vk) end)
        pcall(function() v5.ClickParticles(vk) end)
        pcall(function() vk:EditOpenButton({ Title = E("\243\243\120\120\112\251\101\238\249\104\111\237\109\230"), Icon = E("\110\230\104\100\232"), Draggable = true, OnlyMobile = false }) end)
        v3.win = vk
    end,
})
print(E("\114\243\243\120\120\112\249\104\111\237\109\230\113\207\171\157\146\172\145\137\45\154\143\171\1\1\45\19\139\45\4\134\45\154\143\171\1\1\40\129\155\45\136\144\173\128\26\40\129\27"))
