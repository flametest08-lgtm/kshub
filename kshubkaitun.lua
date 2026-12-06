local url = "https://api.luaw.dev/files/v2/loaders/df16dab82dd9d4d78604e892ca9fb360.lua"
local req = request or http_request or (syn and syn.request) or (fluxus and fluxus.request)

if type(request) ~= "function" and type(req) == "function" and type(getgenv) == "function" then
    getgenv().request = req
end

if type(req) == "function" then
    local boot = req({
        Url = url,
        Method = "POST",
        Headers = {["User-Agent"] = "_LUAW_BOOT_REQUEST"}
    })
    if boot and tonumber(boot.StatusCode) == 200 and type(boot.Body) == "string" and boot.Body ~= "" then
        return loadstring(boot.Body)()
    end

    local stage1 = req({
        Url = url,
        Method = "GET",
        Headers = {["User-Agent"] = "Roblox/WinInet"}
    })
    if stage1 and tonumber(stage1.StatusCode) == 200 and type(stage1.Body) == "string" and stage1.Body ~= "" then
        return loadstring(stage1.Body)()
    end
end

return loadstring(game:HttpGet(url))()