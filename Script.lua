local Players = game:GetService('Players')
local s = game:GetService('Workspace').Sounds.DestroyerWin
local si = game:GetService('Workspace').Sounds.PlayerWin
local sk = game:GetService('Workspace').Sounds.Strike

-- Function to handle chat messages
local function onChatted(player, message)
    -- Count the number of moai emojis in the message
    local moaiCount = 0
    for _ in message:gmatch("🗿") do
        moaiCount = moaiCount + 1
    end

	local fartCount = 0
	for _ in message:gmatch("💩") do
		fartCount = fartCount + 1
	end

	local strikeCount = 0
	for _ in message:gmatch("🎳") do
		strikeCount = strikeCount + 1
	end

	    if strikeCount > 0 then
        -- Play the DestroyerWin sound once
        sk.TimePosition = 0
        sk:Play()

        -- Play the PlayerDeath sound for each extra moai emoji
        for i = 1, strikeCount - 1 do
            sk.TimePosition = 0
            sk:Play()
            wait(4) -- Small delay to ensure sounds don't overlap too much
        end
    end

	    if fartCount > 0 then
        -- Play the DestroyerWin sound once
        si.TimePosition = 0
        si:Play()

        -- Play the PlayerDeath sound for each extra moai emoji
        for i = 1, fartCount - 1 do
            si.TimePosition = 0
            si:Play()
            wait(0.7) -- Small delay to ensure sounds don't overlap too much
        end
    end

    -- Play sounds based on the number of moai emojis
    if moaiCount > 0 then
        -- Play the DestroyerWin sound once
        s.TimePosition = 0
        s:Play()

        -- Play the PlayerDeath sound for each extra moai emoji
        for i = 1, moaiCount - 1 do
            s.TimePosition = 0
            s:Play()
            wait(0.25) -- Small delay to ensure sounds don't overlap too much
        end
    end
end

Players.PlayerAdded:Connect(function(player)
    player.Chatted:Connect(function(message)
        onChatted(player, message)
    end)
end)

for _, player in ipairs(Players:GetPlayers()) do
    player.Chatted:Connect(function(message)
        onChatted(player, message)
    end)
end
