--// ThienGay Hub - dùng cho game của bạn

local player = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- Tạo GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "ThienGayHub"

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 350, 0, 250)
frame.Position = UDim2.new(0.35, 0, 0.3, 0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Visible = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "ThienGay Hub"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundColor3 = Color3.fromRGB(15,15,15)
title.TextScaled = true

-- Nút Auto Farm
local farmBtn = Instance.new("TextButton", frame)
farmBtn.Size = UDim2.new(0.8, 0, 0, 40)
farmBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
farmBtn.Text = "Auto Farm: OFF"

local farming = false

farmBtn.MouseButton1Click:Connect(function()
	farming = not farming
	farmBtn.Text = farming and "Auto Farm: ON" or "Auto Farm: OFF"

	while farming do
		wait(1)
		print("Đang farm NPC trong game bạn...")
		-- Viết logic farm NPC của game bạn ở đây
	end
end)

-- Nút Teleport (mẫu)
local tpBtn = Instance.new("TextButton", frame)
tpBtn.Size = UDim2.new(0.8, 0, 0, 40)
tpBtn.Position = UDim2.new(0.1, 0, 0.55, 0)
tpBtn.Text = "Teleport tới Spawn"

tpBtn.MouseButton1Click:Connect(function()
	player.Character:MoveTo(Vector3.new(0,5,0)) -- chỉnh tọa độ theo map bạn
end)

-- Right Ctrl ẩn/hiện Hub
UIS.InputBegan:Connect(function(key)
	if key.KeyC
