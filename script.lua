-- ================================================
-- 📱 MOBILE COMPATIBLE SMART BYPASS v3.0
-- ⚡ WORKING WITH: loadstring(game:HttpGet(""))()
-- ================================================

-- First, check if we're on mobile
local isMobile = false
pcall(function()
    isMobile = game:GetService("UserInputService").TouchEnabled
end)

print("📱 Mobile Mode:", isMobile)

-- Use safe service getting
local function getService(serviceName)
    local success, service = pcall(function()
        return game:GetService(serviceName)
    end)
    return success and service or nil
end

-- Get services safely
local Players = getService("Players")
local HttpService = getService("HttpService")
local ReplicatedStorage = getService("ReplicatedStorage")
local UserInputService = getService("UserInputService") or {TouchEnabled = false}

if not Players or not ReplicatedStorage then
    print("❌ Essential services not available")
    return
end

local plr = Players.LocalPlayer
if not plr then
    print("❌ Player not found")
    return
end

-- Simplified configuration for mobile
local MOBILE_CONFIG = {
    Version = "MOBILE_v3.0",
    MaxRuntime = 60, -- Shorter for mobile
    MaxRequests = 2, -- Slower for mobile
    UseSimpleUI = true
}

-- Mobile-optimized variables
local attackActive = false
local attackStartTime = 0

-- ================================================
-- 📱 MOBILE-OPTIMIZED FUNCTIONS
-- ================================================

-- Safe request function for mobile
local function mobileSafeRequest(func)
    if attackActive then
        local currentTime = os.clock()
        -- Simple rate limiting
        task.wait(0.5 + math.random() * 0.5)
        
        local success, result = pcall(func)
        return success and result or nil
    end
    return nil
end

-- Mobile-optimized attack
local function MOBILE_BYPASS_ATTACK(productId)
    if attackActive then
        return {"❌ Attack already running"}
    end
    
    attackActive = true
    attackStartTime = os.time()
    local results = {}
    
    -- Auto-stop timer for mobile
    task.spawn(function()
        while attackActive do
            task.wait(1)
            if os.time() - attackStartTime >= MOBILE_CONFIG.MaxRuntime then
                attackActive = false
                print("⏰ Mobile auto-stop")
                break
            end
        end
    end)
    
    -- Simple payloads for mobile
    local mobilePayloads = {
        productId,
        {id = productId},
        {productId = productId}
    }
    
    -- Try to find remotes safely
    task.spawn(function()
        local remotesFound = 0
        
        if ReplicatedStorage then
            -- Look for remotes with simple pattern
            for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                if not attackActive then break end
                
                if remote:IsA("RemoteEvent") then
                    remotesFound = remotesFound + 1
                    
                    -- Try different payloads
                    for _, payload in ipairs(mobilePayloads) do
                        if not attackActive then break end
                        
                        local result = mobileSafeRequest(function()
                            local success = pcall(function()
                                remote:FireServer(payload)
                            end)
                            return success and "📱→" .. remote.Name or nil
                        end)
                        
                        if result then
                            table.insert(results, result)
                            break
                        end
                        
                        task.wait(0.3) -- Slower for mobile
                    end
                end
            end
        end
        
        print("📱 Remotes scanned:", remotesFound)
        attackActive = false
    end)
    
    -- Wait for attack to complete
    local waitTime = 0
    while attackActive and waitTime < MOBILE_CONFIG.MaxRuntime do
        task.wait(1)
        waitTime = waitTime + 1
    end
    
    return results
end

-- ================================================
-- 📱 MOBILE SIMPLE UI
-- ================================================

local function CREATE_MOBILE_UI()
    -- Remove existing UI
    if plr.PlayerGui:FindFirstChild("MobileBypassUI") then
        plr.PlayerGui.MobileBypassUI:Destroy()
    end
    
    -- Create simple UI
    local gui = Instance.new("ScreenGui")
    gui.Name = "MobileBypassUI"
    gui.ResetOnSpawn = false
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- Main container
    local main = Instance.new("Frame")
    main.Size = UDim2.new(0.9, 0, 0.35, 0)
    main.Position = UDim2.new(0.05, 0, 0.1, 0)
    main.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    main.BorderSizePixel = 0
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Text = "📱 MOBILE BYPASS"
    title.Size = UDim2.new(1, 0, 0.2, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 16
    
    -- Input for ID
    local input = Instance.new("TextBox")
    input.PlaceholderText = "Enter ID here..."
    input.Text = ""
    input.Size = UDim2.new(0.8, 0, 0.2, 0)
    input.Position = UDim2.new(0.1, 0, 0.25, 0)
    input.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    input.TextColor3 = Color3.new(1, 1, 1)
    input.Font = Enum.Font.Gotham
    input.TextSize = 14
    
    -- Start button
    local button = Instance.new("TextButton")
    button.Text = "🚀 START"
    button.Size = UDim2.new(0.8, 0, 0.25, 0)
    button.Position = UDim2.new(0.1, 0, 0.5, 0)
    button.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    
    -- Status
    local status = Instance.new("TextLabel")
    status.Text = "Ready for mobile"
    status.Size = UDim2.new(0.8, 0, 0.15, 0)
    status.Position = UDim2.new(0.1, 0, 0.8, 0)
    status.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    status.TextColor3 = Color3.new(1, 1, 1)
    status.Font = Enum.Font.Gotham
    status.TextSize = 12
    
    -- Close button
    local close = Instance.new("TextButton")
    close.Text = "X"
    close.Size = UDim2.new(0.1, 0, 0.15, 0)
    close.Position = UDim2.new(0.85, 0, 0.02, 0)
    close.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    close.TextColor3 = Color3.new(1, 1, 1)
    close.Font = Enum.Font.GothamBold
    
    -- Assemble UI
    title.Parent = main
    input.Parent = main
    button.Parent = main
    status.Parent = main
    close.Parent = main
    main.Parent = gui
    gui.Parent = plr.PlayerGui
    
    -- Button functionality
    button.MouseButton1Click:Connect(function()
        if attackActive then
            status.Text = "Please wait..."
            return
        end
        
        local targetId = tonumber(input.Text)
        if not targetId then
            status.Text = "Enter valid number"
            task.wait(1.5)
            status.Text = "Ready"
            return
        end
        
        button.Text = "⏳ RUNNING..."
        button.BackgroundColor3 = Color3.fromRGB(255, 150, 0)
        status.Text = "Mobile attack started"
        
        task.spawn(function()
            local results = MOBILE_BYPASS_ATTACK(targetId)
            
            if #results > 0 then
                status.Text = "✅ " .. #results .. " attempts"
                status.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
                
                -- Print results to output
                for _, r in ipairs(results) do
                    print("[MOBILE] " .. r)
                end
            else
                status.Text = "❌ No success"
                status.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            end
            
            button.Text = "🚀 START"
            button.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
            
            task.wait(3)
            status.Text = "Ready for mobile"
            status.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        end)
    end)
    
    -- Close button
    close.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    
    print("✅ Mobile UI created")
    return gui
end

-- ================================================
-- 📱 INITIALIZATION FOR MOBILE
-- ================================================

print("\n" .. string.rep("=", 50))
print("📱 MOBILE SMART BYPASS LOADED")
print("⚡ Optimized for loadstring() on phone")
print("🎯 Simple UI | Auto-stop: 60s")
print(string.rep("=", 50))

-- Wait a bit then create UI
task.wait(2)

if plr and plr.PlayerGui then
    CREATE_MOBILE_UI()
    
    -- Mobile notification
    task.spawn(function()
        local notify = Instance.new("TextLabel")
        notify.Text = "📱 Mobile Bypass Ready"
        notify.Size = UDim2.new(0.7, 0, 0.05, 0)
        notify.Position = UDim2.new(0.15, 0, 0.05, 0)
        notify.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        notify.TextColor3 = Color3.new(1, 1, 1)
        notify.Font = Enum.Font.GothamBold
        notify.TextSize = 12
        notify.Parent = plr.PlayerGui
        
        task.wait(4)
        pcall(function() notify:Destroy() end)
    end)
else
    print("⚠️ Could not create UI - using console mode")
    print("Type: MobileBypass(123) to test ID 123")
end

-- Export functions
_G.MobileBypass = MOBILE_BYPASS_ATTACK
_G.MobileStatus = function()
    return {
        active = attackActive,
        runtime = attackActive and (os.time() - attackStartTime) or 0
    }
end

print("\n✅ READY! Use on mobile with: loadstring(game:HttpGet('URL'))()")
return "📱 Mobile Bypass v3.0 Loaded"
