-- [[ ADMIN ELITE V33 - THE ULTIMATE TITANIUM OVERKILL DEFINITIVE ]] --
-- QUALIDADE SUPREMA | ZERO ECONOMIA DE LINHAS | TUDO RESTAURADO E EXPANDIDO

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local lp = Players.LocalPlayer
local Mouse = lp:GetMouse()
local Camera = workspace.CurrentCamera

-- [ SISTEMA DE LIMPEZA E REINICIALIZAÇÃO ] --
local scriptName = "EliteV33_Titanium_Final_Complete"
if CoreGui:FindFirstChild(scriptName) then 
    for i = 1, 5 do print("ELITE V33: Reiniciando Engine e Limpando Cache de UI...") end
    CoreGui[scriptName]:Destroy() 
end

-- [ DATABASE DE ESTADOS GLOBAIS - EXTENSÃO MÁXIMA ] --
_G.ClickTP = false
_G.InfJump = false
_G.Noclip = false
_G.AntiAFK = true
_G.AutoClicker = false
_G.Fly = false
_G.FlySpeed = 50
_G.SpinBot = false
_G.ESP = false
_G.ESPOpacity = 0.6
_G.ESPWallCheck = false -- Ativado = Não vê através da parede
_G.Aimbot = false
_G.AimbotSmooth = 0.15
_G.AimbotPart = "Head"
_G.ShowFOV = false
_G.FOVSize = 150
_G.AimbotWallCheck = false -- Só mira se o player estiver visível

-- [ RENDERIZAÇÃO DO CÍRCULO FOV (DRAWING API) ] --
local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.Color = Color3.fromRGB(170, 0, 255)
FOVCircle.Filled = false
FOVCircle.Transparency = 1
FOVCircle.Visible = false

-- [ MOTOR DE ANIMAÇÃO DE INTERFACE ] --
local function QuickTween(obj, duration, props)
    local info = TweenInfo.new(duration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    local anim = TweenService:Create(obj, info, props)
    anim:Play()
    return anim
end

-- [ CONSTRUÇÃO DA INTERFACE TITAN - MANUAL ] --
local Admin = Instance.new("ScreenGui")
Admin.Name = scriptName
Admin.Parent = CoreGui
Admin.ResetOnSpawn = false
Admin.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Main = Instance.new("Frame")
Main.Name = "MainFrame"
Main.Parent = Admin
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
Main.BorderSizePixel = 0
Main.Position = UDim2.new(0.5, -375, 0.5, -275)
Main.Size = UDim2.new(0, 750, 0, 550)
Main.Active = true
Main.Draggable = true
Main.ClipsDescendants = true
local MainCorner = Instance.new("UICorner", Main)
MainCorner.CornerRadius = UDim.new(0, 15)

-- Brilho Amethyst (Glow)
local Glow = Instance.new("ImageLabel")
Glow.Name = "GlowEffect"
Glow.Parent = Main
Glow.BackgroundTransparency = 1
Glow.Position = UDim2.new(0, -15, 0, -15)
Glow.Size = UDim2.new(1, 30, 1, 30)
Glow.ZIndex = 0
Glow.Image = "rbxassetid://5028857084"
Glow.ImageColor3 = Color3.fromRGB(138, 43, 226)
Glow.ImageTransparency = 0.6

-- Borda Amethyst Gradiente
local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Thickness = 3
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Color = Color3.fromRGB(170, 0, 255)
local MainGradient = Instance.new("UIGradient", MainStroke)
MainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(170, 0, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(220, 100, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 0, 150))
})

-- [ REDIMENSIONAR (◢ ROXO) - TOTALMENTE MANUAL ] --
local ResizeBtn = Instance.new("TextButton", Main)
ResizeBtn.Name = "ResizeButton"
ResizeBtn.Size = UDim2.new(0, 30, 0, 30)
ResizeBtn.Position = UDim2.new(1, -30, 1, -30)
ResizeBtn.BackgroundTransparency = 1
ResizeBtn.Text = "◢"
ResizeBtn.TextColor3 = Color3.fromRGB(170, 0, 255)
ResizeBtn.TextSize = 25
ResizeBtn.ZIndex = 10

local isResizing = false
ResizeBtn.MouseButton1Down:Connect(function() isResizing = true end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then isResizing = false end end)
RunService.RenderStepped:Connect(function() 
    if isResizing then 
        local mPos = UserInputService:GetMouseLocation() - game:GetService("GuiService"):GetGuiInset()
        Main.Size = UDim2.new(0, math.max(500, mPos.X - Main.AbsolutePosition.X), 0, math.max(400, mPos.Y - Main.AbsolutePosition.Y)) 
    end 
end)

-- [ SIDEBAR E NAVEGAÇÃO ] --
local Sidebar = Instance.new("Frame", Main)
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 210, 1, 0)
Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
Instance.new("UICorner", Sidebar)
local SidebarLayout = Instance.new("UIListLayout", Sidebar)
SidebarLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SidebarLayout.Padding = UDim.new(0, 8)

local Title = Instance.new("TextLabel", Sidebar)
Title.Size = UDim2.new(1, 0, 0, 90)
Title.Text = "ELITE V33"
Title.TextColor3 = Color3.fromRGB(170, 0, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 28
Title.BackgroundTransparency = 1

-- Container de Conteúdo (MILIMETRICAMENTE COLADO)
local PageContainer = Instance.new("Frame", Main)
PageContainer.Name = "PageContainer"
PageContainer.Position = UDim2.new(0, 215, 0, 75)
PageContainer.Size = UDim2.new(1, -225, 1, -100)
PageContainer.BackgroundTransparency = 1
PageContainer.ZIndex = 5

-- [ LÓGICA DO AIMBOT ] --
RunService.RenderStepped:Connect(function()
    FOVCircle.Visible = _G.ShowFOV
    FOVCircle.Radius = _G.FOVSize
    FOVCircle.Position = UserInputService:GetMouseLocation()
    if _G.Aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local target = nil; local shortestDist = _G.FOVSize
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= lp and p.Character and p.Character:FindFirstChild(_G.AimbotPart) and p.Character.Humanoid.Health > 0 then
                if _G.AimbotWallCheck then
                    local parts = Camera:GetPartsObscuringTarget({p.Character[_G.AimbotPart].Position}, {lp.Character, p.Character})
                    if #parts > 0 then continue end
                end
                local pos, onS = Camera:WorldToViewportPoint(p.Character[_G.AimbotPart].Position)
                if onS then 
                    local dist = (Vector2.new(pos.X, pos.Y) - UserInputService:GetMouseLocation()).Magnitude
                    if dist < shortestDist then target = p shortestDist = dist end
                end
            end
        end
        if target then 
            local tPos = Camera:WorldToViewportPoint(target.Character[_G.AimbotPart].Position)
            local mPos = UserInputService:GetMouseLocation()
            mousemoverel((tPos.X - mPos.X) * _G.AimbotSmooth, (tPos.Y - mPos.Y) * _G.AimbotSmooth)
        end
    end
end)

-- [ CONSTRUTOR DE PÁGINAS SEM ECONOMIA ] --
local function CreatePage(name)
    local page = Instance.new("ScrollingFrame", PageContainer)
    page.Name = name.."_Page"
    page.Size = UDim2.new(1, 0, 1, 0); page.Visible = false; page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3; page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 12); layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(0.9, 0, 0, 45)
    btn.BackgroundColor3 = Color3.fromRGB(30, 30, 38)
    btn.Text = name; btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 13; Instance.new("UICorner", btn)
    
    btn.MouseButton1Click:Connect(function()
        for _, p in pairs(PageContainer:GetChildren()) do if p:IsA("ScrollingFrame") then p.Visible = false end end
        page.Visible = true
        for _, b in pairs(Sidebar:GetChildren()) do if b:IsA("TextButton") then b.BackgroundColor3 = Color3.fromRGB(30, 30, 38) end end
        btn.BackgroundColor3 = Color3.fromRGB(140, 0, 255)
    end)
    return page
end

-- [ PÁGINAS TOTAIS ] --
local PlayerPg = CreatePage("PERSONAGEM"); local VisualPg = CreatePage("VISUAL"); local CombatPg = CreatePage("COMBATE"); local ArsenalPg = CreatePage("ARSENAL"); local TpPg = CreatePage("TELEPORTE"); local TrollPg = CreatePage("TROLL")
PlayerPg.Visible = true

-- [ COMPONENTES TOGGLE E INPUT - SEM ABREVIAÇÃO ] --
local function AddToggle(parent, text, var, callback)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0.98, 0, 0, 50)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    btn.Text = "   "..text.." [OFF]"; btn.TextColor3 = Color3.new(1,1,1); btn.Font = "GothamBold"; btn.TextXAlignment = "Left"; btn.TextSize = 14
    Instance.new("UICorner", btn)
    local Dot = Instance.new("Frame", btn)
    Dot.Size = UDim2.new(0, 12, 0, 12); Dot.Position = UDim2.new(1, -25, 0.5, -6)
    Dot.BackgroundColor3 = Color3.fromRGB(60, 60, 70); Instance.new("UICorner", Dot).CornerRadius = UDim.new(1,0)
    btn.MouseButton1Click:Connect(function()
        _G[var] = not _G[var]
        QuickTween(btn, 0.3, {BackgroundColor3 = _G[var] and Color3.fromRGB(150, 0, 255) or Color3.fromRGB(25, 25, 30)})
        QuickTween(Dot, 0.3, {BackgroundColor3 = _G[var] and Color3.new(1,1,1) or Color3.fromRGB(60, 60, 70)})
        btn.Text = "   "..text..(_G[var] and " [ON]" or " [OFF]")
        if callback then callback(_G[var]) end
    end)
end

local function AddInput(parent, label, placeholder, callback)
    local f = Instance.new("Frame", parent); f.Size = UDim2.new(0.98, 0, 0, 85); f.BackgroundTransparency = 1
    local l = Instance.new("TextLabel", f); l.Size = UDim2.new(1, 0, 0, 30); l.Text = "  "..label; l.TextColor3 = Color3.fromRGB(170, 0, 255); l.Font = "GothamBold"; l.BackgroundTransparency = 1; l.TextXAlignment = "Left"; l.TextSize = 14
    local b = Instance.new("TextBox", f); b.Size = UDim2.new(1, 0, 0, 45); b.Position = UDim2.new(0,0,0,35); b.BackgroundColor3 = Color3.fromRGB(20, 20, 25); b.PlaceholderText = placeholder; b.TextColor3 = Color3.new(1,1,1); b.Font = "Gotham"; b.Text = ""; Instance.new("UICorner", b)
    b.FocusLost:Connect(function(enter) if enter then callback(b.Text) b.Text = "" end end)
end

-- [ POPULANDO TUDO - ABSOLUTAMENTE COMPLETO ] --

-- TELEPORTE
AddToggle(TpPg, "CLICK TP (CTRL + CLICK)", "ClickTP", function()
    UserInputService.InputBegan:Connect(function(input)
        if _G.ClickTP and input.UserInputType == Enum.UserInputType.MouseButton1 and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            lp.Character:MoveTo(Mouse.Hit.p)
        end
    end)
end)
AddInput(TpPg, "IR ATÉ JOGADOR (NOME)", "Nome parcial...", function(n)
    for _, v in pairs(Players:GetPlayers()) do if v.Name:lower():find(n:lower()) and v.Character then lp.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame end end
end)

-- COMBATE & AIMBOT
AddToggle(CombatPg, "ATIVAR AIMBOT (LOCK-ON)", "Aimbot")
AddToggle(CombatPg, "MOSTRAR FOV", "ShowFOV")
AddToggle(CombatPg, "AIMBOT WALL CHECK", "AimbotWallCheck")
AddInput(CombatPg, "TAMANHO DO FOV", "150", function(v) _G.FOVSize = tonumber(v) or 150 end)
AddInput(CombatPg, "SUAVIDADE (SMOOTH)", "0.15", function(v) _G.AimbotSmooth = tonumber(v) or 0.15 end)
AddToggle(CombatPg, "AUTO CLICKER RÁPIDO", "AutoClicker", function()
    task.spawn(function() while _G.AutoClicker do local t = lp.Character:FindFirstChildOfClass("Tool") if t then t:Activate() end task.wait(0.01) end end)
end)

-- VISUAL
AddToggle(VisualPg, "ATIVAR ESP (HITBOX + NOME)", "ESP")
AddToggle(VisualPg, "OCULTAR ATRÁS DE PAREDE", "ESPWallCheck")
AddInput(VisualPg, "OPACIDADE ESP", "0.6", function(v) _G.ESPOpacity = tonumber(v) or 0.6 end)

-- PERSONAGEM
AddInput(PlayerPg, "WALKSPEED", "16", function(v) if lp.Character then lp.Character.Humanoid.WalkSpeed = tonumber(v) or 16 end end)
AddInput(PlayerPg, "JUMPPOWER", "50", function(v) if lp.Character then lp.Character.Humanoid.JumpPower = tonumber(v) or 50 lp.Character.Humanoid.UseJumpPower = true end end)
AddToggle(PlayerPg, "NOCLIP", "Noclip", function()
    RunService.Stepped:Connect(function() if _G.Noclip and lp.Character then for _, v in pairs(lp.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end end)
end)
AddToggle(PlayerPg, "PULO INFINITO", "InfJump", function()
    UserInputService.JumpRequest:Connect(function() if _G.InfJump then lp.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end end)
end)

-- ARSENAL
AddInput(ArsenalPg, "PUXAR ITEM ESPECÍFICO", "Nome...", function(n)
    for _, v in pairs(game:GetDescendants()) do if v:IsA("Tool") and v.Name:lower():find(n:lower()) then v.Parent = lp.Backpack end end
end)
local PullAll = Instance.new("TextButton", ArsenalPg)
PullAll.Size = UDim2.new(0.98,0,0,50); PullAll.BackgroundColor3 = Color3.fromRGB(150,0,255); PullAll.Text = "PUXAR TUDO DO MAPA"; PullAll.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", PullAll)
PullAll.MouseButton1Click:Connect(function() for _, v in pairs(workspace:GetDescendants()) do if v:IsA("Tool") then v.Parent = lp.Backpack end end end)

-- TROLL
AddToggle(TrollPg, "SPINBOT (GIRAR)", "SpinBot", function()
    task.spawn(function() while _G.SpinBot do if lp.Character then lp.Character.HumanoidRootPart.CFrame *= CFrame.Angles(0, math.rad(50), 0) end task.wait() end end)
end)

-- [ ESP RENDERER ] --
local function CreateESP(p)
    if p == lp then return end
    local h = Instance.new("Highlight"); local t = Instance.new("BillboardGui", CoreGui); t.Size = UDim2.new(0, 180, 0, 50); t.StudsOffset = Vector3.new(0, 3.5, 0)
    local n = Instance.new("TextLabel", t); n.Size = UDim2.new(1, 0, 1, 0); n.BackgroundTransparency = 1; n.TextColor3 = Color3.new(1, 1, 1); n.Font = "GothamBold"; n.TextSize = 14; n.Text = p.Name; Instance.new("UIStroke", n).Thickness = 1.5
    RunService.RenderStepped:Connect(function() 
        if _G.ESP and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then 
            h.Parent = p.Character; h.FillColor = Color3.fromRGB(170,0,255); h.FillTransparency = 1 - _G.ESPOpacity; h.DepthMode = _G.ESPWallCheck and "Occluded" or "AlwaysOnTop"
            t.Adornee = p.Character.HumanoidRootPart; t.AlwaysOnTop = not _G.ESPWallCheck; t.Enabled = true; n.TextTransparency = 1 - _G.ESPOpacity 
        else h.Parent = nil; t.Enabled = false end 
    end)
end
Players.PlayerAdded:Connect(CreateESP); for _, v in pairs(Players:GetPlayers()) do CreateESP(v) end

-- [ CONTROLES DE JANELA ] --
local Close = Instance.new("TextButton", Main); Close.Size = UDim2.new(0, 35, 0, 35); Close.Position = UDim2.new(1, -45, 0, 15); Close.BackgroundColor3 = Color3.fromRGB(200, 50, 50); Close.Text = "X"; Instance.new("UICorner", Close); Close.MouseButton1Click:Connect(function() FOVCircle:Remove(); Admin:Destroy() end)
local Mini = Instance.new("TextButton", Main); Mini.Size = UDim2.new(0, 35, 0, 35); Mini.Position = UDim2.new(1, -90, 0, 15); Mini.BackgroundColor3 = Color3.fromRGB(40, 40, 50); Mini.Text = "-"; Instance.new("UICorner", Mini)
Mini.MouseButton1Click:Connect(function() minimized = not minimized; Main:TweenSize(minimized and UDim2.new(0, 750, 0, 70) or UDim2.new(0, 750, 0, 550), "Out", "Quart", 0.4, true); PageContainer.Visible = not minimized; Sidebar.Visible = not minimized end)
lp.Idled:Connect(function() if _G.AntiAFK then VirtualUser:CaptureController(); VirtualUser:ClickButton2(Vector2.new()) end end)
