local interval = 900 -- 15 minutes (900 seconds)
local counter = 0
local lastTotalBytes = 0
local initialized = false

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

function LogUsage(manual)
    local measure = SKIN:GetMeasure('TotalDownload')
    if not measure then return end

    local currentBytes = measure:GetValue()
    local delta = currentBytes - lastTotalBytes
    if delta < 0 then
        delta = currentBytes
    end

    if manual then
        lastTotalBytes = 0
        counter = 0
    else
        lastTotalBytes = currentBytes
    end

    local totalStr = measure:GetStringValue()
    local deltaStr = FormatBytes(delta)
    local logPath = SKIN:GetVariable('CURRENTPATH') .. 'UsageHistory.txt'
    
    local file = io.open(logPath, 'a')
    if file then
        local tag = manual and "Manual Reset" or "15-Min Auto"
        file:write(string.format("%s | [%s] Used: %-10s | Cumulative: %s\n", 
            os.date('%Y-%m-%d %H:%M:%S'), tag, deltaStr, totalStr))
        file:close()
    end
end

function Update()
    if not initialized then
        local measure = SKIN:GetMeasure('TotalDownload')
        if measure then
            lastTotalBytes = measure:GetValue()
            initialized = true
        end
    end

    counter = counter + 1
    if counter >= interval then
        counter = 0
        LogUsage(false)
    end
end