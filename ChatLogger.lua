--author: striving
--this is for my game kity land
local http = game:GetService("HttpService")
local players = game:GetService("Players")
local hook = "" --put your webhook here

local function sendcontent(displayname, message)
	displayname = tostring(displayname):sub(1, 80)

	local payload = {
		content = message,
		username = displayname
	}

	task.spawn(function()
		local success, response = pcall(function()
			return http:PostAsync(
				hook,
				http:JSONEncode(payload),
				Enum.HttpContentType.ApplicationJson,
				false
			)
		end)
	end)
end

local function setupplr(player)
	player.Chatted:Connect(function(message)
		if not message or message == "" then return end

		sendcontent(player.DisplayName, message)
	end)
end

for _, player in pairs(players:GetPlayers()) do
	setupplr(player)
end

players.PlayerAdded:Connect(setupplr)
