-- [[ CHINESE HAT & 3RD PERSON | PART 1 ]] --
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

getgenv().DeltaHat = {
    Distance = 12,
    Glow = true
}
local H = getgenv().DeltaHat

function H.ApplyCamera()
    LocalPlayer.CameraMode = Enum.CameraMode.Classic
    LocalPlayer.CameraMinZoomDistance = H.Distance
    LocalPlayer.CameraMaxZoomDistance = math.max(H.Distance + 8, 25)
end

function H.CreateHat(char)
    local head = char and char:WaitForChild("Head", 5)
    if not head then return nil end

    local old = char:FindFirstChild("Delta_ChineseHat")
    if old then old:Destroy() end

    local hat = Instance.new("Part")
    hat.Name, hat.Size = "Delta_ChineseHat", Vector3.new(1, 1, 1)
    hat.CanCollide, hat.Massless = false, true
    hat.Material = Enum.Material.Wood
    hat.Color = Color3.fromRGB(225, 190, 125)
    hat.Parent = char

    local mesh = Instance.new("SpecialMesh", hat)
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://1033714"
    mesh.Scale = Vector3.new(2.2, 0.9, 2.2)

    local weld = Instance.new("Weld", hat)
    weld.Part0, weld.Part1, weld.C0 = head, hat, CFrame.new(0, 0.75, 0)
    return hat
end
-- [[ CHINESE HAT & 3RD PERSON | PART 2 ]] --
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
local H = getgenv().DeltaHat

local function Build(char)
    H.ApplyCamera()
    local hat = H.CreateHat(char)
    if not hat or not H.Glow then return end

    local ring = Instance.new("Part", hat)
    ring.Name = "Delta_HatRim"
    ring.Shape = Enum.PartType.Cylinder
    ring.Size = Vector3.new(0.08, 3.8, 3.8)
    ring.CanCollide, ring.Massless = false, true
    ring.Material = Enum.Material.Neon
    ring.Color = Color3.fromRGB(0, 225, 255)

    local rw = Instance.new("Weld", ring)
    rw.Part0, rw.Part1 = hat, ring
    rw.C0 = CFrame.new(0, -0.32, 0) * CFrame.Angles(0, 0, math.rad(90))
end

-- Лёгкое переливание ободка
local hue = 0
RunService.RenderStepped:Connect(function(dt)
    local char = LocalPlayer.Character
    local rim = char and char:FindFirstChild("Delta_HatRim", true)
    if rim then
        hue = (hue + dt * 0.25) % 1
        rim.Color = Color3.fromHSV(hue, 0.85, 1)
    end
end)

Build(LocalPlayer.Character)
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(0.8)
    Build(char)
end)
