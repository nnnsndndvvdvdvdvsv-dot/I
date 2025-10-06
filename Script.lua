local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local root = char:WaitForChild("HumanoidRootPart")

local TweenService = game:GetService("TweenService")

-- Ajusta esta altura si quieres subir más o menos
local altura = 200 -- Studs hacia arriba

local nuevoCFrame = root.CFrame + Vector3.new(0, altura, 0)

local info = TweenInfo.new(
    0.9, -- duración en segundos
    Enum.EasingStyle.Linear,
    Enum.EasingDirection.Out
)

local tween = TweenService:Create(root, info, {CFrame = nuevoCFrame})
tween:Play()
