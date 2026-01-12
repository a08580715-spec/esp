local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local function updateESP()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            -- 敵判定
            local isEnemy = (player.Team ~= LocalPlayer.Team or player.Team == nil)
            local char = player.Character
            
            if char and isEnemy then
                -- 胴体や頭など、存在するパーツを自動取得
                local targetPart = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
                
                if targetPart then
                    local esp = targetPart:FindFirstChild("StandardESP")
                    if not esp then
                        local b = Instance.new("BillboardGui")
                        b.Name = "StandardESP"
                        b.AlwaysOnTop = true
                        b.Size = UDim2.new(4, 0, 4.5, 0) -- 全体サイズを常識的な範囲に
                        b.StudsOffset = Vector3.new(0, 3, 0) -- 頭上の適切な位置
                        b.Parent = targetPart

                        -- アイコン（「普通」のサイズに調整）
                        local icon = Instance.new("ImageLabel")
                        icon.Size = UDim2.new(0.5, 0, 0.5, 0) -- 適切な中サイズ
                        icon.Position = UDim2.new(0.25, 0, 0, 0)
                        icon.BackgroundTransparency = 1
                        icon.Image = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150"
                        icon.Parent = b

                        -- 名前（読みやすいサイズ）
                        local l = Instance.new("TextLabel")
                        l.Size = UDim2.new(1, 0, 0.3, 0)
                        l.Position = UDim2.new(0, 0, 0.55, 0)
                        l.Text = player.Name
                        l.TextColor3 = Color3.fromRGB(255, 0, 0) -- 赤
                        l.TextStrokeTransparency = 0 -- 縁取りで読みやすく
                        l.BackgroundTransparency = 1
                        l.TextScaled = true
                        l.Font = Enum.Font.SourceSansBold
                        l.Parent = b
                    end
                end
            end
        end
    end
end

-- 常に更新
RunService.Heartbeat:Connect(function()
    updateESP()
end)
