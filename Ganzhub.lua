-- GanzHub Base
-- Key System + GUI Template
-- Key = "Ganzprem"

local KEY = "Ganzprem"
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window

-- Key Input GUI
local function KeySystem()
    local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
    local Frame = Instance.new("Frame", ScreenGui)
    Frame.Size = UDim2.new(0, 300, 0, 150)
    Frame.Position = UDim2.new(0.35, 0, 0.35, 0)
    Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    Frame.Active = true
    Frame.Draggable = true

    local TextBox = Instance.new("TextBox", Frame)
    TextBox.Size = UDim2.new(0, 200, 0, 40)
    TextBox.Position = UDim2.new(0.15, 0, 0.2, 0)
    TextBox.PlaceholderText = "Enter Key..."
    TextBox.Text = ""
    TextBox.TextColor3 = Color3.new(1,1,1)
    TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

    local Button = Instance.new("TextButton", Frame)
    Button.Size = UDim2.new(0, 200, 0, 40)
    Button.Position = UDim2.new(0.15, 0, 0.6, 0)
    Button.Text = "Submit Key"
    Button.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
    Button.TextColor3 = Color3.new(1,1,1)

    Button.MouseButton1Click:Connect(function()
        if TextBox.Text == KEY then
            ScreenGui:Destroy()
            -- Buka Main Hub
            Window = Library.CreateLib("GanzHub 🥶❄️", "DarkTheme")
            
            local TabMain = Window:NewTab("Grow A Garden")
            local Section = TabMain:NewSection("Main Features")

            Section:NewButton("Auto Buy All Seeds", "Buys every seed", function()
                AutoBuyAllSeeds()
            end)

            Section:NewButton("Auto Buy Gear", "Buys all gears", function()
                AutoBuyAllGear()
            end)

            Section:NewToggle("Middle Pet Mode 1", "Send pet to tree", function(state)
                if state then
                    MiddlePetTree()
                else
                    StopMiddlePet()
                end
            end)

            Section:NewToggle("Middle Pet Mode 2", "Teleport pet to player", function(state)
                if state then
                    MiddlePetToPlayer()
                else
                    StopMiddlePet()
                end
            end)

            Section:NewButton("ESP Eggs", "Shows predicted eggs", function()
                ESPeggs()
            end)

        else
            Button.Text = "❌ Wrong Key"
        end
    end)
end

-- Placeholder Functions (isi sendiri)
function AutoBuyAllSeeds()
    print("Auto Buy All Seeds - Insert your function here")
end

function AutoBuyAllGear()
    print("Auto Buy All Gear - Insert your function here")
end

function MiddlePetTree()
    print("Middle Pet Mode Tree - Insert function")
end

function MiddlePetToPlayer()
    print("Middle Pet To Player - Insert function")
end

function StopMiddlePet()
    print("Stop Middle Pet")
end

function ESPeggs()
    print("ESP Eggs - Insert function")
end

-- Start
KeySystem()
