local CONFIG_URL = "https://raw.githubusercontent.com/dragon2012y-create/ideal-dollop/main/config.json"
‎local SCRIPT_URL = "https://raw.githubusercontent.com/dragon2012y-create/ideal-dollop/main/main.lua"
‎
‎local function fetch(url)
‎    local ok, body = pcall(function() return game:HttpGet(url) end)
‎    if ok and type(body) == "string" and #body > 0 then return body end
‎    local req = (syn and syn.request) or http_request or request
‎    if req then
‎        local ok2, res = pcall(req, { Url = url, Method = "GET" })
‎        if ok2 and res and res.Body and #res.Body > 0 then return res.Body end
‎    end
‎end
‎
‎local rawConfig = fetch(CONFIG_URL)
‎if rawConfig then
‎    local ok, cfg = pcall(function() return game:GetService("HttpService"):JSONDecode(rawConfig) end)
‎    if ok and cfg and cfg.enabled == false then
‎        warn("[Dragon Hub] " .. (cfg.message or "ปิดใช้งานชั่วคราว"))
‎        return
‎    end
‎end
‎
‎local code = fetch(SCRIPT_URL)
‎if not code then warn("โหลดไม่สำเร็จ") return end
‎local fn, err = loadstring(code)
‎if not fn then warn("โค้ดพัง: " .. tostring(err)) return end
‎pcall(fn)
