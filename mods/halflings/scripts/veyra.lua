-- The first two runes stay lit across visits. A wrong touch resets the ward.
local active, wind, fire, solved = 142253, 142254, 142255, 142256
local function working()
    return evt.HasQuestBit(active) and not evt.HasQuestBit(solved)
end

local function progress()
    if evt.HasQuestBit(fire) then return 2 end
    if evt.HasQuestBit(wind) then return 1 end
    return 0
end

local function touch(rune)
    if not working() then return end
    if rune ~= progress() + 1 then
        if evt.HasQuestBit(fire) then evt.ClearQuestBit(fire) end
        if evt.HasQuestBit(wind) then evt.ClearQuestBit(wind) end
        evt.SetMessage("There goes the echo again. All three runes have gone dark. Think like a smith. What do the bellows give the forge?")
    elseif rune == 1 then
        evt.SetQuestBit(wind)
        evt.SetMessage("A draught! I haven't felt one in days. Now look at the coals. What's stirring under the ash?")
    elseif rune == 2 then
        evt.SetQuestBit(fire)
        evt.SetMessage("The iron's glowing. One good blow should do it. Mind your fingers.")
    else
        evt.SetQuestBit(solved)
        evt.ClearQuestBit(fire)
        evt.ClearQuestBit(wind)
        evt.SetMessage("One strike. No echo. Oh, that's lovely. I can finally let go of this spell. Have you room for a wizard?")
    end
end

RegisterCanShowTopic(61558, working)
RegisterCanShowTopic(61559, working)
RegisterCanShowTopic(61560, working)
RegisterCanShowTopic(61561, working)
RegisterGlobalEvent(61558, "Rune of Fire", function() touch(2) end)
RegisterGlobalEvent(61559, "Rune of the Hammer", function() touch(3) end)
RegisterGlobalEvent(61560, "Rune of Wind", function() touch(1) end)
RegisterGlobalEvent(61561, "Read the inscription", function()
    local state = "All three runes are dark."
    if progress() == 1 then state = "Wind is lit." end
    if progress() == 2 then state = "Wind and Fire are lit." end
    evt.SetMessage("Give the forge its breath. Give the iron its glow. Give the anvil its voice.  " .. state)
end)
