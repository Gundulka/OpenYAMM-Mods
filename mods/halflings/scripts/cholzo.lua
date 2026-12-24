-- Bail remains paid if the party leaves before asking Cholzo to join.
local pay, paid, price = 61552, 142249, 1000
RegisterCanShowTopic(pay, function()
    return not evt.HasQuestBit(paid)
end)
RegisterGlobalEvent(pay, "Pay bail (1,000 gold)", function()
    if evt.HasQuestBit(paid) then return end
    if evt.GetGold() < price then
        evt.SetMessage("The clerk wants the full 1,000 gold. I offered to make up the difference, but he won't let me near his purse.")
        return
    end
    SubtractValue(Gold, price)
    evt.SetQuestBit(paid)
    evt.SetMessage("That's the last coin. Would you look at that? They've even given me my daggers back. Still want me along?")
end)
