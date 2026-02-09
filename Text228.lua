-- Esperar a que el juego cargue
if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Servicios
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- Crear ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TPGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

-- Frame principal
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 350)
MainFrame.Position = UDim2.new(0.5, -110, 0.3, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- Título
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.Text = "TP HUB"
Title.Parent = MainFrame

-- Contenedor de pestañas
local TabsContainer = Instance.new("Frame")
TabsContainer.Size = UDim2.new(1, 0, 1, -60)
TabsContainer.Position = UDim2.new(0, 0, 0, 30)
TabsContainer.BackgroundTransparency = 1
TabsContainer.Parent = MainFrame

-- Scroll TP
local TPScroll = Instance.new("ScrollingFrame")
TPScroll.Size = UDim2.new(1, 0, 1, 0)
TPScroll.CanvasSize = UDim2.new(0, 0, 4, 0)
TPScroll.ScrollBarThickness = 6
TPScroll.BackgroundTransparency = 1
TPScroll.Parent = TabsContainer

local TPLayout = Instance.new("UIListLayout")
TPLayout.Padding = UDim.new(0, 4)
TPLayout.SortOrder = Enum.SortOrder.LayoutOrder
TPLayout.Parent = TPScroll

-- Scroll jugadores
local PlayerScroll = Instance.new("ScrollingFrame")
PlayerScroll.Size = UDim2.new(1, 0, 1, 0)
PlayerScroll.CanvasSize = UDim2.new(0, 0, 2, 0)
PlayerScroll.ScrollBarThickness = 6
PlayerScroll.BackgroundTransparency = 1
PlayerScroll.Visible = false
PlayerScroll.Parent = TabsContainer

local PlayerLayout = Instance.new("UIListLayout")
PlayerLayout.Padding = UDim.new(0, 4)
PlayerLayout.SortOrder = Enum.SortOrder.LayoutOrder
PlayerLayout.Parent = PlayerScroll

-- Footer
local Footer = Instance.new("Frame")
Footer.Size = UDim2.new(1, 0, 0, 30)
Footer.Position = UDim2.new(0, 0, 1, -30)
Footer.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Footer.Parent = MainFrame

local TabIndex = 1

local TabLabel = Instance.new("TextLabel")
TabLabel.Size = UDim2.new(0.6, 0, 1, 0)
TabLabel.Position = UDim2.new(0.2, 0, 0, 0)
TabLabel.BackgroundTransparency = 1
TabLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TabLabel.TextScaled = true
TabLabel.Text = "1/2"
TabLabel.Parent = Footer

local LeftBtn = Instance.new("TextButton")
LeftBtn.Size = UDim2.new(0.2, 0, 1, 0)
LeftBtn.Position = UDim2.new(0, 0, 0, 0)
LeftBtn.Text = "<"
LeftBtn.TextScaled = true
LeftBtn.Parent = Footer

local RightBtn = Instance.new("TextButton")
RightBtn.Size = UDim2.new(0.2, 0, 1, 0)
RightBtn.Position = UDim2.new(0.8, 0, 0, 0)
RightBtn.Text = ">"
RightBtn.TextScaled = true
RightBtn.Parent = Footer

-- Cambio de pestañas
local function switchTab()
    if TabIndex == 1 then
        TPScroll.Visible = true
        PlayerScroll.Visible = false
    else
        TPScroll.Visible = false
        PlayerScroll.Visible = true
    end
    TabLabel.Text = TabIndex .. "/2"
end

LeftBtn.MouseButton1Click:Connect(function()
    TabIndex = 1
    switchTab()
end)

RightBtn.MouseButton1Click:Connect(function()
    TabIndex = 2
    switchTab()
end)

-- Crear botones TP
local function createTPButton(text, color, position)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.95, 0, 0, 35)
    btn.BackgroundColor3 = color
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextScaled = true
    btn.Text = text
    btn.Parent = TPScroll

    btn.MouseButton1Click:Connect(function()
        if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            player.Character.HumanoidRootPart.CFrame = CFrame.new(position)
        end
    end)
end

-- Lista de TPs
local TPButtons = {
    {"Middle of Map", Color3.fromRGB(158, 151, 157), Vector3.new(139, 440, 32)},
    {"Prison", Color3.fromRGB(99, 95, 98), Vector3.new(438, 439, -377)},
    {"Montain", Color3.fromRGB(81, 129, 93), Vector3.new(155, 628, -447)},
    {"Door 1", Color3.fromRGB(99, 95, 98), Vector3.new(17, 439, -301)},
    {"Door 2", Color3.fromRGB(99, 95, 98), Vector3.new(290, 439, 361)},
    {"Corner 1", Color3.fromRGB(80, 131, 94), Vector3.new(29, 441, 488)},
    {"Corner 2", Color3.fromRGB(80, 131, 94), Vector3.new(-261, 441, -248)},
    {"Corner 3", Color3.fromRGB(80, 131, 94), Vector3.new(263, 442, -456)},
    {"Corner 4", Color3.fromRGB(80, 131, 94), Vector3.new(566, 441, 274)},
    {"Counter", Color3.fromRGB(97, 6, 6), Vector3.new(-69, 29, 20346)},
    {"Counter up", Color3.fromRGB(97, 6, 6), Vector3.new(-78, 84, 20354)},
    {"Atomic base", Color3.fromRGB(97, 6, 6), Vector3.new(1063, 19, 23006)},
    {"Atomic base Up", Color3.fromRGB(97, 6, 6), Vector3.new(1063, 405, 23006)},
    {"Atomic slash", Color3.fromRGB(97, 6, 6), Vector3.new(1063, 132, 23006)},
    {"Atomic slash up", Color3.fromRGB(97, 6, 6), Vector3.new(1063, 180, 23006)},
    {"Pixel", Color3.fromRGB(45, 35, 50), Vector3.new(30000000, 29999998, 30000000)},
    {"Smoke", Color3.fromRGB(190, 190, 190), Vector3.new(-1, 3, 0)},
    {"Void", Color3.fromRGB(5,5,5), Vector3.new(150, -497, 30)},
    {"Little safezone", Color3.fromRGB(0,0,0), Vector3.new(150, 502, 30)},
    {"Big safezone", Color3.fromRGB(0,0,0), Vector3.new(150, 703, 30)}
}

for _, v in ipairs(TPButtons) do
    createTPButton(v[1], v[2], v[3])
end

-- Actualizar jugadores
local function updatePlayerList()
    for _, child in ipairs(PlayerScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0.95, 0, 0, 35)
            btn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.TextScaled = true
            btn.Text = plr.Name
            btn.Parent = PlayerScroll

            btn.MouseButton1Click:Connect(function()
                if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    player.Character.HumanoidRootPart.CFrame =
                        plr.Character.HumanoidRootPart.CFrame
                end
            end)
        end
    end
end

task.spawn(function()
    while true do
        updatePlayerList()
        task.wait(2)
    end
end)

-- Botón minimizar
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -30, 0, 0)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextScaled = true
MinimizeBtn.Text = "-"
MinimizeBtn.Parent = MainFrame

local minimized = false

MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized

    if minimized then
        MainFrame.Size = UDim2.new(0, 220, 0, 30)
        TabsContainer.Visible = false
        Footer.Visible = false
        MinimizeBtn.Text = "+"
    else
        MainFrame.Size = UDim2.new(0, 220, 0, 350)
        TabsContainer.Visible = true
        Footer.Visible = true
        MinimizeBtn.Text = "-"
    end
end)

-- Drag
local dragging = false
local dragStart, startPos

local function updateDrag(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        updateDrag(input)
    end
end)
