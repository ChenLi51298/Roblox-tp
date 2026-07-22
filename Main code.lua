-- 位置记录与循环传送脚本
-- 适用平台: Xeno注入器

-- 初始化变量
local Pooos = nil  -- 存储记录的位置
local isActive = false  -- 脚本运行状态
local lastTeleportTime = 0  -- 上次传送时间

-- 获取玩家角色
local function getPlayer()
    return game.Players.LocalPlayer
end

-- 获取角色HumanoidRootPart
local function getCharacter()
    local player = getPlayer()
    if player and player.Character then
        return player.Character:FindFirstChild("HumanoidRootPart")
    end
    return nil
end

-- 记录当前位置为Pooos
local function recordPosition()
    local rootPart = getCharacter()
    if rootPart then
        Pooos = rootPart.Position
        print("位置已记录为 Pooos: " .. tostring(Pooos))
        game.StarterGui:SetCore("SendNotification", {
            Title = "位置记录",
            Text = "当前位置已记录为 Pooos",
            Duration = 3
        })
        return true
    else
        print("无法记录位置：角色不存在")
        game.StarterGui:SetCore("SendNotification", {
            Title = "错误",
            Text = "无法记录位置，请确保角色已加载",
            Duration = 3
        })
        return false
    end
end

-- 传送玩家到Pooos位置
local function teleportToPooos()
    local rootPart = getCharacter()
    if not rootPart then
        print("无法传送：角色不存在")
        return false
    end
    
    if not Pooos then
        print("无法传送：Pooos位置未设置")
        game.StarterGui:SetCore("SendNotification", {
            Title = "错误",
            Text = "请先记录位置（点击记录按钮）",
            Duration = 3
        })
        return false
    end
    
    -- 执行传送
    rootPart.CFrame = CFrame.new(Pooos)
    print("已传送到 Pooos: " .. tostring(Pooos))
    return true
end

-- 主循环
local function mainLoop()
    while isActive do
        local currentTime = tick()
        
        -- 检查是否需要传送（每10秒）
        if currentTime - lastTeleportTime >= 10 then
            teleportToPooos()
            lastTeleportTime = currentTime
        end
        
        wait(0.1)  -- 避免过度占用CPU
    end
end

-- 创建GUI界面
local function createGUI()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "PooosTeleportGUI"
    screenGui.Parent = game.CoreGui
    
    -- 主框架
    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 250, 0, 180)
    mainFrame.Position = UDim2.new(0.5, -125, 0.3, 0)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.Parent = screenGui
    
    -- 标题
    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 30)
    title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Text = "Pooos 传送脚本"
    title.Font = Enum.Font.SourceSansBold
    title.TextSize = 18
    title.Parent = mainFrame
    
    -- 记录位置按钮
    local recordButton = Instance.new("TextButton")
    recordButton.Size = UDim2.new(0.8, 0, 0, 35)
    recordButton.Position = UDim2.new(0.1, 0, 0.2, 0)
    recordButton.BackgroundColor3 = Color3.fromRGB(70, 130, 180)
    recordButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    recordButton.Text = "记录位置为 Pooos"
    recordButton.Font = Enum.Font.SourceSansBold
    recordButton.TextSize = 16
    recordButton.Parent = mainFrame
    recordButton.MouseButton1Click:Connect(function()
        recordPosition()
    end)
    
    -- 开始/停止按钮
    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0.8, 0, 0, 35)
    toggleButton.Position = UDim2.new(0.1, 0, 0.45, 0)
    toggleButton.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
    toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleButton.Text = "开始循环传送"
    toggleButton.Font = Enum.Font.SourceSansBold
    toggleButton.TextSize = 16
    toggleButton.Parent = mainFrame
    toggleButton.MouseButton1Click:Connect(function()
        isActive = not isActive
        
        if isActive then
            toggleButton.Text = "停止循环传送"
            toggleButton.BackgroundColor3 = Color3.fromRGB(180, 34, 34)
            lastTeleportTime = tick()
            
            -- 启动循环
            spawn(mainLoop)
            print("循环传送已启动")
        else
            toggleButton.Text = "开始循环传送"
            toggleButton.BackgroundColor3 = Color3.fromRGB(34, 139, 34)
            print("循环传送已停止")
        end
    end)
    
    -- 立即传送按钮
    local teleportButton = Instance.new("TextButton")
    teleportButton.Size = UDim2.new(0.8, 0, 0, 35)
    teleportButton.Position = UDim2.new(0.1, 0, 0.7, 0)
    teleportButton.BackgroundColor3 = Color3.fromRGB(218, 165, 32)
    teleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    teleportButton.Text = "立即传送到 Pooos"
    teleportButton.Font = Enum.Font.SourceSansBold
    teleportButton.TextSize = 16
    teleportButton.Parent = mainFrame
    teleportButton.MouseButton1Click:Connect(function()
        teleportToPooos()
    end)
    
    -- 销毁按钮
    local destroyButton = Instance.new("TextButton")
    destroyButton.Size = UDim2.new(0.3, 0, 0, 25)
    destroyButton.Position = UDim2.new(0.7, 0, 0, 0)
    destroyButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    destroyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    destroyButton.Text = "X"
    destroyButton.Font = Enum.Font.SourceSansBold
    destroyButton.TextSize = 14
    destroyButton.Parent = mainFrame
    destroyButton.MouseButton1Click:Connect(function()
        isActive = false
        screenGui:Destroy()
        print("GUI已关闭")
    end)
end

-- 脚本启动
print("Pooos传送脚本已加载")
createGUI()
