local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local padreGui = player:WaitForChild("PlayerGui")

-- Eliminar interfaces previas (incluyendo el cuadro verde de prueba)
for _, gui in ipairs(padreGui:GetChildren()) do
	if gui:IsA("ScreenGui") and (gui.Name == "OminiX_DeltaHub" or gui:FindFirstChild("TextLabel")) then
		local lbl = gui:FindFirstChild("TextLabel")
		if gui.Name == "OminiX_DeltaHub" or (lbl and lbl.Text == "MENU ACTIVO") then
			gui:Destroy()
		end
	end
end

local config = {
	autoFarm = false,
	autoBoss = false,
	autoObjetos = false,
	autoTransformar = false,
	autoHabilidades = false,
	alturaSegura = 8.5,
	saltoInfinito = false,
	velocidadExtra = false
}

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "OminiX_DeltaHub"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 2147483647
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = padreGui

local function hacerArrastrableMovil(objetoGui, alHacerClic)
	local arrastrando = false
	local seMovio = false
	local inicioToque
	local posicionInicial

	objetoGui.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
			arrastrando = true
			seMovio = false
			inicioToque = input.Position
			posicionInicial = objetoGui.Position
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if arrastrando and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
			local delta = input.Position - inicioToque
			if delta.Magnitude > 8 then
				seMovio = true
			end
			objetoGui.Position = UDim2.new(
				posicionInicial.X.Scale,
				posicionInicial.X.Offset + delta.X,
				posicionInicial.Y.Scale,
				posicionInicial.Y.Offset + delta.Y
			)
		end
	end)

	UserInputService.InputEnded:Connect(function(input)
		if arrastrando and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
			arrastrando = false
			if not seMovio and alHacerClic then
				alHacerClic()
			end
		end
	end)
end

-- Panel Principal
local panelPrincipal = Instance.new("Frame")
panelPrincipal.Name = "PanelOminiX"
panelPrincipal.Size = UDim2.new(0, 340, 0, 235)
panelPrincipal.Position = UDim2.new(0.5, -170, 0.5, -117)
panelPrincipal.BackgroundColor3 = Color3.fromRGB(14, 18, 16)
panelPrincipal.BorderSizePixel = 0
panelPrincipal.Active = true
panelPrincipal.ZIndex = 999999
panelPrincipal.Parent = screenGui

local esquinaPanel = Instance.new("UICorner")
esquinaPanel.CornerRadius = UDim.new(0, 12)
esquinaPanel.Parent = panelPrincipal

local bordePanel = Instance.new("UIStroke")
bordePanel.Color = Color3.fromRGB(57, 255, 20)
bordePanel.Thickness = 2
bordePanel.Parent = panelPrincipal

local barraSuperior = Instance.new("Frame")
barraSuperior.Size = UDim2.new(1, 0, 0, 36)
barraSuperior.BackgroundColor3 = Color3.fromRGB(20, 28, 22)
barraSuperior.BorderSizePixel = 0
barraSuperior.ZIndex = 1000000
barraSuperior.Parent = panelPrincipal

local esquinaBarra = Instance.new("UICorner")
esquinaBarra.CornerRadius = UDim.new(0, 12)
esquinaBarra.Parent = barraSuperior

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(1, -48, 1, 0)
titulo.Position = UDim2.new(0, 12, 0, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "OMINI-X 9.6 | DELTA"
titulo.TextColor3 = Color3.fromRGB(57, 255, 20)
titulo.TextSize = 13
titulo.Font = Enum.Font.GothamBlack
titulo.TextXAlignment = Enum.TextXAlignment.Left
titulo.ZIndex = 1000001
titulo.Parent = barraSuperior

local botonCerrar = Instance.new("TextButton")
botonCerrar.Name = "BotonCerrar"
botonCerrar.Size = UDim2.new(0, 30, 0, 28)
botonCerrar.Position = UDim2.new(1, -35, 0, 4)
botonCerrar.BackgroundColor3 = Color3.fromRGB(190, 40, 40)
botonCerrar.Text = "X"
botonCerrar.TextColor3 = Color3.fromRGB(255, 255, 255)
botonCerrar.TextSize = 14
botonCerrar.Font = Enum.Font.GothamBold
botonCerrar.ZIndex = 1000002
botonCerrar.Parent = barraSuperior

local esquinaCerrar = Instance.new("UICorner")
esquinaCerrar.CornerRadius = UDim.new(0, 6)
esquinaCerrar.Parent = botonCerrar

local barraTabs = Instance.new("Frame")
barraTabs.Size = UDim2.new(0, 92, 1, -44)
barraTabs.Position = UDim2.new(0, 6, 0, 40)
barraTabs.BackgroundColor3 = Color3.fromRGB(18, 24, 20)
barraTabs.BorderSizePixel = 0
barraTabs.ZIndex = 1000000
barraTabs.Parent = panelPrincipal

local esquinaTabs = Instance.new("UICorner")
esquinaTabs.CornerRadius = UDim.new(0, 8)
esquinaTabs.Parent = barraTabs

local layoutTabs = Instance.new("UIListLayout")
layoutTabs.Padding = UDim.new(0, 4)
layoutTabs.HorizontalAlignment = Enum.HorizontalAlignment.Center
layoutTabs.Parent = barraTabs

local contenedorOpciones = Instance.new("Frame")
contenedorOpciones.Size = UDim2.new(1, -108, 1, -44)
contenedorOpciones.Position = UDim2.new(0, 102, 0, 40)
contenedorOpciones.BackgroundColor3 = Color3.fromRGB(20, 26, 22)
contenedorOpciones.BorderSizePixel = 0
contenedorOpciones.ZIndex = 1000000
contenedorOpciones.Parent = panelPrincipal

local esquinaContenedor = Instance.new("UICorner")
esquinaContenedor.CornerRadius = UDim.new(0, 8)
esquinaContenedor.Parent = contenedorOpciones

-- Círculo Flotante
local circuloFlotante = Instance.new("TextButton")
circuloFlotante.Name = "NucleoFlotante"
circuloFlotante.Size = UDim2.new(0, 52, 0, 52)
circuloFlotante.Position = UDim2.new(0.05, 0, 0.45, -26)
circuloFlotante.BackgroundColor3 = Color3.fromRGB(14, 20, 15)
circuloFlotante.Text = "X"
circuloFlotante.TextColor3 = Color3.fromRGB(57, 255, 20)
circuloFlotante.TextSize = 22
circuloFlotante.Font = Enum.Font.GothamBlack
circuloFlotante.Visible = false
circuloFlotante.Active = true
circuloFlotante.ZIndex = 1000005
circuloFlotante.Parent = screenGui

local esquinaCirculo = Instance.new("UICorner")
esquinaCirculo.CornerRadius = UDim.new(1, 0)
esquinaCirculo.Parent = circuloFlotante

local bordeCirculo = Instance.new("UIStroke")
bordeCirculo.Color = Color3.fromRGB(57, 255, 20)
bordeCirculo.Thickness = 3
bordeCirculo.Parent = circuloFlotante

local paginas = {}
local botonesTab = {}

local function crearPestana(nombreTab)
	local scroll = Instance.new("ScrollingFrame")
	scroll.Name = nombreTab
	scroll.Size = UDim2.new(1, -8, 1, -8)
	scroll.Position = UDim2.new(0, 4, 0, 4)
	scroll.BackgroundTransparency = 1
	scroll.BorderSizePixel = 0
	scroll.ScrollBarThickness = 3
	scroll.ScrollBarImageColor3 = Color3.fromRGB(57, 255, 20)
	scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
	scroll.Visible = false
	scroll.ZIndex = 1000001
	scroll.Parent = contenedorOpciones

	local list = Instance.new("UIListLayout")
	list.Padding = UDim.new(0, 5)
	list.HorizontalAlignment = Enum.HorizontalAlignment.Center
	list.Parent = scroll

	local tabBtn = Instance.new("TextButton")
	tabBtn.Size = UDim2.new(0.92, 0, 0, 30)
	tabBtn.BackgroundColor3 = Color3.fromRGB(28, 38, 31)
	tabBtn.Text = nombreTab
	tabBtn.TextColor3 = Color3.fromRGB(200, 220, 205)
	tabBtn.Font = Enum.Font.GothamBold
	tabBtn.TextSize = 11
	tabBtn.ZIndex = 1000001
	tabBtn.Parent = barraTabs

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = tabBtn

	tabBtn.MouseButton1Click:Connect(function()
		for _, p in pairs(paginas) do p.Visible = false end
		for _, b in pairs(botonesTab) do
			b.BackgroundColor3 = Color3.fromRGB(28, 38, 31)
			b.TextColor3 = Color3.fromRGB(200, 220, 205)
		end
		scroll.Visible = true
		tabBtn.BackgroundColor3 = Color3.fromRGB(45, 160, 35)
		tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	end)

	paginas[nombreTab] = scroll
	botonesTab[nombreTab] = tabBtn
	return scroll
end

local function agregarInterruptor(pagina, textoBase, alCambiar)
	local estado = false
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.96, 0, 0, 34)
	btn.BackgroundColor3 = Color3.fromRGB(30, 42, 34)
	btn.Text = textoBase .. ": OFF"
	btn.TextColor3 = Color3.fromRGB(255, 110, 110)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 11
	btn.ZIndex = 1000002
	btn.Parent = pagina

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(80, 40, 40)
	stroke.Thickness = 1.5
	stroke.Parent = btn

	btn.MouseButton1Click:Connect(function()
		estado = not estado
		if estado then
			btn.Text = textoBase .. ": ON"
			btn.TextColor3 = Color3.fromRGB(57, 255, 20)
			btn.BackgroundColor3 = Color3.fromRGB(24, 54, 28)
			stroke.Color = Color3.fromRGB(57, 255, 20)
		else
			btn.Text = textoBase .. ": OFF"
			btn.TextColor3 = Color3.fromRGB(255, 110, 110)
			btn.BackgroundColor3 = Color3.fromRGB(30, 42, 34)
			stroke.Color = Color3.fromRGB(80, 40, 40)
		end
		alCambiar(estado)
	end)
end

local function agregarAccion(pagina, textoBoton, callback)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.96, 0, 0, 32)
	btn.BackgroundColor3 = Color3.fromRGB(30, 42, 34)
	btn.Text = textoBoton
	btn.TextColor3 = Color3.fromRGB(240, 255, 240)
	btn.Font = Enum.Font.GothamSemibold
	btn.TextSize = 11
	btn.ZIndex = 1000002
	btn.Parent = pagina

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = Color3.fromRGB(45, 120, 45)
	stroke.Thickness = 1
	stroke.Parent = btn

	btn.MouseButton1Click:Connect(callback)
end

local tabFarm = crearPestana("Auto Farm")
local tabBoss = crearPestana("Auto Boss")
local tabObjetos = crearPestana("Objetos")
local tabAliens = crearPestana("Omnitrix")
local tabExtras = crearPestana("Extras")

tabFarm.Visible = true
botonesTab["Auto Farm"].BackgroundColor3 = Color3.fromRGB(45, 160, 35)
botonesTab["Auto Farm"].TextColor3 = Color3.fromRGB(255, 255, 255)

local function mantenerSinCaer(root, activar)
	local bv = root:FindFirstChild("DeltaAntiGravedad")
	if activar then
		if not bv then
			bv = Instance.new("BodyVelocity")
			bv.Name = "DeltaAntiGravedad"
			bv.MaxForce = Vector3.new(100000, 100000, 100000)
			bv.Velocity = Vector3.new(0, 0, 0)
			bv.Parent = root
		end
	else
		if bv then bv:Destroy() end
	end
end

local function buscarObjetivo(soloJefes)
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return nil end

	local mejorObjetivo = nil
	local menorDistancia = math.huge

	for _, obj in ipairs(workspace:GetDescendants()) do
		if obj:IsA("Model") and obj ~= char and not Players:GetPlayerFromCharacter(obj) then
			local hum = obj:FindFirstChildOfClass("Humanoid")
			local eRoot = obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChild("Torso") or obj:FindFirstChild("UpperTorso")
			if hum and hum.Health > 0 and eRoot then
				local nombreLower = string.lower(obj.Name)
				local esJefe = (hum.MaxHealth >= 1500) or string.find(nombreLower, "boss") or string.find(nombreLower, "jefe") or string.find(nombreLower, "vilgax") or string.find(nombreLower, "malware")
				if (soloJefes and esJefe) or (not soloJefes) then
					local dist = (root.Position - eRoot.Position).Magnitude
					if dist < menorDistancia then
						menorDistancia = dist
						mejorObjetivo = eRoot
					end
				end
			end
		end
	end
	return mejorObjetivo
end

local function atacarMovil(char)
	local backpack = player:FindFirstChild("Backpack")
	local tool = char:FindFirstChildOfClass("Tool")

	if not tool and backpack then
		local primeraTool = backpack:FindFirstChildOfClass("Tool")
		if primeraTool and char:FindFirstChildOfClass("Humanoid") then
			char:FindFirstChildOfClass("Humanoid"):EquipTool(primeraTool)
			tool = primeraTool
		end
	end

	if tool then
		tool:Activate()
	end

	if config.autoHabilidades then
		for _, desc in ipairs(char:GetDescendants()) do
			if desc:IsA("RemoteEvent") then
				pcall(function() desc:FireServer() end)
			end
		end
		for _, rem in ipairs(ReplicatedStorage:GetDescendants()) do
			if rem:IsA("RemoteEvent") then
				local n = string.lower(rem.Name)
				if string.find(n, "attack") or string.find(n, "combat") or string.find(n, "skill") or string.find(n, "damage") or string.find(n, "punch") then
					pcall(function() rem:FireServer() end)
				end
			end
		end
	end
end

RunService.Heartbeat:Connect(function()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not root or not hum or hum.Health <= 0 then return end

	if config.autoFarm or config.autoBoss then
		local eRoot = buscarObjetivo(config.autoBoss)
		if eRoot then
			mantenerSinCaer(root, true)
			local posSegura = eRoot.Position + Vector3.new(0, config.alturaSegura, 0)
			root.CFrame = CFrame.lookAt(posSegura, eRoot.Position)
		else
			mantenerSinCaer(root, false)
		end
	else
		mantenerSinCaer(root, false)
	end
end)

task.spawn(function()
	while task.wait(0.25) do
		local char = player.Character
		if char then
			if config.autoTransformar then
				for _, rem in ipairs(ReplicatedStorage:GetDescendants()) do
					if rem:IsA("RemoteEvent") then
						local n = string.lower(rem.Name)
						if string.find(n, "omni") or string.find(n, "trans") or string.find(n, "morph") then
							pcall(function() rem:FireServer() end)
						end
					end
				end
			end

			if config.autoFarm or config.autoBoss then
				if buscarObjetivo(config.autoBoss) then
					atacarMovil(char)
				end
			end
		end
	end
end)

task.spawn(function()
	while task.wait(0.4) do
		if config.autoObjetos then
			local char = player.Character
			local root = char and char:FindFirstChild("HumanoidRootPart")
			if root then
				for _, item in ipairs(workspace:GetDescendants()) do
					if not config.autoObjetos then break end
					if item:IsA("BasePart") and (item:FindFirstChildOfClass("TouchTransmitter") or item:FindFirstChildOfClass("ProximityPrompt")) then
						if item.Size.Magnitude < 22 and not item.Anchored then
							root.CFrame = item.CFrame + Vector3.new(0, 2, 0)
							if type(firetouchinterest) == "function" and item:FindFirstChildOfClass("TouchTransmitter") then
								pcall(function()
									firetouchinterest(root, item, 0)
									firetouchinterest(root, item, 1)
								end)
							end
							local prompt = item:FindFirstChildOfClass("ProximityPrompt")
							if prompt and type(fireproximityprompt) == "function" then
								pcall(function() fireproximityprompt(prompt) end)
							end
							task.wait(0.25)
						end
					end
				end
			end
		end
	end
end)

UserInputService.JumpRequest:Connect(function()
	if config.saltoInfinito then
		local char = player.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

-- Controles
agregarInterruptor(tabFarm, "Auto Farm (Sin Golpes)", function(v) config.autoFarm = v end)
agregarInterruptor(tabFarm, "Auto Habilidades", function(v) config.autoHabilidades = v end)
agregarAccion(tabFarm, "Altura Segura (8.5 / 12)", function()
	config.alturaSegura = (config.alturaSegura == 8.5) and 12 or 8.5
end)

agregarInterruptor(tabBoss, "Auto Boss / Raids", function(v) config.autoBoss = v end)
agregarAccion(tabBoss, "TP al Jefe Activo", function()
	local eRoot = buscarObjetivo(true)
	local char = player.Character
	if eRoot and char and char:FindFirstChild("HumanoidRootPart") then
		char.HumanoidRootPart.CFrame = eRoot.CFrame + Vector3.new(0, 10, 0)
	end
end)

agregarInterruptor(tabObjetos, "Auto Farm Objetos", function(v) config.autoObjetos = v end)
agregarAccion(tabObjetos, "Traer Objetos Cercanos", function()
	local char = player.Character
	local root = char and char:FindFirstChild("HumanoidRootPart")
	if not root then return end
	for _, v in ipairs(workspace:GetDescendants()) do
		if v:IsA("BasePart") and v:FindFirstChildOfClass("TouchTransmitter") and v.Size.Magnitude < 20 then
			v.CFrame = root.CFrame
		end
	end
end)

agregarInterruptor(tabAliens, "Auto Transformarse", function(v) config.autoTransformar = v end)
agregarInterruptor(tabExtras, "Salto Infinito", function(v) config.saltoInfinito = v end)
agregarInterruptor(tabExtras, "Súper Velocidad (65)", function(v)
	config.velocidadExtra = v
	local char = player.Character
	if char and char:FindFirstChildOfClass("Humanoid") then
		char:FindFirstChildOfClass("Humanoid").WalkSpeed = v and 65 or 16
	end
end)
agregarAccion(tabExtras, "FullBright (Iluminar Mapa)", function()
	Lighting.Brightness = 2
	Lighting.ClockTime = 14
	Lighting.FogEnd = 100000
	Lighting.GlobalShadows = false
end)

hacerArrastrableMovil(panelPrincipal)
hacerArrastrableMovil(circuloFlotante, function()
	circuloFlotante.Visible = false
	panelPrincipal.Visible = true
end)

botonCerrar.MouseButton1Click:Connect(function()
	panelPrincipal.Visible = false
	circuloFlotante.Visible = true
end)
