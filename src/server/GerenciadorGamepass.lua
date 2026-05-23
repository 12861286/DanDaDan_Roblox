local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")

-- 🔴 SUBSTITUA O NÚMERO ABAIXO PELO ID DA SUA GAMEPASS SE JÁ TIVER UMA
local GAMEPASS_ID = 00000000 
local VELOCIDADE_BONUS = 32 -- Velocidade padrão do Roblox é 16

-- Função que aplica a velocidade quando o boneco do jogador nasce (Spawnar)
local function aoNascer(character, player)
	local humanoid = character:WaitForChild("Humanoid")

	-- Verifica se o jogador possui a Gamepass
	local sucesso, temGamepass = pcall(function()
		return MarketplaceService:UserOwnsGamePassAsync(player.UserId, GAMEPASS_ID)
	end)

	if sucesso and temGamepass then
		humanoid.WalkSpeed = VELOCIDADE_BONUS
		print(player.Name .. " nasceu com super velocidade da Gamepass!")
	end
end

-- Quando o jogador entra no servidor
Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		aoNascer(character, player)
	end)
end)
