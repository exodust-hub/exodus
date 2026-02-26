-- Library.lua

local Library = {}

function Library:CreateWindow(config)

    local Window = {}

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Parent = game.CoreGui

    local Main = Instance.new("Frame")
    Main.Parent = ScreenGui
    Main.Size = UDim2.new(0,500,0,300)
    Main.BackgroundColor3 = Color3.fromRGB(30,30,30)

    Window.Main = Main

    function Window:CreateTab(name)

        local Tab = {}

        function Tab:CreateButton(config)

            local Button = Instance.new("TextButton")

            Button.Parent = Main
            Button.Size = UDim2.new(0,120,0,40)
            Button.Position = UDim2.new(0,10,0,10)

            Button.Text = config.Title or "Button"

            Button.MouseButton1Click:Connect(function()

                if config.Callback then
                    config.Callback()
                end

            end)

        end

        return Tab

    end

    return Window

end

return Library