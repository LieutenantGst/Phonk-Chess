local Gui = {}

local Logger = require(script.Parent.Parent.Utilities.Logger)
local Autoplay = require(script.Parent.Parent.Modules.Autoplay)

function Gui.build()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "PhonkChessGUI"
    screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
    
    -- Main window
    local window = Instance.new("Frame")
    window.Name = "MainWindow"
    window.Size = UDim2.new(0.5, 0, 0.5, 0)
    window.Position = UDim2.new(0.25, 0, 0.25, 0)
    window.BackgroundColor3 = Color3.fromRGB(13, 14, 20)
    window.Parent = screenGui
    
    -- Title bar
    local titleBar = Instance.new("TextLabel")
    titleBar.Name = "TitleBar"
    titleBar.Size = UDim2.new(1, 0, 0.1, 0)
    titleBar.Position = UDim2.new(0, 0, 0, 0)
    titleBar.BackgroundColor3 = Color3.fromRGB(19, 30, 42)
    titleBar.Text = "Phonk Chess"
    titleBar.TextColor3 = Color3.fromRGB(244, 244, 250)
    titleBar.Parent = window
    
    -- Toggle switch example
    local toggle = Instance.new("TextButton")
    toggle.Name = "ToggleAutoPlay"
    toggle.Size = UDim2.new(0.2, 0, 0.1, 0)
    toggle.Position = UDim2.new(0, 0, 0.1, 0)
    toggle.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    toggle.Text = "Auto Play"
    toggle.TextColor3 = Color3.fromRGB(244, 244, 250)
    toggle.Parent = window
    
    -- Connect click event
    toggle.MouseButton1Click:Connect(function()
        Logger.log("Toggle clicked.")
        Autoplay.start()
    end)
    
    -- Minimize button
    local minimizeBtn = Instance.new("TextButton")
    minimizeBtn.Name = "MinimizeBtn"
    minimizeBtn.Size = UDim2.new(0.05, 0, 0.1, 0)
    minimizeBtn.Position = UDim2.new(0.95, 0, 0, 0)
    minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 105, 180)
    minimizeBtn.Text = "-"
    minimizeBtn.TextColor3 = Color3.fromRGB(244, 244, 250)
    minimizeBtn.Parent = titleBar

    minimizeBtn.MouseButton1Click:Connect(function()
        window.Visible = not window.Visible
    end)
    
    -- Make window draggable
    function Gui.makeDraggable(frame)
        local dragging = false
        local dragStart = Vector2.new()
        frame.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                dragStart = input.Position
            end
        end)
        frame.InputChanged:Connect(function(input)
            if dragging then
                local newPos = UDim2.new(0, input.Position.X - dragStart.X, 0, input.Position.Y - dragStart.Y)
                frame.Position = newPos
            end
        end)
        frame.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
    end
    
    Gui.makeDraggable(window)
    
    Logger.log("GUI built.")
end

return Gui