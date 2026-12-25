-- Xplt-Load | Change Clothes Loader
-- Loads the source script from this repository's main branch.

local url = "https://raw.githubusercontent.com/j6838847-cmd/Xplt-Load/main/Change_Clothes_Korblox_Draggable.lua"

local ok, source = pcall(function()
    return game:HttpGet(url)
end)

if not ok then
    warn("[Xplt-Load] Could not download the source: " .. tostring(source))
    return
end

local compileOk, chunk = pcall(loadstring, source)
if not compileOk or type(chunk) ~= "function" then
    warn("[Xplt-Load] Could not compile the downloaded source: " .. tostring(chunk))
    return
end

local runOk, err = pcall(chunk)
if not runOk then
    warn("[Xplt-Load] The source script failed: " .. tostring(err))
end
