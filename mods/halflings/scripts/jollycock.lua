-- ForPlayer is a handler action. Run the party-wide check on Join,
-- then expose the engine's recruit hand-in for the same party.
local join, confirm, eligible = 61551, 61550, 142248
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

local pay, paid = 61576, 142263
RegisterCanShowTopic(join, function() return not ready() end)
RegisterCanShowTopic(pay, function() return ready() and not evt.HasQuestBit(paid) end)
RegisterCanShowTopic(confirm, function() return ready() and evt.HasQuestBit(paid) end)

local function qualified()
    evt.ForPlayer(Players.All)
    local ok = IsAtLeast(BaseLevel, 10)
    evt.ForPlayer(Players.Current)
    return ok
end

RegisterGlobalEvent(join, "Join", function()
    mod.set("jollycock_time", -1)
    if not qualified() then
        evt.ClearQuestBit(eligible)
        evt.SetMessage("I like your spirit, but I'd sleep easier if at least one of you were level 10. Come find me then.")
        return
    end
    evt.SetQuestBit(eligible)
    mod.set("jollycock_party", partyKey())
    mod.set("jollycock_time", evt.CurrentGameMinutes())
    if evt.HasQuestBit(paid) then
        evt.SetMessage("You've bought the beer and packed my supper. Ready to go?")
    else
        evt.SetMessage("Buy me a beer and share a little of your food, will you? A hundred gold pieces and two rations ought to do it. What? It's a very good beer.")
    end
end)

RegisterGlobalEvent(pay, "Buy beer and share supplies", function()
    if not ready() or evt.HasQuestBit(paid) or not qualified() then return end
    if evt.GetGold() < 100 or not IsAtLeast(Food, 2) then
        evt.SetMessage("That's a little short. I'll need 100 gold and 2 food. I can't travel on an empty stomach!")
        return
    end
    SubtractValue(Gold, 100)
    SubtractValue(Food, 2)
    evt.SetQuestBit(paid)
    evt.SetMessage("To your health! I'll save the food for the road. Well, most of it. Shall we be off?")
end)
