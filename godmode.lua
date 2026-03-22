script_name("GodMode")
script_author("Burhan")

require "samp.raknet"

local enabled = true
local MAX_ARMOR = 15.0

sampRegisterChatCommand("godd", function()
    enabled = not enabled
    sampAddChatMessage("[GodMode] " .. (enabled and "ON" or "OFF"), 0x00FF88)
end)

function onReceiveRpc(id, bs)
    if enabled and id == 14 then
        local hp = raknetBitStreamReadFloat(bs)
        sampAddChatMessage(string.format(
            "[GodMode] Block RPC 14: hp=%.1f", hp), 0xFF8800)
        return false
    end
end

function main()
    while not isSampAvailable() do wait(500) end
    wait(1000)
    sampAddChatMessage("[GodMode] /god = toggle", 0x00FF88)

    while true do
        wait(1000)
        if enabled and sampIsLocalPlayerSpawned() then
            local myId = select(2, sampGetPlayerIdByCharHandle(PLAYER_PED))

            -- Health: nambah perlahan
            local hp = sampGetPlayerHealth(myId)
            if hp < 95 then
                pcall(setCharHealth, PLAYER_PED, math.min(hp + 3, 100))
            end

            -- Armor: max 15%, nambah perlahan
            local armor = sampGetPlayerArmor(myId)
            if armor < MAX_ARMOR then
                pcall(addArmourToChar, PLAYER_PED, math.min(1, MAX_ARMOR - armor))
            end
        end
    end
end