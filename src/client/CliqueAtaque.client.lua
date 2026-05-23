local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local EventoCombate = ReplicatedStorage:WaitForChild("EventoCombate")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local cooldown = false
local TEMPO_COOLDOWN = 0.4 -- Tempo entre um soco e outro

-- Função que deteta o clique ou toque
UserInputService.InputBegan:Connect(function(input, processado)
	-- Se o jogador estiver digitando no chat, ignora o clique
	if processado then return end

	-- Verifica se foi o clique do botão esquerdo do rato ou toque na tela
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		if not cooldown then
			cooldown = true
			
			print("Disparando ataque pelo cliente!")
			-- Avisa o servidor que o jogador tentou atacar
			EventoCombate:FireServer()
			
			task.wait(TEMPO_COOLDOWN)
			cooldown = false
		end
	end
end)