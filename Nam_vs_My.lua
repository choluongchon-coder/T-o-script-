-- =========================================================================
-- SCRIPT: HYDRADAT ULTIMATE - R15/R6 FIX & NOCLIP FORCE
-- =========================================================================
local RunService = game:GetService("RunService")
local player = game.Players.LocalPlayer
local State = { Noclip = false, Platform = false }
local PlatformPart = nil

-- HÀM TẠO VÁN DÍNH CHÂN (DÙNG WELD ĐỂ KHÔNG BAO GIỜ TỤT)
local function TogglePlatform()
    if State.Platform then
        local char = player.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            PlatformPart = Instance.new("Part", workspace)
            PlatformPart.Size = Vector3.new(15, 1, 15)
            PlatformPart.Material = "Neon"
            PlatformPart.Transparency = 0.5
            PlatformPart.Anchored = false -- Phải để false mới dùng Weld được
            
            local weld = Instance.new("WeldConstraint", PlatformPart)
            weld.Part0 = hrp
            weld.Part1 = PlatformPart
            -- Căn chỉnh ván dưới chân (R15 cần thấp hơn R6 một chút)
            local hum = char:FindFirstChildOfClass("Humanoid")
            local offset = (hum and hum.RigType == Enum.HumanoidRigType.R15) and -3.6 or -3.1
            PlatformPart.CFrame = hrp.CFrame * CFrame.new(0, offset, 0)
        end
    else
        if PlatformPart then PlatformPart:Destroy(); PlatformPart = nil end
    end
end

-- NOCLIP CƯỠNG BỨC (Dùng Stepped để chèn trước khi game xử lý va chạm)
RunService.Stepped:Connect(function()
    if State.Noclip and player.Character then
        for _, p in pairs(player.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = false end
        end
    end
end)

-- GUI ĐIỀU KHIỂN (ĐƠN GIẢN, DỄ BẤM)
local gui = Instance.new("ScreenGui", game.CoreGui)
local main = Instance.new("TextButton", gui); main.Position = UDim2.new(0, 50, 0, 50); main.Size = UDim2.new(0, 100, 0, 50)
main.Text = "MENU ON/OFF"; main.BackgroundColor3 = Color3.new(0,0,0); main.TextColor3 = Color3.new(1,1,1)

local frame = Instance.new("Frame", main); frame.Position = UDim2.new(1, 0, 0, 0); frame.Size = UDim2.new(0, 100, 0, 120); frame.Visible = false
Instance.new("UIListLayout", frame)

local function btn(text, func)
    local b = Instance.new("TextButton", frame); b.Size = UDim2.new(1, 0, 0, 30); b.Text = text
    b.MouseButton1Click:Connect(func)
end

btn("Noclip", function() State.Noclip = not State.Noclip; print("Noclip:", State.Noclip) end)
btn("Ván", function() State.Platform = not State.Platform; TogglePlatform() end)
btn("Lên", function() player.Character.HumanoidRootPart.CFrame += Vector3.new(0, 12, 0) end)
btn("Xuống", function() player.Character.HumanoidRootPart.CFrame += Vector3.new(0, -12, 0) end)

main.MouseButton1Click:Connect(function() frame.Visible = not frame.Visible end)
 
