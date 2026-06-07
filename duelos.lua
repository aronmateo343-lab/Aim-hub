-- 🔥 Script Sheriff vs Asesinos (Murderers VS Sheriffs DUELS) - Mobile Friendly
-- Ejecuta en Delta Executor

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

-- Configuraciones
_G.HitboxSize = 15          -- Tamaño del hitbox (aumenta para más fácil pegar)
_G.AimbotEnabled = true
_G.ESPEnabled = true
_G.FlyEnabled = false
_G.Speed = 50

-- Hitbox Expander (muy útil en duelos)
spawn(function()
    while wait(0.5) do
        for _, v in pairs(Players:GetPlayers()) do
            if v \~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                local root = v.Character.HumanoidRootPart
                root.Size = Vector3.new(_G.HitboxSize, _G.HitboxSize, _G.HitboxSize)
                root.Transparency = 0.7
                root.CanCollide = false
                root.Color = Color3.fromRGB(255, 0, 0)
            end
        end
    end
end)

-- Simple ESP (nombres arriba de jugadores)
local function createESP(plr)
    if plr == player then return end
    local esp = Instance.new("BillboardGui")
    esp.Adornee = plr.Character and plr.Character:FindFirstChild("Head")
    esp.AlwaysOnTop = true
    esp.Size = UDim2.new(0, 200, 0, 50)
    esp.StudsOffset = Vector3.new(0, 3, 0)
    
    local text = Instance.new("TextLabel", esp)
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.Text = plr.Name .. " | " .. (plr.Team and plr.Team.Name or "Enemy")
    text.TextColor3 = Color3.fromRGB(255, 0, 0)
    text.TextScaled = true
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function() wait(1) createESP(plr) end)
end)

for _, plr in pairs(Players:GetPlayers()) do
    if plr.Character then createESP(plr) end
end

-- Fly (doble toque en móvil)
local bv
local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
UserInputService.TouchTapInWorld:Connect(function()
    local now = tick()
    if now - (lastTap or 0) < 0.35 then
        _G.FlyEnabled = not _G.FlyEnabled
        if _G.FlyEnabled and root then
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
            bv.Parent = root
        elseif bv then
            bv:Destroy()
        end
    end
    lastTap = now
end)

RunService.RenderStepped:Connect(function()
    if _G.FlyEnabled and bv and root then
        local cam = workspace.CurrentCamera
        local move = Vector3.new()
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.CFrame.RightVector end
        bv.Velocity = move.Unit * _G.Speed
    end
end)

print("✅ Script Sheriff vs Asesinos cargado!")
game.StarterGui:SetCore("SendNotification", {Title="Delta Mobile", Text="Hitbox + ESP + Fly activado", Duration=6})
