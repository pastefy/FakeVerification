-- Roblox Lua Executor UI Script (smooth hold & smooth return, non-working X button, escalating 10s/11s/12s lock)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

local existing = playerGui:FindFirstChild("SecurityVerificationUI")
if existing then existing:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SecurityVerificationUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true

local MainFrame = Instance.new("CanvasGroup")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 360, 0, 212)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
MainFrame.BorderSizePixel = 0
MainFrame.GroupTransparency = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 22)
MainCorner.Parent = MainFrame

local BorderFrame = Instance.new("Frame")
BorderFrame.Name = "OuterBorder"
BorderFrame.Size = UDim2.new(1, 2, 1, 2)
BorderFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
BorderFrame.AnchorPoint = Vector2.new(0.5, 0.5)
BorderFrame.BackgroundTransparency = 1
BorderFrame.ZIndex = -1
BorderFrame.Parent = ScreenGui

local BorderCorner = Instance.new("UICorner")
BorderCorner.CornerRadius = UDim.new(0, 23)
BorderCorner.Parent = BorderFrame

local BorderStroke = Instance.new("UIStroke")
BorderStroke.Color = Color3.fromRGB(218, 222, 228)
BorderStroke.Thickness = 1
BorderStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
BorderStroke.Parent = BorderFrame

local HeaderBar = Instance.new("Frame")
HeaderBar.Name = "HeaderBar"
HeaderBar.Size = UDim2.new(1, 0, 0, 44)
HeaderBar.BackgroundColor3 = Color3.fromRGB(235, 237, 240)
HeaderBar.BorderSizePixel = 0
HeaderBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -88, 1, 0)
TitleLabel.Position = UDim2.new(0.5, 0, 0, 0)
TitleLabel.AnchorPoint = Vector2.new(0.5, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Security"
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 17
TitleLabel.TextColor3 = Color3.fromRGB(33, 37, 41)
TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
TitleLabel.Parent = HeaderBar

-- Non-working X icon (visible, not clickable, no hover reaction)
local CloseIcon = Instance.new("Frame")
CloseIcon.Name = "CloseButton"
CloseIcon.Size = UDim2.new(0, 34, 0, 34)
CloseIcon.Position = UDim2.new(0, 10, 0.5, 0)
CloseIcon.AnchorPoint = Vector2.new(0, 0.5)
CloseIcon.BackgroundTransparency = 1
CloseIcon.Active = false
CloseIcon.Parent = HeaderBar

local function makeArm(rotation)
	local arm = Instance.new("Frame")
	arm.Size = UDim2.new(0, 18, 0, 2)
	arm.Position = UDim2.new(0.5, 0, 0.5, 0)
	arm.AnchorPoint = Vector2.new(0.5, 0.5)
	arm.Rotation = rotation
	arm.BackgroundColor3 = Color3.fromRGB(105, 112, 120)
	arm.BorderSizePixel = 0
	arm.Parent = CloseIcon

	local armCorner = Instance.new("UICorner")
	armCorner.CornerRadius = UDim.new(1, 0)
	armCorner.Parent = arm
end

makeArm(45)
makeArm(-45)

local ContentFrame = Instance.new("Frame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -36, 1, -52)
ContentFrame.Position = UDim2.new(0.5, 0, 0, 48)
ContentFrame.AnchorPoint = Vector2.new(0.5, 0)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame

local SubtextLabel = Instance.new("TextLabel")
SubtextLabel.Name = "SubtextLabel"
SubtextLabel.Size = UDim2.new(1, 0, 0, 26)
SubtextLabel.Position = UDim2.new(0, 0, 0, 6)
SubtextLabel.BackgroundTransparency = 1
SubtextLabel.Text = "Hold the button to confirm you're human."
SubtextLabel.Font = Enum.Font.Gotham
SubtextLabel.TextSize = 13
SubtextLabel.TextColor3 = Color3.fromRGB(80, 85, 92)
SubtextLabel.TextXAlignment = Enum.TextXAlignment.Center
SubtextLabel.Parent = ContentFrame

local ButtonContainer = Instance.new("TextButton")
ButtonContainer.Name = "HoldButton"
ButtonContainer.Size = UDim2.new(1, 0, 0, 44)
ButtonContainer.Position = UDim2.new(0, 0, 0, 42)
ButtonContainer.BackgroundColor3 = Color3.fromRGB(24, 53, 120)
ButtonContainer.BorderSizePixel = 0
ButtonContainer.Text = ""
ButtonContainer.AutoButtonColor = false
ButtonContainer.ClipsDescendants = true
ButtonContainer.Parent = ContentFrame

local ButtonCorner = Instance.new("UICorner")
ButtonCorner.CornerRadius = UDim.new(0, 12)
ButtonCorner.Parent = ButtonContainer

local ProgressFill = Instance.new("Frame")
ProgressFill.Name = "ProgressFill"
ProgressFill.Size = UDim2.new(0, 0, 1, 0)
ProgressFill.BackgroundColor3 = Color3.fromRGB(43, 103, 255)
ProgressFill.BorderSizePixel = 0
ProgressFill.ZIndex = 2
ProgressFill.Parent = ButtonContainer

local ProgressCorner = Instance.new("UICorner")
ProgressCorner.CornerRadius = UDim.new(0, 12)
ProgressCorner.Parent = ProgressFill

local ButtonText = Instance.new("TextLabel")
ButtonText.Name = "ButtonText"
ButtonText.Size = UDim2.new(1, 0, 1, 0)
ButtonText.BackgroundTransparency = 1
ButtonText.Text = "Press and hold"
ButtonText.Font = Enum.Font.GothamBold
ButtonText.TextSize = 14
ButtonText.TextColor3 = Color3.fromRGB(255, 255, 255)
ButtonText.TextXAlignment = Enum.TextXAlignment.Center
ButtonText.ZIndex = 3
ButtonText.Parent = ButtonContainer

local ReferenceLabel = Instance.new("TextLabel")
ReferenceLabel.Name = "ReferenceLabel"
ReferenceLabel.Size = UDim2.new(1, 0, 0, 20)
ReferenceLabel.Position = UDim2.new(0, 0, 1, -38)
ReferenceLabel.BackgroundTransparency = 1
ReferenceLabel.Text = "Reference ID 5eaab200-002d-11f2-afa2-278f8dc15d24"
ReferenceLabel.Font = Enum.Font.GothamSemibold
ReferenceLabel.TextSize = 10
ReferenceLabel.TextColor3 = Color3.fromRGB(100, 105, 112)
ReferenceLabel.TextXAlignment = Enum.TextXAlignment.Left
ReferenceLabel.Parent = ContentFrame

local RetryLabel = Instance.new("TextLabel")
RetryLabel.Name = "RetryLabel"
RetryLabel.Size = UDim2.new(1, 0, 0, 16)
RetryLabel.Position = UDim2.new(0, 0, 1, -56)
RetryLabel.BackgroundTransparency = 1
RetryLabel.Text = "Please try again"
RetryLabel.Font = Enum.Font.GothamMedium
RetryLabel.TextSize = 10
RetryLabel.TextColor3 = Color3.fromRGB(220, 38, 38)
RetryLabel.TextXAlignment = Enum.TextXAlignment.Left
RetryLabel.Visible = false
RetryLabel.Parent = ContentFrame

local isHolding = false
local fillDuration = 6.5      -- Bilis ng pag-fill habang naka-hold
local returnDuration = 2.5    -- Bilis ng pag-balik kapag binitawan (smooth)
local baseLockDuration = 10   -- Unang lock: 10s, tapos 11s, 12s, pataas nang pataas
local lockStep = 1
local lockCount = 0

local progress = 0            -- Raw target progress (0..1)
local displayProgress = 0     -- Smoothed visual bar progress (0..1)
local locked = false
local cycleToken = 0

local function resetToHold(showRetry)
	locked = false
	isHolding = false
	progress = 0
	displayProgress = 0
	ProgressFill.Size = UDim2.new(0, 0, 1, 0)
	ButtonText.Text = "Press and hold"
	ButtonText.Visible = true
	ButtonContainer.Active = true
	RetryLabel.Visible = showRetry == true
end

local function startLockCycle()
	if locked then return end
	locked = true
	isHolding = false
	progress = 1
	displayProgress = 1
	cycleToken += 1
	local myToken = cycleToken
	local currentLockDuration = baseLockDuration + (lockCount * lockStep)
	lockCount += 1

	ProgressFill.BackgroundColor3 = Color3.fromRGB(43, 103, 255)
	ProgressFill.Size = UDim2.new(1, 0, 1, 0)
	ButtonText.Text = ""
	ButtonText.Visible = false
	ButtonContainer.Active = false

	task.spawn(function()
		task.wait(currentLockDuration)
		if not ScreenGui.Parent or cycleToken ~= myToken then return end
		resetToHold(true)
	end)
end

ButtonContainer.InputBegan:Connect(function(input)
	if locked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isHolding = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if locked then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		isHolding = false
	end
end)

-- Iisang RenderStepped loop para smooth pareho ang pag-abante at pag-balik (kahit bitawan at hawakan ulit sa gitna)
RunService.RenderStepped:Connect(function(dt)
	if locked then return end
	local clampedDt = math.min(dt, 0.05)

	if isHolding then
		progress = math.min(progress + (clampedDt / fillDuration), 1)
	else
		progress = math.max(progress - (clampedDt / returnDuration), 0)
	end

	-- Exponential smoothing para walang biglang talon sa press/release
	local smoothFactor = 1 - math.exp(-12 * clampedDt)
	displayProgress = displayProgress + (progress - displayProgress) * smoothFactor

	if displayProgress < 0.001 and progress == 0 then
		displayProgress = 0
	end

	ProgressFill.Size = UDim2.new(displayProgress, 0, 1, 0)

	if progress >= 1 and displayProgress >= 0.995 then
		startLockCycle()
	end
end)

ScreenGui.Parent = playerGui
