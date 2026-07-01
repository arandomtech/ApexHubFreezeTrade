-- Serviços Principais
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local task = task

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- 1. Criação do ScreenGui Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ApexHubFake"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = playerGui

-- 2. Janela do Menu Principal (Apex Hub)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 220)
MainFrame.Position = UDim2.new(0.5, -175, 0.4, -110)
MainFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICornerMain = Instance.new("UICorner")
UICornerMain.CornerRadius = UDim.new(0, 15)
UICornerMain.Parent = MainFrame

local UIStrokeMain = Instance.new("UIStroke")
UIStrokeMain.Color = Color3.fromRGB(242, 142, 43)
UIStrokeMain.Thickness = 3
UIStrokeMain.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 15, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "Apex Hub - Trade Freezer! 🔥"
Title.TextColor3 = Color3.fromRGB(242, 142, 43)
Title.TextSize = 22
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local function createToggle(name, text, positionY)
    local Button = Instance.new("TextButton")
    Button.Name = name
    Button.Size = UDim2.new(0, 140, 0, 45)
    Button.Position = UDim2.new(0, 20, 0, positionY)
    Button.BackgroundColor3 = Color3.fromRGB(220, 235, 245)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(0, 0, 0)
    Button.TextSize = 18
    Button.Font = Enum.Font.SourceSansBold
    Button.Parent = MainFrame

    local UICornerBtn = Instance.new("UICorner")
    UICornerBtn.CornerRadius = UDim.new(0, 10)
    UICornerBtn.Parent = Button

    local enabled = false
    Button.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            Button.BackgroundColor3 = Color3.fromRGB(0, 230, 0)
        else
            Button.BackgroundColor3 = Color3.fromRGB(220, 235, 245)
        end
    end)
end

createToggle("FreezeBtn", "Freeze ❄️", 55)
createToggle("ForceAcceptBtn", "Force Accept", 115)


-- 3. Tela de Pegadinha (Fundo Vermelho Escuro com ZIndex Ajustado)
local ScamFrame = Instance.new("Frame")
ScamFrame.Name = "ScamFrame"
ScamFrame.Size = UDim2.new(1, 0, 1, 0)
ScamFrame.BackgroundColor3 = Color3.fromRGB(40, 0, 0)
ScamFrame.BackgroundTransparency = 1
ScamFrame.ZIndex = 100
ScamFrame.Visible = false
ScamFrame.Parent = ScreenGui

-- Gradiente Animado para o Fundo
local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 0, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0))
})
UIGradient.Rotation = 45
UIGradient.Parent = ScamFrame

-- Texto da Pegadinha (ZIndex MAIOR que o do Frame para não sumir)
local ScamText = Instance.new("TextLabel")
ScamText.Name = "ScamText"
ScamText.Size = UDim2.new(0.8, 0, 0.6, 0)
ScamText.Position = UDim2.new(0.1, 0, 0.2, 0)
ScamText.BackgroundTransparency = 1
ScamText.Text = "Not every scripter, but ALWAYS a scripter.\n\nSorry, but you've just been\n\nSCAMMED.\n\nNothing you do will give you back your Brainrot. THAT'S WHAT YOU GET, JERK!!!"
ScamText.TextColor3 = Color3.fromRGB(255, 80, 80)
ScamText.TextSize = 34
ScamText.Font = Enum.Font.FredokaOne
ScamText.TextWrapped = true
ScamText.TextTransparency = 1
ScamText.ZIndex = 101
ScamText.Parent = ScamFrame

-- Sombra para o Texto ficar mais assustador/bonito
local UIStrokeText = Instance.new("UIStroke")
UIStrokeText.Color = Color3.fromRGB(150, 0, 0)
UIStrokeText.Thickness = 2
UIStrokeText.Parent = ScamText


-- 4. Criação do Objeto de Áudio (Configurado para Repetir)
local ScamSound = Instance.new("Sound")
ScamSound.Name = "ScamSound"
ScamSound.SoundId = "rbxassetid://116079585368153"
ScamSound.Volume = 0.5 -- Volume Médio
ScamSound.Looped = true -- Fica repetindo
ScamSound.Parent = ScamFrame


-- 5. Lógica de Animação e Temporizador
local startGlitch = false
local originalPosition = ScamText.Position

-- Loop de Animação (Gradiente Rodando + Efeito Glitch)
RunService.RenderStepped:Connect(function(deltaTime)
    if ScamFrame.Visible then
        UIGradient.Rotation = (UIGradient.Rotation + 45 * deltaTime) % 360
        
        if startGlitch then
            local offsetX = math.random(-3, 3) / 1000
            local offsetY = math.random(-3, 3) / 1000
            ScamText.Position = originalPosition + UDim2.new(offsetX, 0, offsetY, 0)
            
            if math.random(1, 10) == 1 then
                ScamText.TextColor3 = Color3.fromRGB(255, 120, 120)
            else
                ScamText.TextColor3 = Color3.fromRGB(255, 80, 80)
            end
        end
    end
end)

task.spawn(function()
    task.wait(60) -- Tempo antes de ativar a revelação (1 minuto)
    
    MainFrame.Visible = false
    ScamFrame.Visible = true
    
    -- Começa a tocar o som bem no início do susto/fade
    ScamSound:Play()
    
    local tweenInfo = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    
    local fadeFrame = TweenService:Create(ScamFrame, tweenInfo, {BackgroundTransparency = 0})
    local fadeText = TweenService:Create(ScamText, tweenInfo, {TextTransparency = 0})
    
    fadeFrame:Play()
    fadeText:Play()
    
    fadeText.Completed:Wait()
    startGlitch = true
end)
