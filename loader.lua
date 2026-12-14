-- XXOO_Criminality 模块加载器

if not game:IsLoaded() then game.Loaded:Wait() end
if writefile then writefile = nil end

do
    local old = getgenv().XXOO
    if old and old.Destroy then pcall(function() old.Destroy() end) end
    getgenv().XXOO = nil
end

_G.C = {}

local BASE = "https://raw.githubusercontent.com/Nothing5211/XXOO/refs/heads/Criminality/"

local function load_module(name)
    local url = BASE .. name .. ".lua"
    local ok, src = pcall(game.HttpGet, game, url, true)
    if not ok or type(src) ~= "string" or #src < 10 or src:sub(1,1) == "<" then
        warn("[XXOO_criminality] 下载失败: " .. name)
        return false
    end
    local fn, cerr = loadstring(src)
    if not fn then
        warn("[XXOO_criminality] 编译失败: " .. name .. " " .. tostring(cerr))
        return false
    end
    local ok2, err = pcall(fn)
    if not ok2 then
        warn("[XXOO_criminality] 执行失败: " .. name .. " " .. tostring(err))
        return false
    end
    return true
end

-- 按依赖顺序加载
for _, name in ipairs({ "core", "state", "visibility", "esp", "aim", "ui" }) do
    load_module(name)
end

print("[XXOO_criminality] 全部模块加载完成")
