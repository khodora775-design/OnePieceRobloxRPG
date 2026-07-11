-- GraphicsModule.lua
-- High-quality graphics and visual effects

local GraphicsModule = {}

-- Load graphics systems
function GraphicsModule:InitializeGraphics()
    -- Lighting setup
    local lighting = game:GetService("Lighting")
    lighting.Ambient = Color3.fromRGB(255, 255, 255)
    lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
    lighting.GlobalShadows = true
    lighting.Brightness = 1.5
    
    -- Atmosphere for quality
    local atmosphere = Instance.new("Atmosphere")
    atmosphere.Density = 0.3
    atmosphere.Offset = -0.1
    atmosphere.Glint = 0.5
    atmosphere.Parent = lighting
    
    print("[GraphicsModule] High-quality graphics initialized")
end

-- Create particle effect
function GraphicsModule:CreateParticleEffect(position, color, size, lifespan)
    local particles = Instance.new("Part")
    particles.Shape = Enum.PartType.Ball
    particles.Material = Enum.Material.Neon
    particles.CanCollide = false
    particles.CFrame = CFrame.new(position)
    particles.Size = Vector3.new(size, size, size)
    particles.Color = color
    particles.TopSurface = Enum.SurfaceType.Smooth
    particles.BottomSurface = Enum.SurfaceType.Smooth
    particles.Parent = workspace
    
    -- Fade out effect
    for i = 1, 20 do
        wait(lifespan / 20)
        particles.Transparency = particles.Transparency + 0.05
    end
    
    particles:Destroy()
end

-- Create explosion effect
function GraphicsModule:CreateExplosion(position, radius, color)
    local explosion = Instance.new("Part")
    explosion.Shape = Enum.PartType.Ball
    explosion.Material = Enum.Material.Neon
    explosion.CanCollide = false
    explosion.CFrame = CFrame.new(position)
    explosion.Size = Vector3.new(radius, radius, radius)
    explosion.Color = color
    explosion.Parent = workspace
    
    -- Expand and fade
    for i = 1, 15 do
        wait(0.05)
        explosion.Size = explosion.Size + Vector3.new(0.5, 0.5, 0.5)
        explosion.Transparency = explosion.Transparency + 0.067
    end
    
    explosion:Destroy()
end

-- Create beam effect
function GraphicsModule:CreateBeam(startPos, endPos, color)
    local beam = Instance.new("Part")
    beam.Shape = Enum.PartType.Ball
    beam.Material = Enum.Material.Neon
    beam.CanCollide = false
    beam.Color = color
    beam.Parent = workspace
    
    local distance = (endPos - startPos).Magnitude
    beam.Size = Vector3.new(0.3, 0.3, distance)
    beam.CFrame = CFrame.new((startPos + endPos) / 2, endPos)
    
    -- Fade effect
    for i = 1, 20 do
        wait(0.02)
        beam.Transparency = beam.Transparency + 0.05
    end
    
    beam:Destroy()
end

-- Create trail effect
function GraphicsModule:CreateTrail(startPos, endPos, color, duration)
    local trail = Instance.new("Part")
    trail.Shape = Enum.PartType.Ball
    trail.Material = Enum.Material.Neon
    trail.CanCollide = false
    trail.Color = color
    trail.Size = Vector3.new(0.5, 0.5, 0.5)
    trail.CFrame = CFrame.new(startPos)
    trail.Parent = workspace
    
    local direction = (endPos - startPos).Unit
    for i = 1, 10 do
        wait(duration / 10)
        trail.CFrame = trail.CFrame + direction * 5
        trail.Transparency = trail.Transparency + 0.1
    end
    
    trail:Destroy()
end

_G.GraphicsModule = GraphicsModule
print("[GraphicsModule] Graphics module loaded")

return GraphicsModule