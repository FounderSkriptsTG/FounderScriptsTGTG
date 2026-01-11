--[[ 
    FOUNDER SCRIPTS 2026 | TSB 
    Features: ESP, Smooth Aim, AutoFire (Visible Only)
]]

local lp = game.Players.LocalPlayer
local cam = workspace.CurrentCamera
local esp, aim, auto = false, false, false

-- UI Setup
local Gui = Instance.new("ScreenGui", game.CoreGui)
local Open = Instance.new("TextButton", Gui)
Open.Size, Open.Position, Open.Text = UDim2.new(0,80,0,30), UDim2.new(0,10,0.5,0), "FOUNDER"
Open.Draggable, Open.BackgroundColor3 = true, Color3.new(0,0,0)
Open.TextColor3 = Color3.new(1,0,0)

local Main = Instance.new("Frame", Gui)
Main.Size, Main.Position, Main.Visible = UDim2.new(0,160,0,160), UDim2.new(0.5,-80,0.5,-80), true
Main.BackgroundColor3, Main.Draggable, Main.Active = Color3.new(0,0,0), true, true
Open.MouseButton1Click:Connect(function() Main.Visible = not Main.Visible end)

local function btn(txt, pos, var)
    local b = Instance.new("TextButton", Main)
    b.Size, b.Position, b.Text = UDim2.new(0.9,0,0,40), pos, txt..": OFF"
    b.BackgroundColor3, b.TextColor3 = Color3.new(0.1,0.1,0.1), Color3.new(1,1,1)
    b.MouseButton1Click:Connect(function()
        _G[var] = not _G[var]
        b.Text = txt..(_G[var] and ": ON" or ": OFF")
        b.BackgroundColor3 = _G[var] and Color3.new(0.5,0,0) or Color3.new(0.1,0.1,0.1)
    end)
end

btn("ESP", UDim2.new(0.05,0,0.1,0), "f_esp")
btn("AIM", UDim2.new(0.05,0,0.4,0), "f_aim")
btn("AUTO", UDim2.new(0.05,0,0.7,0), "f_auto")

-- Logic
local function isVis(p)
    local r = workspace:Raycast(cam.CFrame.p, (p.Position - cam.CFrame.p))
    return r and r.Instance:IsDescendantOf(p.Parent)
end

game:GetService("RunService").RenderStepped:Connect(function()
    local target, dist = nil, 200
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= lp and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = p.Character.HumanoidRootPart
            local vis = isVis(hrp)
            
            -- ESP Logic
            local e = hrp:FindFirstChild("E") or Instance.new("BillboardGui", hrp)
            e.Name, e.AlwaysOnTop, e.Size = "E", true, UDim2.new(0,100,0,20)
            local l = e:FindFirstChild("L") or Instance.new("TextLabel", e)
            l.Name, l.Size, l.BackgroundTransparency, l.TextSize = "L", UDim2.new(1,0,1,0), 1, 12
            l.Visible, l.Text = _G.f_esp, p.Name
            l.TextColor3 = vis and Color3.new(0,1,0) or Color3.new(1,0,0)

            if _G.f_aim or _G.f_auto then
                local d = (lp.Character.Head.Position - hrp.Position).Magnitude
                if d < dist and vis then dist, target = d, hrp end
            end
        end
    end
    if target then
        if _G.f_aim then cam.CFrame = cam.CFrame:Lerp(CFrame.new(cam.CFrame.p, target.Position), 0.1) end
        if _G.f_auto then game:GetService("VirtualUser"):Button1Down(Vector2.new(), cam.CFrame) end
    end
end)
