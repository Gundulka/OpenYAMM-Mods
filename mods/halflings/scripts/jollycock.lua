-- ForPlayer is a handler action. Run the party-wide check on Join,
-- then expose the engine's recruit hand-in for the same party.
local join, confirm, eligible = 61251, 61250, 142248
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
    return mod.get("jollycock_time", -1) == evt.CurrentGameMinutes()
        and mod.get("jollycock_party", -1) == partyKey() and evt.HasQuestBit(eligible)
end

RegisterCanShowTopic(join, function() return not ready() end)
RegisterCanShowTopic(confirm, ready)

RegisterGlobalEvent(join, "Join", function()
    mod.set("jollycock_time", -1)
    evt.ForPlayer(Players.All)
    local qualified = IsAtLeast(BaseLevel, 10)
    evt.ForPlayer(Players.Current)
    if qualified then
        evt.SetQuestBit(eligible)
        mod.set("jollycock_party", partyKey())
        mod.set("jollycock_time", evt.CurrentGameMinutes())
        evt.SetMessage("Sure, I'd be happy to join your party!")
    else
        evt.ClearQuestBit(eligible)
        evt.SetMessage("I like your spirit, but I'd sleep easier if at least one of you were level 10. Come find me then.")
    end
end)
