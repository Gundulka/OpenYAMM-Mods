-- Only loaded on Garrote Gorge. Let each original well resolve before counting it.
local active, done = 142258, 142262
local wells = {[101] = 142259, [102] = 142260, [103] = 142261}
mod.on("event_completed", {scope = "map"}, function(e)
    local bit = wells[e.event]
    if not bit or not evt.HasQuestBit(active) or evt.HasQuestBit(done) or evt.HasQuestBit(bit) then
        return
    end
    evt.SetQuestBit(bit)
    local count = 0
    for _, mark in pairs(wells) do
        if evt.HasQuestBit(mark) then count = count + 1 end
    end
    if count == 3 then
        evt.StatusText("The Three Wells: 3 of 3. Return to Kellan at Sacred Steel.", 5)
    else
        evt.StatusText("The Three Wells: " .. count .. " of 3.", 4)
    end
end)
