-- Wrapper Aimbot V3 para Infinite Yield (corrigido)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Carrega e inicializa Aimbot V3
local success, aimbotModule = pcall(function()
    return loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/Aimbot-V3/main/src/Aimbot.lua"))()()
end)

if not success then
    warn("Falha ao carregar Aimbot V3:", aimbotModule)
    return
end

print("Aimbot V3 carregado com sucesso!")

-- Garante que Commands exista
ReplicatedStorage.Commands = ReplicatedStorage.Commands or {}

-- Comando :aimbot
ReplicatedStorage.Commands.aimbot = {
    Prefix = ":",
    Commands = {"aimbot"},
    Args = {"on/off"},
    Description = "Ativa ou desativa o Aimbot V3",
    AdminLevel = "Players",
    Function = function(plr, args)
        if args[1] == "on" then
            aimbotModule.Enabled = true
            print("Aimbot ativado")
        elseif args[1] == "off" then
            aimbotModule.Enabled = false
            print("Aimbot desativado")
        else
            print("Use :aimbot on/off")
        end
    end
}

-- Comando :aimfov
ReplicatedStorage.Commands.aimfov = {
    Prefix = ":",
    Commands = {"aimfov"},
    Args = {"valor"},
    Description = "Ajusta o FOV do Aimbot V3",
    AdminLevel = "Players",
    Function = function(plr, args)
        local val = tonumber(args[1])
        if val then
            aimbotModule.FOV = math.clamp(val, 10, 360)
            print("FOV ajustado para:", aimbotModule.FOV)
        else
            print("Digite um valor numérico válido")
        end
    end
}

-- Comando :aimhead
ReplicatedStorage.Commands.aimhead = {
    Prefix = ":",
    Commands = {"aimhead"},
    Args = {"on/off"},
    Description = "Ativa ou desativa mira travada na cabeça",
    AdminLevel = "Players",
    Function = function(plr, args)
        if args[1] == "on" then
            aimbotModule.HeadLock = true
            print("Headlock ativado")
        elseif args[1] == "off" then
            aimbotModule.HeadLock = false
            print("Headlock desativado")
        else
            print("Use :aimhead on/off")
        end
    end
}

print("Wrapper do Aimbot V3 integrado ao painel do Infinite Yield!")
      
