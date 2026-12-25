RegisterMapOnLoadEvent(5251, nil, function()
    if evt.HasQuestBit(142257) then return end
    -- Replace the saved inscription/Join slot from an unfinished 1.6 puzzle.
    evt.SetNPCTopic(22751, 2, 61557)
    evt.SpeakNPC(22751)
end)
