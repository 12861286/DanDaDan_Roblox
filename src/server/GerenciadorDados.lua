local DataStoreService = game:GetService("DataStoreService")
local BancoDeDados = DataStoreService:GetDataStore("DanDaDan_SaveSistema_v1")
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
    local leaderstats = Instance.new("Folder")
    leaderstats.Name = "leaderstats"
    leaderstats.Parent = player

    local moedas = Instance.new("IntValue")
    moedas.Name = "Moedas"
    moedas.Value = 0
    moedas.Parent = leaderstats

    local chaveJogador = "Player_" .. player.UserId
    local dadosSalvos
    local sucesso, erro = pcall(function()
        dadosSalvos = BancoDeDados:GetAsync(chaveJogador)
    end)

    if sucesso and dadosSalvos then
        moedas.Value = dadosSalvos.Moedas or 0
        print("Dados carregados com sucesso para: " .. player.Name)
    else
        print("Nenhum dado encontrado para: " .. player.Name .. ". Criando novo save.")
    end
end)