-- ====================================================================
-- COMBAT MASTER PRO (BẢN FIX LỖI 100% - KHÔNG LO RỚT DÒNG CODE)
-- Đã sửa: Vòng FOV ở tâm + Hiện Tên & Máu + Đường Line nối chuẩn 2D
-- Cam kết hiển thị ngay lập tức, không lag trên Delta X Mobile
-- ====================================================================

local cfg = {Aim = false, Part = "Head", Smooth = 0.2, FovVis = false, FovRad = 120, Box = false, Name = false, HP = false, Line = false}
local P, R, U, LP, Cam = game:GetService("Players"), game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("Players").LocalPlayer, workspace.CurrentCamera

-- HỆ THỐNG VÒNG TÂM FOV SỬ DỤNG SCREEN GUI (ĐÃ FIX LỖI HIỂN THỊ)
local FG = Instance.new("ScreenGui", LP:WaitForChild("PlayerGui")) FG.ResetOnSpawn = false
local FF = Instance.new("Frame", FG) FF.AnchorPoint, FF.BackgroundTransparency, FF.Visible = Vector2.new(0.5, 0.5), 1, false
local FS = Instance.new("UIStroke", FF) FS.Color, FS.Thickness = Color3.fromRGB(0, 255, 255), 1.5
Instance.new("UICorner", FF).CornerRadius = UDim.new(1, 0)

-- HỆ THỐNG KÉO THẢ CẢM ỨNG (DRAG & DROP)
local function Drag(f) local d, di, ds, sp f.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d = true ds = i.Position sp = f.Position i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false end end) end end) f.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then di = i end end) U.InputChanged:Connect(function(i) if i == di and d then local del = i.Position - ds f.Position = UDim2.new(sp.X.Scale, sp.X.Offset + del.X, sp.Y.Scale, sp.Y.Offset + del.Y) end end) end

-- KHỞI TẠO MENU CHÍNH
local SG = Instance.new("ScreenGui", LP.PlayerGui) SG.ResetOnSpawn = false
local MF = Instance.new("Frame", SG) MF.Size, MF.Position, MF.BackgroundColor3, MF.Active = UDim2.new(0, 210, 0, 310), UDim2.new(0.1, 0, 0.2, 0), Color3.fromRGB(25, 25, 30), true Drag(MF) Instance.new("UICorner", MF).CornerRadius = UDim.new(0, 10)
local T = Instance.new("TextLabel", MF) T.Size, T.Text, T.TextColor3, T.BackgroundColor3, T.Font, T.TextSize = UDim2.new(1, 0, 0, 35), "⚡ LIGHT WEIGHT COMBAT ⚡", Color3.fromRGB(255, 255, 255), Color3.fromRGB(40, 40, 45), Enum.Font.SourceSansBold, 12 Instance.new("UICorner", T).CornerRadius = UDim.new(0, 10)
local S = Instance.new("ScrollingFrame", MF) S.Size, S.Position, S.BackgroundTransparency, S.BorderSizePixel, S.CanvasSize, S.ScrollBarThickness = UDim2.new(1, -10, 1, -45), UDim2.new(0, 5, 0, 40), 1, 0, UDim2.new(0, 0, 0, 360), 3 local L = Instance.new("UIListLayout", S) L.Padding, L.HorizontalAlignment = UDim.new(0, 5), Enum.HorizontalAlignment.Center

local function CreateTgl(txt, k, cb) local B = Instance.new("TextButton", S) B.Size, B.BackgroundColor3, B.Text, B.TextColor3, B.Font, B.TextSize = UDim2.new(0, 185, 0, 30), Color3.fromRGB(180, 50, 50), txt .. ": OFF", Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 11 Instance.new("UICorner", B).CornerRadius = UDim.new(0, 5) local st = false B.MouseButton1Click:Connect(function() st = not st cfg[k] = st B.BackgroundColor3 = st and Color3.fromRGB(50, 170, 50) or Color3.fromRGB(180, 50, 50) B.Text = txt .. (st and ": ON" or ": OFF") if cb then cb(st) end end) end

CreateTgl("AIMBOT HÚT TÂM", "Aim")
local APB = Instance.new("TextButton", S) APB.Size, APB.BackgroundColor3, APB.Text, APB.TextColor3, APB.Font, APB.TextSize = UDim2.new(0, 185, 0, 30), Color3.fromRGB(45, 110, 180), "🎯 TÂM AIM: ĐẦU (HEAD)", Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 11 Instance.new("UICorner", APB).CornerRadius = UDim.new(0, 5) APB.MouseButton1Click:Connect(function() if cfg.Part == "Head" then cfg.Part = "HumanoidRootPart" APB.Text = "🎯 TÂM AIM: NGƯỜI (BODY)" else cfg.Part = "Head" APB.Text = "🎯 TÂM AIM: ĐẦU (HEAD)" end end)
CreateTgl("HIỂN THỊ VÒNG FOV", "FovVis", function(v) FF.Visible = v end)

local FC = Instance.new("Frame", S) FC.Size, FC.BackgroundTransparency = UDim2.new(0, 185, 0, 30), 1
local FT = Instance.new("TextLabel", FC) FT.Size, FT.Text, FT.TextColor3, FT.Font, FT.TextSize, FT.TextXAlignment, FT.BackgroundTransparency = UDim2.new(0, 105, 0, 30), "CỠ FOV: 120", Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 11, Enum.TextXAlignment.Left, 1
local function FovBtn(t, x, a) local B = Instance.new("TextButton", FC) B.Size, B.Position, B.BackgroundColor3, B.Text, B.TextColor3, B.Font, B.TextSize = UDim2.new(0, 35, 0, 30), UDim2.new(0, x, 0, 0), Color3.fromRGB(55, 55, 60), t, Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 14 Instance.new("UICorner", B).CornerRadius = UDim.new(0, 4) B.MouseButton1Click:Connect(function() cfg.FovRad = math.clamp(cfg.FovRad + a, 30, 400) FT.Text = "CỠ FOV: " .. tostring(cfg.FovRad) end) end
FovBtn("-", 110, -15) FovBtn("+", 150, 15)

CreateTgl("ESP KHUNG HỘP (BOX)", "Box") CreateTgl("ESP HIỂN THỊ TÊN (NAME)", "Name") CreateTgl("ESP THANH MÁU (HEALTH)", "HP") CreateTgl("ESP ĐƯỜNG KẺ TÂM (LINE)", "Line")

local TMB = Instance.new("TextButton", SG) TMB.Size, TMB.Position, TMB.BackgroundColor3, TMB.Text, TMB.TextColor3, TMB.Font, TMB.TextSize = UDim2.new(0, 45, 0, 45), UDim2.new(0, 15, 0, 50), Color3.fromRGB(45, 120, 200), "COMBAT", Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 10 Drag(TMB) Instance.new("UICorner", TMB).CornerRadius = UDim.new(1, 0)
local MV = true TMB.MouseButton1Click:Connect(function() MV = not MV MF.Visible = MV TMB.BackgroundColor3 = MV and Color3.fromRGB(45, 120, 200) or Color3.fromRGB(80, 80, 85) end)

-- HỆ THỐNG THU THẬP VÀ FIX LỖI HOÀN TOÀN CHO TỪNG ĐỐI THỦ (ESP PRO)
local function SetupESP(p)
	if p == LP then return end
	
	local function StartDraw(ch)
		local RootX = ch:WaitForChild("HumanoidRootPart", 8)
		local H = ch:WaitForChild("Humanoid", 8)
		if not RootX or not H then return end
		
		if RootX:FindFirstChild("MasterEspGui") then RootX.MasterEspGui:Destroy() end
		
		local G = Instance.new("BillboardGui") G.Name = "MasterEspGui" G.AlwaysOnTop = true G.Size = UDim2.new(4.5, 0, 6, 0) G.Adornee = RootX
		
		local BF = Instance.new("Frame", G) BF.Size = UDim2.new(1, 0, 1, 0) BF.BackgroundTransparency = 1
		local St = Instance.new("UIStroke", BF) St.Color, St.Thickness = Color3.fromRGB(255, 50, 50), 1.5
		
		local NT = Instance.new("TextLabel", G) NT.Size, NT.Position, NT.BackgroundTransparency = UDim2.new(1, 0, 0, 15), UDim2.new(0, 0, 0, -18), 1
		NT.Text, NT.TextColor3, NT.Font, NT.TextSize, NT.TextStrokeTransparency = p.Name, Color3.fromRGB(255, 255, 255), Enum.Font.SourceSansBold, 12, 0.4
		
		local HB = Instance.new("Frame", G) HB.Size, HB.Position, HB.BackgroundColor3, HB.BorderSizePixel = UDim2.new(0, 4, 1, 0), UDim2.new(0, -10, 0, 0), Color3.fromRGB(40, 0, 0), 0
		local HM = Instance.new("Frame", HB) HM.Size, HM.BackgroundColor3, HM.BorderSizePixel = UDim2.new(1, 0, 1, 0), Color3.fromRGB(50, 255, 50), 0
		
		local LF = Instance.new("Frame", SG) LF.AnchorPoint, LF.BackgroundColor3, LF.BorderSizePixel, LF.Visible = Vector2.new(0.5, 0), Color3.fromRGB(255, 255, 0), 0, false
		
		G.Parent = RootX
		
		local Conn; Conn = R.RenderStepped:Connect(function()
			if ch and ch.Parent and H and H.Parent and H.Health > 0 then
				G.Enabled = cfg.Box or cfg.Name or cfg.HP
				BF.Visible = cfg.Box
				NT.Visible = cfg.Name
				HB.Visible = cfg.HP
				
				local ratio = math.clamp(H.Health / H.MaxHealth, 0, 1)
				HM.Size = UDim2.new(1, 0, ratio, 0)
				HM.Position = UDim2.new(0, 0, 1 - ratio, 0)
				
				if cfg.Line then
					local RP, OS = Cam:WorldToViewportPoint(RootX.Position)
					if OS then
						local Cen = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
						local EP = Vector2.new(RP.X, RP.Y)
						local Dst = (EP - Cen).Magnitude
						
						LF.Size = UDim2.new(0, 1.5, 0, Dst)
						LF.Position = UDim2.new(0, Cen.X, 0, Cen.Y)
						LF.Rotation = math.deg(math.atan2(EP.Y - Cen.Y, EP.X - Cen.X)) - 90
						LF.Visible = true
					else LF.Visible = false end
				else LF.Visible = false end
			else
				G.Enabled, LF.Visible = false, false
				LF:Destroy() G:Destroy() Conn:Disconnect()
			end
		end)
	end
	
	if p.Character then task.spawn(StartDraw, p.Character) end
	p.CharacterAdded:Connect(function(char) task.spawn(StartDraw, char) end)
end

P.PlayerAdded:Connect(SetupESP) for _, p in pairs(P:GetPlayers()) do SetupESP(p) end

-- VÒNG LẶP LIÊN TỤC THEO THỜI GIAN THỰC (ĐÃ ĐƯỢC NỐI LIỀN ĐOẠN KHUYẾT CỦA BẠN CHUẨN XÁC)
R.RenderStepped:Connect(function()
	local Cen = Vector2.new(Cam.ViewportSize.X / 2, Cam.ViewportSize.Y / 2)
	
	if cfg.FovVis then
		FF.Size = UDim2.new(0, cfg.FovRad * 2, 0, cfg.FovRad * 2)
		FF.Position = UDim2.new(0, Cen.X, 0, Cen.Y)
	end
	
	if cfg.Aim then
		local Target, TD = nil, cfg.FovRad
		for _, p in pairs(P:GetPlayers()) do
			if p ~= LP and p.Character and p.Character:FindFirstChild(cfg.Part) and p.Character:FindFirstChild("Humanoid") and p.Character.Humanoid.Health > 0 then
				local Pa = p.Character[cfg.Part] 
				local Po, OS = Cam:WorldToViewportPoint(Pa.Position)
				if OS then
					local Mg = (Vector2.new(Po.X, Po.Y) - Cen).Magnitude
					if Mg < TD then 
						TD = Mg 
						Target = Pa 
					end
				end 
			end 
		end 
		if Target then
			Cam.CFrame = Cam.CFrame:Lerp(CFrame.new(Cam.CFrame.Position, Target.Position), cfg.Smooth) 
		end 
	end 
end)

