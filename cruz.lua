local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local userInputService = game:GetService("UserInputService")
local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")

-- Variables de la UI
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game:GetService("CoreGui")
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local mainFrame = Instance.new("Frame")
mainFrame.Parent = screenGui
mainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
mainFrame.BorderColor3 = Color3.fromRGB(255, 255, 255)
mainFrame.BorderSizePixel = 2
mainFrame.Position = UDim2.new(0.5, -200, 0.5, -150)
mainFrame.Size = UDim2.new(0, 400, 0, 300)
mainFrame.Active = true
mainFrame.Draggable = true

local titleLabel = Instance.new("TextLabel")
titleLabel.Parent = mainFrame
titleLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.BackgroundTransparency = 1
titleLabel.Position = UDim2.new(0, 0, 0, 10)
titleLabel.Size = UDim2.new(1, 0, 0, 30)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.Text = "cruuz_5"
titleLabel.TextColor3 = Color3.fromRGB(255, 165, 0)
titleLabel.TextScaled = true

local setNameButton = Instance.new("TextButton")
setNameButton.Parent = mainFrame
setNameButton.BackgroundColor3 = Color3.fromRGB(65, 65, 65)
setNameButton.BorderColor3 = Color3.fromRGB(255, 255, 255)
setNameButton.BorderSizePixel = 1
setNameButton.Position = UDim2.new(0.5, -75, 0.5, -20)
setNameButton.Size = UDim2.new(0, 150, 0, 40)
setNameButton.Font = Enum.Font.SourceSans
setNameButton.Text = "Cambiar Nombre"
setNameButton.TextColor3 = Color3.fromRGB(255, 255, 255)
setNameButton.TextScaled = true

local closeButton = Instance.new("TextButton")
closeButton.Parent = mainFrame
closeButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
closeButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
closeButton.BorderSizePixel = 1
closeButton.Position = UDim2.new(1, -25, 0, 5)
closeButton.Size = UDim2.new(0, 20, 0, 20)
closeButton.Font = Enum.Font.SourceSans
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextScaled = true

-- Función para establecer un nombre aleatorio
local function SetName()
    local names = {
        "Cruuz_5", "MysticHero"
    }
    local randomName = names[math.random(#names)]
    if humanoid then
        humanoid.DisplayName = randomName
    end
end

-- Conectar botones a funciones
setNameButton.MouseButton1Click:Connect(SetName)

closeButton.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Notificación al cargar el script
local notificationGui = Instance.new("ScreenGui")
notificationGui.Parent = game:GetService("CoreGui")
notificationGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local notificationFrame = Instance.new("Frame")
notificationFrame.Parent = notificationGui
notificationFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
notificationFrame.BackgroundTransparency = 0.2
notificationFrame.BorderColor3 = Color3.fromRGB(255, 165, 0)
notificationFrame.BorderSizePixel = 2
notificationFrame.Position = UDim2.new(1, -250, 0, 50)
notificationFrame.Size = UDim2.new(0, 230, 0, 50)

local notificationLabel = Instance.new("TextLabel")
notificationLabel.Parent = notificationFrame
notificationLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
notificationLabel.BackgroundTransparency = 1
notificationLabel.Position = UDim2.new(0, 5, 0, 5)
notificationLabel.Size = UDim2.new(1, -10, 1, -10)
notificationLabel.Font = Enum.Font.SourceSans
notificationLabel.Text = "FoxnameHub Cargado"
notificationLabel.TextColor3 = Color3.fromRGB(255, 165, 0)
notificationLabel.TextScaled = true
notificationLabel.TextWrapped = true

-- Animación de la notificación
notificationFrame:TweenPosition(
    UDim2.new(1, -250, 0, 50),
    Enum.EasingDirection.Out,
    Enum.EasingStyle.Quad,
    0.5,
    true
)

wait(3)

notificationFrame:TweenPosition(
    UDim2.new(1, 10, 0, 50),
    Enum.EasingDirection.In,
    Enum.EasingStyle.Quad,
    0.5,
    true
)

wait(0.6)

notificationGui:Destroy()