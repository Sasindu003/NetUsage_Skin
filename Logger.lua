local interval = 900 -- 15 minutes (900 seconds)
local saveInterval = 60 -- Save totals to disk every 60 seconds
local counter = 0
local saveCounter = 0
local lastRawBytes = 0
local sessionDelta = 0
local currentSSID = "Offline/Wired"
local networkTotals = {}
local initialized = false
local isDirty = false

function FormatBytes(bytes)
    if not bytes or bytes <= 0 then return "0 B" end
    if bytes < 1000 then
        return string.format("%.0f B", bytes)
    elseif bytes < 1000000 then
        return string.format("%.1f KB", bytes / 1000)
    elseif bytes < 1000000000 then
        return string.format("%.1f MB", bytes / 1000000)
    else
        return string.format("%.2f GB", bytes / 1000000000)
    end
end

function ToggleFontColor()
    local currentColor = SKIN:GetVariable('FontColor') or ""
    local nextMain, nextSub

    if currentColor:match("^255") then
        nextMain = "0,0,0,220"
        nextSub = "0,0,0,170"
    else
        nextMain = "255,255,255,220"
        nextSub = "255,255,255,140"
    end

    SKIN:Bang('!WriteKeyValue', 'Variables', 'FontColor', nextMain)
    SKIN:Bang('!WriteKeyValue', 'Variables', 'FontColor2', nextSub)
    SKIN:Bang('!SetVariable', 'FontColor', nextMain)
    SKIN:Bang('!SetVariable', 'FontColor2', nextSub)
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

function GetCurrentSSID()
    local wifiMeasure = SKIN:GetMeasure('MeasureWiFi')
    if not wifiMeasure then return "Offline/Wired" end
    local ssid = wifiMeasure:GetStringValue()
    if not ssid then return "Offline/Wired" end
    ssid = ssid:match("^%s*(.-)%s*$") -- trim whitespace
    if ssid == "" then
        return "Offline/Wired"
    end
    return ssid
end

function LoadTotals()
    local path = SKIN:GetVariable('CURRENTPATH') .. 'NetworkTotals.txt'
    local file = io.open(path, 'r')
    if not file then return end
    for line in file:lines() do
        local bytesStr, ssid = line:match("^(%d+%.?%d*)|(.*)$")
        if bytesStr and ssid and ssid ~= "" then
            networkTotals[ssid] = tonumber(bytesStr) or 0
        end
    end
    file:close()
end

function SaveTotals()
    local path = SKIN:GetVariable('CURRENTPATH') .. 'NetworkTotals.txt'
    local file = io.open(path, 'w')
    if not file then return end
    for ssid, bytes in pairs(networkTotals) do
        file:write(string.format("%.0f|%s\n", bytes, ssid))
    end
    file:close()
    isDirty = false
end

function Initialize()
    LoadTotals()
end

function LogUsage(manual, customTag)
    local totalBytes = networkTotals[currentSSID] or 0
    local deltaStr = FormatBytes(sessionDelta)
    local totalStr = FormatBytes(totalBytes)
    local logPath = SKIN:GetVariable('CURRENTPATH') .. 'UsageHistory.txt'

    local file = io.open(logPath, 'a')
    if file then
        local tag = customTag or (manual and "Manual Reset" or "15-Min Auto")
        file:write(string.format("%s | [%s] [%s] Used (Up+Down): %-10s | Network Total: %s\n",
            os.date('%Y-%m-%d %H:%M:%S'), currentSSID, tag, deltaStr, totalStr))
        file:close()
    end

    sessionDelta = 0
    if manual then
        networkTotals[currentSSID] = 0
        counter = 0
    end
    SaveTotals()
end

function Update()
    local totalMeasure = SKIN:GetMeasure('TotalUsage')
    if not totalMeasure then return "0 B" end

    local currentRawBytes = totalMeasure:GetValue()
    local detectedSSID = GetCurrentSSID()

    if not initialized then
        lastRawBytes = currentRawBytes
        currentSSID = detectedSSID
        if not networkTotals[currentSSID] then
            networkTotals[currentSSID] = 0
        end
        initialized = true
        return FormatBytes(networkTotals[currentSSID])
    end

    local delta = currentRawBytes - lastRawBytes
    if delta < 0 then
        delta = currentRawBytes
    end
    lastRawBytes = currentRawBytes

    -- Handle switching to a different Wi-Fi network
    if detectedSSID ~= currentSSID then
        if sessionDelta > 0 then
            LogUsage(false, "Network Switch")
        else
            SaveTotals()
        end
        currentSSID = detectedSSID
        if not networkTotals[currentSSID] then
            networkTotals[currentSSID] = 0
        end
        counter = 0
        sessionDelta = 0
    end

    if delta > 0 then
        networkTotals[currentSSID] = (networkTotals[currentSSID] or 0) + delta
        sessionDelta = sessionDelta + delta
        isDirty = true
    end

    saveCounter = saveCounter + 1
    if saveCounter >= saveInterval then
        saveCounter = 0
        if isDirty then
            SaveTotals()
        end
    end

    counter = counter + 1
    if counter >= interval then
        counter = 0
        LogUsage(false)
    end

    return FormatBytes(networkTotals[currentSSID])
end