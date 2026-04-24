repeat task.wait() until game:IsLoaded()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local SoundService = game:GetService("SoundService")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local Player = Players.LocalPlayer
local function waitForCharacter()
    local char = Player.Character
    if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChildOfClass("Humanoid") then return char end
    return Player.CharacterAdded:Wait()
end
task.spawn(waitForCharacter)
if not getgenv then getgenv = function() return _G end end
-- ============================================================
-- STATE
-- ============================================================
local ConfigFileName = "INTERSTELLAR_Config.json"
local Enabled = {
    SpeedBoost = false,
    AntiRagdoll = false,
    SpinBot = false,
    SpeedWhileStealing = false,
    AutoSteal = false,
    Unwalk = false,
    Optimizer = false,
    Galaxy = false,
    SpamBat = false,
    AutoDisableSpeed = true,
    AutoWalkEnabled = false,
    AutoRightEnabled = false,
    ScriptUserESP = true,
    InfiniteJump = false,
    NoDie = false,
    Aimbot = false,
    Float = false,
    FullAutoDuel = false,
    MapFOV = false,
}
local Values = {
    BoostSpeed = 30,
    SpinSpeed = 30,
    StealingSpeedValue = 29,
    STEAL_RADIUS = 20,
    STEAL_DURATION = 1.3,
    DEFAULT_GRAVITY = 196.2,
    GalaxyGravityPercent = 70,
    HOP_POWER = 35,
    HOP_COOLDOWN = 0.08,
    FOV = 70,
    FloatElevation = 8,
    FloatInterval  = 0.15,
    FloatSpeed     = 28,
}
local KEYBINDS = {
    SPEED = Enum.KeyCode.V,
    SPIN = Enum.KeyCode.N,
    GALAXY = Enum.KeyCode.M,
    ANTIRAGDOLL = Enum.KeyCode.Unknown,
    AIMBOT = Enum.KeyCode.Unknown,
    FLOAT = Enum.KeyCode.Unknown,
    FULLAUTODUEL = Enum.KeyCode.Unknown,
}
local armedKeybinds = {}
-- ============================================================
-- CONFIG
-- ============================================================
local function SaveConfig()
    local data = {}
    for k,v in pairs(Enabled) do data[k] = v end
    for k,v in pairs(Values) do data[k] = v end
    for k,v in pairs(KEYBINDS) do data["KEY_"..k] = v.Name end
    local ok = false
    if writefile then
        pcall(function() writefile(ConfigFileName, HttpService:JSONEncode(data)); ok=true end)
    end
    return ok
end
local function LoadConfig()
    pcall(function()
        if readfile and isfile and isfile(ConfigFileName) then
            local data = HttpService:JSONDecode(readfile(ConfigFileName))
            if data then
                for k,v in pairs(data) do
                    if Enabled[k] ~= nil then Enabled[k] = v end
                    if Values[k] ~= nil then Values[k] = v end
                end
                for k in pairs(KEYBINDS) do
                    local key = "KEY_"..k
                    if data[key] then
                        local ok, kc = pcall(function() return Enum.KeyCode[data[key]] end)
                        if ok and kc then KEYBINDS[k] = kc end
                    end
                end
            end
        end
    end)
end
LoadConfig()
-- ============================================================
-- AXIOM HUB STYLE GUI (ALTO CENTRALE) - VERSIONE FUNZIONANTE
-- ============================================================
local axiomGui = Instance.new("ScreenGui")
axiomGui.Name = "AxiomTopBar"
axiomGui.ResetOnSpawn = false
axiomGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
axiomGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(0, 340, 0, 36)
topBar.Position = UDim2.new(0.5, -172, 0, 115)
topBar.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
topBar.BackgroundTransparency = 0.1
topBar.BorderSizePixel = 0
topBar.Parent = axiomGui
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(0, 10)
barCorner.Parent = topBar
local barStroke = Instance.new("UIStroke")
barStroke.Thickness = 1.2
barStroke.Color = Color3.fromRGB(0, 200, 255)
barStroke.Transparency = 0.4
barStroke.Parent = topBar
-- Stanghetta bianca piccola affianco al titolo
local topBarAccent = Instance.new("Frame")
topBarAccent.Size = UDim2.new(0, 3, 0, 14)
topBarAccent.Position = UDim2.new(0, 10, 0.5, -7)
topBarAccent.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topBarAccent.BorderSizePixel = 0
topBarAccent.Parent = topBar
local topBarAccentCorner = Instance.new("UICorner", topBarAccent)
topBarAccentCorner.CornerRadius = UDim.new(0, 4)
-- VORTEX HUB text
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0, 120, 1, 0)
titleText.Position = UDim2.new(0, 18, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "VortexHub"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.Font = Enum.Font.GothamBlack
titleText.TextSize = isMobile and 20 or 14 -- più grande su mobile
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.TextYAlignment = Enum.TextYAlignment.Center
titleText.Parent = topBar
-- Separator 1
local sep1 = Instance.new("Frame")
sep1.Size = UDim2.new(0, 1, 0, 20)
sep1.Position = UDim2.new(0, 146, 0.5, -10)
sep1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sep1.BackgroundTransparency = 0.6
sep1.BorderSizePixel = 0
sep1.Parent = topBar
-- FPS Label
local fpsText = Instance.new("TextLabel")
fpsText.Size = UDim2.new(0, 80, 1, 0)
fpsText.Position = UDim2.new(0, 141, 0, 0)
fpsText.BackgroundTransparency = 1
fpsText.Text = "FPS 60"
fpsText.TextColor3 = Color3.fromRGB(100, 255, 100)
fpsText.Font = Enum.Font.GothamBlack
fpsText.TextSize = 13
fpsText.TextXAlignment = Enum.TextXAlignment.Center
fpsText.TextYAlignment = Enum.TextYAlignment.Center
fpsText.Parent = topBar
-- Separator 2
local sep2 = Instance.new("Frame")
sep2.Size = UDim2.new(0, 1, 0, 20)
sep2.Position = UDim2.new(0, 220, 0.5, -10)
sep2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sep2.BackgroundTransparency = 0.6
sep2.BorderSizePixel = 0
sep2.Parent = topBar
-- Ping Label
local pingText = Instance.new("TextLabel")
pingText.Size = UDim2.new(0, 90, 1, 0)
pingText.Position = UDim2.new(0, 230, 0, 0)
pingText.BackgroundTransparency = 1
pingText.Text = "PING 23ms"
pingText.TextColor3 = Color3.fromRGB(100, 255, 100)
pingText.Font = Enum.Font.GothamBlack
pingText.TextSize = 13
pingText.TextXAlignment = Enum.TextXAlignment.Center
pingText.TextYAlignment = Enum.TextYAlignment.Center
pingText.Parent = topBar
-- Aggiornamento FPS e PING
local frameCount = 0
local lastTime = tick()
local smoothFPS = 60
local smoothPing = 0
game:GetService("RunService").RenderStepped:Connect(function(dt)
    frameCount = frameCount + 1
    local now = tick()
   
    if now - lastTime >= 0.5 then
        local elapsed = now - lastTime
        local rawFPS = frameCount / elapsed
        smoothFPS = math.floor(smoothFPS * 0.7 + rawFPS * 0.3 + 0.5)
        frameCount = 0
        lastTime = now
        fpsText.Text = "FPS " .. smoothFPS
        if smoothFPS >= 50 then
            fpsText.TextColor3 = Color3.fromRGB(100, 255, 100)
        elseif smoothFPS >= 30 then
            fpsText.TextColor3 = Color3.fromRGB(255, 200, 100)
        else
            fpsText.TextColor3 = Color3.fromRGB(255, 80, 80)
        end
    end
end)
task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local rawPing = Players.LocalPlayer:GetNetworkPing()
            if rawPing and rawPing > 0 then
                local pingVal = math.floor(rawPing * 1000)
                smoothPing = math.floor(smoothPing * 0.5 + pingVal * 0.5)
                pingText.Text = "PING " .. smoothPing .. "ms"
                if smoothPing <= 50 then
                    pingText.TextColor3 = Color3.fromRGB(100, 255, 100)
                elseif smoothPing <= 100 then
                    pingText.TextColor3 = Color3.fromRGB(255, 200, 100)
                else
                    pingText.TextColor3 = Color3.fromRGB(255, 80, 80)
                end
            end
        end)
    end
end)
-- Effetto hover
topBar.MouseEnter:Connect(function()
    TweenService:Create(topBar, TweenInfo.new(0.2), {BackgroundTransparency = 0.05}):Play()
end)
topBar.MouseLeave:Connect(function()
    TweenService:Create(topBar, TweenInfo.new(0.2), {BackgroundTransparency = 0.2}):Play()
end)
-- ============================================================
-- BACKEND (Tutte le funzionalità originali rimangono invariate)
-- ============================================================
local Connections = { infiniteJump = {heartbeat=nil,jumpRequest=nil} }
local lastBatSwing = 0
local BAT_SWING_COOLDOWN = 0.12
local SlapList = {
    {1,"Bat"},{2,"Slap"},{3,"Iron Slap"},{4,"Gold Slap"},
    {5,"Diamond Slap"},{6,"Emerald Slap"},{7,"Ruby Slap"},
    {8,"Dark Matter Slap"},{9,"Flame Slap"},{10,"Nuclear Slap"},
    {11,"Galaxy Slap"},{12,"Glitched Slap"},
}
local function getNearestPlayer()
    local c = Player.Character if not c then return nil end
    local h = c:FindFirstChild("HumanoidRootPart") if not h then return nil end
    local nearest, dist = nil, math.huge
    for _,p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local oh = p.Character:FindFirstChild("HumanoidRootPart")
            if oh then local d=(h.Position-oh.Position).Magnitude if d<dist then dist=d; nearest=p end end
        end
    end
    return nearest
end
local function findBat()
    local c = Player.Character if not c then return nil end
    local bp = Player:FindFirstChildOfClass("Backpack")
    for _,ch in ipairs(c:GetChildren()) do
        if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
    end
    if bp then
        for _,ch in ipairs(bp:GetChildren()) do
            if ch:IsA("Tool") and ch.Name:lower():find("bat") then return ch end
        end
    end
    for _,i in ipairs(SlapList) do
        local t = c:FindFirstChild(i[2]) or (bp and bp:FindFirstChild(i[2]))
        if t then return t end
    end
    return nil
end
local function stopSpamBat()
    if Connections.spamBat then Connections.spamBat:Disconnect(); Connections.spamBat=nil end
end
local spamBatCircle, spamBatCircleConn
local function createSpamBatCircle()
    if spamBatCircle then spamBatCircle:Destroy(); spamBatCircle=nil end
    local c = Player.Character if not c then return end
    local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
    local circle = Instance.new("Part")
    circle.Name="ZAY_SpamBatCircle"; circle.Anchored=true; circle.CanCollide=false
    circle.CastShadow=false; circle.Material=Enum.Material.Neon
    circle.Color=Color3.fromRGB(200,150,255)
    circle.Shape=Enum.PartType.Cylinder
    circle.Size=Vector3.new(0.08,20,20); circle.Transparency=0.18; circle.Parent=workspace
    spamBatCircle = circle
end
local function removeSpamBatCircle()
    if spamBatCircle then spamBatCircle:Destroy(); spamBatCircle=nil end
    if spamBatCircleConn then spamBatCircleConn:Disconnect(); spamBatCircleConn=nil end
end
local function startSpamBatCircle()
    removeSpamBatCircle(); createSpamBatCircle()
    spamBatCircleConn = RunService.Heartbeat:Connect(function()
        if not Enabled.SpamBat then removeSpamBatCircle(); return end
        local c = Player.Character if not c then return end
        local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
        if not spamBatCircle or not spamBatCircle.Parent then createSpamBatCircle(); return end
        spamBatCircle.CFrame = CFrame.new(hrp.Position.X,hrp.Position.Y-3.2,hrp.Position.Z)*CFrame.Angles(0,0,math.rad(90))
    end)
end
local spinBAV
local function startSpinBot()
    local c = Player.Character if not c then return end
    local hrp = c:FindFirstChild("HumanoidRootPart") if not hrp then return end
    if spinBAV then spinBAV:Destroy(); spinBAV=nil end
    for _,v in pairs(hrp:GetChildren()) do if v.Name=="SpinBAV" then v:Destroy() end end
    spinBAV = Instance.new("BodyAngularVelocity")
    spinBAV.Name="SpinBAV"; spinBAV.MaxTorque=Vector3.new(0,math.huge,0)
    spinBAV.AngularVelocity=Vector3.new(0,Values.SpinSpeed,0); spinBAV.Parent=hrp
end
local function stopSpinBot()
    if spinBAV then spinBAV:Destroy(); spinBAV=nil end
    local c = Player.Character
    if c then local hrp=c:FindFirstChild("HumanoidRootPart") if hrp then for _,v in pairs(hrp:GetChildren()) do if v.Name=="SpinBAV" then v:Destroy() end end end end
end
local AutoWalkEnabled = false
local AutoRightEnabled = false
local onAutoRightDone = nil
local onAutoLeftDone = nil
RunService.Heartbeat:Connect(function()
    if Enabled.SpinBot and spinBAV then
        spinBAV.AngularVelocity = Player:GetAttribute("Stealing") and Vector3.new(0,0,0) or Vector3.new(0,Values.SpinSpeed,0)
    end
end)
local galaxyVectorForce, galaxyAttachment
local galaxyEnabled = false
local hopsEnabled = false
local lastHopTime = 0
local spaceHeld = false
local originalJumpPower = 50
local function captureJumpPower()
    local c = Player.Character if not c then return end
    local hum = c:FindFirstChildOfClass("Humanoid")
    if hum and hum.JumpPower > 0 then originalJumpPower = hum.JumpPower end
end
task.spawn(function() task.wait(1); captureJumpPower() end)
Player.CharacterAdded:Connect(function() task.wait(1); captureJumpPower() end)
local function setupGalaxyForce()
    pcall(function()
        local c = Player.Character if not c then return end
        local h = c:FindFirstChild("HumanoidRootPart") if not h then return end
        if galaxyVectorForce then galaxyVectorForce:Destroy() end
        if galaxyAttachment then galaxyAttachment:Destroy() end
        galaxyAttachment = Instance.new("Attachment"); galaxyAttachment.Parent = h
        galaxyVectorForce = Instance.new("VectorForce")
        galaxyVectorForce.Attachment0 = galaxyAttachment
        galaxyVectorForce.ApplyAtCenterOfMass = true
        galaxyVectorForce.RelativeTo = Enum.ActuatorRelativeTo.World
        galaxyVectorForce.Force = Vector3.new(0,0,0); galaxyVectorForce.Parent = h
    end)
end
local function updateGalaxyForce()
    if not galaxyEnabled or not galaxyVectorForce then return end
    local c = Player.Character if not c then return end
    local mass = 0
    for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then mass+=p:GetMass() end end
    local tg = Values.DEFAULT_GRAVITY*(Values.GalaxyGravityPercent/100)
    galaxyVectorForce.Force = Vector3.new(0,mass*(Values.DEFAULT_GRAVITY-tg)*0.95,0)
end
local function adjustGalaxyJump()
    pcall(function()
        local c = Player.Character if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid") if not hum then return end
        if not galaxyEnabled then hum.JumpPower=originalJumpPower; return end
        local ratio = math.sqrt((Values.DEFAULT_GRAVITY*(Values.GalaxyGravityPercent/100))/Values.DEFAULT_GRAVITY)
        hum.JumpPower = originalJumpPower*ratio
    end)
end
local function doMiniHop()
    if not hopsEnabled then return end
    pcall(function()
        local c = Player.Character if not c then return end
        local h = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        if tick()-lastHopTime < Values.HOP_COOLDOWN then return end
        lastHopTime = tick()
        if hum.FloorMaterial == Enum.Material.Air then
            h.AssemblyLinearVelocity = Vector3.new(h.AssemblyLinearVelocity.X,Values.HOP_POWER,h.AssemblyLinearVelocity.Z)
        end
    end)
end
local function startGalaxy() galaxyEnabled=true; hopsEnabled=true; setupGalaxyForce(); adjustGalaxyJump() end
local function stopGalaxy()
    galaxyEnabled=false; hopsEnabled=false
    if galaxyVectorForce then galaxyVectorForce:Destroy(); galaxyVectorForce=nil end
    if galaxyAttachment then galaxyAttachment:Destroy(); galaxyAttachment=nil end
    adjustGalaxyJump()
end
RunService.Heartbeat:Connect(function()
    if hopsEnabled and spaceHeld then doMiniHop() end
    if galaxyEnabled then updateGalaxyForce() end
end)
local function getMovementDirection()
    local c = Player.Character if not c then return Vector3.zero end
    local hum = c:FindFirstChildOfClass("Humanoid")
    return hum and hum.MoveDirection or Vector3.zero
end
local function startSpeedBoost()
    if Connections.speed then return end
    Connections.speed = RunService.Heartbeat:Connect(function()
        if not Enabled.SpeedBoost then return end
        if Player:GetAttribute("Stealing") then return end
        pcall(function()
            local c = Player.Character if not c then return end
            local h = c:FindFirstChild("HumanoidRootPart") if not h then return end
            local md = getMovementDirection()
            if md.Magnitude > 0.1 then
                h.AssemblyLinearVelocity = Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
            end
        end)
    end)
end
local function stopSpeedBoost()
    if Connections.speed then Connections.speed:Disconnect(); Connections.speed=nil end
end
-- ============================================================
-- ANIMATION SPEED FIX (solo visuale, non tocca WalkSpeed)
-- ============================================================
RunService.Heartbeat:Connect(function()
    pcall(function()
        local char = Player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
            track:AdjustSpeed(0.8) -- 0.5 = metà velocità animazione, cambia a piacere
        end
    end)
end)
local floatConfig = {
    floatHeight = Values.FloatElevation,
    tpInterval  = Values.FloatInterval,
    floatSpeed  = Values.FloatSpeed,
    floatConn   = nil,
}

local function snapToGround()
    local char = Player.Character if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum  = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    root.AssemblyLinearVelocity  = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    local rayParams = RaycastParams.new()
    rayParams.FilterDescendantsInstances = {char}
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    local hit = workspace:Raycast(root.Position, Vector3.new(0, -40, 0), rayParams)
    if hit then
        local targetY = hit.Position.Y + hum.HipHeight
        root.CFrame = CFrame.new(root.Position.X, targetY, root.Position.Z) * root.CFrame.Rotation
        root.AssemblyLinearVelocity = Vector3.zero
    else
        root.CFrame = root.CFrame * CFrame.new(0, -8, 0)
    end
end

local function startFloat()
    if floatConfig.floatConn then return end
    local char = Player.Character if not char then return end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = true end
    floatConfig.floatConn = RunService.Heartbeat:Connect(function()
        local c    = Player.Character if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart") if not root then return end
        local h    = c:FindFirstChildOfClass("Humanoid")
        root.AssemblyAngularVelocity = Vector3.zero
        local moveDir = (h and h.MoveDirection.Magnitude > 0) and h.MoveDirection or Vector3.zero
        local rayParams = RaycastParams.new()
        rayParams.FilterDescendantsInstances = {c}
        rayParams.FilterType = Enum.RaycastFilterType.Exclude
        local groundHit = workspace:Raycast(root.Position, Vector3.new(0, -60, 0), rayParams)
        local groundY   = groundHit and groundHit.Position.Y or (root.Position.Y - 15)
        local targetY   = groundY + floatConfig.floatHeight
        local delta     = targetY - root.Position.Y
        local vertVel   = math.abs(delta) > 0.3 and math.clamp(delta * 8, -25, 25) or 0
        root.AssemblyLinearVelocity = Vector3.new(
            moveDir.X * floatConfig.floatSpeed,
            vertVel,
            moveDir.Z * floatConfig.floatSpeed
        )
    end)
    task.spawn(function()
        while Enabled.Float do
            snapToGround()
            task.wait(floatConfig.tpInterval)
        end
    end)
end

local function stopFloat()
    if floatConfig.floatConn then
        floatConfig.floatConn:Disconnect()
        floatConfig.floatConn = nil
    end
    local char = Player.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum  = char:FindFirstChildOfClass("Humanoid")
        if hum  then hum.PlatformStand = false end
        if root then
            root.AssemblyLinearVelocity  = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end
end
-- ===========================================================
local POSITION_1 = Vector3.new(-476.48,-6.28, 92.73)
local POSITION_2 = Vector3.new(-483.12,-4.95, 94.80)
local POSITION_R1 = Vector3.new(-476.16,-6.52, 25.62)
local POSITION_R2 = Vector3.new(-483.04,-5.09, 23.14)
local autoWalkPhase = 1
local autoRightPhase = 1
local autoWalkConnection, autoRightConnection
local coordESPFolder = Instance.new("Folder",workspace); coordESPFolder.Name="INTERSTELLAR_CoordESP"
local function createCoordMarker(pos,lbl,col)
    local dot = Instance.new("Part",coordESPFolder)
    dot.Anchored=true; dot.CanCollide=false; dot.CastShadow=false
    dot.Material=Enum.Material.Neon; dot.Color=col; dot.Shape=Enum.PartType.Ball
    dot.Size=Vector3.new(1,1,1); dot.Position=pos; dot.Transparency=0.2
    local bb=Instance.new("BillboardGui",dot); bb.AlwaysOnTop=true; bb.Size=UDim2.new(0,100,0,20)
    bb.StudsOffset=Vector3.new(0,2,0); bb.MaxDistance=300
    local tx=Instance.new("TextLabel",bb); tx.Size=UDim2.new(1,0,1,0)
    tx.BackgroundTransparency=1; tx.Text=lbl; tx.TextColor3=col
    tx.TextStrokeColor3=Color3.fromRGB(0,0,0); tx.TextStrokeTransparency=0
    tx.Font=Enum.Font.GothamBold; tx.TextSize=12
end
createCoordMarker(POSITION_1, "L1", Color3.fromRGB(200,150,255))
createCoordMarker(POSITION_2, "L END", Color3.fromRGB(160,120,200))
createCoordMarker(POSITION_R1, "R1", Color3.fromRGB(220,170,255))
createCoordMarker(POSITION_R2, "R END", Color3.fromRGB(180,130,220))
local function faceSouth()
    local c=Player.Character if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
    h.CFrame=CFrame.new(h.Position)*CFrame.Angles(0,0,0)
    local cam=workspace.CurrentCamera
    if cam then cam.CFrame=CFrame.new(h.Position.X,h.Position.Y+5,h.Position.Z-12)*CFrame.Angles(math.rad(-15),0,0) end
end
local function faceNorth()
    local c=Player.Character if not c then return end
    local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
    h.CFrame=CFrame.new(h.Position)*CFrame.Angles(0,math.rad(180),0)
    local cam=workspace.CurrentCamera
    if cam then cam.CFrame=CFrame.new(h.Position.X,h.Position.Y+2,h.Position.Z+12)*CFrame.Angles(0,math.rad(180),0) end
end
local function startAutoWalk()
    if autoWalkConnection then autoWalkConnection:Disconnect() end
    autoWalkPhase=1
    autoWalkConnection = RunService.Heartbeat:Connect(function()
        if not AutoWalkEnabled then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart"); local hum=c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        local target = autoWalkPhase==1 and POSITION_1 or POSITION_2
        local dist = (Vector3.new(target.X,h.Position.Y,target.Z)-h.Position).Magnitude
        if dist < 1 then
            if autoWalkPhase==1 then autoWalkPhase=2; return end
            hum:Move(Vector3.zero,false); h.AssemblyLinearVelocity=Vector3.new(0,0,0)
            AutoWalkEnabled=false; Enabled.AutoWalkEnabled=false
            if VisualSetters and VisualSetters.AutoWalkEnabled then VisualSetters.AutoWalkEnabled(false,true) end
            if autoWalkConnection then autoWalkConnection:Disconnect(); autoWalkConnection=nil end
            if onAutoLeftDone then onAutoLeftDone() end
            faceSouth(); return
        end
        local dir=(target-h.Position); local md=Vector3.new(dir.X,0,dir.Z).Unit
        hum:Move(md,false); h.AssemblyLinearVelocity=Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
    end)
end
local function stopAutoWalk()
    if autoWalkConnection then autoWalkConnection:Disconnect(); autoWalkConnection=nil end
    autoWalkPhase=1
    local c=Player.Character if c then local hum=c:FindFirstChildOfClass("Humanoid") if hum then hum:Move(Vector3.zero,false) end end
end
local function startAutoRight()
    if autoRightConnection then autoRightConnection:Disconnect() end
    autoRightPhase=1
    autoRightConnection = RunService.Heartbeat:Connect(function()
        if not AutoRightEnabled then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart"); local hum=c:FindFirstChildOfClass("Humanoid")
        if not h or not hum then return end
        local target = autoRightPhase==1 and POSITION_R1 or POSITION_R2
        local dist = (Vector3.new(target.X,h.Position.Y,target.Z)-h.Position).Magnitude
        if dist < 1 then
            if autoRightPhase==1 then autoRightPhase=2; return end
            hum:Move(Vector3.zero,false); h.AssemblyLinearVelocity=Vector3.new(0,0,0)
            AutoRightEnabled=false; Enabled.AutoRightEnabled=false
            if VisualSetters and VisualSetters.AutoRightEnabled then VisualSetters.AutoRightEnabled(false,true) end
            if autoRightConnection then autoRightConnection:Disconnect(); autoRightConnection=nil end
            if onAutoRightDone then onAutoRightDone() end
            faceNorth(); return
        end
        local dir=(target-h.Position); local md=Vector3.new(dir.X,0,dir.Z).Unit
        hum:Move(md,false); h.AssemblyLinearVelocity=Vector3.new(md.X*Values.BoostSpeed,h.AssemblyLinearVelocity.Y,md.Z*Values.BoostSpeed)
    end)
end
local function stopAutoRight()
    if autoRightConnection then autoRightConnection:Disconnect(); autoRightConnection=nil end
    autoRightPhase=1
    local c=Player.Character if c then local hum=c:FindFirstChildOfClass("Humanoid") if hum then hum:Move(Vector3.zero,false) end end
end
-- ============================================================
-- FULL AUTO DUEL BACKEND
-- ============================================================
local fadWaypoints = {}
local fadCurrent = 1
local fadMoving = false
local fadWaiting = false
local fadGrabDone = false
local fadMoveConn = nil
local fadSpeedConn = nil
local function fadStop()
    if fadMoveConn then fadMoveConn:Disconnect(); fadMoveConn=nil end
    if fadSpeedConn then fadSpeedConn:Disconnect(); fadSpeedConn=nil end
    fadMoving = false
    fadWaiting = false
    fadGrabDone= false
    Enabled.FullAutoDuel = false
    if VisualSetters and VisualSetters.FullAutoDuel then VisualSetters.FullAutoDuel(false, true) end
end
local function fadMoveLoop()
    if fadMoveConn then fadMoveConn:Disconnect() end
    fadMoveConn = RunService.Stepped:Connect(function()
        if not fadMoving or fadWaiting then return end
        local c = Player.Character if not c then return end
        local root = c:FindFirstChild("HumanoidRootPart") if not root then return end
        local wp = fadWaypoints[fadCurrent]
        local dist = (root.Position - wp.position).Magnitude
        if dist < 5 then
            if (fadCurrent == 4 or fadCurrent == 6) and not fadGrabDone then
                fadWaiting = true
                root.AssemblyLinearVelocity = Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
                local c2 = Player.Character if c2 then local h=c2:FindFirstChildOfClass("Humanoid") if h then h:Move(Vector3.zero,false) end end
                return
            end
            if fadCurrent == #fadWaypoints then
                fadStop(); return
            end
            fadCurrent += 1
        else
            local dir = (wp.position - root.Position)
            local md = Vector3.new(dir.X, 0, dir.Z).Unit
            local hum = c:FindFirstChildOfClass("Humanoid")
            if hum then hum:Move(md, false) end
            root.AssemblyLinearVelocity = Vector3.new(md.X*wp.speed, root.AssemblyLinearVelocity.Y, md.Z*wp.speed)
        end
    end)
end
local function startFullAutoDuel()
    local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    fadMoving = true
    fadGrabDone = false
    fadCurrent = 1
    if (root.Position - Vector3.new(-475,-7,96)).Magnitude > (root.Position - Vector3.new(-474,-7,23)).Magnitude then
        fadWaypoints = {
            {position=Vector3.new(-475,-7,96), speed=59},
            {position=Vector3.new(-483,-5,95), speed=59},
            {position=Vector3.new(-487,-5,95), speed=55},
            {position=Vector3.new(-492,-5,95), speed=55},
            {position=Vector3.new(-473,-7,95), speed=29},
            {position=Vector3.new(-473,-7,11), speed=29},
        }
    else
        fadWaypoints = {
            {position=Vector3.new(-474,-7,23), speed=55},
            {position=Vector3.new(-484,-5,24), speed=55},
            {position=Vector3.new(-488,-5,24), speed=55},
            {position=Vector3.new(-493,-5,25), speed=55},
            {position=Vector3.new(-473,-7,25), speed=29},
            {position=Vector3.new(-474,-7,112), speed=29},
        }
    end
    if fadSpeedConn then fadSpeedConn:Disconnect() end
    fadSpeedConn = RunService.Heartbeat:Connect(function()
        if not fadWaiting or fadGrabDone then return end
        local c = Player.Character if not c then return end
        local hum = c:FindFirstChildOfClass("Humanoid") if not hum then return end
        if hum.WalkSpeed < 23 then
            task.wait(0.3)
            fadWaiting = false
            fadGrabDone = true
            if fadCurrent < #fadWaypoints then fadCurrent += 1 end
        end
    end)
    fadMoveLoop()
end
local function stopFullAutoDuel()
    fadStop()
end
local function startAntiRagdoll()
    if Connections.antiRagdoll then return end
    Connections.antiRagdoll = RunService.Heartbeat:Connect(function()
        if not Enabled.AntiRagdoll then return end
        local char=Player.Character if not char then return end
        local root=char:FindFirstChild("HumanoidRootPart")
        local hum=char:FindFirstChildOfClass("Humanoid")
        if hum then
            local s=hum:GetState()
            if s==Enum.HumanoidStateType.Physics or s==Enum.HumanoidStateType.Ragdoll or s==Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.Running)
                workspace.CurrentCamera.CameraSubject=hum
                pcall(function()
                    local pm=Player.PlayerScripts:FindFirstChild("PlayerModule")
                    if pm then require(pm:FindFirstChild("ControlModule")):Enable() end
                end)
                if root then root.Velocity=Vector3.zero; root.RotVelocity=Vector3.zero end
            end
        end
        for _,obj in ipairs(char:GetDescendants()) do
            if obj:IsA("Motor6D") and not obj.Enabled then obj.Enabled=true end
        end
    end)
end
local function stopAntiRagdoll()
    if Connections.antiRagdoll then Connections.antiRagdoll:Disconnect(); Connections.antiRagdoll=nil end
end
--nagiontop
local function startSpeedWhileStealing()
    if Connections.speedWhileStealing then return end
    Connections.speedWhileStealing = RunService.Heartbeat:Connect(function()
        if not Enabled.SpeedWhileStealing or not Player:GetAttribute("Stealing") then return end
        local c=Player.Character if not c then return end
        local h=c:FindFirstChild("HumanoidRootPart") if not h then return end
        local md=getMovementDirection()
        if md.Magnitude > 0.1 then
            h.AssemblyLinearVelocity=Vector3.new(md.X*Values.StealingSpeedValue,h.AssemblyLinearVelocity.Y,md.Z*Values.StealingSpeedValue)
        end
    end)
end
local function stopSpeedWhileStealing()
    if Connections.speedWhileStealing then Connections.speedWhileStealing:Disconnect(); Connections.speedWhileStealing=nil end
end
-- AUTO GRAB
local ProgressBarFill, ProgressPercentLabel
local isStealing = false
local stealStartTime = nil
local progressConnection = nil
local StealData = {}
local function isMyPlotByName(pn)
    local plots=workspace:FindFirstChild("Plots") if not plots then return false end
    local plot=plots:FindFirstChild(pn) if not plot then return false end
    local sign=plot:FindFirstChild("PlotSign")
    if sign then
        local yb=sign:FindFirstChild("YourBase")
        if yb and yb:IsA("BillboardGui") then return yb.Enabled==true end
    end
    return false
end
local function findNearestPrompt()
    local h=Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
    if not h then return nil end
    local plots=workspace:FindFirstChild("Plots") if not plots then return nil end
    local np,nd,nn=nil,math.huge,nil
    for _,plot in ipairs(plots:GetChildren()) do
        if isMyPlotByName(plot.Name) then continue end
        local podiums=plot:FindFirstChild("AnimalPodiums") if not podiums then continue end
        for _,pod in ipairs(podiums:GetChildren()) do
            pcall(function()
                local base=pod:FindFirstChild("Base")
                local spawn=base and base:FindFirstChild("Spawn")
                if spawn then
                    local dist=(spawn.Position-h.Position).Magnitude
                    if dist<nd and dist<=Values.STEAL_RADIUS then
                        local att=spawn:FindFirstChild("PromptAttachment")
                        if att then
                            for _,ch in ipairs(att:GetChildren()) do
                                if ch:IsA("ProximityPrompt") then np,nd,nn=ch,dist,pod.Name; break end
                            end
                        end
                    end
                end
            end)
        end
    end
    return np,nd,nn
end
local function ResetProgressBar()
    if ProgressPercentLabel then ProgressPercentLabel.Text="0%" end
    if ProgressBarFill then ProgressBarFill.Size=UDim2.new(0,0,1,0) end
end
local function executeSteal(prompt,name)
    if isStealing then return end
    if not StealData[prompt] then
        StealData[prompt]={hold={},trigger={},ready=true}
        pcall(function()
            if getconnections then
                for _,c in ipairs(getconnections(prompt.PromptButtonHoldBegan)) do
                    if c.Function then table.insert(StealData[prompt].hold,c.Function) end
                end
                for _,c in ipairs(getconnections(prompt.Triggered)) do
                    if c.Function then table.insert(StealData[prompt].trigger,c.Function) end
                end
            end
        end)
    end
    local data=StealData[prompt]
    if not data.ready then return end
    data.ready=false; isStealing=true; stealStartTime=tick()
    if progressConnection then progressConnection:Disconnect() end
    progressConnection=RunService.Heartbeat:Connect(function()
        if not isStealing then progressConnection:Disconnect(); return end
        local prog=math.clamp((tick()-stealStartTime)/Values.STEAL_DURATION,0,1)
        if ProgressBarFill then ProgressBarFill.Size=UDim2.new(prog,0,1,0) end
        if ProgressPercentLabel then ProgressPercentLabel.Text=math.floor(prog*100).."%" end
    end)
    task.spawn(function()
        for _,f in ipairs(data.hold) do task.spawn(f) end
        task.wait(Values.STEAL_DURATION)
        for _,f in ipairs(data.trigger) do task.spawn(f) end
        if progressConnection then progressConnection:Disconnect() end
        ResetProgressBar(); data.ready=true; task.wait(0.3); isStealing=false
    end)
end
local function startAutoSteal()
    if Connections.autoSteal then return end
    Connections.autoSteal=RunService.Heartbeat:Connect(function()
        if not Enabled.AutoSteal or isStealing then return end
        local p,_,n=findNearestPrompt()
        if p then executeSteal(p,n) end
    end)
end
local function stopAutoSteal()
    if Connections.autoSteal then Connections.autoSteal:Disconnect(); Connections.autoSteal=nil end
    isStealing=false; ResetProgressBar()
end
local savedAnimations={}
local function startUnwalk()
    local c=Player.Character if not c then return end
    local hum=c:FindFirstChildOfClass("Humanoid")
    if hum then for _,t in ipairs(hum:GetPlayingAnimationTracks()) do t:Stop() end end
    local anim=c:FindFirstChild("Animate")
    if anim then savedAnimations.Animate=anim:Clone(); anim:Destroy() end
end
local function stopUnwalk()
    local c=Player.Character
    if c and savedAnimations.Animate then savedAnimations.Animate:Clone().Parent=c; savedAnimations.Animate=nil end
end
-- ============================================================
-- OPTIMIZER + XRAY CON AMBIENTE SCURO
-- ============================================================
local originalTransparency = {}
local xrayEnabled = false
local originalBrightness = Lighting.Brightness
local originalAmbient = Lighting.Ambient
local originalOutdoorAmbient = Lighting.OutdoorAmbient
local originalColorShift_Top = Lighting.ColorShift_Top
local originalColorShift_Bottom = Lighting.ColorShift_Bottom
local originalGlobalShadows = Lighting.GlobalShadows
local function enableOptimizer()
    if getgenv and getgenv().OPTIMIZER_ACTIVE then return end
    if getgenv then getgenv().OPTIMIZER_ACTIVE = true end
   
    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
    end)
   
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            pcall(function()
                if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
                    obj:Destroy()
                elseif obj:IsA("BasePart") then
                    obj.CastShadow = false
                    obj.Material = Enum.Material.Plastic
                end
            end)
        end
    end)
   
    pcall(function()
        for _, p in ipairs(Players:GetPlayers()) do
            local char = p.Character
            if char then
                for _, obj in ipairs(char:GetChildren()) do
                    pcall(function()
                        if obj:IsA("Accessory") or obj:IsA("Hat") or obj:IsA("ShirtGraphic") then
                            obj:Destroy()
                        elseif obj:IsA("Shirt") or obj:IsA("Pants") then
                            obj:Destroy()
                        elseif obj:IsA("SpecialMesh") then
                            obj:Destroy()
                        end
                    end)
                end
                for _, obj in ipairs(char:GetDescendants()) do
                    pcall(function()
                        if obj:IsA("SpecialMesh") and obj.Parent and obj.Parent:IsA("BasePart") then
                            local pname = obj.Parent.Name
                            if pname ~= "HumanoidRootPart" then
                                obj.MeshId = ""
                                obj.TextureId = ""
                            end
                        end
                        if obj:IsA("Decal") or obj:IsA("Texture") then
                            obj:Destroy()
                        end
                    end)
                end
            end
        end
    end)
   
    xrayEnabled = true
    pcall(function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("BasePart") and obj.Anchored and (obj.Name:lower():find("base") or (obj.Parent and obj.Parent.Name:lower():find("base"))) then
                originalTransparency[obj] = obj.LocalTransparencyModifier
                obj.LocalTransparencyModifier = 0.85
            end
        end
    end)
end
local function disableOptimizer()
local abActive = false
local _abMoveConn, _abNdConn, _abNdHumConn, _abTarget
local abVisualSetter = nil
local function _abApplyNoDie(char)
    if _abNdConn then _abNdConn:Disconnect(); _abNdConn = nil end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn = nil end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    pcall(function() hum.MaxHealth = math.huge end)
    pcall(function() hum.Health = math.huge end)
    _abNdHumConn = hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not abActive then return end
        pcall(function() if hum.Health < 1 then hum.Health = hum.MaxHealth end end)
    end)
    _abNdConn = RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            if not hum or not hum.Parent then return end
            if hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
            local s = hum:GetState()
            if s == Enum.HumanoidStateType.Dead or s == Enum.HumanoidStateType.Ragdoll or s == Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end)
end
local function _abStop()
    if _abMoveConn then _abMoveConn:Disconnect(); _abMoveConn = nil end
    if _abNdConn then _abNdConn:Disconnect(); _abNdConn = nil end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn = nil end
    _abTarget = nil
    pcall(function()
        local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.MaxHealth = 100; hum:Move(Vector3.zero, false) end
    end)
end
local function _abStart()
    _abStop()
    local char = Player.Character
    if char then _abApplyNoDie(char) end
    _abMoveConn = RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            local myChar = Player.Character if not myChar then return end
            local myHRP = myChar:FindFirstChild("HumanoidRootPart")
            local myHum = myChar:FindFirstChildOfClass("Humanoid")
            if not myHRP or not myHum then return end
            local nearest, bestDist = nil, math.huge
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= Player and p.Character then
                    local oh = p.Character:FindFirstChild("HumanoidRootPart")
                    if oh then
                        local d = (myHRP.Position - oh.Position).Magnitude
                        if d < bestDist then bestDist = d; nearest = p end
                    end
                end
            end
            _abTarget = nearest
            if not _abTarget or not _abTarget.Character then return end
            local tHRP = _abTarget.Character:FindFirstChild("HumanoidRootPart")
            if not tHRP then return end
            local flat = Vector3.new((tHRP.Position - myHRP.Position).X, 0, (tHRP.Position - myHRP.Position).Z)
            if flat.Magnitude < 3 then myHum:Move(Vector3.zero, false); return end
            local unit = flat.Unit
            myHum:Move(unit, false)
            myHRP.AssemblyLinearVelocity = Vector3.new(unit.X * Values.BoostSpeed, myHRP.AssemblyLinearVelocity.Y, unit.Z * Values.BoostSpeed)
            pcall(function() myHRP.CFrame = CFrame.new(myHRP.Position, myHRP.Position + flat) end)
        end)
    end)
end
local function abToggle()
    abActive = not abActive
    if abActive then _abStart() else _abStop() end
    if abVisualSetter then abVisualSetter(abActive) end
end
Player.CharacterAdded:Connect(function(nc)
    if not abActive then return end
    task.wait(0.5)
    _abApplyNoDie(nc)
    _abStart()
end)
    if getgenv then getgenv().OPTIMIZER_ACTIVE = false end
   
    pcall(function()
        Lighting.Brightness = originalBrightness
        Lighting.Ambient = originalAmbient
        Lighting.OutdoorAmbient = originalOutdoorAmbient
        Lighting.ColorShift_Top = originalColorShift_Top
        Lighting.ColorShift_Bottom = originalColorShift_Bottom
        Lighting.GlobalShadows = originalGlobalShadows
        settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic
    end)
   
    if xrayEnabled then
        for part, v in pairs(originalTransparency) do
            if part then
                part.LocalTransparencyModifier = v
            end
        end
        originalTransparency = {}
        xrayEnabled = false
    end
end
local function _abApplyNoDie(char)
    if _abNdConn then _abNdConn:Disconnect(); _abNdConn=nil end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn=nil end
    local hum=char and char:FindFirstChildOfClass("Humanoid") if not hum then return end
    pcall(function() hum.MaxHealth=math.huge end); pcall(function() hum.Health=math.huge end)
    _abNdHumConn=hum:GetPropertyChangedSignal("Health"):Connect(function()
        if not abActive then return end
        pcall(function() if hum.Health<1 then hum.Health=hum.MaxHealth end end)
    end)
    _abNdConn=RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            if not hum or not hum.Parent then return end
            if hum.Health<hum.MaxHealth then hum.Health=hum.MaxHealth end
            local s=hum:GetState()
            if s==Enum.HumanoidStateType.Dead or s==Enum.HumanoidStateType.Ragdoll or s==Enum.HumanoidStateType.FallingDown then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end)
    end)
end
local function _abStop()
    if _abMoveConn then _abMoveConn:Disconnect(); _abMoveConn=nil end
    if _abNdConn then _abNdConn:Disconnect(); _abNdConn=nil end
    if _abNdHumConn then _abNdHumConn:Disconnect(); _abNdHumConn=nil end
    _abTarget=nil
    pcall(function()
        local hum=Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.MaxHealth=100; hum:Move(Vector3.zero,false) end
    end)
end
local function _abStart()
    _abStop()
    local char=Player.Character if char then _abApplyNoDie(char) end
    _abMoveConn=RunService.Heartbeat:Connect(function()
        if not abActive then return end
        pcall(function()
            local myChar=Player.Character if not myChar then return end
            local myHRP=myChar:FindFirstChild("HumanoidRootPart")
            local myHum=myChar:FindFirstChildOfClass("Humanoid")
            if not myHRP or not myHum then return end
            local nearest,bestDist=nil,math.huge
            for _,p in ipairs(Players:GetPlayers()) do
                if p~=Player and p.Character then
                    local oh=p.Character:FindFirstChild("HumanoidRootPart")
                    if oh then local d=(myHRP.Position-oh.Position).Magnitude if d<bestDist then bestDist=d; nearest=p end end
                end
            end
            _abTarget=nearest
            if not _abTarget or not _abTarget.Character then return end
            local tHRP=_abTarget.Character:FindFirstChild("HumanoidRootPart") if not tHRP then return end
            local flat=Vector3.new((tHRP.Position-myHRP.Position).X,0,(tHRP.Position-myHRP.Position).Z)
            if flat.Magnitude<3 then myHum:Move(Vector3.zero,false); return end
            local unit=flat.Unit; myHum:Move(unit,false)
            myHRP.AssemblyLinearVelocity=Vector3.new(unit.X*Values.BoostSpeed,myHRP.AssemblyLinearVelocity.Y,unit.Z*Values.BoostSpeed)
            pcall(function() myHRP.CFrame=CFrame.new(myHRP.Position,myHRP.Position+flat) end)
        end)
    end)
end
local function abToggle()
    abActive=not abActive
    if abActive then _abStart() else _abStop() end
    if abVisualSetter then abVisualSetter(abActive) end
end
Player.CharacterAdded:Connect(function(nc)
    if not abActive then return end
    task.wait(0.5); _abApplyNoDie(nc); _abStart()
end)
-- ============================================================
-- SPEED LABEL ABOVE CHARACTER
-- ============================================================
local speedBillboard = nil
local speedTextLabel = nil
local function createSpeedLabel(char)
    if speedBillboard then speedBillboard:Destroy(); speedBillboard=nil; speedTextLabel=nil end
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local bb = Instance.new("BillboardGui")
    bb.Name = "Nagi_SpeedLabel"; bb.AlwaysOnTop = false
    bb.Size = UDim2.new(0, 150, 0, 40); bb.StudsOffset = Vector3.new(0, 3.2, 0)
    bb.MaxDistance = 60; bb.Parent = hrp
    local lbl = Instance.new("TextLabel", bb)
    lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1
    lbl.Text = "Speed: 0.0"; lbl.TextColor3 = Color3.fromRGB(0, 220, 255)
    lbl.TextStrokeColor3 = Color3.fromRGB(0, 80, 120); lbl.TextStrokeTransparency = 0.01
    lbl.Font = Enum.Font.GothamBlack; lbl.TextSize = 45
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    speedBillboard = bb; speedTextLabel = lbl
end
task.spawn(function() task.wait(1); createSpeedLabel(Player.Character) end)
Player.CharacterAdded:Connect(function(char) task.wait(0.5); createSpeedLabel(char) end)
RunService.Heartbeat:Connect(function()
    if not speedTextLabel then return end
    pcall(function()
        local char = Player.Character if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart") if not hrp then return end
        local vel = hrp.AssemblyLinearVelocity
        local horizontalSpeed = Vector3.new(vel.X, 0, vel.Z).Magnitude
        speedTextLabel.Text = "Speed: " .. string.format("%.1f", horizontalSpeed)
    end)
end)
-- ============================================================
-- GUI - STILE COMPATTO COME IMMAGINE
-- ============================================================
local isMobile = UserInputService.TouchEnabled
local GS = isMobile and 0.35 or 1 -- 35% della dimensione normale (molto piccola)
local function onTap(btn, cb)
    if isMobile then
        btn.Activated:Connect(cb)
    else
        btn.MouseButton1Click:Connect(cb)
    end
end
local C = {
    bg         = Color3.fromRGB(28, 30, 35),
    bgRow      = Color3.fromRGB(38, 41, 48),
    white      = Color3.fromRGB(235, 235, 240),
    dim        = Color3.fromRGB(170, 175, 185),
    muted      = Color3.fromRGB(110, 115, 125),
    off        = Color3.fromRGB(50, 54, 62),
    accent     = Color3.fromRGB(80, 200, 220),   -- ciano tenuto ma meno saturo
    accentGold = Color3.fromRGB(200, 165, 90),
    buttonBg   = Color3.fromRGB(45, 48, 56),
    buttonBorder = Color3.fromRGB(70, 180, 195),
    badge      = Color3.fromRGB(45, 48, 56),
    badgeActive = Color3.fromRGB(70, 180, 195),
    neonBorder = Color3.fromRGB(60, 160, 175),
    sliderBoost  = Color3.fromRGB(70, 180, 195),
    sliderGravity = Color3.fromRGB(200, 165, 90),
    danger  = Color3.fromRGB(190, 65, 65),
    success = Color3.fromRGB(65, 170, 90),
}
local WIN_W = isMobile and 220 or math.floor(370*GS)
local WIN_H = isMobile and 480 or math.floor(650*GS)
local CR = isMobile and 4 or 5
local sg = Instance.new("ScreenGui")
sg.Name="ZAY_CLEAN"; sg.ResetOnSpawn=false
sg.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
sg.Parent=Player.PlayerGui
local function playSound(id,vol,spd)
    pcall(function()
        local s=Instance.new("Sound",SoundService)
        s.SoundId=id; s.Volume=vol or 0.3; s.PlaybackSpeed=spd or 1
        s:Play(); game:GetService("Debris"):AddItem(s,1)
    end)
end
local function rc(inst, r)
    local c = Instance.new("UICorner", inst); c.CornerRadius = UDim.new(0, r or CR)
end
local function st(inst, thick, col, trans)
    local s = Instance.new("UIStroke", inst)
    s.Thickness=thick or 2; s.Color=col or C.white; s.Transparency=trans or 0
    s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
end
local main = Instance.new("Frame", sg)
main.Name = "ZAY_Main"
main.Size = UDim2.new(0, WIN_W, 0, WIN_H)
main.Position = isMobile and UDim2.new(0.5, -WIN_W/2, 0.15, 0) or UDim2.new(1, -(WIN_W+16), 0, 16)main.BackgroundColor3 = C.bg
main.BackgroundTransparency = 0 -- ← Cambiato qui: 0 = totalmente opaco
main.BorderSizePixel = 0
main.Active = true
main.Draggable = not isMobile
rc(main, CR)
main.ClipsDescendants = true
st(main, 1, C.accent, 0.25)  -- Bordo più sottile e meno appariscente
if isMobile then
    local mobDragging = false
    local mobDragStart, mobFrameStart
    local titleHitbox = Instance.new("TextButton", main)
    titleHitbox.Size = UDim2.new(1,0,0,32)
    titleHitbox.Position = UDim2.new(0,0,0,0)
    titleHitbox.BackgroundTransparency = 1; titleHitbox.Text = ""
    titleHitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then
            mobDragging = true
            mobDragStart = inp.Position
            mobFrameStart = main.Position
        end
    end)
-- ============================================================
-- BOTTONE MINIMIZZA VIOLA (VERSIONE COMPATTA)
-- ============================================================
local minimizeSimple = Instance.new("TextButton")
minimizeSimple.Size = UDim2.new(0, 28, 0, 28)
minimizeSimple.Position = UDim2.new(1, -68, 0, 6) -- accanto alla X (che sta a -36)
minimizeSimple.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
minimizeSimple.Text = "−"
minimizeSimple.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeSimple.Font = Enum.Font.GothamBold
minimizeSimple.TextSize = 20
minimizeSimple.BorderSizePixel = 0
minimizeSimple.Parent = main
local minimizeCorner = Instance.new("UICorner")
minimizeCorner.CornerRadius = UDim.new(0, 8)
minimizeCorner.Parent = minimizeSimple
local minimized = false
local originalHeight = main.Size.Y.Offset
local contentFrame = scroll -- lo scrolling frame
minimizeSimple.MouseButton1Click:Connect(function()
    minimized = not minimized
   
    local targetHeight = minimized and 38 or originalHeight
    local targetTrans = minimized and 1 or 0
   
    TweenService:Create(main, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
        Size = UDim2.new(0, WIN_W, 0, targetHeight)
    }):Play()
   
    TweenService:Create(contentFrame, TweenInfo.new(0.25), {
        BackgroundTransparency = targetTrans
    }):Play()
   
    minimizeSimple.Text = minimized and "+" or "−"
   
    if minimized then
        contentFrame.Visible = false
    else
        contentFrame.Visible = true
    end
   
    playSound("rbxassetid://6895079813", 0.3, minimized and 0.9 or 1.1)
end)
minimizeSimple.MouseEnter:Connect(function()
    TweenService:Create(minimizeSimple, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(170, 70, 240)
    }):Play()
end)
minimizeSimple.MouseLeave:Connect(function()
    TweenService:Create(minimizeSimple, TweenInfo.new(0.15), {
        BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    }):Play()
end)
    titleHitbox.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then mobDragging = false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if mobDragging and inp.UserInputType == Enum.UserInputType.Touch then
            local delta = inp.Position - mobDragStart
            main.Position = UDim2.new(
                mobFrameStart.X.Scale, mobFrameStart.X.Offset + delta.X,
                mobFrameStart.Y.Scale, mobFrameStart.Y.Offset + delta.Y
            )
        end
    end)
end
-- BARRA BIANCA IN ALTO A SINISTRA
-- BARRA PICCOLA ARROTONDATA AFFIANCO AL TITOLO
-- BARRA PICCOLA ARROTONDATA AFFIANCO AL TITOLO (main gui)
local whiteBar = Instance.new("Frame", main)
whiteBar.Size = UDim2.new(0, 3, 0, 16)
whiteBar.Position = UDim2.new(0, 10, 0, 8)
whiteBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
whiteBar.BorderSizePixel = 0
local whiteBarCorner = Instance.new("UICorner", whiteBar)
whiteBarCorner.CornerRadius = UDim.new(0, 4)
-- TITOLO PICCOLO
local titleTxt = Instance.new("TextLabel", main)
titleTxt.Size=UDim2.new(1,0,0,32); titleTxt.Position=UDim2.new(0,18,0,0)
titleTxt.BackgroundTransparency=1; titleTxt.Text="Vortex Hub"; titleTxt.TextColor3=C.white
titleTxt.Font=Enum.Font.GothamBlack; titleTxt.TextSize=math.floor(14*GS)
titleTxt.TextXAlignment=Enum.TextXAlignment.Left; titleTxt.TextYAlignment=Enum.TextYAlignment.Center
-- VERSIONE
local versionTxt = Instance.new("TextLabel", main)
versionTxt.Size=UDim2.new(0,60,0,32); versionTxt.Position=UDim2.new(1,-70,0,0)
versionTxt.BackgroundTransparency=1; versionTxt.Text="v8.34"; versionTxt.TextColor3=C.dim
versionTxt.Font=Enum.Font.GothamMedium; versionTxt.TextSize=math.floor(10*GS)
versionTxt.TextXAlignment=Enum.TextXAlignment.Right; versionTxt.TextYAlignment=Enum.TextYAlignment.Center
-- PREMIUM LABEL
local premiumTxt = Instance.new("TextLabel", main)
premiumTxt.Size=UDim2.new(0,70,0,32); premiumTxt.Position=UDim2.new(1,-140,0,0)
premiumTxt.BackgroundTransparency=1; premiumTxt.Text="Premium v1"; premiumTxt.TextColor3=C.dim
premiumTxt.Font=Enum.Font.GothamMedium; premiumTxt.TextSize=math.floor(10*GS)
premiumTxt.TextXAlignment=Enum.TextXAlignment.Right; premiumTxt.TextYAlignment=Enum.TextYAlignment.Center
local divider = Instance.new("Frame", main)
divider.Size=UDim2.new(1,-16,0,1); divider.Position=UDim2.new(0,8,0,32)
divider.BackgroundColor3=C.accent; divider.BorderSizePixel=0
local SCROLL_Y = 38
local scroll = Instance.new("ScrollingFrame", main)
scroll.Size=UDim2.new(1,0,0,WIN_H-SCROLL_Y-8); scroll.Position=UDim2.new(0,0,0,SCROLL_Y)
scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0
scroll.ScrollBarThickness=3; scroll.ScrollBarImageColor3=C.dim
scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
scroll.ScrollingDirection=Enum.ScrollingDirection.Y
-- PALLINI DOPO SCROLL E DIVIDER
local CBW = math.floor(12*GS)
local DOT_GAP = 24
local dotsFrame = Instance.new("Frame", main)
dotsFrame.Size = UDim2.new(0, DOT_GAP*2 + CBW*3, 0, 32)
dotsFrame.Position = UDim2.new(0.5, -((DOT_GAP*2 + CBW*3)/2), 0, 0)
dotsFrame.BackgroundTransparency = 1
dotsFrame.BorderSizePixel = 0
dotsFrame.Active = false
dotsFrame.ZIndex = 20
local closeBtn = Instance.new("TextButton", dotsFrame)
closeBtn.Size = UDim2.new(0, CBW, 0, CBW)
closeBtn.Position = UDim2.new(0, 0, 0.5, -CBW/2)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 75, 75)
closeBtn.Text = ""; closeBtn.BorderSizePixel = 0; closeBtn.ZIndex = 20
rc(closeBtn, CBW/2)
closeBtn.MouseEnter:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 120, 120)}):Play()
end)
closeBtn.MouseLeave:Connect(function()
    TweenService:Create(closeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 75, 75)}):Play()
end)
local minimizeBtn = Instance.new("TextButton", dotsFrame)
minimizeBtn.Size = UDim2.new(0, CBW, 0, CBW)
minimizeBtn.Position = UDim2.new(0, DOT_GAP, 0.5, -CBW/2)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 190, 0)
minimizeBtn.Text = ""; minimizeBtn.BorderSizePixel = 0; minimizeBtn.ZIndex = 20
rc(minimizeBtn, CBW/2)
minimizeBtn.MouseEnter:Connect(function()
    TweenService:Create(minimizeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 220, 80)}):Play()
end)
minimizeBtn.MouseLeave:Connect(function()
    TweenService:Create(minimizeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 190, 0)}):Play()
end)
local greenDot = Instance.new("Frame", dotsFrame)
greenDot.Size = UDim2.new(0, CBW, 0, CBW)
greenDot.Position = UDim2.new(0, DOT_GAP*2, 0.5, -CBW/2)
greenDot.BackgroundColor3 = Color3.fromRGB(50, 210, 100)
greenDot.BorderSizePixel = 0; greenDot.ZIndex = 20
rc(greenDot, CBW/2)
local minimized = false
local originalHeight = WIN_H
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        scroll.Visible = false
        divider.Visible = false
        TweenService:Create(main, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, WIN_W, 0, 34)
        }):Play()
    else
        scroll.Visible = true
        divider.Visible = true
        TweenService:Create(main, TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, WIN_W, 0, originalHeight)
        }):Play()
    end
    playSound("rbxassetid://6895079813", 0.3, minimized and 0.9 or 1.1)
end)
scroll.Size=UDim2.new(1,0,0,WIN_H-SCROLL_Y-8); scroll.Position=UDim2.new(0,0,0,SCROLL_Y)
scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0
scroll.ScrollBarThickness=3; scroll.ScrollBarImageColor3=C.dim
scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y
scroll.ScrollingDirection=Enum.ScrollingDirection.Y
local layout = Instance.new("UIListLayout", scroll)
layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Padding=UDim.new(0,4)
local pad = Instance.new("UIPadding", scroll)
pad.PaddingTop=UDim.new(0,6); pad.PaddingBottom=UDim.new(0,6)
pad.PaddingLeft=UDim.new(0,6); pad.PaddingRight=UDim.new(0,6)
VisualSetters = {}
local SliderSetters = {}
local waitingForKeybind = nil
local KeyBindBtns = {}
local ROW_H = isMobile and 26 or 34
local SL_H = isMobile and 38 or 48
local function createSectionHeader(order, txt)
    local w = Instance.new("Frame", scroll)
    w.Size = UDim2.new(1, 0, 0, 22)
    w.BackgroundTransparency = 1
    w.LayoutOrder = order
    local lineLeft = Instance.new("Frame", w)
    lineLeft.Size = UDim2.new(0.5, -40, 0, 1)
    lineLeft.Position = UDim2.new(0, 0, 0.5, 0)
    lineLeft.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
    lineLeft.BackgroundTransparency = 0.4
    lineLeft.BorderSizePixel = 0
    local lbl = Instance.new("TextLabel", w)
    lbl.Size = UDim2.new(0, 80, 1, 0)
    lbl.Position = UDim2.new(0.5, -40, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = Color3.fromRGB(100, 200, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    local lineRight = Instance.new("Frame", w)
    lineRight.Size = UDim2.new(0.5, -40, 0, 1)
    lineRight.Position = UDim2.new(0.5, 40, 0.5, 0)
    lineRight.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
    lineRight.BackgroundTransparency = 0.4
    lineRight.BorderSizePixel = 0
end
local KB_W = 44
local KB_H = 20
local function createKeybindBadge(parent, keybindKey)
    if not keybindKey then return nil end
    local kc0 = KEYBINDS[keybindKey]
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0, KB_W, 0, KB_H)
    btn.Position = UDim2.new(1, -(KB_W + 6), 0.5, -KB_H/2)
    btn.BackgroundColor3 = C.badge
    btn.Text = (kc0 == Enum.KeyCode.Unknown) and "—" or kc0.Name
    btn.TextColor3 = C.white
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 9
    btn.BorderSizePixel = 0
    rc(btn, 4)
    st(btn, 1, C.dim, 0.4)
    KeyBindBtns[keybindKey] = btn
    btn.MouseButton1Click:Connect(function()
        if waitingForKeybind == keybindKey then
            waitingForKeybind = nil
            local kc2 = KEYBINDS[keybindKey]
            btn.Text = (kc2 == Enum.KeyCode.Unknown) and "—" or kc2.Name
            TweenService:Create(btn, TweenInfo.new(0.15), {
                BackgroundColor3 = armedKeybinds[keybindKey] and C.accent or C.badge
            }):Play()
            return
        end
        if KEYBINDS[keybindKey] ~= Enum.KeyCode.Unknown then
            armedKeybinds[keybindKey] = not armedKeybinds[keybindKey]
            local armed = armedKeybinds[keybindKey]
            TweenService:Create(btn, TweenInfo.new(0.15), {
                BackgroundColor3 = armed and C.accent or C.badge
            }):Play()
            playSound("rbxassetid://6895079813", 0.3, armed and 1.2 or 0.8)
            return
        end
        if waitingForKeybind then
            local prev = KeyBindBtns[waitingForKeybind]
            if prev then
                local pkc = KEYBINDS[waitingForKeybind]
                prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
            end
        end
        waitingForKeybind = keybindKey
        btn.Text = "?"
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C.badgeActive}):Play()
        playSound("rbxassetid://6895079813", 0.3, 1.5)
    end)
    btn.MouseButton2Click:Connect(function()
        KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
        btn.Text = "—"
        waitingForKeybind = nil
        TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
    end)
    return btn
end
local function createToggle(order, labelTxt, enabledKey, callback, _unused, keybindKey)
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1,0,0,ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = order
    -- Angoli rotondi tipo cilindro
    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 5)
    -- Bordo neon viola chiarissimo
    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 0.7
    stroke.Color = C.neonBorder
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local PW = 38
    local rightReserve = 8 + PW + (keybindKey and (6 + KB_W) or 0) + 8
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -(8 + rightReserve), 1, 0)
    lbl.Position = UDim2.new(0,8,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = C.dim
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local isOn = Enabled[enabledKey] or false
    -- Pill toggle
    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0, PW, 0, 22)
    pill.Position = UDim2.new(1, -(PW+8), 0.5, -11)
    pill.BackgroundColor3 = isOn and C.accent or C.off
    pill.BorderSizePixel = 0
    local pillCorner = Instance.new("UICorner", pill)
    pillCorner.CornerRadius = UDim.new(0, 11)
    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = isOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = isOn and C.white or C.dim
    knob.BorderSizePixel = 0
    local knobCorner = Instance.new("UICorner", knob)
    knobCorner.CornerRadius = UDim.new(0, 8)
    -- Keybind badge
    if keybindKey then
        local kbBtn = Instance.new("TextButton", row)
        kbBtn.Size = UDim2.new(0, KB_W, 0, KB_H)
        kbBtn.Position = UDim2.new(1, -(PW + 8 + 6 + KB_W), 0.5, -KB_H/2)
        kbBtn.BackgroundColor3 = C.badge
        kbBtn.Text = (KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[keybindKey].Name
        kbBtn.TextColor3 = C.white
        kbBtn.Font = Enum.Font.GothamBold
        kbBtn.TextSize = 9
        kbBtn.BorderSizePixel = 0
        rc(kbBtn, 4)
        st(kbBtn, 1, C.dim, 0.4)
        KeyBindBtns[keybindKey] = kbBtn
        kbBtn.MouseButton1Click:Connect(function()
            if waitingForKeybind == keybindKey then
                waitingForKeybind = nil
                kbBtn.Text = (KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[keybindKey].Name
                TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
                return
            end
            if waitingForKeybind then
                local prev = KeyBindBtns[waitingForKeybind]
                if prev then
                    local pkc = KEYBINDS[waitingForKeybind]
                    prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                    TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
                end
            end
            waitingForKeybind = keybindKey
            kbBtn.Text = "?"
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badgeActive}):Play()
        end)
        kbBtn.MouseButton2Click:Connect(function()
            KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
            kbBtn.Text = "—"
            waitingForKeybind = nil
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
        end)
    end
    local function setVisual(state, skipCB)
        isOn = state
        TweenService:Create(pill, TweenInfo.new(0.18), {BackgroundColor3 = isOn and C.accent or C.off}):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
            BackgroundColor3 = isOn and C.white or C.dim,
            Position = isOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        if not skipCB then callback(isOn) end
    end
    VisualSetters[enabledKey] = setVisual
    local pillClk = Instance.new("TextButton", pill)
    pillClk.Size = UDim2.new(1,0,1,0)
    pillClk.BackgroundTransparency = 1
    pillClk.Text = ""
    pillClk.ZIndex = pill.ZIndex + 1
    local function doToggle()
        if waitingForKeybind then return end
        isOn = not isOn
        Enabled[enabledKey] = isOn
        setVisual(isOn)
        playSound("rbxassetid://6895079813", 0.3, isOn and 1.1 or 0.9)
    end
    onTap(pillClk, doToggle)
    local clk = Instance.new("TextButton", row)
    local clkWidth = keybindKey and -(PW + 8 + 6 + KB_W + 8) or -(PW + 16)
    clk.Size = UDim2.new(1, clkWidth, 1, 0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    onTap(clk, doToggle)
    return row, setVisual
end
local function createSlider(order, labelTxt, minV, maxV, valueKey, callback, customColor)
    local f = Instance.new("Frame", scroll)
    f.Size=UDim2.new(1,0,0,SL_H); f.BackgroundColor3=C.bgRow
    f.BorderSizePixel=0; f.LayoutOrder=order
    rc(f, 6); st(f, 0.8, C.border, 0.4)
    local lbl = Instance.new("TextLabel", f)
    lbl.Size=UDim2.new(0.6,0,0,16); lbl.Position=UDim2.new(0,8,0,4)
    lbl.BackgroundTransparency=1; lbl.Text=labelTxt; lbl.TextColor3=C.dim
    lbl.Font=Enum.Font.GothamMedium; lbl.TextSize=10
    local function r1(n) return math.floor(n*10+0.5)/10 end
    local function fmt(n) return string.format("%.1f",n) end
    local defVal = r1(Values[valueKey] or minV)
    local valBox = Instance.new("TextBox", f)
    valBox.Size=UDim2.new(0,46,0,18); valBox.Position=UDim2.new(1,-52,0,2)
    valBox.BackgroundColor3=C.off; valBox.Text=fmt(defVal); valBox.TextColor3=C.white
    valBox.Font=Enum.Font.GothamBold; valBox.TextSize=10
    valBox.ClearTextOnFocus=false; valBox.BorderSizePixel=0
    rc(valBox, 4)
    local track = Instance.new("Frame", f)
    track.Size=UDim2.new(1,-16,0,4); track.Position=UDim2.new(0,8,1,-12)
    track.BackgroundColor3=C.off; track.BorderSizePixel=0
    rc(track, 2)
    -- Usa colore personalizzato o default viola
    local sliderColor = customColor or C.accent
   
    local pct = math.clamp((defVal-minV)/(maxV-minV), 0, 1)
    local fill = Instance.new("Frame", track)
    fill.Size=UDim2.new(pct,0,1,0); fill.BackgroundColor3=sliderColor; fill.BorderSizePixel=0; rc(fill, 2)
    local thumb = Instance.new("Frame", track)
    thumb.Size=UDim2.new(0,12,0,12); thumb.Position=UDim2.new(pct,-6,0.5,-6)
    thumb.BackgroundColor3=sliderColor; thumb.BorderSizePixel=0
    rc(thumb, 6); st(thumb, 1, C.white, 0)
    local hitbox = Instance.new("TextButton", track)
    hitbox.Size=UDim2.new(1,0,5,0); hitbox.Position=UDim2.new(0,0,-2,0)
    hitbox.BackgroundTransparency=1; hitbox.Text=""
    local dragging = false
    local function setVal(rel)
        rel=math.clamp(rel,0,1)
        fill.Size=UDim2.new(rel,0,1,0)
        thumb.Position=UDim2.new(rel,-6,0.5,-6)
        local v=r1(math.clamp(r1(minV+(maxV-minV)*rel),minV,maxV))
        valBox.Text=fmt(v); Values[valueKey]=v; callback(v)
    end
    local function setSlider(v)
        v=r1(math.clamp(v,minV,maxV)); local r=(v-minV)/(maxV-minV)
        fill.Size=UDim2.new(r,0,1,0); thumb.Position=UDim2.new(r,-6,0.5,-6)
        valBox.Text=fmt(v); Values[valueKey]=v
    end
    SliderSetters[valueKey] = setSlider
    hitbox.MouseButton1Down:Connect(function() dragging=true end)
    hitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.Touch then dragging=true end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType==Enum.UserInputType.MouseButton1 or inp.UserInputType==Enum.UserInputType.Touch then dragging=false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType==Enum.UserInputType.MouseMovement or inp.UserInputType==Enum.UserInputType.Touch) then
            setVal((inp.Position.X-track.AbsolutePosition.X)/track.AbsoluteSize.X)
        end
    end)
    valBox.FocusLost:Connect(function()
        local n=tonumber(valBox.Text)
        if n then setSlider(r1(math.clamp(n,minV,maxV))); callback(Values[valueKey])
        else valBox.Text=fmt(Values[valueKey] or minV) end
    end)
    return f, setSlider
end
local function createButtonRow(order, txt, bgCol, strokeCol, callback)
    local f = Instance.new("Frame", scroll)
    f.Size = UDim2.new(1,0,0,38)
    f.BackgroundTransparency = 1
    f.LayoutOrder = order
    local btn = Instance.new("TextButton", f)
    btn.Size = UDim2.new(1,0,1,0)
    btn.BackgroundColor3 = Color3.fromRGB(20, 24, 36)
    btn.BackgroundTransparency = 0.35 -- ← Meno trasparente (0.35 è buono)
    btn.Text = txt
    btn.TextColor3 = C.white
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    -- Angoli molto rotondi (effetto cilindro)
    local corner = Instance.new("UICorner", btn)
    corner.CornerRadius = UDim.new(0, 14)
    -- Bordo più spesso e di colore diverso
    local stroke = Instance.new("UIStroke", btn)
    stroke.Thickness = 2.5 -- ← Bordi più spessi
    stroke.Color = C.buttonBorder -- ← Viola neon più chiaro
    stroke.Transparency = 0.3
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    onTap(btn, function() callback(btn) end)
    return f, btn
end
local PB_W = isMobile and math.floor(WIN_W * 0.95) or math.floor(340*GS)
local PB_H = isMobile and 38 or math.floor(44*GS)
local progBar = Instance.new("Frame", sg)
progBar.Size = UDim2.new(0, PB_W, 0, PB_H)
progBar.Position = isMobile and UDim2.new(0.5, -PB_W/2, 1, -50) or UDim2.new(0.5, -PB_W/2, 0.85, -PB_H/2)
progBar.BackgroundColor3 = C.bg
progBar.BorderSizePixel = 0
rc(progBar, isMobile and 10 or 20)
st(progBar, 1, C.accent, 0)

ProgressPercentLabel = Instance.new("TextLabel", progBar)
ProgressPercentLabel.Size = UDim2.new(0, 40, 0, 20)
ProgressPercentLabel.Position = UDim2.new(0, 6, 0, 2)
ProgressPercentLabel.BackgroundTransparency = 1
ProgressPercentLabel.Text = "0%"
ProgressPercentLabel.TextColor3 = C.white
ProgressPercentLabel.Font = Enum.Font.GothamBlack
ProgressPercentLabel.TextSize = isMobile and 12 or 16
ProgressPercentLabel.TextXAlignment = Enum.TextXAlignment.Left
ProgressPercentLabel.TextYAlignment = Enum.TextYAlignment.Center

local vortexText = Instance.new("TextLabel", progBar)
vortexText.Size = UDim2.new(0, 70, 0, 24)
vortexText.Position = UDim2.new(0.5, -35, 0, 2)
vortexText.BackgroundTransparency = 1
vortexText.Text = "VORTEX"
vortexText.TextColor3 = Color3.fromRGB(0, 200, 255)
vortexText.Font = Enum.Font.Garamond
vortexText.TextSize = isMobile and 13 or 18
vortexText.TextXAlignment = Enum.TextXAlignment.Center
vortexText.TextYAlignment = Enum.TextYAlignment.Center

local IW = isMobile and 32 or 38
local IH = isMobile and 20 or 24

local function makePBInput(xOffset, labelStr, valueKey, isFloat, minV, maxV)
    local holder = Instance.new("Frame", progBar)
    holder.Size = UDim2.new(0, IW, 0, IH)
    holder.Position = UDim2.new(1, -(IW + xOffset), 0, 2)
    holder.BackgroundColor3 = C.bgRow
    holder.BorderSizePixel = 0
    rc(holder, 4)
    local lbl = Instance.new("TextLabel", holder)
    lbl.Size = UDim2.new(1, 0, 0, 9)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelStr
    lbl.TextColor3 = C.muted
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 6
    lbl.TextXAlignment = Enum.TextXAlignment.Center
    local box = Instance.new("TextBox", holder)
    box.Size = UDim2.new(1, -4, 0, 11)
    box.Position = UDim2.new(0, 2, 0, 9)
    box.BackgroundTransparency = 1
    box.Text = tostring(Values[valueKey])
    box.TextColor3 = C.white
    box.Font = Enum.Font.GothamBold
    box.TextSize = isMobile and 8 or 9
    box.ClearTextOnFocus = false
    box.BorderSizePixel = 0
    box.TextXAlignment = Enum.TextXAlignment.Center
    box.FocusLost:Connect(function()
        local n = tonumber(box.Text)
        if n then
            if isFloat then n = math.clamp(math.floor(n*100+0.5)/100, minV, maxV)
            else n = math.clamp(math.floor(n), minV, maxV) end
            Values[valueKey] = n; box.Text = tostring(n); SaveConfig()
        else box.Text = tostring(Values[valueKey]) end
    end)
end

makePBInput(4, "RADIUS", "STEAL_RADIUS", false, 5, 100)
makePBInput(4 + IW + 4, "SPEED", "STEAL_DURATION", true, 0.05, 5)

local pbTrack = Instance.new("Frame", progBar)
pbTrack.Size = UDim2.new(1, -12, 0, 5)
pbTrack.Position = UDim2.new(0, 6, 1, -8)
pbTrack.BackgroundColor3 = C.off
pbTrack.BorderSizePixel = 0
rc(pbTrack, 2)

ProgressBarFill = Instance.new("Frame", pbTrack)
ProgressBarFill.Size = UDim2.new(0, 0, 1, 0)
ProgressBarFill.BackgroundColor3 = C.accent
ProgressBarFill.BorderSizePixel = 0
rc(ProgressBarFill, 2)
-- ============================================================
-- BUILD ALL ROWS
-- ============================================================
local o = 0
-- ============================================================
-- SEZIONE MODE
-- ============================================================
createSectionHeader(o, "MODE") o += 1

local activeModeBtn = nil

local modeDefs = {
    {
        label = "Desync Mode",
        color = Color3.fromRGB(255, 80, 80),
        speed = 47,
        stealSpeed = 23.5,
    },
    {
        label = "AutoPlay Mode",
        color = Color3.fromRGB(100, 200, 255),
        speed = 60,
        stealSpeed = 30,
    },
    {
        label = "Lagback Mode",
        color = Color3.fromRGB(180, 80, 255),
        speed = 38,
        stealSpeed = 14.3,
    },
}

for _, def in ipairs(modeDefs) do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o

    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = def.color
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -(8 + 50 + 8), 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = def.label
    lbl.TextColor3 = def.color
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local modeBtn = Instance.new("TextButton", row)
    modeBtn.Size = UDim2.new(0, 50, 0, 22)
    modeBtn.Position = UDim2.new(1, -58, 0.5, -11)
    modeBtn.BackgroundColor3 = C.off
    modeBtn.Text = "OFF"
    modeBtn.TextColor3 = C.white
    modeBtn.Font = Enum.Font.GothamBold
    modeBtn.TextSize = 10
    modeBtn.BorderSizePixel = 0

    local btnCorner = Instance.new("UICorner", modeBtn)
    btnCorner.CornerRadius = UDim.new(0, 8)

    local btnStroke = Instance.new("UIStroke", modeBtn)
    btnStroke.Thickness = 1
    btnStroke.Color = def.color
    btnStroke.Transparency = 0.3
    btnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local isActive = false

    local function deactivate()
        isActive = false
        modeBtn.Text = "OFF"
        TweenService:Create(modeBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = C.off
        }):Play()
        TweenService:Create(stroke, TweenInfo.new(0.15), {
            Transparency = 0.35
        }):Play()
    end

    local function activate()
        -- Disattiva il precedente se esiste
        if activeModeBtn and activeModeBtn ~= deactivate then
            activeModeBtn()
        end
        isActive = true
        activeModeBtn = deactivate
        modeBtn.Text = "ON"
        TweenService:Create(modeBtn, TweenInfo.new(0.15), {
            BackgroundColor3 = def.color
        }):Play()
        TweenService:Create(stroke, TweenInfo.new(0.15), {
            Transparency = 0.0
        }):Play()
        -- Applica valori
        Values.BoostSpeed = def.speed
        Values.StealingSpeedValue = def.stealSpeed
        if SliderSetters.BoostSpeed then SliderSetters.BoostSpeed(def.speed) end
        if SliderSetters.StealingSpeedValue then SliderSetters.StealingSpeedValue(def.stealSpeed) end
        playSound("rbxassetid://6895079813", 0.3, 1.1)
    end

    onTap(modeBtn, function()
        if isActive then
            deactivate()
            activeModeBtn = nil
        else
            activate()
        end
    end)
    

    local clk = Instance.new("TextButton", row)
    clk.Size = UDim2.new(1, -(50 + 16), 1, 0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    onTap(clk, function()
        if isActive then
            deactivate()
            activeModeBtn = nil
        else
            activate()
        end
    end)

    o += 1
end
-- ========================
-- FULL AUTOPLAY BUTTON - Versione con KILL VORTEX FORZATO
-- ========================
do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o
    o = o + 1

    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 8)

    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1.7
    stroke.Color = Color3.fromRGB(255, 215, 0)
    stroke.Transparency = 0.25
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- Testo
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(0, 100, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "Full Autoplay"
    lbl.TextColor3 = Color3.fromRGB(255, 215, 0)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Center

    -- Variabile per memorizzare la direzione selezionata
    local selectedDirection = "LEFT"
    
    -- ========== BOTTONE LEFT ==========
    local leftBtn = Instance.new("TextButton", row)
    leftBtn.Size = UDim2.new(0, 52, 0, 22)
    leftBtn.Position = UDim2.new(0, 115, 0.5, -11)
    leftBtn.BackgroundColor3 = Color3.fromRGB(55, 75, 120)
    leftBtn.Text = "LEFT"
    leftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    leftBtn.Font = Enum.Font.GothamBold
    leftBtn.TextSize = 10
    leftBtn.BorderSizePixel = 0
    Instance.new("UICorner", leftBtn).CornerRadius = UDim.new(0, 6)
    
    -- ========== BOTTONE RIGHT ==========
    local rightBtn = Instance.new("TextButton", row)
    rightBtn.Size = UDim2.new(0, 52, 0, 22)
    rightBtn.Position = UDim2.new(0, 172, 0.5, -11)
    rightBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    rightBtn.Text = "RIGHT"
    rightBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
    rightBtn.Font = Enum.Font.GothamBold
    rightBtn.TextSize = 10
    rightBtn.BorderSizePixel = 0
    Instance.new("UICorner", rightBtn).CornerRadius = UDim.new(0, 6)
    
    -- Funzione per aggiornare l'aspetto
    local function updateSelectorButtons()
        if selectedDirection == "LEFT" then
            leftBtn.BackgroundColor3 = Color3.fromRGB(55, 75, 120)
            leftBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            rightBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
            rightBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
        else
            rightBtn.BackgroundColor3 = Color3.fromRGB(55, 75, 120)
            rightBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
            leftBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
            leftBtn.TextColor3 = Color3.fromRGB(100, 200, 255)
        end
    end
    
    -- Click selettori
    leftBtn.MouseButton1Click:Connect(function()
        if selectedDirection == "LEFT" then return end
        selectedDirection = "LEFT"
        updateSelectorButtons()
        pcall(function() playSound("rbxassetid://6895079813", 0.25, 1.0) end)
    end)
    
    rightBtn.MouseButton1Click:Connect(function()
        if selectedDirection == "RIGHT" then return end
        selectedDirection = "RIGHT"
        updateSelectorButtons()
        pcall(function() playSound("rbxassetid://6895079813", 0.25, 1.0) end)
    end)
    
    -- Hover effetti
    leftBtn.MouseEnter:Connect(function() 
        if selectedDirection ~= "LEFT" then
            leftBtn.BackgroundColor3 = Color3.fromRGB(45, 60, 100)
        end
    end)
    leftBtn.MouseLeave:Connect(function() 
        if selectedDirection ~= "LEFT" then
            leftBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        end
    end)
    
    rightBtn.MouseEnter:Connect(function() 
        if selectedDirection ~= "RIGHT" then
            rightBtn.BackgroundColor3 = Color3.fromRGB(45, 60, 100)
        end
    end)
    rightBtn.MouseLeave:Connect(function() 
        if selectedDirection ~= "RIGHT" then
            rightBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        end
    end)
    
    -- ========== INTERRUTTORE ON/OFF ==========
    local PW = 38
    local togglePill = Instance.new("Frame", row)
    togglePill.Size = UDim2.new(0, PW, 0, 22)
    togglePill.Position = UDim2.new(1, -(PW + 8), 0.5, -11)
    togglePill.BackgroundColor3 = C.off
    togglePill.BorderSizePixel = 0
    
    local pillCorner = Instance.new("UICorner", togglePill)
    pillCorner.CornerRadius = UDim.new(0, 11)
    
    local knob = Instance.new("Frame", togglePill)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = C.dim
    knob.BorderSizePixel = 0
    local knobCorner = Instance.new("UICorner", knob)
    knobCorner.CornerRadius = UDim.new(0, 8)
    
    -- ========== KEYBIND BADGE ==========
    local KB_W = 44
    local KB_H = 20
    local keybindKey = "FULLAUTOPLAY"
    
    if not KEYBINDS[keybindKey] then
        KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
    end
    
    local kbBtn = Instance.new("TextButton", row)
    kbBtn.Size = UDim2.new(0, KB_W, 0, KB_H)
    kbBtn.Position = UDim2.new(1, -(PW + 8 + 6 + KB_W), 0.5, -KB_H/2)
    kbBtn.BackgroundColor3 = C.badge
    kbBtn.Text = (KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[keybindKey].Name
    kbBtn.TextColor3 = C.white
    kbBtn.Font = Enum.Font.GothamBold
    kbBtn.TextSize = 9
    kbBtn.BorderSizePixel = 0
    rc(kbBtn, 4)
    st(kbBtn, 1, C.dim, 0.4)
    
    -- Variabili di stato
    local autoplayEnabled = false
    local vortexActivated = false
    local autoWalkConnection = nil
    local currentWaypointIndex = 1
    local hasPassedTrigger = false
    
    -- Valori originali del vortex per ripristino
    local originalFloatHeight = nil
    local originalTpInterval = nil
    
    -- Waypoints
    local LEFT_WAYPOINTS = {
        Vector3.new(-472.59, -7.30, 94.43),
        Vector3.new(-484.55, -5.33, 95.05),
        Vector3.new(-472.59, -7.30, 94.43),
        Vector3.new(-471.25, -6.83, 7.08),
    }
    
    local RIGHT_WAYPOINTS = {
        Vector3.new(-474.02, -7.30, 25.55),
        Vector3.new(-484.92, -5.13, 24.53),
        Vector3.new(-474.02, -7.30, 25.55),
        Vector3.new(-470.93, -6.83, 113.38),
    }
    
    local OPPOSITE_TRIGGERS = {
        LEFT = Vector3.new(-474.02, -7.30, 25.55),
        RIGHT = Vector3.new(-472.59, -7.30, 94.43),
    }
    
    local FORCED_FLOAT_HEIGHT = 23.2
    local FORCED_TP_INTERVAL = 0.32
    local SPEED_IDA = 61.2
    local SPEED_VOLTA = 30
    local TRIGGER_DISTANCE = 8
    local EARLY_DISABLE_DISTANCE = 12
    
    -- Funzione per aggiornare l'aspetto dell'interruttore
    local function updateToggleVisual(state)
        TweenService:Create(togglePill, TweenInfo.new(0.18), {
            BackgroundColor3 = state and C.accent or C.off
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
            BackgroundColor3 = state and C.white or C.dim,
            Position = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
    end
    
    -- Funzioni parametri vortex
    local function setVortexParameters(height, interval)
        if _G.SetVortexParameters then
            _G.SetVortexParameters(height, interval)
        end
    end
    
    local function lockVortexSettings()
        if _G.GetVortexConfig then
            local config = _G.GetVortexConfig()
            if config then
                originalFloatHeight = config.floatHeight
                originalTpInterval = config.tpInterval
            end
        end
        setVortexParameters(FORCED_FLOAT_HEIGHT, FORCED_TP_INTERVAL)
    end
    
    local function unlockVortexSettings()
        if originalFloatHeight and originalTpInterval then
            setVortexParameters(originalFloatHeight, originalTpInterval)
        end
    end
    
    -- Funzioni vortex (CON KILL FORZATO)
    local function disableVortex()
        if not vortexActivated then return end
        if _G.DisableVortexFloat then
            _G.DisableVortexFloat()
            vortexActivated = false
        end
    end
    
    local function killVortex()
        -- Primo kill
        if _G.KillVortex then
            _G.KillVortex()
        end
        
        -- Secondo kill per sicurezza
        task.wait(0.1)
        if _G.DisableVortexFloat then
            _G.DisableVortexFloat()
        end
        
        -- Resetta manualmente il personaggio
        local char = Player.Character
        if char then
            local root = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then 
                hum.PlatformStand = false
                hum:Move(Vector3.zero, false)
            end
            if root then
                root.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                root.AssemblyAngularVelocity = Vector3.zero
            end
        end
        
        vortexActivated = false
        print("[Autoplay] Vortex killato forzatamente!")
    end
    
    local function activateVortex()
        if vortexActivated then return end
        if _G.EnableVortexFloat then
            _G.EnableVortexFloat()
            vortexActivated = true
        end
    end
    
    -- Stop autoplay (CON KILL FORZATO DEL VORTEX)
    local function stopAutoplay()
        if not autoplayEnabled then return end
        
        autoplayEnabled = false
        
        if autoWalkConnection then
            autoWalkConnection:Disconnect()
            autoWalkConnection = nil
        end
        
        -- KILL FORZATO DEL VORTEX (chiamato più volte per sicurezza)
        killVortex()
        task.wait(0.05)
        killVortex()
        
        unlockVortexSettings()
        
        -- Resetta il personaggio completamente
        local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if r then
            r.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            r.AssemblyAngularVelocity = Vector3.zero
            r.CFrame = r.CFrame * CFrame.new(0, -0.5, 0)
        end
        
        local hum = Player.Character and Player.Character:FindFirstChildOfClass("Humanoid")
        if hum then 
            hum:Move(Vector3.zero, false)
            hum.PlatformStand = false
            hum.JumpPower = 50
        end
        
        -- FORZA LA DISATTIVAZIONE DELL'INTERRUTTORE
        updateToggleVisual(false)
        
        print("[Autoplay] Completamente fermato e vortex killato!")
    end
    
    -- Start autoplay
    local function startAutoplay()
        if autoplayEnabled then return end
        
        autoplayEnabled = true
        vortexActivated = false
        hasPassedTrigger = false
        currentWaypointIndex = 1
        
        -- ATTIVA L'INTERRUTTORE
        updateToggleVisual(true)
        
        lockVortexSettings()
        
        local waypoints = (selectedDirection == "LEFT") and LEFT_WAYPOINTS or RIGHT_WAYPOINTS
        local oppositeTrigger = OPPOSITE_TRIGGERS[selectedDirection]
        
        autoWalkConnection = RunService.Heartbeat:Connect(function()
            if not autoplayEnabled then return end
            
            local char = Player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            
            if not root or not hum then return end
            
            local targetPos = waypoints[currentWaypointIndex]
            local dist = (root.Position - targetPos).Magnitude
            local speed = (currentWaypointIndex <= 2) and SPEED_IDA or SPEED_VOLTA
            
            -- Logica vortex
            if currentWaypointIndex == 1 and dist <= 5 and not hasPassedTrigger then
                hasPassedTrigger = true
            end
            
            if currentWaypointIndex == 3 and dist <= 5 and not vortexActivated then
                activateVortex()
            end
            
            if vortexActivated and oppositeTrigger then
                local distToOpposite = (root.Position - oppositeTrigger).Magnitude
                if distToOpposite <= TRIGGER_DISTANCE then
                    disableVortex()
                end
            end
            
            -- Disattiva vortex prima del waypoint finale
            if currentWaypointIndex == 4 and dist <= EARLY_DISABLE_DISTANCE and vortexActivated then
                disableVortex()
            end
            
            -- Gestione waypoint
            if dist < 2 then
                currentWaypointIndex = currentWaypointIndex + 1
                if currentWaypointIndex > #waypoints then
                    -- Fine percorso: ferma tutto e killa vortex
                    print("[Autoplay] Waypoint finale raggiunto! Fermo tutto...")
                    stopAutoplay()
                    return
                end
                targetPos = waypoints[currentWaypointIndex]
            end
            
            -- Movimento
            local dir = (targetPos - root.Position).Unit
            root.AssemblyLinearVelocity = Vector3.new(dir.X * speed, root.AssemblyLinearVelocity.Y, dir.Z * speed)
            hum:Move(dir, false)
        end)
    end
    
    -- Toggle principale
    local function toggleAutoplay()
        if autoplayEnabled then
            stopAutoplay()
            pcall(function() playSound("rbxassetid://6895079813", 0.3, 0.9) end)
        else
            startAutoplay()
            pcall(function() playSound("rbxassetid://6895079813", 0.3, 1.1) end)
        end
    end
    
    -- Click sull'interruttore
    local pillClk = Instance.new("TextButton", togglePill)
    pillClk.Size = UDim2.new(1, 0, 1, 0)
    pillClk.BackgroundTransparency = 1
    pillClk.Text = ""
    pillClk.MouseButton1Click:Connect(toggleAutoplay)
    
    -- Click sull'area del testo
    local clk = Instance.new("TextButton", row)
    clk.Size = UDim2.new(0, 100, 1, 0)
    clk.Position = UDim2.new(0, 0, 0, 0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    clk.MouseButton1Click:Connect(toggleAutoplay)
    
    -- Keybind
    kbBtn.MouseButton1Click:Connect(function()
        if waitingForKeybind == keybindKey then
            waitingForKeybind = nil
            kbBtn.Text = (KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[keybindKey].Name
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
            return
        end
        if waitingForKeybind then
            local prev = KeyBindBtns[waitingForKeybind]
            if prev then
                local pkc = KEYBINDS[waitingForKeybind]
                prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
            end
        end
        waitingForKeybind = keybindKey
        kbBtn.Text = "?"
        TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badgeActive}):Play()
        pcall(function() playSound("rbxassetid://6895079813", 0.3, 1.5) end)
    end)
    
    kbBtn.MouseButton2Click:Connect(function()
        KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
        kbBtn.Text = "—"
        waitingForKeybind = nil
        TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
    end)
    
    -- Inizializza aspetto
    updateSelectorButtons()
end
createToggle(o,"Speed Boost","SpeedBoost",
    function(s) Enabled.SpeedBoost=s; if s then startSpeedBoost() else stopSpeedBoost() end end,
    nil,"SPEED") o+=1
createSlider(o,"Boost Speed",1,70,"BoostSpeed",function(v) Values.BoostSpeed=v end, Color3.fromRGB(100, 200, 255)) o+=1
createToggle(o,"Speed Steal","SpeedWhileStealing",
    function(s) Enabled.SpeedWhileStealing=s; if s then startSpeedWhileStealing() else stopSpeedWhileStealing() end end,
    nil, nil) o+=1
createSlider(o,"Steal Speed",10,35,"StealingSpeedValue",function(v) Values.StealingSpeedValue=v end) o+=1
createToggle(o,"Boosters (Galaxy)","Galaxy",
    function(s) Enabled.Galaxy=s; if s then startGalaxy() else stopGalaxy() end end,
    nil,"GALAXY") o+=1
createSlider(o,"Gravity %",25,130,"GalaxyGravityPercent",
    function(v) Values.GalaxyGravityPercent=v; if galaxyEnabled then adjustGalaxyJump() end end, Color3.fromRGB(255, 140, 60)) o+=1
createSlider(o,"Jump Boost",10,80,"HOP_POWER",function(v) Values.HOP_POWER=v end) o+=1
createToggle(o,"Anti Ragdoll","AntiRagdoll",
    function(s) Enabled.AntiRagdoll=s; if s then startAntiRagdoll() else stopAntiRagdoll() end end,
    nil,"ANTIRAGDOLL") o+=1
createToggle(o,"Spin Bot","SpinBot",
    function(s) Enabled.SpinBot=s; if s then startSpinBot() else stopSpinBot() end end,
    nil,"SPIN") o+=1
createSlider(o,"Spin Speed",5,50,"SpinSpeed",function(v) Values.SpinSpeed=v end) o+=1
createSectionHeader(o,"COMBAT") o+=1
createToggle(o,"Instant Grab","AutoSteal",
    function(s) Enabled.AutoSteal=s; if s then startAutoSteal() else stopAutoSteal() end end,
    nil, nil) o+=1
createSlider(o,"Steal Radius",5,100,"STEAL_RADIUS",function(v) Values.STEAL_RADIUS=v end) o+=1
createSectionHeader(o,"MISC") o+=1
createToggle(o,"Optimizer + XRay","Optimizer",
    function(s) Enabled.Optimizer=s; if s then enableOptimizer() else disableOptimizer() end end,
    nil, nil) o+=1
createToggle(o,"Spam Bat","SpamBat",
    function(s)
        Enabled.SpamBat=s
        if s then
            startSpamBat(); startSpamBatCircle()
        else
            stopSpamBat(); removeSpamBatCircle()
        end
    end,
    nil, nil) o+=1
do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1,0,0,ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o
    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)
    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(255, 140, 60) -- arancione solo qui
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local PW = 38
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -(8 + 8 + PW + 8), 1, 0)
    lbl.Position = UDim2.new(0,8,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "Map FOV"
    lbl.TextColor3 = C.dim
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame", row)
    pill.Size = UDim2.new(0, PW, 0, 22)
    pill.Position = UDim2.new(1, -(PW+8), 0.5, -11)
    pill.BackgroundColor3 = C.off
    pill.BorderSizePixel = 0
    local pillCorner = Instance.new("UICorner", pill)
    pillCorner.CornerRadius = UDim.new(0, 11)
    local knob = Instance.new("Frame", pill)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = C.dim
    knob.BorderSizePixel = 0
    local knobCorner = Instance.new("UICorner", knob)
    knobCorner.CornerRadius = UDim.new(0, 8)
    local isOn = false
    local function doToggle()
        isOn = not isOn
        Enabled.MapFOV = isOn
        TweenService:Create(pill, TweenInfo.new(0.18), {BackgroundColor3 = isOn and Color3.fromRGB(255, 140, 60) or C.off}):Play()
        TweenService:Create(knob, TweenInfo.new(0.18, Enum.EasingStyle.Back), {
            BackgroundColor3 = isOn and C.white or C.dim,
            Position = isOn and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        playSound("rbxassetid://6895079813", 0.3, isOn and 1.1 or 0.9)
    end
    local pillClk = Instance.new("TextButton", pill)
    pillClk.Size = UDim2.new(1,0,1,0)
    pillClk.BackgroundTransparency = 1
    pillClk.Text = ""
    pillClk.ZIndex = pill.ZIndex + 1
    onTap(pillClk, doToggle)
    local clk = Instance.new("TextButton", row)
    clk.Size = UDim2.new(1, -(PW+16), 1, 0)
    clk.BackgroundTransparency = 1
    clk.Text = ""
    onTap(clk, doToggle)
end
o+=1
createSlider(o,"FOV",30,120,"FOV",function(v)
    Values.FOV=v
    if Enabled.MapFOV then
        pcall(function() local cam=workspace.CurrentCamera; if cam then cam.FieldOfView=v end end)
    end
end, Color3.fromRGB(255, 140, 60)) o+=1
-- VORTEX HUB ON TOP - DIRECT SEND BUTTON
do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o
    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)
    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(138, 43, 226)
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "Vortex Hub On Top"
    lbl.TextColor3 = Color3.fromRGB(138, 43, 226)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local sendBtn = Instance.new("TextButton", row)
    sendBtn.Size = UDim2.new(0, 50, 0, 22)
    sendBtn.Position = UDim2.new(1, -58, 0.5, -11)
    sendBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    sendBtn.Text = "Send"
    sendBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    sendBtn.Font = Enum.Font.GothamBold
    sendBtn.TextSize = 10
    sendBtn.BorderSizePixel = 0
    local sendCorner = Instance.new("UICorner", sendBtn)
    sendCorner.CornerRadius = UDim.new(0, 8)
    -- Hover effect
    sendBtn.MouseEnter:Connect(function()
        TweenService:Create(sendBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(170, 70, 240)}):Play()
    end)
    sendBtn.MouseLeave:Connect(function()
        TweenService:Create(sendBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(138, 43, 226)}):Play()
    end)
    -- DIRECT SEND - No GUI popup
    sendBtn.MouseButton1Click:Connect(function()
        playSound("rbxassetid://6895079813", 0.3, 1.1)
       
        local TextChatService = game:GetService("TextChatService")
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local channel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
            if channel then
                channel:SendAsync("Vortex On HubTop XD")
            end
        else
            local SayMessageRequest = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents"):WaitForChild("SayMessageRequest")
            SayMessageRequest:FireServer("Vortex On Top XD", "All")
        end
        -- Visual feedback
        sendBtn.Text = "Sent!"
        sendBtn.BackgroundColor3 = Color3.fromRGB(100, 255, 120)
       
        task.delay(1, function()
            sendBtn.Text = "Send"
            sendBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
        end)
    end)
end
o += 1
createSectionHeader(o,"KEYBINDS") o+=1
local keybindDefs = {
    { label = "Anti Ragdoll", key = "ANTIRAGDOLL" },
    { label = "Galaxy Mode", key = "GALAXY" },
    { label = "Auto Grab ( In Developing...)", key = "AUTOSTEAL" },
    { label = "Optimizer + XRay", key = "OPTIMIZER" },
    { label = "Speed Boost", key = "SPEED" },
    { label = "Speed While Stealing", key = "SPEEDSTEAL" },
}
if not KEYBINDS.OPTIMIZER then KEYBINDS.OPTIMIZER = Enum.KeyCode.Unknown end
if not KEYBINDS.SPEEDSTEAL then KEYBINDS.SPEEDSTEAL = Enum.KeyCode.Unknown end
if not KEYBINDS.AUTOSTEAL then KEYBINDS.AUTOSTEAL = Enum.KeyCode.Unknown end
for _, def in ipairs(keybindDefs) do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o
    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)
    local isAutoLock = def.key == "AUTOSTEAL"
    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = isAutoLock and Color3.fromRGB(255, 140, 30) or C.neonBorder
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -(8 + KB_W + 16), 1, 0)
    lbl.Position = UDim2.new(0, 8, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = def.label
    lbl.TextColor3 = isAutoLock and Color3.fromRGB(255, 140, 30) or C.dim
    lbl.Font = Enum.Font.GothamSemibold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    local kbBtn = Instance.new("TextButton", row)
    kbBtn.Size = UDim2.new(0, KB_W, 0, KB_H)
    kbBtn.Position = UDim2.new(1, -(KB_W + 8), 0.5, -KB_H / 2)
    kbBtn.BackgroundColor3 = C.badge
    kbBtn.Text = (KEYBINDS[def.key] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[def.key].Name
    kbBtn.TextColor3 = C.white
    kbBtn.Font = Enum.Font.GothamBold
    kbBtn.TextSize = 9
    kbBtn.BorderSizePixel = 0
    rc(kbBtn, 4)
    st(kbBtn, 1, C.dim, 0.4)
    KeyBindBtns[def.key] = kbBtn
    kbBtn.MouseButton1Click:Connect(function()
        if waitingForKeybind == def.key then
            waitingForKeybind = nil
            kbBtn.Text = (KEYBINDS[def.key] == Enum.KeyCode.Unknown) and "—" or KEYBINDS[def.key].Name
            TweenService:Create(kbBtn, TweenInfo.new(0.15), { BackgroundColor3 = C.badge }):Play()
            return
        end
        if waitingForKeybind then
            local prev = KeyBindBtns[waitingForKeybind]
            if prev then
                local pkc = KEYBINDS[waitingForKeybind]
                prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                TweenService:Create(prev, TweenInfo.new(0.15), { BackgroundColor3 = C.badge }):Play()
            end
        end
        waitingForKeybind = def.key
        kbBtn.Text = "?"
        TweenService:Create(kbBtn, TweenInfo.new(0.15), { BackgroundColor3 = C.badgeActive }):Play()
        playSound("rbxassetid://6895079813", 0.3, 1.5)
    end)
    kbBtn.MouseButton2Click:Connect(function()
        KEYBINDS[def.key] = Enum.KeyCode.Unknown
        kbBtn.Text = "—"
        waitingForKeybind = nil
        TweenService:Create(kbBtn, TweenInfo.new(0.15), { BackgroundColor3 = C.badge }):Play()
    end)
    o += 1
end  -- chiude il for loop keybindDefs

createSectionHeader(o,"SETTINGS") o+=1

-- SLIDER TRASPARENZA GUI (REDESIGN)
do
    local SL_H2 = 56
    local f = Instance.new("Frame", scroll)
    f.Size = UDim2.new(1,0,0,SL_H2)
    f.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
    f.BackgroundTransparency = 0
    f.BorderSizePixel = 0
    f.LayoutOrder = o
    rc(f, 10)
    local fStroke = Instance.new("UIStroke", f)
    fStroke.Thickness = 1; fStroke.Color = C.accent; fStroke.Transparency = 0.6
    fStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- Icona 👁
    local icon = Instance.new("TextLabel", f)
    icon.Size = UDim2.new(0, 20, 0, 20)
    icon.Position = UDim2.new(0, 8, 0, 8)
    icon.BackgroundTransparency = 1
    icon.Text = ""
    icon.TextSize = 14
    icon.Font = Enum.Font.GothamBold

    local lbl = Instance.new("TextLabel", f)
    lbl.Size = UDim2.new(0.5, 0, 0, 18)
    lbl.Position = UDim2.new(0, 30, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = "GUI Opacity"
    lbl.TextColor3 = C.white
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local valBox = Instance.new("Frame", f)
    valBox.Size = UDim2.new(0, 42, 0, 18)
    valBox.Position = UDim2.new(1, -50, 0, 6)
    valBox.BackgroundColor3 = C.accent
    valBox.BackgroundTransparency = 0.7
    valBox.BorderSizePixel = 0
    rc(valBox, 6)
    local valLbl = Instance.new("TextLabel", valBox)
    valLbl.Size = UDim2.new(1,0,1,0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = "100%"
    valLbl.TextColor3 = C.white
    valLbl.Font = Enum.Font.GothamBlack
    valLbl.TextSize = 10
    valLbl.TextXAlignment = Enum.TextXAlignment.Center

    local trackBg = Instance.new("Frame", f)
    trackBg.Size = UDim2.new(1,-16,0,6)
    trackBg.Position = UDim2.new(0,8,1,-14)
    trackBg.BackgroundColor3 = Color3.fromRGB(30,30,45)
    trackBg.BorderSizePixel = 0
    rc(trackBg, 3)

    local fill = Instance.new("Frame", trackBg)
    fill.Size = UDim2.new(1,0,1,0)
    fill.BackgroundColor3 = C.accent
    fill.BorderSizePixel = 0
    rc(fill, 3)

    local grd = Instance.new("UIGradient", fill)
    grd.Color = ColorSequence.new(C.accent, Color3.fromRGB(0,120,200))
    grd.Rotation = 0

    local thumb = Instance.new("Frame", trackBg)
    thumb.Size = UDim2.new(0,14,0,14)
    thumb.Position = UDim2.new(1,-7,0.5,-7)
    thumb.BackgroundColor3 = C.white
    thumb.BorderSizePixel = 0
    rc(thumb, 7)
    local tShadow = Instance.new("UIStroke", thumb)
    tShadow.Thickness = 2; tShadow.Color = C.accent; tShadow.Transparency = 0.3

    local hitbox = Instance.new("TextButton", trackBg)
    hitbox.Size = UDim2.new(1,0,5,0); hitbox.Position = UDim2.new(0,0,-2,0)
    hitbox.BackgroundTransparency = 1; hitbox.Text = ""

    local dragOp = false
    local function setOpacity(rel)
        rel = math.clamp(rel, 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        thumb.Position = UDim2.new(rel, -7, 0.5, -7)
        local pct = math.floor(rel * 100 + 0.5)
        valLbl.Text = pct .. "%"
        main.BackgroundTransparency = 1 - rel
    end

    hitbox.MouseButton1Down:Connect(function() dragOp = true end)
    hitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then dragOp = true end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragOp = false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragOp and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            setOpacity((inp.Position.X - trackBg.AbsolutePosition.X) / trackBg.AbsoluteSize.X)
        end
    end)
end
o += 1

-- SLIDER SCALA GUI (REDESIGN)
do
    local SL_H2 = 56
    local f = Instance.new("Frame", scroll)
    f.Size = UDim2.new(1,0,0,SL_H2)
    f.BackgroundColor3 = Color3.fromRGB(14, 14, 22)
    f.BackgroundTransparency = 0
    f.BorderSizePixel = 0
    f.LayoutOrder = o
    rc(f, 10)
    local fStroke = Instance.new("UIStroke", f)
    fStroke.Thickness = 1; fStroke.Color = Color3.fromRGB(138,43,226); fStroke.Transparency = 0.6
    fStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    -- Icona ⊞
    local icon = Instance.new("TextLabel", f)
    icon.Size = UDim2.new(0, 20, 0, 20)
    icon.Position = UDim2.new(0, 8, 0, 8)
    icon.BackgroundTransparency = 1
    icon.Text = ""
    icon.TextSize = 14
    icon.Font = Enum.Font.GothamBold

    local lbl = Instance.new("TextLabel", f)
    lbl.Size = UDim2.new(0.5, 0, 0, 18)
    lbl.Position = UDim2.new(0, 30, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = "GUI Scale"
    lbl.TextColor3 = C.white
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local valBox = Instance.new("Frame", f)
    valBox.Size = UDim2.new(0, 42, 0, 18)
    valBox.Position = UDim2.new(1, -50, 0, 6)
    valBox.BackgroundColor3 = Color3.fromRGB(138,43,226)
    valBox.BackgroundTransparency = 0.7
    valBox.BorderSizePixel = 0
    rc(valBox, 6)
    local valLbl = Instance.new("TextLabel", valBox)
    valLbl.Size = UDim2.new(1,0,1,0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = "100%"
    valLbl.TextColor3 = C.white
    valLbl.Font = Enum.Font.GothamBlack
    valLbl.TextSize = 10
    valLbl.TextXAlignment = Enum.TextXAlignment.Center

    local trackBg = Instance.new("Frame", f)
    trackBg.Size = UDim2.new(1,-16,0,6)
    trackBg.Position = UDim2.new(0,8,1,-14)
    trackBg.BackgroundColor3 = Color3.fromRGB(30,30,45)
    trackBg.BorderSizePixel = 0
    rc(trackBg, 3)

    local defPct = 0.5
    local fill = Instance.new("Frame", trackBg)
    fill.Size = UDim2.new(defPct,0,1,0)
    fill.BackgroundColor3 = Color3.fromRGB(138,43,226)
    fill.BorderSizePixel = 0
    rc(fill, 3)

    local grd = Instance.new("UIGradient", fill)
    grd.Color = ColorSequence.new(Color3.fromRGB(138,43,226), Color3.fromRGB(200,80,255))
    grd.Rotation = 0

    local thumb = Instance.new("Frame", trackBg)
    thumb.Size = UDim2.new(0,14,0,14)
    thumb.Position = UDim2.new(defPct,-7,0.5,-7)
    thumb.BackgroundColor3 = C.white
    thumb.BorderSizePixel = 0
    rc(thumb, 7)
    local tShadow = Instance.new("UIStroke", thumb)
    tShadow.Thickness = 2; tShadow.Color = Color3.fromRGB(138,43,226); tShadow.Transparency = 0.3

    local hitbox = Instance.new("TextButton", trackBg)
    hitbox.Size = UDim2.new(1,0,5,0); hitbox.Position = UDim2.new(0,0,-2,0)
    hitbox.BackgroundTransparency = 1; hitbox.Text = ""

    local dragSc = false
    local baseW = WIN_W
    local baseH = WIN_H

    local function setScale(rel)
        rel = math.clamp(rel, 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        thumb.Position = UDim2.new(rel, -7, 0.5, -7)
        local scale = 0.5 + rel * 1.0
        local pct = math.floor(scale * 100 + 0.5)
        valLbl.Text = pct .. "%"
        local newW = math.floor(baseW * scale)
        local newH = math.floor(baseH * scale)
        main.Size = UDim2.new(0, newW, 0, newH)
    end

    hitbox.MouseButton1Down:Connect(function() dragSc = true end)
    hitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then dragSc = true end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragSc = false end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragSc and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            setScale((inp.Position.X - trackBg.AbsolutePosition.X) / trackBg.AbsoluteSize.X)
        end
    end)
end
o += 1

-- AUTO SAVE TOGGLE
local autoSaveEnabled = false
local autoSaveConn = nil
createToggle(o, "Auto Save (10s)", "AutoSaveToggle",
    function(s)
        autoSaveEnabled = s
        if s then
            autoSaveConn = task.spawn(function()
                while autoSaveEnabled do
                    task.wait(10)
                    if autoSaveEnabled then SaveConfig() end
                end
            end)
        else
            autoSaveEnabled = false
        end
    end,
    nil, nil) o+=1

-- VORTEX DISCORD COPY
do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o

    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)

    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(0, 200, 255)
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local discordIcon = Instance.new("ImageLabel", row)
    discordIcon.Size = UDim2.new(0, 18, 0, 18)
    discordIcon.Position = UDim2.new(0, 8, 0.5, -9)
    discordIcon.BackgroundTransparency = 1
    discordIcon.Image = "rbxassetid://88649111237347"
    
    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 30, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "Vortex Discord"
    lbl.TextColor3 = Color3.fromRGB(0, 200, 255)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local copyBtn = Instance.new("TextButton", row)
    copyBtn.Size = UDim2.new(0, 50, 0, 22)
    copyBtn.Position = UDim2.new(1, -58, 0.5, -11)
    copyBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 230)
    copyBtn.Text = "Copy"
    copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.TextSize = 10
    copyBtn.BorderSizePixel = 0
    local copyCorner = Instance.new("UICorner", copyBtn)
    copyCorner.CornerRadius = UDim.new(0, 8)

    copyBtn.MouseEnter:Connect(function()
        TweenService:Create(copyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 220, 255)}):Play()
    end)
    copyBtn.MouseLeave:Connect(function()
        TweenService:Create(copyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 180, 230)}):Play()
    end)

    copyBtn.MouseButton1Click:Connect(function()
        pcall(function() setclipboard("https://discord.gg/TpeuntSm") end)
        copyBtn.Text = "✓"
        copyBtn.BackgroundColor3 = Color3.fromRGB(50, 210, 100)
        task.delay(1.5, function()
            copyBtn.Text = "Copy"
            copyBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 230)
        end)
        playSound("rbxassetid://6895079813", 0.3, 1.2)
    end)
end
o += 1
-- VORTEX TIKTOK
do
    local row = Instance.new("Frame", scroll)
    row.Size = UDim2.new(1, 0, 0, ROW_H)
    row.BackgroundColor3 = C.bgRow
    row.BackgroundTransparency = 0.85
    row.BorderSizePixel = 0
    row.LayoutOrder = o
    local corner = Instance.new("UICorner", row)
    corner.CornerRadius = UDim.new(0, 14)
    local stroke = Instance.new("UIStroke", row)
    stroke.Thickness = 1
    stroke.Color = Color3.fromRGB(255, 0, 80)
    stroke.Transparency = 0.35
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local ttkIcon = Instance.new("ImageLabel", row)
    ttkIcon.Size = UDim2.new(0, 18, 0, 18)
    ttkIcon.Position = UDim2.new(0, 8, 0.5, -9)
    ttkIcon.BackgroundTransparency = 1
    ttkIcon.Image = "rbxassetid://119257967099110"

    local lbl = Instance.new("TextLabel", row)
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 30, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = "Vortex TikTok"
    lbl.TextColor3 = Color3.fromRGB(255, 0, 80)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local copyBtn = Instance.new("TextButton", row)
    copyBtn.Size = UDim2.new(0, 50, 0, 22)
    copyBtn.Position = UDim2.new(1, -58, 0.5, -11)
    copyBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 80)
    copyBtn.Text = "Copy"
    copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    copyBtn.Font = Enum.Font.GothamBold
    copyBtn.TextSize = 10
    copyBtn.BorderSizePixel = 0
    local copyCorner = Instance.new("UICorner", copyBtn)
    copyCorner.CornerRadius = UDim.new(0, 8)
    copyBtn.MouseButton1Click:Connect(function()
        pcall(function() setclipboard("https://www.tiktok.com/@vortexexploit") end)
        copyBtn.Text = "✓"
        copyBtn.BackgroundColor3 = Color3.fromRGB(50, 210, 100)
        task.delay(1.5, function()
            copyBtn.Text = "Copy"
            copyBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 80)
        end)
        playSound("rbxassetid://6895079813", 0.3, 1.2)
    end)
end
o += 1
createSectionHeader(o,"CONFIG") o+=1
createButtonRow(o," SAVE CONFIG",Color3.fromRGB(70,70,95),C.accent,
    function(btn)
        local ok = SaveConfig()
        btn.Text=ok and "✓ SAVED!" or "✗ FAILED"
        btn.BackgroundColor3=ok and C.off or Color3.fromRGB(100,60,80)
        task.delay(1.5,function() btn.Text="💾 SAVE CONFIG"; btn.BackgroundColor3=Color3.fromRGB(70,70,95) end)
        playSound("rbxassetid://6895079813",0.4,ok and 1.2 or 0.7)
    end) o+=1
createButtonRow(o,"🗑 RESET CONFIG",Color3.fromRGB(90,60,90),Color3.fromRGB(120,70,100),
    function(btn)
        for k in pairs(Enabled) do Enabled[k]=false end
        Values.BoostSpeed=30; Values.SpinSpeed=30; Values.StealingSpeedValue=29
        Values.STEAL_RADIUS=20; Values.STEAL_DURATION=1.3; Values.GalaxyGravityPercent=70
        Values.HOP_POWER=35; Values.FOV=70;
        KEYBINDS.SPEED=Enum.KeyCode.V; KEYBINDS.SPIN=Enum.KeyCode.N; KEYBINDS.GALAXY=Enum.KeyCode.M
        KEYBINDS.AUTOLEFT=Enum.KeyCode.Z; KEYBINDS.AUTORIGHT=Enum.KeyCode.C
        KEYBINDS.ANTIRAGDOLL=Enum.KeyCode.Unknown; KEYBINDS.AIMBOT=Enum.KeyCode.Unknown
        KEYBINDS.FLOAT=Enum.KeyCode.Unknown; KEYBINDS.FULLAUTODUEL=Enum.KeyCode.Unknown
        for _,setter in pairs(VisualSetters) do setter(false,true) end
        for k,setter in pairs(SliderSetters) do if Values[k] then setter(Values[k]) end end
        for k,badgeBtn in pairs(KeyBindBtns) do
            local kc=KEYBINDS[k]
            badgeBtn.Text = (kc==Enum.KeyCode.Unknown) and "—" or kc.Name
        end
        stopSpeedBoost(); stopAntiRagdoll(); stopSpinBot(); stopSpamBat(); removeSpamBatCircle()
        stopAutoSteal(); stopGalaxy(); stopSpeedWhileStealing(); stopUnwalk()
        stopAutoWalk(); stopAutoRight(); disableOptimizer(); stopFloat(); stopFullAutoDuel()
Enabled.MapFOV=false
        if abActive then abToggle() end
        AutoWalkEnabled=false; AutoRightEnabled=false
        pcall(function() local cam=workspace.CurrentCamera; if cam then cam.FieldOfView=70 end end)
        btn.Text="✓ RESET!"; btn.BackgroundColor3=C.off
        task.delay(1.5,function() btn.Text="🗑 RESET CONFIG"; btn.BackgroundColor3=Color3.fromRGB(90,60,90) end)
        playSound("rbxassetid://6895079813",0.5,0.8)
    end) o+=1
-- ============================================================
-- MINI BUTTON
-- ============================================================
local miniBtn = Instance.new("TextButton", sg)
miniBtn.Size=UDim2.new(0,34,0,34)
miniBtn.Position=UDim2.new(1,-44,0,10)
miniBtn.BackgroundColor3=C.bg; miniBtn.Text="V"; miniBtn.TextColor3=C.white
miniBtn.Font=Enum.Font.GothamBlack; miniBtn.TextSize=16
miniBtn.BorderSizePixel=0; miniBtn.Visible=false
rc(miniBtn, 8); st(miniBtn, 1, C.accent, 0)
onTap(miniBtn, function()
    main.Visible=true; miniBtn.Visible=false; playSound("rbxassetid://6895079813",0.4,1)
end)
onTap(closeBtn, function()
    main.Visible=false; miniBtn.Visible=true; playSound("rbxassetid://6895079813",0.4,1)
end)
-- ============================================================
-- APPLY LOADED CONFIG
-- ============================================================
task.spawn(function()
    task.wait(2.5)
    local c = Player.Character
    if not c or not c:FindFirstChild("HumanoidRootPart") then
        c=Player.CharacterAdded:Wait(); task.wait(1)
    end
    for key,setter in pairs(VisualSetters) do setter(Enabled[key] or false, true) end
    for key,setter in pairs(SliderSetters) do if Values[key] then setter(Values[key]) end end
    for k,badgeBtn in pairs(KeyBindBtns) do
        local kc=KEYBINDS[k]
        badgeBtn.Text = (kc==Enum.KeyCode.Unknown) and "—" or kc.Name
    end
    pcall(function() local cam=workspace.CurrentCamera; if cam and Values.FOV then cam.FieldOfView=Values.FOV end end)
    if Enabled.AntiRagdoll then startAntiRagdoll() end
    if Enabled.AutoSteal then startAutoSteal() end
    if Enabled.Optimizer then enableOptimizer() end
    task.wait(0.3)
    if Enabled.SpeedBoost then startSpeedBoost() end
    if Enabled.SpinBot then startSpinBot() end
    if Enabled.SpamBat then startSpamBat(); startSpamBatCircle() end
    if Enabled.Galaxy then startGalaxy() end
    if Enabled.SpeedWhileStealing then startSpeedWhileStealing() end
    if Enabled.Unwalk then startUnwalk() end
    if Enabled.FullAutoDuel then startFullAutoDuel() end
    if Enabled.Aimbot and not abActive then abToggle() end
end)
-- ============================================================
-- KEYBIND DISPATCH
-- ============================================================
local function dispatchKey(kc)
    for keybindKey, boundKC in pairs(KEYBINDS) do
        if kc == boundKC and boundKC ~= Enum.KeyCode.Unknown then
            if keybindKey == "SPEED" then
                Enabled.SpeedBoost = not Enabled.SpeedBoost
                if VisualSetters.SpeedBoost then VisualSetters.SpeedBoost(Enabled.SpeedBoost) end
                if Enabled.SpeedBoost then startSpeedBoost() else stopSpeedBoost() end
            elseif keybindKey == "SPIN" then
                Enabled.SpinBot = not Enabled.SpinBot
                if VisualSetters.SpinBot then VisualSetters.SpinBot(Enabled.SpinBot) end
                if Enabled.SpinBot then startSpinBot() else stopSpinBot() end
            elseif keybindKey == "GALAXY" then
                Enabled.Galaxy = not Enabled.Galaxy
                if VisualSetters.Galaxy then VisualSetters.Galaxy(Enabled.Galaxy) end
                if Enabled.Galaxy then startGalaxy() else stopGalaxy() end
            elseif keybindKey == "AUTOLEFT" then
                AutoWalkEnabled = not AutoWalkEnabled
                Enabled.AutoWalkEnabled = AutoWalkEnabled
                if VisualSetters.AutoWalkEnabled then VisualSetters.AutoWalkEnabled(AutoWalkEnabled) end
                if AutoWalkEnabled then startAutoWalk() else stopAutoWalk() end
            elseif keybindKey == "AUTORIGHT" then
                AutoRightEnabled = not AutoRightEnabled
                Enabled.AutoRightEnabled = AutoRightEnabled
                if VisualSetters.AutoRightEnabled then VisualSetters.AutoRightEnabled(AutoRightEnabled) end
                if AutoRightEnabled then startAutoRight() else stopAutoRight() end
            elseif keybindKey == "ANTIRAGDOLL" then
                Enabled.AntiRagdoll = not Enabled.AntiRagdoll
                if VisualSetters.AntiRagdoll then VisualSetters.AntiRagdoll(Enabled.AntiRagdoll) end
                if Enabled.AntiRagdoll then startAntiRagdoll() else stopAntiRagdoll() end
            elseif keybindKey == "AIMBOT" then
                abToggle()
            elseif keybindKey == "FLOAT" then
                Enabled.Float = not Enabled.Float
                if VisualSetters.Float then VisualSetters.Float(Enabled.Float) end
                if Enabled.Float then startFloat() else stopFloat() end
            elseif keybindKey == "FULLAUTODUEL" then
                Enabled.FullAutoDuel = not Enabled.FullAutoDuel
                if VisualSetters.FullAutoDuel then VisualSetters.FullAutoDuel(Enabled.FullAutoDuel) end
                if Enabled.FullAutoDuel then startFullAutoDuel() else stopFullAutoDuel() end
            elseif keybindKey == "OPTIMIZER" then
                Enabled.Optimizer = not Enabled.Optimizer
                if VisualSetters.Optimizer then VisualSetters.Optimizer(Enabled.Optimizer) end
                if Enabled.Optimizer then enableOptimizer() else disableOptimizer() end
            elseif keybindKey == "SPEEDSTEAL" then
                Enabled.SpeedWhileStealing = not Enabled.SpeedWhileStealing
                if VisualSetters.SpeedWhileStealing then VisualSetters.SpeedWhileStealing(Enabled.SpeedWhileStealing) end
                if Enabled.SpeedWhileStealing then startSpeedWhileStealing() else stopSpeedWhileStealing() end
            elseif keybindKey == "AUTOSTEAL" then
                Enabled.AutoSteal = not Enabled.AutoSteal
                if VisualSetters.AutoSteal then VisualSetters.AutoSteal(Enabled.AutoSteal) end
                if Enabled.AutoSteal then startAutoSteal() else stopAutoSteal() end
            end
        end
    end
end
-- ============================================================
-- INPUT HANDLER
-- ============================================================
local guiVisible = true
UserInputService.InputBegan:Connect(function(input, gpe)
    if input.KeyCode==Enum.KeyCode.Space then spaceHeld=true end
    if waitingForKeybind then
        if input.UserInputType~=Enum.UserInputType.Keyboard then return end
        if input.KeyCode==Enum.KeyCode.Unknown then return end
        local k = input.KeyCode
        KEYBINDS[waitingForKeybind] = k
        local badgeBtn = KeyBindBtns[waitingForKeybind]
        if badgeBtn then
            badgeBtn.Text = k.Name
            TweenService:Create(badgeBtn, TweenInfo.new(0.15), {BackgroundColor3 = C.badge}):Play()
        end
        waitingForKeybind = nil
        return
    end
    if gpe then return end
    if input.KeyCode==Enum.KeyCode.U then
        guiVisible=not guiVisible
        main.Visible=guiVisible; miniBtn.Visible=not guiVisible
        return
    end
    dispatchKey(input.KeyCode)
end)
UserInputService.InputEnded:Connect(function(input)
    if input.KeyCode==Enum.KeyCode.Space then spaceHeld=false end
end)
-- ============================================================
-- CHARACTER RESPAWN
-- ============================================================
Player.CharacterAdded:Connect(function()
    task.wait(1)
    if Enabled.SpinBot then stopSpinBot(); task.wait(0.1); startSpinBot() end
    if Enabled.Galaxy then setupGalaxyForce(); adjustGalaxyJump() end
    if Enabled.SpamBat then stopSpamBat(); task.wait(0.1); startSpamBat(); startSpamBatCircle() end
    if Enabled.Unwalk then startUnwalk() end
    if Enabled.AutoSteal then startAutoSteal() end
    task.wait(0.5)
    pcall(function() local cam=workspace.CurrentCamera; if cam and Values.FOV then cam.FieldOfView=Values.FOV end end)
end)
print("INTERSTELLAR DUELS Loaded — Press U to toggle GUI.")
-- =========================================================
-- STELLA VIOLA ELEGANTE
-- ============================================================
-- =====================================================
--pastebin
-- Crea la ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
-- Crea la TextLabel principale
local textLabel = Instance.new("TextLabel")
textLabel.Parent = screenGui
textLabel.Size = UDim2.new(0, 300, 0, 40) -- più piccola
textLabel.Position = UDim2.new(0.5, -150, 0.5, -20) -- centrata
textLabel.BackgroundTransparency = 1
textLabel.Text = "https://discord.gg/TpeuntSm"
textLabel.TextColor3 = Color3.fromRGB(255, 255, 255) -- bianco
textLabel.Font = Enum.Font["GothamBlack"] -- placeholder se Senju UI non esiste
textLabel.TextScaled = true
textLabel.TextWrapped = true
-- Bordo nero spesso (simulato con duplicati)
textLabel.TextStrokeTransparency = 0
textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
-- Funzione per creare contorno più spesso
local offsets = {Vector2.new(-1,0), Vector2.new(1,0), Vector2.new(0,-1), Vector2.new(0,1)}
for _, offset in pairs(offsets) do
    local outline = textLabel:Clone()
    outline.TextColor3 = Color3.fromRGB(0, 0, 0)
    outline.TextStrokeTransparency = 1
    outline.Position = UDim2.new(0.5, -150 + offset.X, 0.5, -20 + offset.Y)
    outline.Parent = screenGui
    outline.ZIndex = textLabel.ZIndex - 1
end
-- ============================================================
-- DISCORD WATERMARK + EFFETTI VISIVI
-- ============================================================
local function addDiscordWatermark()
    local watermark = Instance.new("TextLabel")
    watermark.Name = "DiscordWatermark"
    watermark.Parent = sg -- sg è la ScreenGui principale
    watermark.Size = UDim2.new(0, 220, 0, 24)
    watermark.Position = UDim2.new(0.5, -110, 1, -30)
    watermark.BackgroundTransparency = 1
    watermark.TextColor3 = Color3.fromRGB(200, 150, 255)
    watermark.TextStrokeTransparency = 0
    watermark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    watermark.Font = Enum.Font.GothamBold
    watermark.TextSize = 12
    watermark.TextXAlignment = Enum.TextXAlignment.Center
    watermark.ZIndex = 50
end
task.spawn(addDiscordWatermark)
-- Arrotondamento
-- ============================================================
-- WATERMARK FINALE
-- ============================================================
task.spawn(function()
    local watermark = Instance.new("TextLabel")
    watermark.Parent = sg
    watermark.Size = UDim2.new(0, 250, 0, 20)
    watermark.Position = UDim2.new(0.5, -125, 1, -25)
    watermark.BackgroundTransparency = 1
    watermark.TextColor3 = Color3.fromRGB(200, 150, 255)
    watermark.TextStrokeTransparency = 0
    watermark.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    watermark.Font = Enum.Font.GothamBold
    watermark.TextSize = 11
    watermark.TextXAlignment = Enum.TextXAlignment.Center
    watermark.ZIndex = 50
end)
-- ============================================================
-- MINI BUTTON STYLE - BOTTONI QUADRATI DRAGGABILI SINGOLI
-- ============================================================
local miniActionSg = Instance.new("ScreenGui")
miniActionSg.Name = "MiniActionButtons"
miniActionSg.ResetOnSpawn = false
miniActionSg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
miniActionSg.Parent = Player.PlayerGui

local MINI_KEYBINDS = {
    BATLOCK    = Enum.KeyCode.Unknown,
    AUTOLEFT   = Enum.KeyCode.Unknown,
    AUTORIGHT2 = Enum.KeyCode.Unknown,
    FLOAT2     = Enum.KeyCode.Unknown,
    DROP2      = Enum.KeyCode.Unknown,
}

local miniWaitingKeybind = nil
local miniKbBtns = {}

local function createMiniActionBtn(startX, startY, labelTxt, color, keybindKey, callback)
    local btnSg = Instance.new("ScreenGui")
    btnSg.Name = "MiniBtn_" .. keybindKey
    btnSg.ResetOnSpawn = false
    btnSg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    btnSg.Parent = Player.PlayerGui

    local BTN_W = 120
    local BTN_H = 50

    local frame = Instance.new("Frame", btnSg)
    frame.Size = UDim2.new(0, BTN_W, 0, BTN_H)
    frame.Position = UDim2.new(0, startX, 0, startY)
    frame.BackgroundColor3 = Color3.fromRGB(8, 8, 12)
    frame.BackgroundTransparency = 0.08
    frame.BorderSizePixel = 0
    frame.Active = true

    local corner = Instance.new("UICorner", frame)
    corner.CornerRadius = UDim.new(0, 6)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Thickness = 1.2
    stroke.Color = color
    stroke.Transparency = 0.25
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    local dot = Instance.new("Frame", frame)
    dot.Size = UDim2.new(0, 5, 0, 5)
    dot.Position = UDim2.new(0, 7, 0.5, -2.5)
    dot.BackgroundColor3 = color
    dot.BorderSizePixel = 0
    local dotCorner = Instance.new("UICorner", dot)
    dotCorner.CornerRadius = UDim.new(0, 3)

    local lbl = Instance.new("TextLabel", frame)
    lbl.Size = UDim2.new(1, -(16 + 34), 1, 0)
    lbl.Position = UDim2.new(0, 16, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelTxt
    lbl.TextColor3 = Color3.fromRGB(210, 210, 225)
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 10
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.TextYAlignment = Enum.TextYAlignment.Center

    local KB_W2, KB_H2 = 30, 18
    local kbBtn = Instance.new("TextButton", frame)
    kbBtn.Size = UDim2.new(0, KB_W2, 0, KB_H2)
    kbBtn.Position = UDim2.new(1, -(KB_W2 + 4), 0.5, -KB_H2 / 2)
    kbBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
    kbBtn.Text = (MINI_KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or MINI_KEYBINDS[keybindKey].Name
    kbBtn.TextColor3 = Color3.fromRGB(170, 170, 195)
    kbBtn.Font = Enum.Font.GothamBold
    kbBtn.TextSize = 7
    kbBtn.BorderSizePixel = 0
    kbBtn.ZIndex = frame.ZIndex + 2

    local kbCorner = Instance.new("UICorner", kbBtn)
    kbCorner.CornerRadius = UDim.new(0, 3)
    local kbStroke = Instance.new("UIStroke", kbBtn)
    kbStroke.Thickness = 1
    kbStroke.Color = Color3.fromRGB(70, 70, 100)
    kbStroke.Transparency = 0.3
    kbStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

    miniKbBtns[keybindKey] = kbBtn

    local dragging   = false
    local didDrag    = false
    local dragStart  = Vector2.zero
    local frameStart = nil
    local THRESHOLD  = 5

    local dragHitbox = Instance.new("TextButton", frame)
    dragHitbox.Size = UDim2.new(1, -(KB_W2 + 8), 1, 0)
    dragHitbox.BackgroundTransparency = 1
    dragHitbox.Text = ""
    dragHitbox.ZIndex = frame.ZIndex + 1
    dragHitbox.BorderSizePixel = 0

    local function getInputPos(inp)
        if inp.UserInputType == Enum.UserInputType.Touch then
            return Vector2.new(inp.Position.X, inp.Position.Y)
        end
        return UserInputService:GetMouseLocation()
    end

    dragHitbox.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            dragging   = true
            didDrag    = false
            dragStart  = getInputPos(inp)
            frameStart = frame.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType ~= Enum.UserInputType.MouseMovement
        and inp.UserInputType ~= Enum.UserInputType.Touch then return end
        local cur   = getInputPos(inp)
        local delta = cur - dragStart
        if delta.Magnitude > THRESHOLD then
            didDrag = true
            frame.Position = UDim2.new(
                frameStart.X.Scale,
                frameStart.X.Offset + delta.X,
                frameStart.Y.Scale,
                frameStart.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(inp)
        if not dragging then return end
        if inp.UserInputType == Enum.UserInputType.MouseButton1
        or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            if not didDrag then
                TweenService:Create(frame, TweenInfo.new(0.07), {
                    BackgroundColor3 = color,
                    BackgroundTransparency = 0.45
                }):Play()
                task.delay(0.16, function()
                    TweenService:Create(frame, TweenInfo.new(0.18), {
                        BackgroundColor3 = Color3.fromRGB(8, 8, 12),
                        BackgroundTransparency = 0.08
                    }):Play()
                end)
                playSound("rbxassetid://6895079813", 0.3, 1.1)
                callback()
            end
            didDrag = false
        end
    end)

    frame.MouseEnter:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.12), {BackgroundTransparency = 0.0}):Play()
        TweenService:Create(stroke, TweenInfo.new(0.12), {Transparency = 0.0}):Play()
    end)
    frame.MouseLeave:Connect(function()
        TweenService:Create(frame, TweenInfo.new(0.12), {BackgroundTransparency = 0.08}):Play()
        TweenService:Create(stroke, TweenInfo.new(0.12), {Transparency = 0.25}):Play()
    end)

    kbBtn.MouseButton1Click:Connect(function()
        if miniWaitingKeybind == keybindKey then
            miniWaitingKeybind = nil
            kbBtn.Text = (MINI_KEYBINDS[keybindKey] == Enum.KeyCode.Unknown) and "—" or MINI_KEYBINDS[keybindKey].Name
            TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 32)}):Play()
            return
        end
        if miniWaitingKeybind then
            local prev = miniKbBtns[miniWaitingKeybind]
            if prev then
                local pkc = MINI_KEYBINDS[miniWaitingKeybind]
                prev.Text = (pkc == Enum.KeyCode.Unknown) and "—" or pkc.Name
                TweenService:Create(prev, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 32)}):Play()
            end
        end
        miniWaitingKeybind = keybindKey
        kbBtn.Text = "?"
        TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = color}):Play()
        playSound("rbxassetid://6895079813", 0.3, 1.5)
    end)

    kbBtn.MouseButton2Click:Connect(function()
        MINI_KEYBINDS[keybindKey] = Enum.KeyCode.Unknown
        kbBtn.Text = "—"
        miniWaitingKeybind = nil
        TweenService:Create(kbBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 32)}):Play()
    end)

    return frame
end

-- Input handler keybinds mini
UserInputService.InputBegan:Connect(function(input, gpe)
    if miniWaitingKeybind then
        if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        if input.KeyCode == Enum.KeyCode.Unknown then return end
        local k = input.KeyCode
        MINI_KEYBINDS[miniWaitingKeybind] = k
        local badgeBtn = miniKbBtns[miniWaitingKeybind]
        if badgeBtn then
            badgeBtn.Text = k.Name
            TweenService:Create(badgeBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 32)}):Play()
        end
        miniWaitingKeybind = nil
        return
    end
    if gpe then return end
    for key, kc in pairs(MINI_KEYBINDS) do
        if kc ~= Enum.KeyCode.Unknown and input.KeyCode == kc then
            if key == "BATLOCK"    then batLockCallback()   end
            if key == "AUTOLEFT"   then autoLeftCallback()  end
            if key == "AUTORIGHT2" then autoRightCallback() end
            if key == "FLOAT2"     then floatCallback()     end
            if key == "DROP2"      then dropCallback()      end
        end
    end
end)

-- Vortex Hub — Mini Buttons + Desync integrato
-- LocalScript in StarterPlayerScripts o StarterGui

local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService       = game:GetService("RunService")
local TweenService     = game:GetService("TweenService")

local Player    = Players.LocalPlayer
local lp        = Player
local playerGui = lp:WaitForChild("PlayerGui")

-- ========================
-- SCREEN GUI
-- ========================

local screenGui = Instance.new("ScreenGui")
screenGui.Name           = "VortexHub"
screenGui.ResetOnSpawn   = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent         = playerGui

-- ============================================================
-- HELPER: crea mini bottone (stile originale) + keybind badge
-- ============================================================

-- Tabella globale per registrare tutti i keybind: { keyCode -> callback }
local globalKeybinds = {}
-- Tasti appena assegnati: bloccati per un tick così non partono subito
local keybindBlocked = {}

UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	local kc = input.KeyCode
	if keybindBlocked[kc] then return end
	local fn = globalKeybinds[kc]
	if fn then fn() end
end)

local function createMiniActionBtn(x, y, name, color, labelText, defaultKey, callback, extraFrames)
	local keybind = defaultKey -- Enum.KeyCode

	-- Registra il keybind globale
	if keybind then
		globalKeybinds[keybind] = callback
	end

	-- Frame principale
	local frame = Instance.new("Frame")
	frame.Size                   = UDim2.new(0, 120, 0, 32)
	frame.Position               = UDim2.new(0, x, 0, y)
	frame.BackgroundColor3       = Color3.fromRGB(10, 10, 14)
	frame.BackgroundTransparency = 0.15
	frame.BorderSizePixel        = 0
	frame.Parent                 = screenGui
	Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 5)

	local stroke = Instance.new("UIStroke")
	stroke.Color           = color
	stroke.Thickness       = 1
	stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	stroke.Parent          = frame

	-- Label testo centrata
	local lbl = Instance.new("TextLabel")
	lbl.Size                 = UDim2.new(1, -36, 1, 0)
	lbl.Position             = UDim2.new(0, 0, 0, 0)
	lbl.BackgroundTransparency = 1
	lbl.Text                 = labelText
	lbl.TextColor3           = Color3.fromRGB(255, 255, 255)
	lbl.TextSize             = 12
	lbl.Font                 = Enum.Font.GothamBlack
	lbl.TextXAlignment       = Enum.TextXAlignment.Center
	lbl.TextYAlignment       = Enum.TextYAlignment.Center
	lbl.Parent               = frame

	-- Keybind badge (angolo in basso a destra) — PIU' GRANDE
	local badge = Instance.new("TextButton")
	badge.Size             = UDim2.new(0, 32, 0, 18)
	badge.Position         = UDim2.new(1, -34, 0.5, -9)
	badge.BackgroundColor3 = Color3.fromRGB(20, 18, 35)
	badge.BorderSizePixel  = 0
	badge.Text             = keybind and keybind.Name or "—"
	badge.TextColor3       = Color3.fromRGB(210, 190, 255)
	badge.Font             = Enum.Font.GothamBold
	badge.TextSize         = 10
	badge.ZIndex           = 5
	badge.Parent           = frame
	Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)
	local badgeStroke = Instance.new("UIStroke", badge)
	badgeStroke.Color = color; badgeStroke.Thickness = 1
	badgeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

	-- Popup keybind
	local keybindPopup = nil
	local function openKeybindPopup()
		if keybindPopup and keybindPopup.Parent then
			keybindPopup:Destroy(); keybindPopup = nil; return
		end
		keybindPopup = Instance.new("Frame", frame)
		keybindPopup.Size             = UDim2.new(0, 110, 0, 44)
		keybindPopup.Position         = UDim2.new(1, 6, 1, -44)
		keybindPopup.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
		keybindPopup.BorderSizePixel  = 0
		keybindPopup.ZIndex           = 20
		Instance.new("UICorner", keybindPopup).CornerRadius = UDim.new(0, 5)
		local ps = Instance.new("UIStroke", keybindPopup)
		ps.Color = color; ps.Thickness = 1; ps.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

		local pt = Instance.new("TextLabel", keybindPopup)
		pt.Size = UDim2.new(1,0,0,20); pt.Position = UDim2.new(0,0,0,4)
		pt.BackgroundTransparency = 1; pt.Text = "PRESS A KEY..."
		pt.TextColor3 = Color3.fromRGB(255,255,255); pt.Font = Enum.Font.GothamBlack
		pt.TextSize = 9; pt.TextXAlignment = Enum.TextXAlignment.Center

		local cl = Instance.new("TextLabel", keybindPopup)
		cl.Size = UDim2.new(1,0,0,16); cl.Position = UDim2.new(0,0,0,24)
		cl.BackgroundTransparency = 1
		cl.Text = "now: " .. (keybind and keybind.Name or "—")
		cl.TextColor3 = Color3.fromRGB(180,160,220); cl.Font = Enum.Font.Gotham
		cl.TextSize = 8; cl.TextXAlignment = Enum.TextXAlignment.Center

		local listenConn
		listenConn = UserInputService.InputBegan:Connect(function(input, gpe)
			if gpe then return end
			local kc = input.KeyCode
			if kc == Enum.KeyCode.Unknown then return end
			if kc == Enum.KeyCode.W or kc == Enum.KeyCode.A
			or kc == Enum.KeyCode.S or kc == Enum.KeyCode.D then return end
			-- Rimuovi vecchio keybind globale
			if keybind and globalKeybinds[keybind] == callback then
				globalKeybinds[keybind] = nil
			end
			keybind = kc
			-- Registra nuovo keybind globale
			globalKeybinds[keybind] = callback
			-- Blocca il tasto appena scelto così non parte subito
			keybindBlocked[kc] = true
			task.delay(0.3, function() keybindBlocked[kc] = nil end)
			badge.Text = kc.Name
			cl.Text = "now: " .. kc.Name
			listenConn:Disconnect()
			task.delay(0.5, function()
				if keybindPopup and keybindPopup.Parent then
					keybindPopup:Destroy(); keybindPopup = nil
				end
			end)
		end)
		keybindPopup.AncestryChanged:Connect(function()
			if not keybindPopup.Parent and listenConn then listenConn:Disconnect() end
		end)
	end
	badge.MouseButton1Click:Connect(openKeybindPopup)

	-- Bottone trasparente (sopra tutto tranne badge)
	local btn = Instance.new("TextButton")
	btn.Size                 = UDim2.new(1, -36, 1, 0)
	btn.Position             = UDim2.new(0, 0, 0, 0)
	btn.BackgroundTransparency = 1
	btn.Text                 = ""
	btn.ZIndex               = 2
	btn.Parent               = frame

	-- Hover
	btn.MouseEnter:Connect(function()
		TweenService:Create(frame, TweenInfo.new(0.12), {
			BackgroundColor3     = Color3.fromRGB(25, 25, 35),
			BackgroundTransparency = 0.05
		}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(frame, TweenInfo.new(0.15), {
			BackgroundColor3     = Color3.fromRGB(10, 10, 14),
			BackgroundTransparency = 0.15
		}):Play()
	end)

	-- Click
	btn.MouseButton1Click:Connect(function()
		frame.Size = UDim2.new(0, 114, 0, 29)
		task.delay(0.1, function() frame.Size = UDim2.new(0, 120, 0, 32) end)
		callback()
	end)

	-- Drag (trascina anche gli extraFrames se forniti)
	-- Durante il drag i bottoni salgono di DRAG_LIFT px così il cursore
	-- non sovrasta il frame e non rischia di attivarlo al rilascio.
	local DRAG_LIFT = 10
	local dragging, dragStart, startPos = false, nil, nil
	local extraStartPositions = {}

	local function applyLift(lift)
		TweenService:Create(frame, TweenInfo.new(0.08), {
			Position = UDim2.new(frame.Position.X.Scale, frame.Position.X.Offset,
			                     frame.Position.Y.Scale, frame.Position.Y.Offset + lift)
		}):Play()
		if extraFrames then
			for _, ef in ipairs(extraFrames) do
				if ef and ef.Parent then
					TweenService:Create(ef, TweenInfo.new(0.08), {
						Position = UDim2.new(ef.Position.X.Scale, ef.Position.X.Offset,
						                     ef.Position.Y.Scale, ef.Position.Y.Offset + lift)
					}):Play()
				end
			end
		end
	end

	btn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			-- Solleva prima di registrare startPos, poi aspetta il tween
			applyLift(-DRAG_LIFT)
			task.delay(0.09, function()
				dragging = true
				dragStart = input.Position
				startPos = frame.Position
				extraStartPositions = {}
				if extraFrames then
					for _, ef in ipairs(extraFrames) do
						table.insert(extraStartPositions, ef.Position)
					end
				end
			end)
		end
	end)
	btn.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			-- Abbassa di nuovo al rilascio
			applyLift(DRAG_LIFT)
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
			local d = input.Position - dragStart
			frame.Position = UDim2.new(
				startPos.X.Scale, startPos.X.Offset + d.X,
				startPos.Y.Scale, startPos.Y.Offset + d.Y
			)
			if extraFrames then
				for i, ef in ipairs(extraFrames) do
					local sp = extraStartPositions[i]
					if sp and ef and ef.Parent then
						ef.Position = UDim2.new(
							sp.X.Scale, sp.X.Offset + d.X,
							sp.Y.Scale, sp.Y.Offset + d.Y
						)
					end
				end
			end
		end
	end)

	return frame, lbl
end

-- ============================================================
-- DESYNC LOGIC
-- ============================================================

local hooked      = false
local ghostModel  = nil
local groundParts = {}
local attachments = {}
local vfxConn     = nil

local GROUND_OFFSET  = 3.1
local SPARK_INTERVAL = 0.05

local lightningColor = ColorSequence.new({
	ColorSequenceKeypoint.new(0,   Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 180, 255)),
	ColorSequenceKeypoint.new(1,   Color3.fromRGB(0,   40,  200)),
})
local sparkSize = NumberSequence.new({
	NumberSequenceKeypoint.new(0,   0.18),
	NumberSequenceKeypoint.new(0.5, 0.08),
	NumberSequenceKeypoint.new(1,   0),
})

local TOOL_NAME = "Flying Carpet"
local resetConn = nil

local function executeReset()
	if resetConn then resetConn:Disconnect(); resetConn = nil end
	local char = lp.Character; if not char then return end
	local hum  = char:FindFirstChildOfClass("Humanoid")
	local hrp  = char:FindFirstChild("HumanoidRootPart")
	if not hrp or not hum then return end
	local tool = lp.Backpack:FindFirstChild(TOOL_NAME) or char:FindFirstChild(TOOL_NAME)
	if tool then hum:EquipTool(tool) end
	hrp.CFrame = CFrame.new(1000000, 1000000, 0)
	resetConn = RunService.RenderStepped:Connect(function()
		local c = lp.Character; if not c then resetConn:Disconnect(); resetConn = nil; return end
		local h = c:FindFirstChildOfClass("Humanoid")
		local r = c:FindFirstChild("HumanoidRootPart")
		if not r or (h and h.Health <= 0) then resetConn:Disconnect(); resetConn = nil; return end
		r.CFrame = CFrame.new(1000000, 1000000, 0)
	end)
end

local function removeGhost()
	if vfxConn then vfxConn:Disconnect(); vfxConn = nil end
	for _, p in ipairs(groundParts) do
		if p.dot and p.dot.Parent then p.dot:Destroy() end
	end
	groundParts = {}; attachments = {}
	if ghostModel then ghostModel:Destroy(); ghostModel = nil end
end

local function rakhook(packet)
	if packet.PacketId == 0x1B then
		local buf = packet.AsBuffer
		buffer.writeu32(buf, 1, 0xFFFFFFFF)
		packet:SetData(buf)
	end
end

local function makeSparks(parent)
	local att    = Instance.new("Attachment"); att.Parent = parent
	local sparks = Instance.new("ParticleEmitter")
	sparks.Color         = lightningColor
	sparks.LightEmission = 1; sparks.LightInfluence = 0
	sparks.Size          = sparkSize
	sparks.Lifetime      = NumberRange.new(0.1, 0.3)
	sparks.Rate          = 0
	sparks.Speed         = NumberRange.new(5, 20)
	sparks.SpreadAngle   = Vector2.new(180, 180)
	sparks.RotSpeed      = NumberRange.new(-360, 360)
	sparks.Rotation      = NumberRange.new(0, 360)
	sparks.Parent        = att
	return att
end

local function createGhost(pos)
	removeGhost()
	local char = lp.Character; if not char then return end
	local hrp  = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	local offset = pos - hrp.Position
	char.Archivable = true
	local ghost = char:Clone(); char.Archivable = false
	if not ghost then return end
	ghost.Name = "GhostMarker"
	for _, v in ipairs(ghost:GetDescendants()) do
		pcall(function()
			if v:IsA("Script") or v:IsA("LocalScript") or v:IsA("ModuleScript")
				or v:IsA("Animator") or v:IsA("AnimationController") then v:Destroy() end
		end)
	end
	local hum = ghost:FindFirstChildOfClass("Humanoid")
	if hum then hum:Destroy() end
	for _, v in ipairs(ghost:GetDescendants()) do
		pcall(function()
			if v:IsA("BasePart") then
				v.Anchored = true; v.CanCollide = false; v.CanTouch = false
				v.CanQuery = false; v.CastShadow = false; v.Transparency = 0
				v.Material = Enum.Material.SmoothPlastic
				v.Color    = Color3.fromRGB(10, 10, 10)
				v.CFrame   = v.CFrame + offset
				if v.Name ~= "HumanoidRootPart" then
					for e = 1, 3 do table.insert(attachments, makeSparks(v)) end
				end
			end
		end)
	end
	local ghostHRP = ghost:FindFirstChild("HumanoidRootPart")
	if ghostHRP then
		ghostHRP.Transparency = 1
		ghostHRP.CFrame = CFrame.new(pos) * (hrp.CFrame - hrp.CFrame.Position)
	end
	local hl = Instance.new("Highlight")
	hl.FillColor           = Color3.fromRGB(0, 0, 0)
	hl.FillTransparency    = 0.6
	hl.OutlineColor        = Color3.fromRGB(30, 30, 30)
	hl.OutlineTransparency = 0.5
	hl.DepthMode           = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Adornee             = ghost
	hl.Parent              = ghost
	ghost.Parent = workspace
	ghostModel   = ghost
	for _, v in ipairs(ghost:GetDescendants()) do
		if v:IsA("BasePart") then
			v.CanCollide = false; v.CanTouch = false; v.CanQuery = false
		end
	end
	local square = Instance.new("Part")
	square.Anchored = true; square.CanCollide = false
	square.CanTouch = false; square.CanQuery  = false
	square.CastShadow  = false
	square.Size        = Vector3.new(8, 0.1, 8)
	square.Shape       = Enum.PartType.Block
	square.Material    = Enum.Material.SmoothPlastic
	square.Color       = Color3.fromRGB(0, 0, 0)
	square.Transparency = 0.75
	square.CFrame      = CFrame.new(pos.X, pos.Y - GROUND_OFFSET, pos.Z)
	square.Parent      = workspace
	local billboard = Instance.new("BillboardGui")
	billboard.Size        = UDim2.new(0, 140, 0, 30)
	billboard.StudsOffset = Vector3.new(0, 0.3, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent      = square
	local lbl2 = Instance.new("TextLabel")
	lbl2.Size                   = UDim2.new(1, 0, 1, 0)
	lbl2.BackgroundColor3       = Color3.fromRGB(0, 0, 0)
	lbl2.BackgroundTransparency = 0.3
	lbl2.Text                   = "VORTEX POS"
	lbl2.TextColor3             = Color3.fromRGB(255, 255, 255)
	lbl2.TextSize               = 14
	lbl2.Font                   = Enum.Font.GothamBlack
	lbl2.TextXAlignment         = Enum.TextXAlignment.Center
	lbl2.TextYAlignment         = Enum.TextYAlignment.Center
	lbl2.Parent                 = billboard
	local lblStroke = Instance.new("UIStroke")
	lblStroke.Color           = Color3.fromRGB(0,0,0)
	lblStroke.Thickness       = 1
	lblStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	lblStroke.Parent          = lbl2
	Instance.new("UICorner", lbl2).CornerRadius = UDim.new(0, 3)
	table.insert(groundParts, {dot = square, baseAngle = 0, isOuter = false})
	local sparkTimer = 0
	vfxConn = RunService.Heartbeat:Connect(function(dt)
		if not ghostModel or not ghostModel.Parent then return end
		hl.FillColor = Color3.fromRGB(0,0,0); hl.FillTransparency = 0.6
		hl.OutlineColor = Color3.fromRGB(30,30,30); hl.OutlineTransparency = 0.5
		sparkTimer = sparkTimer + dt
		if sparkTimer >= SPARK_INTERVAL then
			sparkTimer = 0
			local numAtts = #attachments
			if numAtts > 0 then
				for b = 1, math.random(2, 5) do
					local pick = attachments[math.random(1, numAtts)]
					if pick and pick.Parent then
						local em = pick:FindFirstChildOfClass("ParticleEmitter")
						if em then em:Emit(math.random(8, 25)) end
					end
				end
			end
			for _, v in ipairs(ghostModel:GetDescendants()) do
				if v:IsA("BasePart") then
					v.CanCollide = false; v.CanTouch = false; v.CanQuery = false; v.Anchored = true
				end
			end
		end
	end)
end

local desyncLabel = nil

local function toggleDesync()
	local char = lp.Character; if not char then return end
	local hrp  = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	if hooked then
		raknet.remove_send_hook(rakhook)
		removeGhost()
	else
		createGhost(hrp.Position)
		raknet.add_send_hook(rakhook)
		executeReset()
	end
	hooked = not hooked
	if desyncLabel then
		desyncLabel.TextColor3 = hooked
			and Color3.fromRGB(255, 80, 80)
			or  Color3.fromRGB(255, 255, 255)
	end
end

-- Flag condiviso: true quando autoL o autoR stanno girando.
-- Il vortex lo legge per non sovrascrivere la velocità X/Z dell'autoplay.
local autoRunning = false

-- ============================================================
-- 1. BATLOCK
-- ============================================================
do
	local isStealingNow = false
	local lockConn, clickConn, chaseVel = nil, nil, nil
	local STEAL_SPEED = 50

	local function findThief()
		local mc = Player.Character; if not mc then return nil end
		local mr = mc:FindFirstChild("HumanoidRootPart"); if not mr then return nil end
		local best, bd = nil, math.huge
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= Player and p.Character then
				local r = p.Character:FindFirstChild("HumanoidRootPart")
				if r then local d = (r.Position - mr.Position).Magnitude; if d < bd then bd = d; best = p end end
			end
		end
		return best
	end

	local function stopLock()
		if lockConn then lockConn:Disconnect(); lockConn = nil end
		if chaseVel and chaseVel.Parent then chaseVel:Destroy(); chaseVel = nil end
	end

	local function startLock(target)
		stopLock()
		lockConn = RunService.Heartbeat:Connect(function()
			if not isStealingNow then return end
			local mc, tc = Player.Character, target and target.Character
			if not mc or not tc then return end
			local mr = mc:FindFirstChild("HumanoidRootPart")
			local tr = tc:FindFirstChild("HumanoidRootPart")
			if not mr or not tr then return end
			local dist = (tr.Position - mr.Position).Magnitude
			local dir  = (tr.Position - mr.Position).Unit
			if dist > 3 then
				if not chaseVel or not chaseVel.Parent then
					chaseVel = Instance.new("BodyVelocity")
					chaseVel.MaxForce = Vector3.new(1e5, 1e5, 1e5)
					chaseVel.P = 1e5; chaseVel.Parent = mr
				end
				chaseVel.Velocity = dir * STEAL_SPEED
			else
				if chaseVel and chaseVel.Parent then chaseVel:Destroy(); chaseVel = nil end
			end
		end)
	end

	local function equipBat()
		local c = Player.Character; if not c then return end
		local hum = c:FindFirstChildOfClass("Humanoid"); if not hum then return end
		hum:UnequipTools(); task.wait(0.1)
		local bp = Player:FindFirstChildOfClass("Backpack")
		if bp then
			for _, tool in ipairs(bp:GetChildren()) do
				if tool:IsA("Tool") and tool.Name:lower():find("bat") then hum:EquipTool(tool); return end
			end
		end
	end

	local batToggle = false
	createMiniActionBtn(10, 80, "BatLock", Color3.fromRGB(0, 200, 255), "BATLOCK", Enum.KeyCode.B, function()
		batToggle = not batToggle
		isStealingNow = batToggle
		if batToggle then
			local target = findThief(); equipBat()
			if target then startLock(target) end
			if clickConn then clickConn:Disconnect() end
			clickConn = RunService.Heartbeat:Connect(function()
				if not isStealingNow then return end
				local c    = Player.Character
				local tool = c and c:FindFirstChildOfClass("Tool")
				if tool then pcall(function() tool:Activate() end) end
			end)
		else
			stopLock()
			if clickConn then clickConn:Disconnect(); clickConn = nil end
		end
	end)
end

-- ============================================================
-- 2. AUTO LEFT
-- ============================================================
do
	local A1_P1 = Vector3.new(-472.59, -7.30, 94.43)
	local A1_P2 = Vector3.new(-484.55, -5.33, 95.05)
	local A1_P3 = Vector3.new(-472.59, -7.30, 94.43)
	local A1_P4 = Vector3.new(-471.25, -6.83, 7.08)
	local SPEED_IDA, SPEED_VOLTA = 61.2, 30
	local autoL = false
	local igCache, instaG = {}, false

	RunService.Heartbeat:Connect(function()
		if not instaG then return end
		local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
		if not r then return end
		for _, v in pairs(workspace:GetDescendants()) do
			if v:IsA("ProximityPrompt") then
				local p   = v.Parent
				local pos = p:IsA("Attachment") and p.WorldPosition or (p:IsA("BasePart") and p.Position)
				if pos and (pos - r.Position).Magnitude < 7 then
					if not igCache[v] then
						local data = {hold = {}, trigger = {}, ready = true}
						pcall(function()
							for _, c in pairs(getconnections(v.PromptButtonHoldBegan)) do
								if c.Function then table.insert(data.hold, c.Function) end
							end
							for _, c in pairs(getconnections(v.Triggered)) do
								if c.Function then table.insert(data.trigger, c.Function) end
							end
						end)
						igCache[v] = data
					end
					local d = igCache[v]
					if d and d.ready then
						d.ready = false
						task.spawn(function()
							for _, fn in pairs(d.hold) do task.spawn(fn) end
							task.wait(0.15)
							for _, fn in pairs(d.trigger) do task.spawn(fn) end
							task.wait(0.05); d.ready = true
						end)
					end
				end
			end
		end
	end)

	local function goL(pos, spd, cond)
		local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
		if not r then return end
		while cond() and (r.Position - pos).Magnitude > 1 do
			local d = (pos - r.Position).Unit
			r.AssemblyLinearVelocity = Vector3.new(d.X * spd, r.AssemblyLinearVelocity.Y, d.Z * spd)
			task.wait()
		end
	end

	createMiniActionBtn(10, 122, "Auto Left", Color3.fromRGB(100, 200, 255), "AUTOLEFT", Enum.KeyCode.L, function()
		autoL = not autoL
		if autoL then
			autoRunning = true
			task.spawn(function()
				goL(A1_P1, SPEED_IDA,   function() return autoL end)
				goL(A1_P2, SPEED_IDA,   function() return autoL end)
				instaG = true
				goL(A1_P3, SPEED_VOLTA, function() return autoL end)
				instaG = false
				goL(A1_P4, SPEED_VOLTA, function() return autoL end)
				autoL = false
				autoRunning = false
			end)
		else
			instaG = false
			autoRunning = false
			local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
			if r then r.AssemblyLinearVelocity = Vector3.new(0, r.AssemblyLinearVelocity.Y, 0) end
		end
	end)
end

-- ============================================================
-- 3. AUTO RIGHT
-- ============================================================
do
	local B1 = Vector3.new(-474.02, -7.30, 25.55)
	local B2 = Vector3.new(-484.92, -5.13, 24.53)
	local B3 = Vector3.new(-474.02, -7.30, 25.55)
	local B4 = Vector3.new(-470.93, -6.83, 113.38)
	local SPEED_IDA, SPEED_VOLTA = 61.2, 30
	local autoR = false

	local function goR(pos, spd, cond)
		local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
		if not r then return end
		while cond() and (r.Position - pos).Magnitude > 1 do
			local d = (pos - r.Position).Unit
			r.AssemblyLinearVelocity = Vector3.new(d.X * spd, r.AssemblyLinearVelocity.Y, d.Z * spd)
			task.wait()
		end
	end

	createMiniActionBtn(10, 164, "Auto Right", Color3.fromRGB(100, 200, 255), "AUTORIGHT", Enum.KeyCode.R, function()
		autoR = not autoR
		if autoR then
			autoRunning = true
			task.spawn(function()
				goR(B1, SPEED_IDA,   function() return autoR end)
				goR(B2, SPEED_IDA,   function() return autoR end)
				goR(B3, SPEED_VOLTA, function() return autoR end)
				goR(B4, SPEED_VOLTA, function() return autoR end)
				autoR = false
				autoRunning = false
			end)
		else
			autoRunning = false
			local r = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
			if r then r.AssemblyLinearVelocity = Vector3.new(0, r.AssemblyLinearVelocity.Y, 0) end
		end
	end)
end

-- ============================================================
-- 4. VORTEX SYSTEM
-- ============================================================
do
	local vortexActive     = false
	local vortexConnection = nil
	local settingsPanel    = nil

	local vortexConfig = {
		floatHeight      = 8,
		tpInterval       = 0.15,
		verticalOverride = false,
		verticalVelocity = 0,
		movementKeys     = { Forward = false, Back = false, Left = false, Right = false }
	}

	-- ========== FUNZIONI ESPOSTE PER AUTOPLAY ==========
	-- Funzione per impostare parametri
	_G.SetVortexParameters = function(height, interval)
		vortexConfig.floatHeight = height
		vortexConfig.tpInterval = interval
		print("[Vortex] Parametri aggiornati: ALT=" .. height .. ", DLY=" .. interval)
	end

	-- Funzione per ottenere la configurazione attuale
	_G.GetVortexConfig = function()
		return {
			floatHeight = vortexConfig.floatHeight,
			tpInterval = vortexConfig.tpInterval
		}
	end

	-- Funzione per attivare il float
	_G.EnableVortexFloat = function()
		if not vortexActive then
			vortexActive = true
			enableVortexFloat()
			print("[Vortex] Attivato")
		end
	end

	-- Funzione per disattivare il float
	_G.DisableVortexFloat = function()
		if vortexActive then
			vortexActive = false
			disableVortexFloat()
			print("[Vortex] Disattivato")
		end
	end

	-- Funzione per uccidere completamente il vortex (emergenza)
	_G.KillVortex = function()
		if vortexConnection then
			vortexConnection:Disconnect()
			vortexConnection = nil
		end
		vortexActive = false
		
		local char = Player.Character
		if char then
			local root = char:FindFirstChild("HumanoidRootPart")
			local hum = char:FindFirstChildOfClass("Humanoid")
			if hum then 
				hum.PlatformStand = false 
				hum:Move(Vector3.zero, false)
			end
			if root then
				root.AssemblyLinearVelocity = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
			end
		end
		print("[Vortex] Killato completamente!")
	end

	-- Funzione per ottenere lo stato
	_G.GetVortexActive = function()
		return vortexActive
	end

	-- Funzione per toggle
	_G.ToggleVortex = function()
		vortexActive = not vortexActive
		if vortexActive then
			enableVortexFloat()
		else
			disableVortexFloat()
		end
	end

	-- ============================================================
	-- FUNZIONI INTERNE DEL VORTEX
	-- ============================================================

	local function snapToGround()
		local char = Player.Character; if not char then return end
		local root = char:FindFirstChild("HumanoidRootPart")
		local hum  = char:FindFirstChildOfClass("Humanoid")
		if not root or not hum then return end
		root.AssemblyLinearVelocity  = Vector3.zero
		root.AssemblyAngularVelocity = Vector3.zero
		local rp = RaycastParams.new()
		rp.FilterDescendantsInstances = {char}; rp.FilterType = Enum.RaycastFilterType.Exclude
		local hit = workspace:Raycast(root.Position, Vector3.new(0, -40, 0), rp)
		if hit then
			root.CFrame = CFrame.new(root.Position.X, hit.Position.Y + hum.HipHeight, root.Position.Z) * root.CFrame.Rotation
			root.AssemblyLinearVelocity = Vector3.zero
		else
			root.CFrame = root.CFrame * CFrame.new(0, -8, 0)
		end
	end

	local function enableVortexFloat()
		if vortexConnection then return end
		local char = Player.Character; if not char then return end
		local hum  = char:FindFirstChildOfClass("Humanoid")
		if hum then hum.PlatformStand = true end
		vortexConnection = RunService.Heartbeat:Connect(function()
			local cc = Player.Character; if not cc then return end
			local cr = cc:FindFirstChild("HumanoidRootPart"); if not cr then return end
			local ch = cc:FindFirstChildOfClass("Humanoid")
			cr.AssemblyAngularVelocity = Vector3.zero
			local moveDir = Vector3.zero
			if vortexActive then
				local look  = cr.CFrame.LookVector
				local right = cr.CFrame.RightVector
				if vortexConfig.movementKeys.Forward then moveDir = moveDir + look end
				if vortexConfig.movementKeys.Back    then moveDir = moveDir - look end
				if vortexConfig.movementKeys.Right   then moveDir = moveDir + right end
				if vortexConfig.movementKeys.Left    then moveDir = moveDir - right end
				moveDir = moveDir.Magnitude > 0 and moveDir.Unit or (ch and ch.MoveDirection or Vector3.zero)
			else
				moveDir = ch and ch.MoveDirection or Vector3.zero
			end
			local verticalVel
			if vortexConfig.verticalOverride then
				verticalVel = vortexConfig.verticalVelocity
			else
				local rp = RaycastParams.new()
				rp.FilterDescendantsInstances = {cc}; rp.FilterType = Enum.RaycastFilterType.Exclude
				local gh = workspace:Raycast(cr.Position, Vector3.new(0, -60, 0), rp)
				local gy = gh and gh.Position.Y or (cr.Position.Y - 15)
				local delta = (gy + vortexConfig.floatHeight) - cr.Position.Y
				verticalVel = math.abs(delta) > 0.3 and math.clamp(delta * 15, -41, 41) or 0
			end
			if autoRunning then
				cr.AssemblyLinearVelocity = Vector3.new(
					cr.AssemblyLinearVelocity.X,
					verticalVel,
					cr.AssemblyLinearVelocity.Z
				)
			else
				cr.AssemblyLinearVelocity = Vector3.new(moveDir.X * 28, verticalVel, moveDir.Z * 28)
			end
		end)
	end

	local function disableVortexFloat()
		if vortexConnection then
			vortexConnection:Disconnect()
			vortexConnection = nil
		end
		local char = Player.Character
		if char then
			local root = char:FindFirstChild("HumanoidRootPart")
			local hum  = char:FindFirstChildOfClass("Humanoid")
			if hum then hum.PlatformStand = false end
			if root then
				root.AssemblyLinearVelocity  = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
			end
		end
	end

	task.spawn(function()
		while true do
			if vortexActive and not vortexConfig.verticalOverride then
				enableVortexFloat(); snapToGround()
				task.wait(vortexConfig.tpInterval)
			elseif vortexActive then
				enableVortexFloat(); task.wait(0.05)
			else
				task.wait(0.1)
			end
		end
	end)

	UserInputService.InputBegan:Connect(function(input, gpe)
		if gpe then return end
		local k = input.KeyCode
		if k == Enum.KeyCode.W then vortexConfig.movementKeys.Forward = true end
		if k == Enum.KeyCode.S then vortexConfig.movementKeys.Back    = true end
		if k == Enum.KeyCode.A then vortexConfig.movementKeys.Left    = true end
		if k == Enum.KeyCode.D then vortexConfig.movementKeys.Right   = true end
	end)
	UserInputService.InputEnded:Connect(function(input)
		local k = input.KeyCode
		if k == Enum.KeyCode.W then vortexConfig.movementKeys.Forward = false end
		if k == Enum.KeyCode.S then vortexConfig.movementKeys.Back    = false end
		if k == Enum.KeyCode.A then vortexConfig.movementKeys.Left    = false end
		if k == Enum.KeyCode.D then vortexConfig.movementKeys.Right   = false end
	end)

	local isMobile = not UserInputService.KeyboardEnabled

	local function createSettingsPanel(parentFrame)
		if settingsPanel and settingsPanel.Parent then
			settingsPanel:Destroy(); settingsPanel = nil; return
		end
		local PW = isMobile and 150 or 190
		local PH = isMobile and 120 or 155
		local TH = isMobile and 20  or 24
		local TS = isMobile and 8   or 10
		local SF = isMobile and 26  or 32
		local SG = isMobile and 30  or 36

		settingsPanel = Instance.new("Frame")
		settingsPanel.Size                   = UDim2.new(0, PW, 0, PH)
		settingsPanel.Position               = UDim2.new(1, 6, 0, 0)
		settingsPanel.BackgroundColor3       = Color3.fromRGB(10, 10, 14)
		settingsPanel.BackgroundTransparency = 0.15
		settingsPanel.BorderSizePixel        = 0
		settingsPanel.Parent                 = parentFrame
		Instance.new("UICorner", settingsPanel).CornerRadius = UDim.new(0, 5)
		local ps = Instance.new("UIStroke", settingsPanel)
		ps.Color = Color3.fromRGB(140, 100, 200); ps.Thickness = 1
		ps.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

		local pt = Instance.new("TextLabel", settingsPanel)
		pt.Size = UDim2.new(1,0,0,TH); pt.BackgroundTransparency = 1
		pt.Text = "⚙ VORTEX SETTINGS"
		pt.TextColor3 = Color3.fromRGB(255,255,255); pt.Font = Enum.Font.GothamBlack
		pt.TextSize = TS; pt.TextXAlignment = Enum.TextXAlignment.Center

		local sep = Instance.new("Frame", settingsPanel)
		sep.Size = UDim2.new(0.9,0,0,1); sep.Position = UDim2.new(0.05,0,0,TH)
		sep.BackgroundColor3 = Color3.fromRGB(60,60,80); sep.BorderSizePixel = 0

		local anyInteracting = false

		local function makeSlider(yPos, labelText, min, max, default, fmt, cb)
			local sl = Instance.new("TextLabel", settingsPanel)
			sl.Size = UDim2.new(1,-20,0, isMobile and 12 or 15)
			sl.Position = UDim2.new(0,10,0,yPos); sl.BackgroundTransparency = 1
			sl.Text = labelText .. string.format(fmt, default)
			sl.TextColor3 = Color3.fromRGB(255,255,255); sl.Font = Enum.Font.GothamBlack
			sl.TextSize = TS; sl.TextXAlignment = Enum.TextXAlignment.Left

			local track = Instance.new("Frame", settingsPanel)
			track.Size = UDim2.new(1,-20,0, isMobile and 6 or 3)
			track.Position = UDim2.new(0,10,0, yPos + (isMobile and 14 or 18))
			track.BackgroundColor3 = Color3.fromRGB(30,30,40); track.BorderSizePixel = 0
			Instance.new("UICorner", track).CornerRadius = UDim.new(0,3)

			local fill = Instance.new("Frame", track)
			fill.Size = UDim2.new((default-min)/(max-min),0,1,0)
			fill.BackgroundColor3 = Color3.fromRGB(140, 100, 200); fill.BorderSizePixel = 0
			Instance.new("UICorner", fill).CornerRadius = UDim.new(0,3)

			local dragging = false
			local function setValue(x)
				x = math.clamp(x,0,1)
				local val = min + (max-min)*x
				fill.Size = UDim2.new(x,0,1,0)
				sl.Text = labelText .. string.format(fmt, val)
				cb(val)
			end
			track.InputBegan:Connect(function(input)
				local t = input.UserInputType
				if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
					dragging = true; anyInteracting = true
					setValue((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X)
				end
			end)
			UserInputService.InputChanged:Connect(function(input)
				local t = input.UserInputType
				if dragging and (t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch) then
					setValue((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X)
				end
			end)
			UserInputService.InputEnded:Connect(function(input)
				local t = input.UserInputType
				if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then
					dragging = false; task.delay(0.05, function() anyInteracting = false end)
				end
			end)
		end

		makeSlider(SF,      "ALT: ", 3, 30,   vortexConfig.floatHeight,  "%.1f", function(v) vortexConfig.floatHeight = v end)
		makeSlider(SF + SG, "DLY: ", 0.05, 0.6, vortexConfig.tpInterval, "%.2f", function(v) vortexConfig.tpInterval  = v end)

		local sbY = SF + SG*2 + (isMobile and 4 or 6)
		local sbH = isMobile and 18 or 22
		local saveBtn = Instance.new("TextButton", settingsPanel)
		saveBtn.Size = UDim2.new(1,-20,0,sbH); saveBtn.Position = UDim2.new(0,10,0,sbY)
		saveBtn.BackgroundColor3 = Color3.fromRGB(10,10,14); saveBtn.BorderSizePixel = 0
		saveBtn.Text = "SAVE"; saveBtn.TextColor3 = Color3.fromRGB(255,255,255)
		saveBtn.Font = Enum.Font.GothamBlack; saveBtn.TextSize = TS
		Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0,5)
		local savStroke = Instance.new("UIStroke", saveBtn)
		savStroke.Color = Color3.fromRGB(140,100,200); savStroke.Thickness = 1
		savStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		saveBtn.InputBegan:Connect(function(input)
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch then anyInteracting = true end
		end)
		saveBtn.MouseButton1Click:Connect(function()
			saveBtn.Text = "✓ SAVED"
			task.delay(1.2, function()
				if saveBtn and saveBtn.Parent then saveBtn.Text = "SAVE" end
			end)
			task.delay(0.05, function() anyInteracting = false end)
		end)

		local closeConn
		local function closeOutside(input)
			local t = input.UserInputType
			if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
			if anyInteracting then return end
			local mp = UserInputService:GetMouseLocation()
			local function inside(f)
				local ap, as = f.AbsolutePosition, f.AbsoluteSize
				return mp.X >= ap.X and mp.X <= ap.X+as.X and mp.Y >= ap.Y and mp.Y <= ap.Y+as.Y
			end
			if not inside(settingsPanel) and not inside(parentFrame) then
				if settingsPanel then settingsPanel:Destroy(); settingsPanel = nil end
				if closeConn then closeConn:Disconnect() end
			end
		end
		closeConn = UserInputService.InputBegan:Connect(closeOutside)
		settingsPanel.AncestryChanged:Connect(function()
			if not settingsPanel.Parent and closeConn then closeConn:Disconnect() end
		end)
	end

	-- Bottone ⚙ settings
	local cfgBtn = Instance.new("TextButton")
	cfgBtn.Size             = UDim2.new(0, 18, 0, 32)
	cfgBtn.Position         = UDim2.new(0, 134, 0, 206)
	cfgBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
	cfgBtn.BackgroundTransparency = 0.15
	cfgBtn.BorderSizePixel  = 0
	cfgBtn.Text             = "⚙"
	cfgBtn.TextColor3       = Color3.fromRGB(200, 180, 255)
	cfgBtn.Font             = Enum.Font.GothamBlack
	cfgBtn.TextSize         = 11
	cfgBtn.Parent           = screenGui
	Instance.new("UICorner", cfgBtn).CornerRadius = UDim.new(0, 5)
	local cfgStroke = Instance.new("UIStroke", cfgBtn)
	cfgStroke.Color = Color3.fromRGB(140,100,200); cfgStroke.Thickness = 1
	cfgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	cfgBtn.MouseEnter:Connect(function()
		TweenService:Create(cfgBtn, TweenInfo.new(0.12), {BackgroundColor3 = Color3.fromRGB(25,25,35), BackgroundTransparency = 0.05}):Play()
	end)
	cfgBtn.MouseLeave:Connect(function()
		TweenService:Create(cfgBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(10,10,14), BackgroundTransparency = 0.15}):Play()
	end)

	-- Bottone VORTEX
	local vFrame, vLbl = createMiniActionBtn(10, 206, "Vortex", Color3.fromRGB(140, 100, 200), "VORTEX", Enum.KeyCode.F, function()
		vortexActive = not vortexActive
		if vortexActive then
			enableVortexFloat()
			vLbl.TextColor3 = Color3.fromRGB(255, 80, 255)
		else
			disableVortexFloat()
			vLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
		end
	end, {cfgBtn})

	-- Collega il click del cfgBtn
	cfgBtn.MouseButton1Click:Connect(function()
		createSettingsPanel(vFrame)
	end)
end
-- ============================================================
-- 5. DROP
-- ============================================================
do
	local dropConns  = {}
	local dropActive = false

	createMiniActionBtn(10, 248, "Drop", Color3.fromRGB(255, 75, 75), "DROP", Enum.KeyCode.G, function()
		if dropActive then return end
		dropActive = true
		for _, c in ipairs(dropConns) do
			if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
		end
		dropConns = {}
		local char = Player.Character
		local root = char and char:FindFirstChild("HumanoidRootPart")
		if not root then dropActive = false; return end
		local colConn = RunService.Stepped:Connect(function()
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= Player and p.Character then
					for _, part in ipairs(p.Character:GetChildren()) do
						if part:IsA("BasePart") then part.CanCollide = false end
					end
				end
			end
		end)
		table.insert(dropConns, colConn)
		task.spawn(function()
			while dropActive do
				RunService.Heartbeat:Wait()
				local c2    = Player.Character
				local root2 = c2 and c2:FindFirstChild("HumanoidRootPart")
				if not root2 then break end
				local vel = root2.Velocity
				root2.Velocity = vel * 10000 + Vector3.new(0, 10000, 0)
				RunService.RenderStepped:Wait()
				if root2 and root2.Parent then root2.Velocity = vel end
				RunService.Stepped:Wait()
				if root2 and root2.Parent then root2.Velocity = vel + Vector3.new(0, 0.1, 0) end
			end
		end)
		task.delay(0.3, function()
			dropActive = false
			for _, c in ipairs(dropConns) do
				if typeof(c) == "RBXScriptConnection" then c:Disconnect() end
			end
			dropConns = {}
		end)
	end)
end

-- ============================================================
-- 6. DESYNC
-- ============================================================
do
	local frame, lbl = createMiniActionBtn(10, 290, "Desync", Color3.fromRGB(226, 75, 74), "DESYNC", Enum.KeyCode.U, function()
		toggleDesync()
	end)
	desyncLabel = lbl
end

-- ============================================================
-- NOCLIP
-- ============================================================
do
    local function addNC(p1, p2)
        if not p1 or not p2 or p1 == p2 then return end
        local nc = Instance.new("NoCollisionConstraint")
        nc.Part0 = p1; nc.Part1 = p2; nc.Parent = p1
    end
    local function linkAll()
        local myChar = Player.Character if not myChar then return end
        for _,op in ipairs(Players:GetPlayers()) do
            if op ~= Player and op.Character then
                for _,oPart in ipairs(op.Character:GetDescendants()) do
                    if oPart:IsA("BasePart") then
                        for _,mPart in ipairs(myChar:GetDescendants()) do
                            if mPart:IsA("BasePart") then addNC(mPart, oPart) end
                        end
                    end
                end
            end
        end
    end
    linkAll()
    Players.PlayerAdded:Connect(function(p)
        p.CharacterAdded:Connect(function() task.wait(0.5); linkAll() end)
    end)
    Player.CharacterAdded:Connect(function() task.wait(0.5); linkAll() end)
end
print("========================================")
print("VORTEX DUELS - COMPLETELY LOADED!")
print("Press U to toggle GUI")
print("========================================")
print("========================================")
print("VORTEX DUELS - COMPLETELY LOADED!")
print("Press U to toggle GUI")
print("========================================")