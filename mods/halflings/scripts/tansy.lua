-- Only the final hand-in consumes potions. Check the active party first.
local offer, deliver = 61555, 61556
local quest, eligible = 142250, 142251
-- Topic predicates may run in a fresh Lua state. Keep the approval in
-- mod storage and recheck when game time or the active party changes.
local function partyKey()
    local key = evt.GetPartyMemberCount()
    for slot = 0, evt.GetPartyMemberCount() - 1 do
        local name = evt.GetPartyMemberName(slot) or ""
        key = (key * 131 + evt.GetPlayerClass(slot)) % 2147483647
        for i = 1, #name do
            key = (key * 131 + string.byte(name, i)) % 2147483647
        end
    end
    return key
end

local function ready()
    return mod.get("tansy_time", -1) == evt.CurrentGameMinutes()
        and mod.get("tansy_party", -1) == partyKey()
        and evt.HasQuestBit(quest) and evt.HasQuestBit(eligible)
end

RegisterCanShowTopic(offer, function()
    return evt.HasQuestBit(quest) and not ready()
end)
RegisterCanShowTopic(deliver, ready)

RegisterGlobalEvent(offer, "Offer potions", function()
    mod.set("tansy_time", -1)
    if not evt.HasQuestBit(quest) then return end
    if evt.HasQuestBit(eligible) then evt.ClearQuestBit(eligible) end
    evt.ForPlayer(Players.All)
    local experienced = IsAtLeast(BaseLevel, 15)
    local supplied = evt.CheckItemsCount(222, 5)
    evt.ForPlayer(Players.Current)
    if not experienced then
        evt.SetMessage("Keep your potions for now. I need at least one of you to be level 15 before we head down those tunnels together.")
    elseif not supplied then
        evt.SetMessage("Five miners, five bottles. Bring all five red Cure Wounds potions together, please. I'll keep the bandages tight until then.")
    else
        evt.SetQuestBit(eligible)
        mod.set("tansy_party", partyKey())
        mod.set("tansy_time", evt.CurrentGameMinutes())
        evt.SetMessage("Five red bottles. Good. Hand them here and I'll see to the miners. Then my next round is with you.")
    end
end)
