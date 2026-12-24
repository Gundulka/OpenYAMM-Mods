-- Only bound to the Dark Dwarf Compound. Re-enter to resume an unfinished puzzle.
RegisterMapOnLoadEvent(5251, nil, function()
    if not evt.HasQuestBit(142257) then
        evt.SpeakNPC(22751)
    end
end)
