-- MM2 Ultimate | (c) 2026 YusufbekDesign | MIT License
--[[ MM2 ULTIMATE v2 | Aura • Fly • ESP • Farm ]]
local Players, Workspace = game:GetService("Players"), game:GetService("Workspace")
local RunService, UIS, VU = game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("VirtualUser")
local LP = Players.LocalPlayer
local function cam() return Workspace.CurrentCamera end

local S = { Coins=false, Items=false, Shoot=false, Aura=false, ESP=false, Fly=false, AntiAFK=true, Notify=true }

local function char()
    local c = LP.Character
    if c and c:FindFirstChild("HumanoidRootPart") and c:FindFirstChildOfClass("Humanoid").Health > 0 then return c end
end
local function hrp() local c = char() return c and c:FindFirstChild("HumanoidRootPart") end
local function tool(n)
    local c = char(); if not c then return end
    for _, t in ipairs(c:GetChildren()) do
        if t:IsA("Tool") and t.Name:lower():find(n) then return t end
    end
end
local function tp(pos)
    local h = hrp(); if not h then return end
    h.AssemblyLinearVelocity = Vector3.zero
    h.CFrame = CFrame.new(pos + Vector3.new(0, 3, 0))
end
local function murderer()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and p.Character then
            local c, mh, hum = p.Character, p.Character:FindFirstChild("HumanoidRootPart"), p.Character:FindFirstChildOfClass("Humanoid")
            if c:FindFirstChild("Knife") and mh and hum and hum.Health > 0 then return p, mh end
        end
    end
end

--==== UI ====--
local gui = Instance.new("ScreenGui")
gui.Name = "MM2v2"; gui.ResetOnSpawn = false; gui.Parent = LP:WaitForChild("PlayerGui")

local open = Instance.new("TextButton")
open.Size = UDim2.new(0,46,0,46); open.Position = UDim2.new(0,12,0,90)
open.BackgroundColor3 = Color3.fromRGB(22,22,30); open.Text = "MM2"
open.TextColor3 = Color3.fromRGB(240,240,250); open.Font = Enum.Font.GothamBold; open.TextSize = 13
open.Parent = gui
Instance.new("UICorner", open).CornerRadius = UDim.new(0,23)

local main = Instance.new("Frame")
main.Size = UDim2.new(0,220,0,60); main.Position = UDim2.new(0,12,0,90)
main.BackgroundColor3 = Color3.fromRGB(16,16,22); main.BorderSizePixel = 0
main.AutomaticSize = Enum.AutomaticSize.Y; main.Visible = false; main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0,10)
open.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

local bar = Instance.new("Frame")
bar.Size = UDim2.new(1,0,0,30); bar.BackgroundColor3 = Color3.fromRGB(30,30,40); bar.BorderSizePixel = 0; bar.Parent = main
Instance.new("UICorner", bar).CornerRadius = UDim.new(0,10)
local ttl = Instance.new("TextLabel")
ttl.Size = UDim2.new(1,-12,1,0); ttl.Position = UDim2.new(0,10,0,0); ttl.BackgroundTransparency = 1
ttl.Text = "MM2 ULTIMATE"; ttl.TextColor3 = Color3.fromRGB(240,240,250); ttl.Font = Enum.Font.GothamBold
ttl.TextSize = 13; ttl.TextXAlignment = Enum.TextXAlignment.Left; ttl.Parent = bar

do
    local d, st, fr
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            d = true; st = i.Position; fr = main.Position end end)
    UIS.InputChanged:Connect(function(i)
        if d and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            main.Position = UDim2.new(fr.X.Scale, fr.X.Offset+(i.Position.X-st.X), fr.Y.Scale, fr.Y.Offset+(i.Position.Y-st.Y)) end end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d = false end end)
end

-- Fly o'zgaruvchilari PAD'dan OLDIN e'lon qilinadi
local pad, bv, bg, flyOn = nil, nil, nil, false
local mv = { f=0,b=0,l=0,r=0,u=0,d=0 }

local list = Instance.new("Frame")
list.Size = UDim2.new(1,-16,0,0); list.Position = UDim2.new(0,8,0,36)
list.AutomaticSize = Enum.AutomaticSize.Y; list.BackgroundTransparency = 1; list.Parent = main
Instance.new("UIListLayout", list).Padding = UDim.new(0,5)
Instance.new("UIPadding", list).PaddingBottom = UDim.new(0,8)

local items = {
    {"Kill Aura", "Aura"}, {"Fly", "Fly"}, {"ESP + Nom", "ESP"},
    {"Murderer ogohlantirish", "Notify"}, {"Auto Shoot", "Shoot"},
    {"Auto Farm Coins", "Coins"}, {"Auto Pickup", "Items"}, {"Anti AFK", "AntiAFK"},
}
local function refresh()
    for _, b in ipairs(list:GetChildren()) do
        if b:IsA("TextButton") then
            local k = b:GetAttribute("k")
            b.BackgroundColor3 = S[k] and Color3.fromRGB(44,128,76) or Color3.fromRGB(32,32,42)
            b.Text = (S[k] and "ON   " or "OFF   ") .. b:GetAttribute("l")
        end
    end
end

for _, it in ipairs(items) do
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,0,0,28); b.BackgroundColor3 = Color3.fromRGB(32,32,42)
    b.TextColor3 = Color3.fromRGB(232,232,242); b.Font = Enum.Font.GothamMedium
    b.TextSize = 12; b.TextXAlignment = Enum.TextXAlignment.Left; b.Text = "OFF   " .. it[1]
    b:SetAttribute("k", it[2]); b:SetAttribute("l", it[1]); b.Parent = list
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,6)
    local p = Instance.new("UIPadding", b); p.PaddingLeft = UDim.new(0,8)
    b.MouseButton1Click:Connect(function()
        S[it[2]] = not S[it[2]]
        if it[2] == "Fly" then
            if S.Fly then startFly() else stopFly() end
        end
        refresh()
    end)
end
refresh()

local toast = Instance.new("TextLabel")
toast.Size = UDim2.new(0,300,0,34); toast.Position = UDim2.new(0.5,-150,0,60)
toast.BackgroundColor3 = Color3.fromRGB(150,40,40); toast.TextColor3 = Color3.new(1,1,1)
toast.Font = Enum.Font.GothamBold; toast.TextSize = 14; toast.Visible = false; toast.Parent = gui
Instance.new("UICorner", toast).CornerRadius = UDim.new(0,8)
local function show(t, c)
    toast.Text = t; toast.BackgroundColor3 = c or Color3.fromRGB(150,40,40)
    toast.Visible = true; task.delay(3, function() toast.Visible = false end)
end

--==== Fly ====--
function startFly()
    local h = hrp(); if not h then return end
    flyOn = true
    bv = Instance.new("BodyVelocity"); bv.MaxForce = Vector3.new(1e5,1e5,1e5); bv.Velocity = Vector3.zero; bv.Parent = h
    bg = Instance.new("BodyGyro"); bg.MaxTorque = Vector3.new(1e5,1e5,1e5); bg.P = 1500; bg.D = 120; bg.CFrame = h.CFrame; bg.Parent = h
    if pad then pad.Visible = true end
end
function stopFly()
    flyOn = false
    if bv then bv:Destroy(); bv = nil end
    if bg then bg:Destroy(); bg = nil end
    if pad then pad.Visible = false end
    local h = hrp(); if h then h.AssemblyLinearVelocity = Vector3.zero end
end

RunService.RenderStepped:Connect(function()
    if not flyOn then return end
    local h, c = hrp(), cam()
    if not h or not bv or not bg or not c then return end
    local dir = Vector3.zero
    if mv.f == 1 then dir += c.CFrame.LookVector end
    if mv.b == 1 then dir -= c.CFrame.LookVector end
    if mv.r == 1 then dir += c.CFrame.RightVector end
    if mv.l == 1 then dir -= c.CFrame.RightVector end
    if mv.u == 1 then dir += Vector3.new(0,1,0) end
    if mv.d == 1 then dir -= Vector3.new(0,1,0) end
    bv.Velocity = dir.Magnitude > 0 and dir.Unit * 55 or Vector3.zero
    bg.CFrame = CFrame.new(h.Position, h.Position + c.CFrame.LookVector)
end)

UIS.InputBegan:Connect(function(i, g)
    if g then return end
    if i.KeyCode == Enum.KeyCode.W then mv.f = 1 elseif i.KeyCode == Enum.KeyCode.S then mv.b = 1
    elseif i.KeyCode == Enum.KeyCode.A then mv.l = 1 elseif i.KeyCode == Enum.KeyCode.D then mv.r = 1
    elseif i.KeyCode == Enum.KeyCode.Space then mv.u = 1 elseif i.KeyCode == Enum.KeyCode.LeftShift then mv.d = 1 end
end)
UIS.InputEnded:Connect(function(i)
    if i.KeyCode == Enum.KeyCode.W then mv.f = 0 elseif i.KeyCode == Enum.KeyCode.S then mv.b = 0
    elseif i.KeyCode == Enum.KeyCode.A then mv.l = 0 elseif i.KeyCode == Enum.KeyCode.D then mv.r = 0
    elseif i.KeyCode == Enum.KeyCode.Space then mv.u = 0 elseif i.KeyCode == Enum.KeyCode.LeftShift then mv.d = 0 end
end)

pad = Instance.new("Frame")
pad.Size = UDim2.new(0,150,0,150); pad.Position = UDim2.new(1,-162,1,-162)
pad.BackgroundTransparency = 1; pad.Visible = false; pad.Parent = gui
local function padBtn(t, pos, k)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,46,0,46); b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(25,25,34); b.BackgroundTransparency = 0.25
    b.Text = t; b.TextColor3 = Color3.fromRGB(240,240,250); b.Font = Enum.Font.GothamBold
    b.TextSize = 16; b.Parent = pad
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,23)
    b.InputBegan:Connect(function(i) if i.UserInputType ~= Enum.UserInputType.Keyboard then mv[k] = 1 end end)
    b.InputEnded:Connect(function(i) if i.UserInputType ~= Enum.UserInputType.Keyboard then mv[k] = 0 end end)
end
padBtn("^", UDim2.new(0,52,0,0), "f"); padBtn("v", UDim2.new(0,52,0,104), "b")
padBtn("<", UDim2.new(0,0,0,52), "l");  padBtn(">", UDim2.new(0,104,0,52), "r")
padBtn("+", UDim2.new(0,52,0,52), "u"); padBtn("-", UDim2.new(0,0,0,104), "d")

--==== Aura ====--
task.spawn(function()
    while task.wait(0.08) do
        pcall(function()
            if not S.Aura or flyOn then return end
            local k, h = tool("knife"), hrp()
            if not k or not h then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character then
                    local mh = p.Character:FindFirstChild("HumanoidRootPart")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if mh and hum and hum.Health > 0 and (mh.Position - h.Position).Magnitude < 22 then
                        h.CFrame = CFrame.new(mh.Position - mh.CFrame.LookVector * 2.2 + Vector3.new(0,1,0), mh.Position)
                        k:Activate()
                    end
                end
            end
        end)
    end
end)

--==== ESP ====--
local esp = {}
task.spawn(function()
    while task.wait(0.4) do
        pcall(function()
            local h = hrp()
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                    local c = p.Character
                    if S.ESP then
                        local root = esp[c]
                        if not root or not root.Parent then
                            local col = c:FindFirstChild("Knife") and Color3.fromRGB(235,55,55)
                                     or (c:FindFirstChild("Gun") and Color3.fromRGB(70,140,255) or Color3.fromRGB(90,220,120))
                            root = Instance.new("Folder"); root.Parent = c; esp[c] = root
                            local hl = Instance.new("Highlight")
                            hl.FillColor = col; hl.FillTransparency = 0.55; hl.OutlineColor = col; hl.Adornee = c; hl.Parent = root
                            local bb = Instance.new("BillboardGui")
                            bb.Size = UDim2.new(0,150,0,32); bb.StudsOffset = Vector3.new(0,2.8,0)
                            bb.AlwaysOnTop = true; bb.Adornee = c:FindFirstChild("Head") or c.HumanoidRootPart; bb.Parent = root
                            local l = Instance.new("TextLabel")
                            l.Size = UDim2.new(1,0,1,0); l.BackgroundTransparency = 1; l.TextColor3 = col
                            l.Font = Enum.Font.GothamBold; l.TextSize = 12; l.TextStrokeTransparency = 0.4
                            l.Text = p.Name; l.Parent = bb
                        end
                        local bb = root:FindFirstChildOfClass("BillboardGui")
                        local l = bb and bb:FindFirstChildOfClass("TextLabel")
                        if l and h then l.Text = string.format("%s [%dm]", p.Name, math.floor((c.HumanoidRootPart.Position - h.Position).Magnitude)) end
                    elseif esp[c] then
                        esp[c]:Destroy(); esp[c] = nil
                    end
                end
            end
        end)
    end
end)

local lastN = nil
task.spawn(function()
    while task.wait(0.6) do
        pcall(function()
            if not S.Notify then return end
            local m = murderer()
            if m and m ~= lastN then lastN = m; show("MURDERER: " .. m.Name) elseif not m then lastN = nil end
        end)
    end
end)

--==== Farm / Pickup / Shoot ====--
task.spawn(function()
    while task.wait(0.18) do
        pcall(function()
            if not S.Coins then return end
            local h = hrp(); if not h then return end
            local best, bd
            for _, d in ipairs(Workspace:GetDescendants()) do
                if d:IsA("BasePart") and d.Name:lower():find("coin") then
                    local m = (d.Position - h.Position).Magnitude
                    if m < 400 and (not bd or m < bd) then best, bd = d, m end
                end
            end
            if best then tp(best.Position) end
        end)
    end
end)

task.spawn(function()
    while task.wait(0.35) do
        pcall(function()
            if not S.Items or tool("knife") or tool("gun") then return end
            local h = hrp(); if not h then return end
            for _, d in ipairs(Workspace:GetDescendants()) do
                if d:IsA("BasePart") and (d.Name == "Knife" or d.Name == "Gun" or d.Name == "Revolver")
                   and (d.Position - h.Position).Magnitude < 250 then tp(d.Position); task.wait(0.1); break end
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(0.12) do
        pcall(function()
            if not S.Shoot then return end
            local g, h, c = tool("gun"), hrp(), cam()
            local _, mh = murderer()
            if g and h and mh and c and (mh.Position - h.Position).Magnitude < 130 then
                c.CFrame = CFrame.new(c.CFrame.Position, mh.Position)
                g:Activate()
            end
        end)
    end
end)

LP.Idled:Connect(function()
    if S.AntiAFK and cam() then
        VU:Button2Down(Vector2.new(0,0), cam().CFrame); task.wait(1); VU:Button2Up(Vector2.new(0,0), cam().CFrame)
    end
end)

LP.CharacterAdded:Connect(function() if flyOn then task.wait(1); stopFly() end end)
print("[MM2] v2 yuklandi.")
