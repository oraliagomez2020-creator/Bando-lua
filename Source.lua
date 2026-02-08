-- Mobile FPS Boost Script
-- Seguro para Roblox (LocalScript)

local Lighting = game:GetService("Lighting")
local UserSettings = UserSettings():GetService("UserGameSettings")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

-- Forzar gráficos bajos
UserSettings.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1

-- Iluminación ultra básica
Lighting.GlobalShadows = false
Lighting.FogEnd = 1e10
Lighting.Brightness = 1
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0

-- Quitar efectos visuales
for _, effect in ipairs(Lighting:GetChildren()) do
	if effect:IsA("PostEffect") then
		effect.Enabled = false
	end
end

-- Optimizar agua (muy pesado en móvil)
if Terrain then
	Terrain.WaterWaveSize = 0
	Terrain.WaterWaveSpeed = 0
	Terrain.WaterReflectance = 0
	Terrain.WaterTransparency = 1
end

-- Simplificar partes
for _, v in ipairs(workspace:GetDescendants()) do
	if v:IsA("BasePart") then
		v.Material = Enum.Material.Plastic
		v.Reflectance = 0
	end
end

print("📱 FPS Boost móvil activado")
