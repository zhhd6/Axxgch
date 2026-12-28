-- Auto Perfect Block - Patriot key UI + Cloudflare D1 license
-- 由 build-patriot-loader.mjs 生成；请勿手改内嵌源码。

local UI_SRC = [=====[--[[
 ________   ________   ________   _______    ___        ___  ___   ___     
|\   __  \ |\   __  \ |\   __  \ |\  ___ \  |\  \      |\  \|\  \ |\  \    
\ \  \|\  \\ \  \|\  \\ \  \|\  \\ \   __/| \ \  \     \ \  \\\  \\ \  \   
 \ \   __  \\ \   _  _\\ \  \\\  \\ \  \_|/__\ \  \     \ \  \\\  \\ \  \  
  \ \  \ \  \\ \  \\  \|\ \  \\\  \\ \  \_|\ \\ \  \____ \ \  \\\  \\ \  \ 
   \ \__\ \__\\ \__\\ _\ \ \_____  \\ \_______\\ \_______\\ \_______\\ \__\
    \|__|\|__| \|__|\|__| \|___| \__\\|_______| \|_______| \|_______| \|__|
                                \|__|                                      
                                                                           
     Github - https://github.com/SyndromeXph/expert-octo-doodle
     Author: Cobru (Cobruhehe, .cobru)
     Modifier: Yuxingchen
     License: MIT
                                                                           
]]

repeat task.wait() until game:IsLoaded()

local cloneref = cloneref or function(obj) return obj end
local gethui = gethui or function() return cloneref(game:GetService("CoreGui")) end

-- services
local TweenService = cloneref(game:GetService("TweenService"))
local UserInputService = cloneref(game:GetService("UserInputService"))
local HttpService = cloneref(game:GetService("HttpService"))
local Workspace = cloneref(game:GetService("Workspace"))
local RunService = cloneref(game:GetService("RunService"))
local Lighting = cloneref(game:GetService("Lighting"))
local Players = cloneref(game:GetService("Players"))

local hui = gethui()

local env = getgenv()
local Patriot = { SingleLaunchVersion = 1 }

-- appearance
Patriot.Appearance = {
    Title = "Patriot",
    Subtitle = "Enter your key to continue",
    Icon = "rbxassetid://95721401302279",
    IconSize = UDim2.new(0, 30, 0, 30)
}

-- links
Patriot.Links = {
    GetKey = "",
    Discord = ""
}

-- storage
Patriot.Storage = {
    FileName = "Patriot_Key",
    Remember = true,
    AutoLoad = true
}

-- options
Patriot.Options = {
    Keyless = nil,
    KeylessUI = false,
    Blur = true,
    Draggable = true
}

-- theme
Patriot.Theme = {
    Accent = Color3.fromRGB(139, 0, 0),
    AccentHover = Color3.fromRGB(170, 20, 20),
    Background = Color3.fromRGB(15, 15, 15),
    Header = Color3.fromRGB(20, 20, 20),
    Input = Color3.fromRGB(25, 25, 25),
    Text = Color3.fromRGB(255, 255, 255),
    TextDim = Color3.fromRGB(120, 120, 120),
    Success = Color3.fromRGB(50, 205, 110),
    Error = Color3.fromRGB(245, 70, 90),
    Warning = Color3.fromRGB(255, 180, 50),
    StatusIdle = Color3.fromRGB(180, 80, 80),
    Discord = Color3.fromRGB(88, 101, 242),
    DiscordHover = Color3.fromRGB(114, 137, 218),
    Divider = Color3.fromRGB(45, 45, 70),
    Pending = Color3.fromRGB(60, 60, 60)
}

-- callbacks
Patriot.Callbacks = {
    OnVerify = nil,
    OnSuccess = nil,
    OnFail = nil,
    OnClose = nil
}

Patriot.Changelog = {}

-- language
Patriot.Language = "zh" -- "zh" | "en"

local LANG = {
    zh = {
        subtitle = "输入卡密以继续",
        placeholder = "请输入卡密...",
        getKey = "获取卡密",
        verifyKey = "验证卡密",
        noKey = "未检测到卡密",
        verifying = "正在验证卡密",
        accessGranted = "已授权",
        invalidKey = "卡密无效",
        pleaseEnterKey = "请输入卡密",
        invalidTitle = "无效",
        errorTitle = "错误",
        successTitle = "成功",
        successMessage = "卡密验证成功！",
        goodbyeTitle = "再见",
        goodbyeMessage = "下次见！",
        copiedTitle = "已复制",
        keyLinkCopied = "卡密链接已复制！",
        noKeyLinkSet = "未设置卡密链接",
        discordTitle = "Discord",
        inviteLinkCopied = "邀请链接已复制！",
        checkingTitle = "检查中",
        validatingSavedKey = "正在验证已保存的卡密...",
        welcomeBackTitle = "欢迎回来",
        keyValidated = "卡密验证成功！",
        verificationTitle = "验证",
        savedKeyFailed = "已保存的卡密无法验证，请重试。",
        keylessAccess = "无卡密访问已通过！",
        shopTitle = "获取高级访问",
        shopSubtitle = "即时交付 • 全天候支持",
        buy = "购买",
        changelog = "更新日志",
        userInfo = "用户信息",
        welcome = "欢迎，",
        executor = "执行器",
        device = "设备",
        hwid = "HWID",
        hwidCopied = "HWID 已复制到剪贴板",
        keylessScript = "无卡密脚本",
        launchScript = "启动脚本",
        launchingTitle = "启动中",
        accessGrantedMessage = "已授权！",
        phase1 = "初始化",
        phase2 = "创建文件夹",
        phase3 = "下载资源",
        phase4 = "准备界面",
        phase5 = "就绪",
        shopLinkCopied = "商店链接已复制到剪贴板！",
        verificationUnavailable = "验证服务不可用，请重试。",
        keyNotFound = "卡密不存在",
        keyExpired = "卡密已过期",
        hardwareBanned = "硬件已被封禁",
        keyRevoked = "卡密已被撤销",
        oneTimeUsed = "一次性卡密已使用",
        hwidLimit = "设备数量已达上限",
        serviceNotFound = "服务不存在",
        wrongService = "服务不匹配",
        premiumRequired = "需要高级权限",
        networkError = "网络错误",
        keyWrong = "卡密错误或已删除",
        keyHwidLocked = "卡密已绑定其他设备",
        keyBlacklisted = "卡密已被拉黑",
        keyEmpty = "卡密为空",
        keyTooShort = "卡密太短",
        scriptNotFound = "脚本不存在",
        scriptDisabled = "脚本已禁用",
        rateLimited = "请求过于频繁",
        unknown = "未知错误",
        languageButton = "EN",
        verifyFailed = "验证失败",
    },
    en = {
        subtitle = "Enter your key to continue",
        placeholder = "Enter your key...",
        getKey = "Get Key",
        verifyKey = "Verify Key",
        noKey = "No key detected",
        verifying = "Verifying key",
        accessGranted = "Access Granted",
        invalidKey = "Invalid Key",
        pleaseEnterKey = "Please enter your key",
        invalidTitle = "Invalid",
        errorTitle = "Error",
        successTitle = "Success",
        successMessage = "Key validated successfully!",
        goodbyeTitle = "Goodbye",
        goodbyeMessage = "See you next time!",
        copiedTitle = "Copied",
        keyLinkCopied = "Key link copied!",
        noKeyLinkSet = "No key link set",
        discordTitle = "Discord",
        inviteLinkCopied = "Invite link copied!",
        checkingTitle = "Checking",
        validatingSavedKey = "Validating saved key...",
        welcomeBackTitle = "Welcome Back",
        keyValidated = "Key validated!",
        verificationTitle = "Verification",
        savedKeyFailed = "Saved key could not be verified. Please retry.",
        keylessAccess = "Keyless access approved!",
        shopTitle = "Get Premium Access",
        shopSubtitle = "Instant delivery • 24/7 support",
        buy = "Buy",
        changelog = "Changelog",
        userInfo = "User Info",
        welcome = "Welcome, ",
        executor = "Executor",
        device = "Device",
        hwid = "HWID",
        hwidCopied = "HWID copied to clipboard",
        keylessScript = "Keyless Script",
        launchScript = "Launch Script",
        launchingTitle = "Launching",
        accessGrantedMessage = "Access granted!",
        phase1 = "Initializing",
        phase2 = "Creating folders",
        phase3 = "Downloading assets",
        phase4 = "Preparing interface",
        phase5 = "Ready",
        shopLinkCopied = "Shop link copied to clipboard!",
        verificationUnavailable = "Verification unavailable. Please retry.",
        keyNotFound = "Key not found in system",
        keyExpired = "Key has expired",
        hardwareBanned = "Hardware banned",
        keyRevoked = "Key was revoked",
        oneTimeUsed = "One-time key already used",
        hwidLimit = "HWID limit reached",
        serviceNotFound = "Service not found",
        wrongService = "Wrong service",
        premiumRequired = "Premium required",
        networkError = "Network error",
        keyWrong = "Key is wrong or deleted",
        keyHwidLocked = "Key linked to different HWID",
        keyBlacklisted = "Key is blacklisted",
        keyEmpty = "Key is empty",
        keyTooShort = "Key is too short",
        scriptNotFound = "Script not found",
        scriptDisabled = "Script is disabled",
        rateLimited = "Rate limited",
        unknown = "Unknown",
        languageButton = "中文",
        verifyFailed = "Verification failed",
    }
}

local function T(key)
    local pack = LANG[Patriot.Language] or LANG.en
    return pack[key] or LANG.en[key] or key
end

-- shop
Patriot.Shop = {
    Enabled = false,
    Icon = "",
    Title = "Get Premium Access",
    Subtitle = "Instant delivery • 24/7 support",
    ButtonText = "Buy",
    Link = ""
}

-- internal
local Internal = {
    Junkie = nil,
    Wilkins = nil,
    Luarmor = nil,
    BlurEffect = nil,
    NotificationList = {},
    ValidateFunction = nil,
    Started = false,
    StorageScope = "",
    IconsLoaded = false
}

local IconBaseURL = "https://raw.githubusercontent.com/SyndromeXph/expert-octo-doodle/main/Icons/"
local IconFiles = {
    key = "lucide--key.png",
    shield = "lucide--shield-minus.png",
    check = "prime--check-square.png",
    copy = "flowbite--clipboard-outline.png",
    discord = "qlementine-icons--discord-16.png",
    alert = "mdi--alert-octagon-outline.png",
    lock = "lucide--user-lock.png",
    loading = "nonicons--loading-16.png",
    close = "material-symbols--dangerous-outline.png",
    changelog = "ant-design--sync-outlined.png",
    logo = "Patriot.png",
    user = "U.png",
    clock = "Clock.png",
    cart = "Cart.png"
}

local FallbackIcons = {
    key = "rbxassetid://96510194465420",
    shield = "rbxassetid://89965059528921",
    check = "rbxassetid://76078495178149",
    copy = "rbxassetid://125851897718493",
    discord = "rbxassetid://83278450537116",
    alert = "rbxassetid://140438367956051",
    lock = "rbxassetid://114355063515473",
    loading = "rbxassetid://116535712789945",
    close = "rbxassetid://6022668916",
    changelog = "rbxassetid://138133190015277",
    logo = "rbxassetid://95721401302279",
    user = "rbxassetid://77400125196692",
    clock = "rbxassetid://87505349362628",
    cart = "rbxassetid://114754518183872"
}

local CachedIcons = {}
local FolderName = "Patriot"
local IconsFolder = "Icons"
local DefaultLogoAsset = "rbxassetid://95721401302279"

local function isMobile()
    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
end

local function getScale()
    local viewport = Workspace.CurrentCamera.ViewportSize
    return math.clamp(math.min(viewport.X, viewport.Y) / 900, 0.65, 1.3)
end

local fileSystemSupported = type(writefile) == "function" and type(readfile) == "function"
    and type(isfile) == "function" and type(makefolder) == "function" and type(isfolder) == "function"

local function getFileName()
    return FolderName .. "/" .. Patriot.Storage.FileName .. Internal.StorageScope .. ".txt"
end

local function saveKey(key)
    if not fileSystemSupported or not Patriot.Storage.Remember then return false end
    return pcall(function() writefile(getFileName(), key) end)
end

local function loadKey()
    if not fileSystemSupported then return nil end
    local ok, content = pcall(function()
        if isfile(getFileName()) then return readfile(getFileName()) end
        return nil
    end)
    if ok and content and content ~= "" then return content end
    return nil
end

local function clearKey()
    if not fileSystemSupported then return false end
    return pcall(function() delfile(getFileName()) end)
end

local function ensureFolders()
    if not fileSystemSupported then return false end
    pcall(function()
        if not isfolder(FolderName) then makefolder(FolderName) end
        if not isfolder(FolderName .. "/" .. IconsFolder) then makefolder(FolderName .. "/" .. IconsFolder) end
    end)
    return true
end

local function getIconPath(iconName)
    return FolderName .. "/" .. IconsFolder .. "/" .. IconFiles[iconName]
end

local function isIconCached(iconName)
    if not fileSystemSupported then return false end
    local success, result = pcall(function() return isfile(getIconPath(iconName)) end)
    return success and result
end

local function downloadIcon(iconName)
    if not fileSystemSupported then
        CachedIcons[iconName] = FallbackIcons[iconName]
        return false
    end
    local path = getIconPath(iconName)
    if isIconCached(iconName) then
        local success = pcall(function() CachedIcons[iconName] = getcustomasset(path) end)
        if success then return true end
    end
    local success = pcall(function()
        local response = game:HttpGet(IconBaseURL .. IconFiles[iconName])
        if #response < 100 then error("Invalid") end
        writefile(path, response)
        CachedIcons[iconName] = getcustomasset(path)
    end)
    if not success then CachedIcons[iconName] = FallbackIcons[iconName] end
    return success
end

local function getIcon(iconName)
    return CachedIcons[iconName] or FallbackIcons[iconName]
end

local function getLogoIcon()
    if Patriot.Appearance.Icon == DefaultLogoAsset then return getIcon("logo") end
    return Patriot.Appearance.Icon
end

local function shouldDownloadLogo()
    return Patriot.Appearance.Icon == DefaultLogoAsset
end

local function getShopIcon()
    if Patriot.Shop.Icon == "" then return getLogoIcon() end
    return Patriot.Shop.Icon
end

local function isShopEnabled()
    return Patriot.Shop.Enabled
end

local function allIconsCached()
    if not fileSystemSupported then return false end
    local iconNames = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}
    if shouldDownloadLogo() then table.insert(iconNames, "logo") end
    for _, name in ipairs(iconNames) do
        if not isIconCached(name) then return false end
    end
    return true
end

local function loadAllIconsFromCache()
    ensureFolders()
    local iconNames = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}
    if shouldDownloadLogo() then table.insert(iconNames, "logo") end
    for _, name in ipairs(iconNames) do downloadIcon(name) end
    Internal.IconsLoaded = true
end

local function getExecutorName()
    local success, name = pcall(identifyexecutor)
    if success and name then return tostring(name) end
    return "Unknown"
end

local function getDeviceType()
    local touch = UserInputService.TouchEnabled
    local keyboard = UserInputService.KeyboardEnabled
    local gamepad = UserInputService.GamepadEnabled
    if gamepad and not keyboard and not touch then return "Console"
    elseif touch and not keyboard then return "Mobile"
    elseif keyboard and touch then return "PC & Touch"
    elseif keyboard then return "PC"
    else return "Unknown" end
end

local function getHWID()
    local hwid = nil
    pcall(function() if gethwid then hwid = gethwid() end end)
    if not hwid then pcall(function() if getgenv().HWID then hwid = getgenv().HWID end end) end
    if not hwid then pcall(function() if game.RobloxHWID then hwid = tostring(game.RobloxHWID) end end) end
    if not hwid then
        local player = cloneref(Players.LocalPlayer)
        hwid = HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 32)
        if player then hwid = tostring(player.UserId) .. hwid:sub(1, 20) end
    end
    return hwid or "N/A"
end

local function generateHiddenDots(availableWidth, charWidth)
    charWidth = charWidth or 5
    local count = math.floor(availableWidth / charWidth)
    count = math.max(count, 8)
    return string.rep("•", count)
end

local function formatTime12()
    local hour = tonumber(os.date("%H"))
    local min = os.date("%M")
    local sec = os.date("%S")
    local period = "AM"
    if hour >= 12 then period = "PM" end
    if hour > 12 then hour = hour - 12 end
    if hour == 0 then hour = 12 end
    return string.format("%d:%s:%s %s", hour, min, sec, period)
end

local function formatDate()
    return os.date("%b %d, %Y")
end

local function enableBlur()
    if not Patriot.Options.Blur then return end
    local existing = Lighting:FindFirstChild("PatriotKeySystemBlur")
    if existing then existing:Destroy() end
    Internal.BlurEffect = Instance.new("BlurEffect")
    Internal.BlurEffect.Name = "PatriotKeySystemBlur"
    Internal.BlurEffect.Size = 0
    Internal.BlurEffect.Parent = Lighting
    TweenService:Create(Internal.BlurEffect, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Size = 24}):Play()
end

local function disableBlur()
    local blur = Internal.BlurEffect
    Internal.BlurEffect = nil
    if blur and blur.Parent then
        TweenService:Create(blur, TweenInfo.new(0.3), {Size = 0}):Play()
        task.delay(0.3, function() if blur.Parent then blur:Destroy() end end)
    end
end

local CurrentBuildUI, CurrentRun

local function rebuildCurrentUI()
    local run = CurrentRun
    if not run or run.exiting or run.done then return end
    local build = CurrentBuildUI
    local old = run.gui
    run.gui = nil
    if old then old:Destroy() end
    disableBlur()
    task.defer(function()
        if build and not run.exiting and not run.done then build(run) end
    end)
end

local function emit(name, ...)
    local callback = Patriot.Callbacks[name]
    if callback == nil then return true end
    local ok = pcall(callback, ...)
    if not ok then
        warn("[Patriot] " .. name .. " callback failed")
        pcall(Patriot.Notify, Patriot, "Error", name .. " callback failed", 5, "error")
    end
    return ok
end

local function beginExit(run)
    if run.exiting or run.done then return false end
    run.exiting = true
    return true
end

local function finish(run, key)
    if run.done then return end
    run.key = key
    run.done = true
end

local function setupDragging(header, main)
    if not Patriot.Options.Draggable then return end
    local dragging, dragStart, startPos, dragInput
    header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = main.Position
            dragInput = input
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    if dragInput == input then dragging = false dragInput = nil end
                end
            end)
        end
    end)
    local inputConnection = UserInputService.InputChanged:Connect(function(input)
        if not dragging or not dragInput then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragStart
            main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        elseif input.UserInputType == Enum.UserInputType.Touch then
            if input == dragInput then
                local delta = input.Position - dragStart
                main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)
    header.Destroying:Connect(function() inputConnection:Disconnect() end)
end

local function validateKey(key)
    if not Internal.ValidateFunction or type(key) ~= "string" or key == "" then return false end
    local success, result = pcall(Internal.ValidateFunction, key)
    return success and (result == true or (type(result) == "table" and result.valid == true))
end

local function CreateDoorOverlay(parentFrame, width, height)
    local overlay = Instance.new("Frame")
    overlay.Name = "DoorOverlay"
    overlay.Size = UDim2.new(1, 0, 1, 0)
    overlay.BackgroundTransparency = 1
    overlay.ClipsDescendants = true
    overlay.ZIndex = 50
    overlay.Parent = parentFrame

    local leftDoor = Instance.new("Frame")
    leftDoor.Name = "LeftDoor"
    leftDoor.Size = UDim2.new(0.5, 0, 1, 0)
    leftDoor.Position = UDim2.new(0, 0, 0, 0)
    leftDoor.BackgroundColor3 = Patriot.Theme.Header
    leftDoor.BorderSizePixel = 0
    leftDoor.ZIndex = 51
    leftDoor.Parent = overlay

    local rightDoor = Instance.new("Frame")
    rightDoor.Name = "RightDoor"
    rightDoor.Size = UDim2.new(0.5, 0, 1, 0)
    rightDoor.Position = UDim2.new(0.5, 0, 0, 0)
    rightDoor.BackgroundColor3 = Patriot.Theme.Header
    rightDoor.BorderSizePixel = 0
    rightDoor.ZIndex = 51
    rightDoor.Parent = overlay

    local logoSize = math.min(width, height) * 0.28
    local logoImage = Instance.new("ImageLabel")
    logoImage.Name = "DoorLogo"
    logoImage.Size = UDim2.new(0, logoSize, 0, logoSize)
    logoImage.Position = UDim2.new(0.5, 0, 0.5, 0)
    logoImage.AnchorPoint = Vector2.new(0.5, 0.5)
    logoImage.BackgroundTransparency = 1
    logoImage.Image = getLogoIcon()
    logoImage.ImageColor3 = Patriot.Theme.Text
    logoImage.ScaleType = Enum.ScaleType.Fit
    logoImage.ZIndex = 54
    logoImage.Parent = overlay

    local halfWidth = math.ceil(width / 2)

    local function openDoors(callback)
        TweenService:Create(logoImage, TweenInfo.new(0.2, Enum.EasingStyle.Quart), {ImageTransparency = 1}):Play()
        task.wait(0.25)
        TweenService:Create(leftDoor, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(0, -halfWidth, 0, 0)}):Play()
        TweenService:Create(rightDoor, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(1, 0, 0, 0)}):Play()
        task.wait(0.45)
        overlay.Visible = false
        if callback then callback() end
    end

    local function closeDoors(callback)
        overlay.Visible = true
        leftDoor.Position = UDim2.new(0, -halfWidth, 0, 0)
        rightDoor.Position = UDim2.new(1, 0, 0, 0)
        logoImage.ImageTransparency = 1
        TweenService:Create(leftDoor, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)}):Play()
        TweenService:Create(rightDoor, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0, 0)}):Play()
        task.wait(0.38)
        TweenService:Create(logoImage, TweenInfo.new(0.25, Enum.EasingStyle.Quart), {ImageTransparency = 0}):Play()
        task.wait(0.3)
        if callback then callback() end
    end

    return {overlay = overlay, open = openDoors, close = closeDoors}
end

local function ShowLoadingScreen()
    local oldGui = hui:FindFirstChild("PatriotLoadingScreen")
    if oldGui then oldGui:Destroy() end
    local oldBlur = Lighting:FindFirstChild("PatriotLoadingBlur")
    if oldBlur then oldBlur:Destroy() end

    local blurEffect = Instance.new("BlurEffect")
    blurEffect.Name = "PatriotLoadingBlur"
    blurEffect.Size = 0
    blurEffect.Parent = Lighting

    local gui = Instance.new("ScreenGui")
    gui.Name = "PatriotLoadingScreen"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = hui

    local mobile = isMobile()

    local loadingScreen = Instance.new("Frame")
    loadingScreen.Size = UDim2.new(1, 0, 1, 0)
    loadingScreen.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    loadingScreen.BackgroundTransparency = 1
    loadingScreen.BorderSizePixel = 0
    loadingScreen.Parent = gui

    local linesContainer = Instance.new("Frame")
    linesContainer.Size = UDim2.new(1, 0, 1, 0)
    linesContainer.BackgroundTransparency = 1
    linesContainer.Parent = loadingScreen

    local longLines = {}
    local linePositions = {0.15, 0.35, 0.65, 0.85}
    for i = 1, 4 do
        local line = Instance.new("Frame")
        line.Size = UDim2.new(0.3, 0, 0, mobile and 2 or 3)
        line.Position = UDim2.new(1.3, 0, linePositions[i], 0)
        line.BackgroundColor3 = Patriot.Theme.Text
        line.BackgroundTransparency = 1
        line.BorderSizePixel = 0
        line.Parent = linesContainer
        Instance.new("UICorner", line).CornerRadius = UDim.new(1, 0)
        longLines[i] = line
    end

    local shipSize = mobile and 18 or 28
    local shipContainer = Instance.new("Frame")
    shipContainer.Size = UDim2.new(0, mobile and 100 or 150, 0, mobile and 30 or 50)
    shipContainer.Position = UDim2.new(0.5, 0, 0.35, 0)
    shipContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    shipContainer.BackgroundTransparency = 1
    shipContainer.Parent = loadingScreen

    local shipBody = Instance.new("Frame")
    shipBody.Size = UDim2.new(0, shipSize, 0, shipSize)
    shipBody.Position = UDim2.new(0.5, 10, 0.5, 0)
    shipBody.AnchorPoint = Vector2.new(0.5, 0.5)
    shipBody.BackgroundColor3 = Patriot.Theme.Text
    shipBody.BackgroundTransparency = 1
    shipBody.BorderSizePixel = 0
    shipBody.Parent = shipContainer
    Instance.new("UICorner", shipBody).CornerRadius = UDim.new(1, 0)

    local pointSize = mobile and 10 or 16
    local shipPoint = Instance.new("Frame")
    shipPoint.Size = UDim2.new(0, pointSize, 0, pointSize)
    shipPoint.Position = UDim2.new(1, 2, 0.5, 0)
    shipPoint.AnchorPoint = Vector2.new(0, 0.5)
    shipPoint.BackgroundColor3 = Patriot.Theme.Text
    shipPoint.BackgroundTransparency = 1
    shipPoint.BorderSizePixel = 0
    shipPoint.Rotation = 45
    shipPoint.Parent = shipBody
    Instance.new("UICorner", shipPoint).CornerRadius = UDim.new(0, 3)

    local trails = {}
    local trailConfigs = {
        {y = 0.20, width = mobile and 45 or 70},
        {y = 0.38, width = mobile and 60 or 95},
        {y = 0.62, width = mobile and 55 or 85},
        {y = 0.80, width = mobile and 40 or 65}
    }
    for i, config in ipairs(trailConfigs) do
        local trail = Instance.new("Frame")
        trail.Size = UDim2.new(0, config.width, 0, mobile and 2 or 3)
        trail.Position = UDim2.new(0.5, -15, config.y, 0)
        trail.AnchorPoint = Vector2.new(1, 0.5)
        trail.BackgroundColor3 = Patriot.Theme.Text
        trail.BackgroundTransparency = 1
        trail.BorderSizePixel = 0
        trail.Parent = shipContainer
        local gradient = Instance.new("UIGradient", trail)
        gradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, 0.5), NumberSequenceKeypoint.new(1, 0)})
        Instance.new("UICorner", trail).CornerRadius = UDim.new(1, 0)
        trails[i] = {frame = trail, config = config}
    end

    local phasesContainer = Instance.new("Frame")
    phasesContainer.Size = UDim2.new(0, mobile and 200 or 280, 0, mobile and 150 or 180)
    phasesContainer.Position = UDim2.new(0.5, 0, 0.62, 0)
    phasesContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    phasesContainer.BackgroundTransparency = 1
    phasesContainer.Parent = loadingScreen

    local phasesLayout = Instance.new("UIListLayout", phasesContainer)
    phasesLayout.Padding = UDim.new(0, mobile and 8 or 12)
    phasesLayout.SortOrder = Enum.SortOrder.LayoutOrder
    phasesLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    phasesLayout.VerticalAlignment = Enum.VerticalAlignment.Center

    local phases = {}
    local phaseNames = {T("phase1"), T("phase2"), T("phase3"), T("phase4"), T("phase5")}
    local phaseTextSize = mobile and 14 or 18

    for i, name in ipairs(phaseNames) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, 0, 0, mobile and 22 or 28)
        row.BackgroundTransparency = 1
        row.LayoutOrder = i
        row.Parent = phasesContainer

        local indicator = Instance.new("TextLabel")
        indicator.Size = UDim2.new(0, mobile and 22 or 28, 0, mobile and 22 or 28)
        indicator.BackgroundTransparency = 1
        indicator.Text = "○"
        indicator.TextColor3 = Patriot.Theme.Pending
        indicator.TextSize = phaseTextSize
        indicator.Font = Enum.Font.ArimoBold
        indicator.TextTransparency = 1
        indicator.Parent = row

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, mobile and -28 or -35, 1, 0)
        label.Position = UDim2.new(0, mobile and 28 or 35, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = name
        label.TextColor3 = Patriot.Theme.Pending
        label.TextSize = phaseTextSize
        label.Font = Enum.Font.ArimoBold
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextTransparency = 1
        label.Parent = row

        phases[i] = {indicator = indicator, label = label}
    end

    local animationRunning = true
    local currentPhase = 0
    local pulseThread = nil

    local function animateLongLines()
        local speeds = {0.8, 1.0, 0.7, 0.9}
        while animationRunning do
            for i, line in ipairs(longLines) do
                task.spawn(function()
                    line.Position = UDim2.new(1.3, 0, linePositions[i], 0)
                    line.BackgroundTransparency = 0.5
                    TweenService:Create(line, TweenInfo.new(speeds[i], Enum.EasingStyle.Linear), {Position = UDim2.new(-0.4, 0, linePositions[i], 0), BackgroundTransparency = 0.9}):Play()
                end)
            end
            task.wait(0.5)
        end
    end

    local function animateTrails()
        while animationRunning do
            for _, trail in ipairs(trails) do
                local newWidth = trail.config.width + math.random(-12, 12)
                TweenService:Create(trail.frame, TweenInfo.new(0.12, Enum.EasingStyle.Quad), {Size = UDim2.new(0, newWidth, 0, mobile and 2 or 3), BackgroundTransparency = 0.1 + math.random() * 0.3}):Play()
            end
            task.wait(0.1)
        end
    end

    local function animateShipShake()
        while animationRunning do
            local shakeAmount = mobile and 2 or 3
            TweenService:Create(shipContainer, TweenInfo.new(0.04, Enum.EasingStyle.Linear), {Position = UDim2.new(0.5, math.random(-shakeAmount, shakeAmount), 0.35, math.random(-1, 1))}):Play()
            task.wait(0.04)
        end
    end

    local function setPhase(num)
        if pulseThread then task.cancel(pulseThread) pulseThread = nil end
        for i = 1, 5 do
            local p = phases[i]
            if i < num then
                p.indicator.Text = "●"
                TweenService:Create(p.indicator, TweenInfo.new(0.2), {TextColor3 = Patriot.Theme.Success, TextTransparency = 0}):Play()
                TweenService:Create(p.label, TweenInfo.new(0.2), {TextColor3 = Patriot.Theme.Success}):Play()
            elseif i == num then
                p.indicator.Text = "●"
                p.indicator.TextTransparency = 0
                TweenService:Create(p.indicator, TweenInfo.new(0.2), {TextColor3 = Patriot.Theme.Accent}):Play()
                TweenService:Create(p.label, TweenInfo.new(0.2), {TextColor3 = Patriot.Theme.Text}):Play()
                currentPhase = num
                pulseThread = task.spawn(function()
                    while currentPhase == num do
                        TweenService:Create(p.indicator, TweenInfo.new(0.4), {TextTransparency = 0.5}):Play()
                        task.wait(0.4)
                        if currentPhase ~= num then break end
                        TweenService:Create(p.indicator, TweenInfo.new(0.4), {TextTransparency = 0}):Play()
                        task.wait(0.4)
                    end
                end)
            else
                p.indicator.Text = "○"
                p.indicator.TextColor3 = Patriot.Theme.Pending
                p.label.TextColor3 = Patriot.Theme.Pending
            end
        end
    end

    do
        TweenService:Create(blurEffect, TweenInfo.new(0.6), {Size = 24}):Play()
        TweenService:Create(loadingScreen, TweenInfo.new(0.5), {BackgroundTransparency = 0.25}):Play()
        task.wait(0.3)
        TweenService:Create(shipBody, TweenInfo.new(0.4, Enum.EasingStyle.Back), {BackgroundTransparency = 0}):Play()
        TweenService:Create(shipPoint, TweenInfo.new(0.4, Enum.EasingStyle.Back), {BackgroundTransparency = 0}):Play()
        task.spawn(animateLongLines)
        task.spawn(animateTrails)
        task.spawn(animateShipShake)
        task.wait(0.2)
        for i = 1, 5 do
            task.delay((i-1)*0.08, function()
                TweenService:Create(phases[i].indicator, TweenInfo.new(0.25), {TextTransparency = 0}):Play()
                TweenService:Create(phases[i].label, TweenInfo.new(0.25), {TextTransparency = 0}):Play()
            end)
        end
        task.wait(0.5)
        setPhase(1)
        task.wait(0.3)
        setPhase(2) ensureFolders() task.wait(0.25)
        setPhase(3)
        local iconNames = {"key", "shield", "check", "copy", "discord", "alert", "lock", "loading", "close", "changelog", "user", "clock", "cart"}
        if shouldDownloadLogo() then table.insert(iconNames, "logo") end
        for _, name in ipairs(iconNames) do downloadIcon(name) task.wait(0.06) end
        Internal.IconsLoaded = true
        setPhase(4) task.wait(0.25)
        setPhase(5) task.wait(0.5)
        animationRunning = false
        if pulseThread then task.cancel(pulseThread) end
        TweenService:Create(loadingScreen, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
        TweenService:Create(shipBody, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        TweenService:Create(shipPoint, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        for _, trail in pairs(trails) do TweenService:Create(trail.frame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play() end
        for _, line in pairs(longLines) do TweenService:Create(line, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play() end
        for i = 1, 5 do
            TweenService:Create(phases[i].indicator, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
            TweenService:Create(phases[i].label, TweenInfo.new(0.25), {TextTransparency = 1}):Play()
        end
        TweenService:Create(blurEffect, TweenInfo.new(0.3), {Size = 0}):Play()
        task.wait(0.5)
        gui:Destroy()
        blurEffect:Destroy()
    end
end

local function EnsureIconsReady()
    if allIconsCached() then
        loadAllIconsFromCache()
    else
        ShowLoadingScreen()
    end
end

function Patriot:Notify(title, message, duration, iconType)
    duration = duration or 5
    iconType = iconType or "info"
    local scale = getScale()
    local width = math.clamp(320 * scale, 260, 380)
    local height = math.clamp(80 * scale, 75, 105)

    local notifGui = Instance.new("ScreenGui")
    notifGui.ResetOnSpawn = false
    notifGui.DisplayOrder = 999999
    notifGui.Parent = hui

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, width, 0, height)
    frame.Position = UDim2.new(1, width + 20, 1, -15)
    frame.AnchorPoint = Vector2.new(1, 1)
    frame.BackgroundColor3 = Patriot.Theme.Header
    frame.BorderSizePixel = 0
    frame.Parent = notifGui
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 4)

    local stroke = Instance.new("UIStroke", frame)
    stroke.Color = Patriot.Theme.Accent
    stroke.Thickness = 1
    stroke.Transparency = 0.7

    local progressBg = Instance.new("Frame")
    progressBg.Size = UDim2.new(1, 0, 0, 2)
    progressBg.Position = UDim2.new(0, 0, 1, -2)
    progressBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    progressBg.BorderSizePixel = 0
    progressBg.Parent = frame

    local progressBar = Instance.new("Frame")
    progressBar.Size = UDim2.new(1, 0, 1, 0)
    progressBar.BackgroundColor3 = Patriot.Theme.Accent
    progressBar.BorderSizePixel = 0
    progressBar.Parent = progressBg

    local iconSize = height - 35
    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, iconSize, 0, iconSize)
    icon.Position = UDim2.new(0, 14, 0.5, -2)
    icon.AnchorPoint = Vector2.new(0, 0.5)
    icon.BackgroundTransparency = 1
    icon.ScaleType = Enum.ScaleType.Fit
    icon.Parent = frame

    local iconMap = {
        success = {"check", Patriot.Theme.Success}, error = {"alert", Patriot.Theme.Error},
        warning = {"alert", Patriot.Theme.Warning}, shield = {"shield", Patriot.Theme.Accent},
        info = {"shield", Patriot.Theme.Accent}, key = {"key", Patriot.Theme.Accent},
        copy = {"copy", Patriot.Theme.Success}, discord = {"discord", Patriot.Theme.Discord},
        close = {"close", Patriot.Theme.Error}
    }

    if iconMap[iconType] then
        icon.Image = getIcon(iconMap[iconType][1])
        icon.ImageColor3 = iconMap[iconType][2]
    else
        icon.Image = getLogoIcon()
        icon.ImageColor3 = Patriot.Theme.Text
    end

    local textX = 14 + iconSize + 14
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -(textX + 14), 0, 24)
    titleLabel.Position = UDim2.new(0, textX, 0, 12)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.ArimoBold
    titleLabel.TextSize = math.clamp(15 * scale, 13, 18)
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextColor3 = Patriot.Theme.Text
    titleLabel.Text = title
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.Parent = frame

    local messageLabel = Instance.new("TextLabel")
    messageLabel.Size = UDim2.new(1, -(textX + 14), 0, 22)
    messageLabel.Position = UDim2.new(0, textX, 0, 38)
    messageLabel.BackgroundTransparency = 1
    messageLabel.Font = Enum.Font.ArimoBold
    messageLabel.TextSize = math.clamp(13 * scale, 11, 15)
    messageLabel.TextXAlignment = Enum.TextXAlignment.Left
    messageLabel.TextColor3 = Patriot.Theme.TextDim
    messageLabel.Text = message
    messageLabel.TextTruncate = Enum.TextTruncate.AtEnd
    messageLabel.Parent = frame

    local id = tick() .. HttpService:GenerateGUID(false)
    table.insert(Internal.NotificationList, {id = id, frame = frame, gui = notifGui, height = height})

    local function restack()
        local yOffset = 0
        for i = #Internal.NotificationList, 1, -1 do
            local n = Internal.NotificationList[i]
            if n and n.frame and n.frame.Parent then
                TweenService:Create(n.frame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(1, -15, 1, -15 - yOffset)}):Play()
                yOffset = yOffset + n.height + 12
            end
        end
    end

    TweenService:Create(frame, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(1, -15, 1, -15)}):Play()
    task.wait(0.1)
    restack()

    local function dismiss()
        for i, n in ipairs(Internal.NotificationList) do
            if n.id == id then table.remove(Internal.NotificationList, i) break end
        end
        TweenService:Create(frame, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position = UDim2.new(1, width + 20, frame.Position.Y.Scale, frame.Position.Y.Offset)}):Play()
        task.wait(0.3)
        notifGui:Destroy()
        restack()
    end

    TweenService:Create(progressBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 1, 0)}):Play()
    task.delay(duration, dismiss)

    local clickBtn = Instance.new("TextButton")
    clickBtn.Size = UDim2.new(1, 0, 1, 0)
    clickBtn.BackgroundTransparency = 1
    clickBtn.Text = ""
    clickBtn.Parent = frame
    clickBtn.MouseButton1Click:Connect(dismiss)
end

local function CreateChangelogPanel(parent, windowWidth, panelHeight, panelWidth, mainFrame, gap)
    panelWidth = panelWidth or 220
    local isOpen = false

    local panel = Instance.new("Frame")
    panel.Name = "ChangelogPanel"
    panel.Size = UDim2.new(0, 0, 0, panelHeight)
    panel.Position = UDim2.new(1, gap, 0, 0)
    panel.BackgroundColor3 = Patriot.Theme.Background
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Parent = mainFrame
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 4)

    local panelStroke = Instance.new("UIStroke", panel)
    panelStroke.Color = Patriot.Theme.Accent
    panelStroke.Thickness = 2
    panelStroke.Transparency = 1

    local panelHeader = Instance.new("Frame")
    panelHeader.Size = UDim2.new(1, 0, 0, 50)
    panelHeader.BackgroundColor3 = Patriot.Theme.Header
    panelHeader.BorderSizePixel = 0
    panelHeader.Parent = panel
    Instance.new("UICorner", panelHeader).CornerRadius = UDim.new(0, 4)

    local panelHeaderFix = Instance.new("Frame")
    panelHeaderFix.Size = UDim2.new(1, 0, 0, 8)
    panelHeaderFix.Position = UDim2.new(0, 0, 1, -8)
    panelHeaderFix.BackgroundColor3 = Patriot.Theme.Header
    panelHeaderFix.BorderSizePixel = 0
    panelHeaderFix.Parent = panelHeader

    local panelHeaderLine = Instance.new("Frame")
    panelHeaderLine.Size = UDim2.new(1, 0, 0, 1)
    panelHeaderLine.Position = UDim2.new(0, 0, 1, 0)
    panelHeaderLine.BackgroundColor3 = Patriot.Theme.Accent
    panelHeaderLine.BackgroundTransparency = 0.6
    panelHeaderLine.BorderSizePixel = 0
    panelHeaderLine.Parent = panelHeader

    local panelHeaderIcon = Instance.new("ImageLabel")
    panelHeaderIcon.Size = UDim2.new(0, 16, 0, 16)
    panelHeaderIcon.Position = UDim2.new(0, 12, 0.5, 0)
    panelHeaderIcon.AnchorPoint = Vector2.new(0, 0.5)
    panelHeaderIcon.BackgroundTransparency = 1
    panelHeaderIcon.Image = getIcon("changelog")
    panelHeaderIcon.ImageColor3 = Patriot.Theme.Accent
    panelHeaderIcon.ScaleType = Enum.ScaleType.Fit
    panelHeaderIcon.Parent = panelHeader

    local panelTitle = Instance.new("TextLabel")
    panelTitle.Size = UDim2.new(1, -65, 1, 0)
    panelTitle.Position = UDim2.new(0, 34, 0, 0)
    panelTitle.BackgroundTransparency = 1
    panelTitle.Text = T("changelog")
    panelTitle.TextColor3 = Patriot.Theme.Text
    panelTitle.TextSize = 16
    panelTitle.Font = Enum.Font.ArimoBold
    panelTitle.TextXAlignment = Enum.TextXAlignment.Left
    panelTitle.Parent = panelHeader

    local panelClose = Instance.new("ImageButton")
    panelClose.Size = UDim2.new(0, 20, 0, 20)
    panelClose.Position = UDim2.new(1, -14, 0.5, 0)
    panelClose.AnchorPoint = Vector2.new(1, 0.5)
    panelClose.BackgroundTransparency = 1
    panelClose.Image = getIcon("close")
    panelClose.ImageColor3 = Patriot.Theme.TextDim
    panelClose.ScaleType = Enum.ScaleType.Fit
    panelClose.Parent = panelHeader
    panelClose.MouseEnter:Connect(function() TweenService:Create(panelClose, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Error}):Play() end)
    panelClose.MouseLeave:Connect(function() TweenService:Create(panelClose, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local scrollFrame = Instance.new("ScrollingFrame")
    scrollFrame.Size = UDim2.new(1, 0, 1, -55)
    scrollFrame.Position = UDim2.new(0, 0, 0, 55)
    scrollFrame.BackgroundTransparency = 1
    scrollFrame.BorderSizePixel = 0
    scrollFrame.ScrollBarThickness = 4
    scrollFrame.ScrollBarImageColor3 = Patriot.Theme.Accent
    scrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scrollFrame.Parent = panel

    local scrollPadding = Instance.new("UIPadding", scrollFrame)
    scrollPadding.PaddingLeft = UDim.new(0, 10)
    scrollPadding.PaddingRight = UDim.new(0, 10)
    scrollPadding.PaddingTop = UDim.new(0, 5)
    scrollPadding.PaddingBottom = UDim.new(0, 5)

    local contentLayout = Instance.new("UIListLayout", scrollFrame)
    contentLayout.Padding = UDim.new(0, 10)
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder

    for i, update in ipairs(Patriot.Changelog) do
        local entry = Instance.new("Frame")
        entry.Size = UDim2.new(1, 0, 0, 0)
        entry.AutomaticSize = Enum.AutomaticSize.Y
        entry.BackgroundTransparency = 1
        entry.LayoutOrder = i * 2
        entry.Parent = scrollFrame

        local entryLayout = Instance.new("UIListLayout", entry)
        entryLayout.Padding = UDim.new(0, 5)

        local versionLabel = Instance.new("TextLabel")
        versionLabel.Size = UDim2.new(1, 0, 0, 22)
        versionLabel.BackgroundTransparency = 1
        versionLabel.Text = update.Version .. "  •  " .. update.Date
        versionLabel.TextColor3 = Patriot.Theme.Accent
        versionLabel.TextSize = 14
        versionLabel.Font = Enum.Font.ArimoBold
        versionLabel.TextXAlignment = Enum.TextXAlignment.Left
        versionLabel.LayoutOrder = 1
        versionLabel.Parent = entry

        for j, change in ipairs(update.Changes) do
            local changeLabel = Instance.new("TextLabel")
            changeLabel.Size = UDim2.new(1, 0, 0, 0)
            changeLabel.AutomaticSize = Enum.AutomaticSize.Y
            changeLabel.BackgroundTransparency = 1
            changeLabel.Text = "  •  " .. change
            changeLabel.TextColor3 = Patriot.Theme.TextDim
            changeLabel.TextSize = 12
            changeLabel.Font = Enum.Font.ArimoBold
            changeLabel.TextXAlignment = Enum.TextXAlignment.Left
            changeLabel.TextWrapped = true
            changeLabel.LayoutOrder = j + 1
            changeLabel.Parent = entry
        end

        if i < #Patriot.Changelog then
            local divWrapper = Instance.new("Frame")
            divWrapper.Size = UDim2.new(1, 0, 0, 2)
            divWrapper.BackgroundTransparency = 1
            divWrapper.LayoutOrder = i * 2 + 1
            divWrapper.Parent = scrollFrame

            local div = Instance.new("Frame")
            div.Size = UDim2.new(1, 0, 0, 2)
            div.BackgroundColor3 = Patriot.Theme.Divider
            div.BorderSizePixel = 0
            div.Parent = divWrapper
        end
    end

    local function toggle(changelogIcon, container, currentContainerWidth)
        isOpen = not isOpen
        if isOpen then
            TweenService:Create(panelStroke, TweenInfo.new(0.2), {Transparency = 0.4}):Play()
            TweenService:Create(panel, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, panelWidth, 0, panelHeight)}):Play()
            TweenService:Create(container, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, currentContainerWidth + gap + panelWidth, 0, panelHeight)}):Play()
            if changelogIcon then TweenService:Create(changelogIcon, TweenInfo.new(0.3), {Rotation = 180}):Play() end
        else
            TweenService:Create(panelStroke, TweenInfo.new(0.2), {Transparency = 1}):Play()
            TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, panelHeight)}):Play()
            TweenService:Create(container, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, currentContainerWidth, 0, panelHeight)}):Play()
            if changelogIcon then TweenService:Create(changelogIcon, TweenInfo.new(0.3), {Rotation = 0}):Play() end
        end
    end

    panelClose.MouseButton1Click:Connect(function() if isOpen then toggle(nil, parent, windowWidth) end end)
    return panel, toggle, function() return isOpen end, panelWidth
end

local function CreateUserInfoPanel(parent, windowWidth, panelHeight, panelWidth, mainFrame, gap, startOpen)
    panelWidth = panelWidth or 180
    local isOpen = startOpen or false
    local isCompact = panelHeight < 300
    local avatarSize = isCompact and 42 or 55
    local fieldHeight = isCompact and 24 or 28
    local titleSize = isCompact and 8 or 9
    local valueSize = isCompact and 10 or 11
    local welcomeSize = isCompact and 11 or 12
    local spacing = isCompact and 3 or 5

    local panel = Instance.new("Frame")
    panel.Name = "UserInfoPanel"
    panel.Size = UDim2.new(0, isOpen and panelWidth or 0, 0, panelHeight)
    panel.Position = UDim2.new(0, -(gap), 0, 0)
    panel.AnchorPoint = Vector2.new(1, 0)
    panel.BackgroundColor3 = Patriot.Theme.Background
    panel.BorderSizePixel = 0
    panel.ClipsDescendants = true
    panel.Parent = mainFrame
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 4)

    local panelStroke = Instance.new("UIStroke", panel)
    panelStroke.Color = Patriot.Theme.Accent
    panelStroke.Thickness = 2
    panelStroke.Transparency = isOpen and 0.4 or 1

    local panelHeader = Instance.new("Frame")
    panelHeader.Size = UDim2.new(1, 0, 0, 50)
    panelHeader.BackgroundColor3 = Patriot.Theme.Header
    panelHeader.BorderSizePixel = 0
    panelHeader.Parent = panel
    Instance.new("UICorner", panelHeader).CornerRadius = UDim.new(0, 4)

    local panelHeaderFix = Instance.new("Frame")
    panelHeaderFix.Size = UDim2.new(1, 0, 0, 8)
    panelHeaderFix.Position = UDim2.new(0, 0, 1, -8)
    panelHeaderFix.BackgroundColor3 = Patriot.Theme.Header
    panelHeaderFix.BorderSizePixel = 0
    panelHeaderFix.Parent = panelHeader

    local panelHeaderLine = Instance.new("Frame")
    panelHeaderLine.Size = UDim2.new(1, 0, 0, 1)
    panelHeaderLine.Position = UDim2.new(0, 0, 1, 0)
    panelHeaderLine.BackgroundColor3 = Patriot.Theme.Accent
    panelHeaderLine.BackgroundTransparency = 0.6
    panelHeaderLine.BorderSizePixel = 0
    panelHeaderLine.Parent = panelHeader

    local panelHeaderIcon = Instance.new("ImageLabel")
    panelHeaderIcon.Size = UDim2.new(0, 16, 0, 16)
    panelHeaderIcon.Position = UDim2.new(0, 12, 0.5, 0)
    panelHeaderIcon.AnchorPoint = Vector2.new(0, 0.5)
    panelHeaderIcon.BackgroundTransparency = 1
    panelHeaderIcon.Image = getIcon("user")
    panelHeaderIcon.ImageColor3 = Patriot.Theme.Accent
    panelHeaderIcon.ScaleType = Enum.ScaleType.Fit
    panelHeaderIcon.Parent = panelHeader

    local panelTitle = Instance.new("TextLabel")
    panelTitle.Size = UDim2.new(1, -65, 1, 0)
    panelTitle.Position = UDim2.new(0, 34, 0, 0)
    panelTitle.BackgroundTransparency = 1
    panelTitle.Text = T("userInfo")
    panelTitle.TextColor3 = Patriot.Theme.Text
    panelTitle.TextSize = 16
    panelTitle.Font = Enum.Font.ArimoBold
    panelTitle.TextXAlignment = Enum.TextXAlignment.Left
    panelTitle.Parent = panelHeader

    local panelClose = Instance.new("ImageButton")
    panelClose.Size = UDim2.new(0, 20, 0, 20)
    panelClose.Position = UDim2.new(1, -14, 0.5, 0)
    panelClose.AnchorPoint = Vector2.new(1, 0.5)
    panelClose.BackgroundTransparency = 1
    panelClose.Image = getIcon("close")
    panelClose.ImageColor3 = Patriot.Theme.TextDim
    panelClose.ScaleType = Enum.ScaleType.Fit
    panelClose.Parent = panelHeader
    panelClose.MouseEnter:Connect(function() TweenService:Create(panelClose, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Error}):Play() end)
    panelClose.MouseLeave:Connect(function() TweenService:Create(panelClose, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, 0, 1, -55)
    contentFrame.Position = UDim2.new(0, 0, 0, 55)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = panel

    local contentPadding = Instance.new("UIPadding", contentFrame)
    contentPadding.PaddingLeft = UDim.new(0, 8)
    contentPadding.PaddingRight = UDim.new(0, 8)

    local contentLayout = Instance.new("UIListLayout", contentFrame)
    contentLayout.Padding = UDim.new(0, spacing)
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    contentLayout.VerticalAlignment = Enum.VerticalAlignment.Center

    local player = cloneref(Players.LocalPlayer)

    local avatarWrapper = Instance.new("Frame")
    avatarWrapper.Size = UDim2.new(0, avatarSize + 6, 0, avatarSize + 6)
    avatarWrapper.BackgroundTransparency = 1
    avatarWrapper.LayoutOrder = 1
    avatarWrapper.Parent = contentFrame

    local avatarGlow = Instance.new("Frame")
    avatarGlow.Size = UDim2.new(1, 0, 1, 0)
    avatarGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
    avatarGlow.AnchorPoint = Vector2.new(0.5, 0.5)
    avatarGlow.BackgroundColor3 = Patriot.Theme.Accent
    avatarGlow.BackgroundTransparency = 0.5
    avatarGlow.BorderSizePixel = 0
    avatarGlow.Parent = avatarWrapper
    Instance.new("UICorner", avatarGlow).CornerRadius = UDim.new(0, 4)

    local avatarGlowStroke = Instance.new("UIStroke", avatarGlow)
    avatarGlowStroke.Color = Patriot.Theme.Accent
    avatarGlowStroke.Thickness = 1.5
    avatarGlowStroke.Transparency = 0.3

    local avatarContainer = Instance.new("Frame")
    avatarContainer.Size = UDim2.new(0, avatarSize, 0, avatarSize)
    avatarContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
    avatarContainer.AnchorPoint = Vector2.new(0.5, 0.5)
    avatarContainer.BackgroundColor3 = Patriot.Theme.Input
    avatarContainer.BorderSizePixel = 0
    avatarContainer.ClipsDescendants = true
    avatarContainer.Parent = avatarWrapper
    Instance.new("UICorner", avatarContainer).CornerRadius = UDim.new(0, 4)

    local avatarImage = Instance.new("ImageLabel")
    avatarImage.Size = UDim2.new(1, 0, 1, 0)
    avatarImage.Position = UDim2.new(0.5, 0, 0.5, 0)
    avatarImage.AnchorPoint = Vector2.new(0.5, 0.5)
    avatarImage.BackgroundTransparency = 1
    avatarImage.ScaleType = Enum.ScaleType.Crop
    avatarImage.Parent = avatarContainer
    pcall(function()
        local content = Players:GetUserThumbnailAsync(player and player.UserId or 0, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
        avatarImage.Image = content
    end)

    local welcomeLabel = Instance.new("TextLabel")
    welcomeLabel.Size = UDim2.new(1, 0, 0, isCompact and 14 or 18)
    welcomeLabel.BackgroundTransparency = 1
    welcomeLabel.Text = T("welcome") .. (player and player.DisplayName or "User")
    welcomeLabel.TextColor3 = Patriot.Theme.Text
    welcomeLabel.TextSize = welcomeSize
    welcomeLabel.Font = Enum.Font.ArimoBold
    welcomeLabel.TextTruncate = Enum.TextTruncate.AtEnd
    welcomeLabel.LayoutOrder = 2
    welcomeLabel.Parent = contentFrame

    local divider1 = Instance.new("Frame")
    divider1.Size = UDim2.new(1, 16, 0, 2)
    divider1.Position = UDim2.new(0.5, 0, 0, 0)
    divider1.AnchorPoint = Vector2.new(0.5, 0)
    divider1.BackgroundColor3 = Patriot.Theme.Divider
    divider1.BorderSizePixel = 0
    divider1.LayoutOrder = 3
    divider1.Parent = contentFrame

    local executorContainer = Instance.new("Frame")
    executorContainer.Size = UDim2.new(1, 0, 0, fieldHeight)
    executorContainer.BackgroundTransparency = 1
    executorContainer.LayoutOrder = 4
    executorContainer.Parent = contentFrame

    local executorTitle = Instance.new("TextLabel")
    executorTitle.Size = UDim2.new(1, 0, 0, 11)
    executorTitle.BackgroundTransparency = 1
    executorTitle.Text = T("executor")
    executorTitle.TextColor3 = Patriot.Theme.TextDim
    executorTitle.TextSize = titleSize
    executorTitle.Font = Enum.Font.ArimoBold
    executorTitle.TextXAlignment = Enum.TextXAlignment.Left
    executorTitle.Parent = executorContainer

    local executorValue = Instance.new("TextLabel")
    executorValue.Size = UDim2.new(1, 0, 0, 14)
    executorValue.Position = UDim2.new(0, 0, 0, 11)
    executorValue.BackgroundTransparency = 1
    executorValue.Text = getExecutorName()
    executorValue.TextColor3 = Patriot.Theme.Accent
    executorValue.TextSize = valueSize
    executorValue.Font = Enum.Font.ArimoBold
    executorValue.TextXAlignment = Enum.TextXAlignment.Left
    executorValue.TextTruncate = Enum.TextTruncate.AtEnd
    executorValue.Parent = executorContainer

    local deviceContainer = Instance.new("Frame")
    deviceContainer.Size = UDim2.new(1, 0, 0, fieldHeight)
    deviceContainer.BackgroundTransparency = 1
    deviceContainer.LayoutOrder = 5
    deviceContainer.Parent = contentFrame

    local deviceTitle = Instance.new("TextLabel")
    deviceTitle.Size = UDim2.new(1, 0, 0, 11)
    deviceTitle.BackgroundTransparency = 1
    deviceTitle.Text = T("device")
    deviceTitle.TextColor3 = Patriot.Theme.TextDim
    deviceTitle.TextSize = titleSize
    deviceTitle.Font = Enum.Font.ArimoBold
    deviceTitle.TextXAlignment = Enum.TextXAlignment.Left
    deviceTitle.Parent = deviceContainer

    local deviceValue = Instance.new("TextLabel")
    deviceValue.Size = UDim2.new(1, 0, 0, 14)
    deviceValue.Position = UDim2.new(0, 0, 0, 11)
    deviceValue.BackgroundTransparency = 1
    deviceValue.Text = getDeviceType()
    deviceValue.TextColor3 = Patriot.Theme.Accent
    deviceValue.TextSize = valueSize
    deviceValue.Font = Enum.Font.ArimoBold
    deviceValue.TextXAlignment = Enum.TextXAlignment.Left
    deviceValue.TextTruncate = Enum.TextTruncate.AtEnd
    deviceValue.Parent = deviceContainer

    local divider2 = Instance.new("Frame")
    divider2.Size = UDim2.new(1, 16, 0, 2)
    divider2.Position = UDim2.new(0.5, 0, 0, 0)
    divider2.AnchorPoint = Vector2.new(0.5, 0)
    divider2.BackgroundColor3 = Patriot.Theme.Divider
    divider2.BorderSizePixel = 0
    divider2.LayoutOrder = 6
    divider2.Parent = contentFrame

    local hwidContainer = Instance.new("Frame")
    hwidContainer.Size = UDim2.new(1, 0, 0, fieldHeight)
    hwidContainer.BackgroundTransparency = 1
    hwidContainer.LayoutOrder = 7
    hwidContainer.Parent = contentFrame

    local hwidTitle = Instance.new("TextLabel")
    hwidTitle.Size = UDim2.new(1, 0, 0, 11)
    hwidTitle.BackgroundTransparency = 1
    hwidTitle.Text = T("hwid")
    hwidTitle.TextColor3 = Patriot.Theme.TextDim
    hwidTitle.TextSize = titleSize
    hwidTitle.Font = Enum.Font.ArimoBold
    hwidTitle.TextXAlignment = Enum.TextXAlignment.Left
    hwidTitle.Parent = hwidContainer

    local fullHWID = getHWID()
    local copyBtnSize = 18
    local dotAreaWidth = panelWidth - 16 - copyBtnSize - 6
    local hiddenDots = generateHiddenDots(dotAreaWidth, 5)

    local hwidValue = Instance.new("TextLabel")
    hwidValue.Size = UDim2.new(1, -(copyBtnSize + 6), 0, 14)
    hwidValue.Position = UDim2.new(0, 0, 0, 11)
    hwidValue.BackgroundTransparency = 1
    hwidValue.Text = hiddenDots
    hwidValue.TextColor3 = Patriot.Theme.TextDim
    hwidValue.TextSize = isCompact and 9 or 10
    hwidValue.Font = Enum.Font.ArimoBold
    hwidValue.TextXAlignment = Enum.TextXAlignment.Left
    hwidValue.TextTruncate = Enum.TextTruncate.AtEnd
    hwidValue.Parent = hwidContainer

    local copyBtn = Instance.new("ImageButton")
    copyBtn.Size = UDim2.new(0, copyBtnSize, 0, copyBtnSize)
    copyBtn.Position = UDim2.new(1, 0, 0.5, 1)
    copyBtn.AnchorPoint = Vector2.new(1, 0.5)
    copyBtn.BackgroundTransparency = 1
    copyBtn.Image = getIcon("copy")
    copyBtn.ImageColor3 = Patriot.Theme.TextDim
    copyBtn.ScaleType = Enum.ScaleType.Fit
    copyBtn.Parent = hwidContainer
    copyBtn.MouseEnter:Connect(function() TweenService:Create(copyBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Accent}):Play() end)
    copyBtn.MouseLeave:Connect(function() TweenService:Create(copyBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)
    copyBtn.MouseButton1Click:Connect(function()
        pcall(function() setclipboard(fullHWID) end)
        TweenService:Create(copyBtn, TweenInfo.new(0.1), {ImageColor3 = Patriot.Theme.Success}):Play()
        task.delay(0.3, function() TweenService:Create(copyBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)
        Patriot:Notify(T("copiedTitle"), T("hwidCopied"), 2, "copy")
    end)

    local divider3 = Instance.new("Frame")
    divider3.Size = UDim2.new(1, 16, 0, 2)
    divider3.Position = UDim2.new(0.5, 0, 0, 0)
    divider3.AnchorPoint = Vector2.new(0.5, 0)
    divider3.BackgroundColor3 = Patriot.Theme.Divider
    divider3.BorderSizePixel = 0
    divider3.LayoutOrder = 8
    divider3.Parent = contentFrame

    local clockContainer = Instance.new("Frame")
    clockContainer.Size = UDim2.new(1, 0, 0, isCompact and 30 or 38)
    clockContainer.BackgroundTransparency = 1
    clockContainer.LayoutOrder = 9
    clockContainer.Parent = contentFrame

    local clockRow = Instance.new("Frame")
    clockRow.Size = UDim2.new(1, 0, 0, isCompact and 18 or 22)
    clockRow.Position = UDim2.new(0.5, -8, 0, 0)
    clockRow.AnchorPoint = Vector2.new(0.5, 0)
    clockRow.BackgroundTransparency = 1
    clockRow.Parent = clockContainer

    local clockRowLayout = Instance.new("UIListLayout", clockRow)
    clockRowLayout.FillDirection = Enum.FillDirection.Horizontal
    clockRowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    clockRowLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    clockRowLayout.Padding = UDim.new(0, isCompact and 4 or 6)

    local clockIcon = Instance.new("ImageLabel")
    clockIcon.Size = UDim2.new(0, isCompact and 14 or 16, 0, isCompact and 14 or 16)
    clockIcon.BackgroundTransparency = 1
    clockIcon.Image = getIcon("clock")
    clockIcon.ImageColor3 = Patriot.Theme.Accent
    clockIcon.ScaleType = Enum.ScaleType.Fit
    clockIcon.LayoutOrder = 1
    clockIcon.Parent = clockRow

    local clockTimeLabel = Instance.new("TextLabel")
    clockTimeLabel.Size = UDim2.new(0, 0, 1, 0)
    clockTimeLabel.AutomaticSize = Enum.AutomaticSize.X
    clockTimeLabel.BackgroundTransparency = 1
    clockTimeLabel.Text = formatTime12()
    clockTimeLabel.TextColor3 = Patriot.Theme.Accent
    clockTimeLabel.TextSize = isCompact and 14 or 16
    clockTimeLabel.Font = Enum.Font.ArimoBold
    clockTimeLabel.LayoutOrder = 2
    clockTimeLabel.Parent = clockRow

    local clockDateLabel = Instance.new("TextLabel")
    clockDateLabel.Size = UDim2.new(1, 0, 0, isCompact and 12 or 14)
    clockDateLabel.Position = UDim2.new(0, -8, 0, isCompact and 18 or 22)
    clockDateLabel.BackgroundTransparency = 1
    clockDateLabel.Text = formatDate()
    clockDateLabel.TextColor3 = Patriot.Theme.TextDim
    clockDateLabel.TextSize = isCompact and 9 or 11
    clockDateLabel.Font = Enum.Font.ArimoBold
    clockDateLabel.TextXAlignment = Enum.TextXAlignment.Center
    clockDateLabel.Parent = clockContainer

    local clockRunning = true
    task.spawn(function()
        while clockRunning do
            if not clockTimeLabel or not clockTimeLabel.Parent then clockRunning = false break end
            clockTimeLabel.Text = formatTime12()
            clockDateLabel.Text = formatDate()
            task.wait(1)
        end
    end)
    panel.Destroying:Connect(function() clockRunning = false end)

    local function toggle(userIcon, container, baseWidth)
        isOpen = not isOpen
        if isOpen then
            TweenService:Create(panelStroke, TweenInfo.new(0.2), {Transparency = 0.4}):Play()
            TweenService:Create(panel, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, panelWidth, 0, panelHeight)}):Play()
            TweenService:Create(container, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = UDim2.new(0, baseWidth + gap + panelWidth, 0, panelHeight)}):Play()
        else
            TweenService:Create(panelStroke, TweenInfo.new(0.2), {Transparency = 1}):Play()
            TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, panelHeight)}):Play()
            TweenService:Create(container, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Size = UDim2.new(0, baseWidth, 0, panelHeight)}):Play()
        end
    end

    panelClose.MouseButton1Click:Connect(function() if isOpen then toggle(nil, parent, windowWidth) end end)
    return panel, toggle, function() return isOpen end, panelWidth
end

local function BuildCenteredUI(windowWidth, windowHeight, panelHeight, userPanelWidth, changelogPanelWidth, gap, buildContent)
    local gui = buildContent.gui

    local container = Instance.new("Frame")
    container.Name = "Container"
    container.Size = UDim2.new(0, windowWidth, 0, panelHeight)
    container.Position = UDim2.new(0.5, 0, 1.5, 0)
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.BackgroundTransparency = 1
    container.Parent = gui

    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, windowWidth, 0, windowHeight)
    mainFrame.Position = UDim2.new(0.5, 0, 0, 0)
    mainFrame.AnchorPoint = Vector2.new(0.5, 0)
    mainFrame.BackgroundColor3 = Patriot.Theme.Background
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = container
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 4)

    local mainStroke = Instance.new("UIStroke", mainFrame)
    mainStroke.Color = Patriot.Theme.Accent
    mainStroke.Thickness = 2
    mainStroke.Transparency = 0.4

    local userPanel, toggleUserPanel, isUserOpen, userPanelActualWidth = CreateUserInfoPanel(container, windowWidth, panelHeight, userPanelWidth, mainFrame, gap, false)
    local changelogPanel, toggleChangelog, isChangelogOpen, changelogPanelActualWidth = CreateChangelogPanel(container, windowWidth, panelHeight, changelogPanelWidth, mainFrame, gap)

    local function getContainerWidth()
        local w = windowWidth
        if isUserOpen() then w = w + gap + userPanelActualWidth end
        if isChangelogOpen() then w = w + gap + changelogPanelActualWidth end
        return w
    end

    local function toggleUser(userIcon)
        local currentW = getContainerWidth()
        if isUserOpen() then
            toggleUserPanel(userIcon, container, currentW - gap - userPanelActualWidth)
        else
            toggleUserPanel(userIcon, container, currentW)
        end
    end

    local function toggleCL(changelogIcon)
        local currentW = getContainerWidth()
        if isChangelogOpen() then
            toggleChangelog(changelogIcon, container, currentW - gap - changelogPanelActualWidth)
        else
            toggleChangelog(changelogIcon, container, currentW)
        end
    end

    local function closeAllPanels(userIcon, changelogIcon, callback)
        if isChangelogOpen() then toggleCL(changelogIcon) task.wait(0.35) end
        if isUserOpen() then toggleUser(userIcon) task.wait(0.35) end
        if callback then callback() end
    end

    return {
        container = container,
        mainFrame = mainFrame,
        mainStroke = mainStroke,
        toggleUser = toggleUser,
        toggleCL = toggleCL,
        isUserOpen = isUserOpen,
        isChangelogOpen = isChangelogOpen,
        closeAllPanels = closeAllPanels
    }
end

local function BuildKeylessUI(run)
    CurrentBuildUI = BuildKeylessUI
    CurrentRun = run
    local oldGui = hui:FindFirstChild("PatriotKeylessSystem")
    if oldGui then oldGui:Destroy() end
    local oldGui2 = hui:FindFirstChild("PatriotKeySystem")
    if oldGui2 then oldGui2:Destroy() end

    enableBlur()

    local mobile = isMobile()
    local padding = 14
    local windowWidth = 300
    local windowHeight = 265
    local userPanelWidth = 165
    local changelogPanelWidth = 200
    local gap = 12

    local gui = Instance.new("ScreenGui")
    run.gui = gui
    gui.Name = "PatriotKeylessSystem"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.Parent = hui

    local ui = BuildCenteredUI(windowWidth, windowHeight, windowHeight, userPanelWidth, changelogPanelWidth, gap, {gui = gui})
    local container = ui.container
    local main = ui.mainFrame
    local mainStroke = ui.mainStroke

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 50)
    header.BackgroundColor3 = Patriot.Theme.Header
    header.BorderSizePixel = 0
    header.Active = true
    header.Parent = main
    Instance.new("UICorner", header).CornerRadius = UDim.new(0, 4)

    local headerFix = Instance.new("Frame")
    headerFix.Size = UDim2.new(1, 0, 0, 8)
    headerFix.Position = UDim2.new(0, 0, 1, -8)
    headerFix.BackgroundColor3 = Patriot.Theme.Header
    headerFix.BorderSizePixel = 0
    headerFix.Parent = header

    local headerLine = Instance.new("Frame")
    headerLine.Size = UDim2.new(1, 0, 0, 1)
    headerLine.Position = UDim2.new(0, 0, 1, 0)
    headerLine.BackgroundColor3 = Patriot.Theme.Accent
    headerLine.BackgroundTransparency = 0.6
    headerLine.BorderSizePixel = 0
    headerLine.Parent = header

    local logo = Instance.new("ImageLabel")
    logo.Size = UDim2.new(0, 30, 0, 30)
    logo.Position = UDim2.new(0, padding, 0.5, 0)
    logo.AnchorPoint = Vector2.new(0, 0.5)
    logo.BackgroundTransparency = 1
    logo.Image = getLogoIcon()
    logo.ImageColor3 = Patriot.Theme.Text
    logo.ScaleType = Enum.ScaleType.Fit
    logo.Parent = header

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -90, 1, 0)
    title.Position = UDim2.new(0, padding + 40, 0, 0)
    title.BackgroundTransparency = 1
    title.Text = Patriot.Appearance.Title
    title.TextColor3 = Patriot.Theme.Text
    title.TextSize = mobile and 24 or 26
    title.Font = Enum.Font.ArimoBold
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = header

    local closeBtn = Instance.new("ImageButton")
    closeBtn.Name = "CloseButton"
    closeBtn.Size = UDim2.new(0, 22, 0, 22)
    closeBtn.Position = UDim2.new(1, -padding, 0.5, 0)
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Image = getIcon("close")
    closeBtn.ImageColor3 = Patriot.Theme.TextDim
    closeBtn.ScaleType = Enum.ScaleType.Fit
    closeBtn.Parent = header
    closeBtn.MouseEnter:Connect(function() TweenService:Create(closeBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Error}):Play() end)
    closeBtn.MouseLeave:Connect(function() TweenService:Create(closeBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local contentY = 60

    local successBox = Instance.new("Frame")
    successBox.Size = UDim2.new(0.94, 0, 0, 52)
    successBox.Position = UDim2.new(0.5, 0, 0, contentY)
    successBox.AnchorPoint = Vector2.new(0.5, 0)
    successBox.BackgroundColor3 = Patriot.Theme.Success
    successBox.BackgroundTransparency = 0.85
    successBox.BorderSizePixel = 0
    successBox.Parent = main
    Instance.new("UICorner", successBox).CornerRadius = UDim.new(0, 4)

    local successStroke = Instance.new("UIStroke", successBox)
    successStroke.Color = Patriot.Theme.Success
    successStroke.Thickness = 1
    successStroke.Transparency = 0.5

    local checkIcon = Instance.new("ImageLabel")
    checkIcon.Size = UDim2.new(0, 24, 0, 24)
    checkIcon.Position = UDim2.new(0, 16, 0.5, 0)
    checkIcon.AnchorPoint = Vector2.new(0, 0.5)
    checkIcon.BackgroundTransparency = 1
    checkIcon.Image = getIcon("check")
    checkIcon.ImageColor3 = Patriot.Theme.Success
    checkIcon.ScaleType = Enum.ScaleType.Fit
    checkIcon.Parent = successBox

    local successText = Instance.new("TextLabel")
    successText.Size = UDim2.new(1, -60, 1, 0)
    successText.Position = UDim2.new(0, 52, 0, 0)
    successText.BackgroundTransparency = 1
    successText.Text = T("accessGranted")
    successText.TextColor3 = Patriot.Theme.Success
    successText.TextSize = mobile and 17 or 18
    successText.Font = Enum.Font.ArimoBold
    successText.TextXAlignment = Enum.TextXAlignment.Left
    successText.Parent = successBox

    local keylessText = Instance.new("TextLabel")
    keylessText.Size = UDim2.new(1, 0, 0, 20)
    keylessText.Position = UDim2.new(0.5, 0, 0, contentY + 60)
    keylessText.AnchorPoint = Vector2.new(0.5, 0)
    keylessText.BackgroundTransparency = 1
    keylessText.Text = T("keylessScript")
    keylessText.TextColor3 = Patriot.Theme.TextDim
    keylessText.TextSize = mobile and 14 or 15
    keylessText.Font = Enum.Font.ArimoBold
    keylessText.Parent = main

    local divider = Instance.new("Frame")
    divider.Size = UDim2.new(1, 0, 0, 3)
    divider.Position = UDim2.new(0, 0, 0, contentY + 88)
    divider.BackgroundColor3 = Patriot.Theme.Divider
    divider.BorderSizePixel = 0
    divider.Parent = main

    local launchBtn = Instance.new("TextButton")
    launchBtn.Size = UDim2.new(0.75, 0, 0, 42)
    launchBtn.Position = UDim2.new(0.5, 0, 0, contentY + 103)
    launchBtn.AnchorPoint = Vector2.new(0.5, 0)
    launchBtn.BackgroundColor3 = Patriot.Theme.Accent
    launchBtn.BorderSizePixel = 0
    launchBtn.Text = ""
    launchBtn.AutoButtonColor = false
    launchBtn.Parent = main
    Instance.new("UICorner", launchBtn).CornerRadius = UDim.new(0, 4)

    local launchStroke = Instance.new("UIStroke", launchBtn)
    launchStroke.Color = Patriot.Theme.AccentHover
    launchStroke.Thickness = 1
    launchStroke.Transparency = 0.5

    local launchContent = Instance.new("Frame")
    launchContent.Size = UDim2.new(1, 0, 1, 0)
    launchContent.BackgroundTransparency = 1
    launchContent.Parent = launchBtn

    local launchLayout = Instance.new("UIListLayout", launchContent)
    launchLayout.FillDirection = Enum.FillDirection.Horizontal
    launchLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    launchLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    launchLayout.Padding = UDim.new(0, 8)

    local launchIcon = Instance.new("ImageLabel")
    launchIcon.Size = UDim2.new(0, 18, 0, 18)
    launchIcon.BackgroundTransparency = 1
    launchIcon.Image = getIcon("shield")
    launchIcon.ImageColor3 = Patriot.Theme.Text
    launchIcon.ScaleType = Enum.ScaleType.Fit
    launchIcon.LayoutOrder = 1
    launchIcon.Parent = launchContent

    local launchLabel = Instance.new("TextLabel")
    launchLabel.Size = UDim2.new(0, 0, 0, 18)
    launchLabel.AutomaticSize = Enum.AutomaticSize.X
    launchLabel.BackgroundTransparency = 1
    launchLabel.Text = T("launchScript")
    launchLabel.TextColor3 = Patriot.Theme.Text
    launchLabel.TextSize = mobile and 14 or 15
    launchLabel.Font = Enum.Font.ArimoBold
    launchLabel.LayoutOrder = 2
    launchLabel.Parent = launchContent

    launchBtn.MouseEnter:Connect(function() TweenService:Create(launchBtn, TweenInfo.new(0.15), {BackgroundColor3 = Patriot.Theme.AccentHover}):Play() end)
    launchBtn.MouseLeave:Connect(function() TweenService:Create(launchBtn, TweenInfo.new(0.15), {BackgroundColor3 = Patriot.Theme.Accent}):Play() end)

    local bottomY = contentY + 153

    local userBtn = Instance.new("TextButton")
    userBtn.Size = UDim2.new(0, 36, 0, 36)
    userBtn.Position = UDim2.new(0.5, -44, 0, bottomY)
    userBtn.AnchorPoint = Vector2.new(0.5, 0)
    userBtn.BackgroundColor3 = Patriot.Theme.Background
    userBtn.BorderSizePixel = 0
    userBtn.Text = ""
    userBtn.AutoButtonColor = false
    userBtn.Parent = main
    Instance.new("UICorner", userBtn).CornerRadius = UDim.new(0, 4)

    local userIcon = Instance.new("ImageLabel")
    userIcon.Size = UDim2.new(0, 18, 0, 18)
    userIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    userIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    userIcon.BackgroundTransparency = 1
    userIcon.Image = getIcon("user")
    userIcon.ImageColor3 = Patriot.Theme.TextDim
    userIcon.ScaleType = Enum.ScaleType.Fit
    userIcon.Parent = userBtn
    userBtn.MouseEnter:Connect(function() TweenService:Create(userIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Accent}):Play() end)
    userBtn.MouseLeave:Connect(function() TweenService:Create(userIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local discordBtn = Instance.new("TextButton")
    discordBtn.Size = UDim2.new(0, 36, 0, 36)
    discordBtn.Position = UDim2.new(0.5, 0, 0, bottomY)
    discordBtn.AnchorPoint = Vector2.new(0.5, 0)
    discordBtn.BackgroundColor3 = Patriot.Theme.Background
    discordBtn.BorderSizePixel = 0
    discordBtn.Text = ""
    discordBtn.AutoButtonColor = false
    discordBtn.Parent = main
    Instance.new("UICorner", discordBtn).CornerRadius = UDim.new(0, 4)

    local discordIcon = Instance.new("ImageLabel")
    discordIcon.Size = UDim2.new(0, 18, 0, 18)
    discordIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    discordIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    discordIcon.BackgroundTransparency = 1
    discordIcon.Image = getIcon("discord")
    discordIcon.ImageColor3 = Patriot.Theme.Discord
    discordIcon.ScaleType = Enum.ScaleType.Fit
    discordIcon.Parent = discordBtn
    discordBtn.MouseEnter:Connect(function() TweenService:Create(discordIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.DiscordHover}):Play() end)
    discordBtn.MouseLeave:Connect(function() TweenService:Create(discordIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Discord}):Play() end)

    local changelogBtn = Instance.new("TextButton")
    changelogBtn.Size = UDim2.new(0, 36, 0, 36)
    changelogBtn.Position = UDim2.new(0.5, 44, 0, bottomY)
    changelogBtn.AnchorPoint = Vector2.new(0.5, 0)
    changelogBtn.BackgroundColor3 = Patriot.Theme.Background
    changelogBtn.BorderSizePixel = 0
    changelogBtn.Text = ""
    changelogBtn.AutoButtonColor = false
    changelogBtn.Parent = main
    Instance.new("UICorner", changelogBtn).CornerRadius = UDim.new(0, 4)

    local changelogIcon = Instance.new("ImageLabel")
    changelogIcon.Size = UDim2.new(0, 18, 0, 18)
    changelogIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    changelogIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    changelogIcon.BackgroundTransparency = 1
    changelogIcon.Image = getIcon("changelog")
    changelogIcon.ImageColor3 = Patriot.Theme.TextDim
    changelogIcon.ScaleType = Enum.ScaleType.Fit
    changelogIcon.Parent = changelogBtn
    changelogBtn.MouseEnter:Connect(function() TweenService:Create(changelogIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Text}):Play() end)
    changelogBtn.MouseLeave:Connect(function() TweenService:Create(changelogIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    if #Patriot.Changelog == 0 then
        changelogBtn.Visible = false
        userBtn.Position = UDim2.new(0.5, -22, 0, bottomY)
        discordBtn.Position = UDim2.new(0.5, 22, 0, bottomY)
    end

    local doors = CreateDoorOverlay(main, windowWidth, windowHeight)

    userBtn.MouseButton1Click:Connect(function() ui.toggleUser(userIcon) end)
    changelogBtn.MouseButton1Click:Connect(function() ui.toggleCL(changelogIcon) end)

    local function closeDoorsThenExit(callback)
        ui.closeAllPanels(userIcon, changelogIcon, function()
            doors.close(function() task.wait(0.3) if callback then callback() end end)
        end)
    end

    local function exitWindow(key)
        closeDoorsThenExit(function()
            disableBlur()
            TweenService:Create(container, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
            TweenService:Create(main, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TweenService:Create(mainStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
            task.wait(0.4)
            if not gui.Parent then finish(run, nil) return end
            gui:Destroy()
            finish(run, key)
        end)
    end

    closeBtn.MouseButton1Click:Connect(function()
        if not beginExit(run) then return end
        Patriot:Notify(T("goodbyeTitle"), T("goodbyeMessage"), 2, "close")
        exitWindow(nil)
    end)

    launchBtn.MouseButton1Click:Connect(function()
        if not beginExit(run) then return end
        Patriot:Notify(T("launchingTitle"), T("accessGrantedMessage"), 2, "success")
        exitWindow("KEYLESS")
    end)

    discordBtn.MouseButton1Click:Connect(function()
        if Patriot.Links.Discord ~= "" then
            Patriot:Notify(T("discordTitle"), T("inviteLinkCopied"), 2, "discord")
            pcall(function() setclipboard(Patriot.Links.Discord) end)
        end
    end)

    setupDragging(header, container)
    TweenService:Create(container, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()
    task.wait(0.6)
    if run.exiting or run.done then return end
    doors.open(function()
        if run.exiting or run.done then return end
        checkIcon.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(checkIcon, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 24, 0, 24)}):Play()
        task.wait(0.2)
        if run.exiting or run.done then return end
        ui.toggleUser(userIcon)
        if #Patriot.Changelog > 0 then
            task.wait(0.3)
            if not run.exiting and not run.done then ui.toggleCL(changelogIcon) end
        end
    end)
end

local function BuildKeyUI(run)
    CurrentBuildUI = BuildKeyUI
    CurrentRun = run
    local oldGui = hui:FindFirstChild("PatriotKeySystem")
    if oldGui then oldGui:Destroy() end
    local oldGui2 = hui:FindFirstChild("PatriotKeylessSystem")
    if oldGui2 then oldGui2:Destroy() end

    enableBlur()

    local mobile = isMobile()
    local scale = getScale()
    local padding = 14
    local showShop = isShopEnabled()
    local shopHeight = 52
    local shopDividerHeight = 1
    local shopExtra = showShop and (shopHeight + shopDividerHeight) or 0
    local baseWindowHeight = mobile and math.clamp(360 * scale, 320, 400) or 360
    local windowWidth = mobile and math.clamp(400 * scale, 320, 440) or 400
    local windowHeight = baseWindowHeight + shopExtra
    local elementHeight = mobile and math.clamp(56 * scale, 48, 62) or 56
    local buttonHeight = mobile and math.clamp(42 * scale, 38, 48) or 42
    local statusHeight = mobile and math.clamp(60 * scale, 52, 68) or 60
    local userPanelWidth = 180
    local changelogPanelWidth = 220
    local gap = 12

    local screenGui = Instance.new("ScreenGui")
    run.gui = screenGui
    screenGui.Name = "PatriotKeySystem"
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.Parent = hui

    local ui = BuildCenteredUI(windowWidth, windowHeight, baseWindowHeight, userPanelWidth, changelogPanelWidth, gap, {gui = screenGui})
    local container = ui.container
    local mainFrame = ui.mainFrame
    local mainStroke = ui.mainStroke

    local header = Instance.new("Frame")
    header.Size = UDim2.new(1, 0, 0, 50)
    header.BackgroundColor3 = Patriot.Theme.Header
    header.BorderSizePixel = 0
    header.Active = true
    header.Parent = mainFrame
    Instance.new("UICorner", header).CornerRadius = UDim.new(0, 4)

    local headerFix = Instance.new("Frame")
    headerFix.Size = UDim2.new(1, 0, 0, 6)
    headerFix.Position = UDim2.new(0, 0, 1, -6)
    headerFix.BackgroundColor3 = Patriot.Theme.Header
    headerFix.BorderSizePixel = 0
    headerFix.Parent = header

    local headerLine = Instance.new("Frame")
    headerLine.Size = UDim2.new(1, 0, 0, 1)
    headerLine.Position = UDim2.new(0, 0, 1, 0)
    headerLine.BackgroundColor3 = Patriot.Theme.Accent
    headerLine.BackgroundTransparency = 0.6
    headerLine.BorderSizePixel = 0
    headerLine.Parent = header

    local logo = Instance.new("ImageLabel")
    logo.Size = Patriot.Appearance.IconSize
    logo.Position = UDim2.new(0, padding, 0.5, 0)
    logo.AnchorPoint = Vector2.new(0, 0.5)
    logo.BackgroundTransparency = 1
    logo.Image = getLogoIcon()
    logo.ImageColor3 = Patriot.Theme.Text
    logo.ScaleType = Enum.ScaleType.Fit
    logo.Parent = header

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -130, 1, 0)
    titleLabel.Position = UDim2.new(0, padding + Patriot.Appearance.IconSize.X.Offset + 10, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = Patriot.Appearance.Title
    titleLabel.TextColor3 = Patriot.Theme.Text
    titleLabel.TextSize = mobile and 24 or 26
    titleLabel.Font = Enum.Font.ArimoBold
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = header

    local closeBtn = Instance.new("ImageButton")
    closeBtn.Name = "CloseButton"
    closeBtn.Size = UDim2.new(0, 22, 0, 22)
    closeBtn.Position = UDim2.new(1, -padding, 0.5, 0)
    closeBtn.AnchorPoint = Vector2.new(1, 0.5)
    closeBtn.BackgroundTransparency = 1
    closeBtn.Image = getIcon("close")
    closeBtn.ImageColor3 = Patriot.Theme.TextDim
    closeBtn.ScaleType = Enum.ScaleType.Fit
    closeBtn.Parent = header
    closeBtn.MouseEnter:Connect(function() TweenService:Create(closeBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Error}):Play() end)
    closeBtn.MouseLeave:Connect(function() TweenService:Create(closeBtn, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local langBtn = Instance.new("TextButton")
    langBtn.Size = UDim2.new(0, 38, 0, 22)
    langBtn.Position = UDim2.new(1, -(padding + 30), 0.5, 0)
    langBtn.AnchorPoint = Vector2.new(1, 0.5)
    langBtn.BackgroundColor3 = Patriot.Theme.Input
    langBtn.BorderSizePixel = 0
    langBtn.Text = T("languageButton")
    langBtn.TextColor3 = Patriot.Theme.Text
    langBtn.TextSize = 11
    langBtn.Font = Enum.Font.ArimoBold
    langBtn.AutoButtonColor = false
    langBtn.Parent = header
    Instance.new("UICorner", langBtn).CornerRadius = UDim.new(0, 4)
    langBtn.MouseButton1Click:Connect(function()
        if run.exiting or run.done then return end
        Patriot.Language = (Patriot.Language == "zh") and "en" or "zh"
        rebuildCurrentUI()
    end)

    local contentStartY = 60

    local statusFrame = Instance.new("Frame")
    statusFrame.Size = UDim2.new(0.94, 0, 0, statusHeight)
    statusFrame.Position = UDim2.new(0.5, 0, 0, contentStartY)
    statusFrame.AnchorPoint = Vector2.new(0.5, 0)
    statusFrame.BackgroundColor3 = Patriot.Theme.Input
    statusFrame.BorderSizePixel = 0
    statusFrame.ClipsDescendants = true
    statusFrame.Parent = mainFrame
    Instance.new("UICorner", statusFrame).CornerRadius = UDim.new(0, 4)

    local statusStroke = Instance.new("UIStroke", statusFrame)
    statusStroke.Color = Patriot.Theme.Accent
    statusStroke.Thickness = 1
    statusStroke.Transparency = 0.8

    local statusIcon = Instance.new("ImageLabel")
    statusIcon.Size = UDim2.new(0, 24, 0, 24)
    statusIcon.Position = UDim2.new(0, 16, 0.5, 0)
    statusIcon.AnchorPoint = Vector2.new(0, 0.5)
    statusIcon.BackgroundTransparency = 1
    statusIcon.Image = getIcon("lock")
    statusIcon.ImageColor3 = Patriot.Theme.StatusIdle
    statusIcon.ScaleType = Enum.ScaleType.Fit
    statusIcon.Parent = statusFrame

    local statusLabel = Instance.new("TextLabel")
    statusLabel.Size = UDim2.new(1, -60, 1, 0)
    statusLabel.Position = UDim2.new(0, 52, 0, 0)
    statusLabel.BackgroundTransparency = 1
    statusLabel.Text = T("subtitle")
    statusLabel.TextColor3 = Patriot.Theme.StatusIdle
    statusLabel.TextSize = mobile and 17 or 18
    statusLabel.Font = Enum.Font.ArimoBold
    statusLabel.TextXAlignment = Enum.TextXAlignment.Left
    statusLabel.TextTruncate = Enum.TextTruncate.AtEnd
    statusLabel.Parent = statusFrame

    local inputStartY = contentStartY + statusHeight + 10

    local inputFrame = Instance.new("Frame")
    inputFrame.Size = UDim2.new(0.94, 0, 0, elementHeight)
    inputFrame.Position = UDim2.new(0.5, 0, 0, inputStartY)
    inputFrame.AnchorPoint = Vector2.new(0.5, 0)
    inputFrame.BackgroundColor3 = Patriot.Theme.Input
    inputFrame.BorderSizePixel = 0
    inputFrame.ClipsDescendants = true
    inputFrame.Parent = mainFrame
    Instance.new("UICorner", inputFrame).CornerRadius = UDim.new(0, 4)

    local inputStroke = Instance.new("UIStroke", inputFrame)
    inputStroke.Color = Patriot.Theme.Accent
    inputStroke.Thickness = 1
    inputStroke.Transparency = 0.7

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -24, 1, 0)
    textBox.Position = UDim2.new(0, 12, 0.5, 0)
    textBox.AnchorPoint = Vector2.new(0, 0.5)
    textBox.BackgroundTransparency = 1
    textBox.Text = ""
    textBox.TextColor3 = Patriot.Theme.Text
    textBox.PlaceholderText = T("placeholder")
    textBox.PlaceholderColor3 = Patriot.Theme.TextDim
    textBox.TextSize = mobile and 17 or 18
    textBox.Font = Enum.Font.ArimoBold
    textBox.ClearTextOnFocus = false
    textBox.TextTruncate = Enum.TextTruncate.AtEnd
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    textBox.Parent = inputFrame
    textBox.Focused:Connect(function() TweenService:Create(inputStroke, TweenInfo.new(0.15), {Transparency = 0.3}):Play() end)
    textBox.FocusLost:Connect(function() TweenService:Create(inputStroke, TweenInfo.new(0.15), {Transparency = 0.7}):Play() end)

    local dividerY = inputStartY + elementHeight + 12

    local dividerLine = Instance.new("Frame")
    dividerLine.Size = UDim2.new(1, 0, 0, 3)
    dividerLine.Position = UDim2.new(0, 0, 0, dividerY)
    dividerLine.BackgroundColor3 = Patriot.Theme.Divider
    dividerLine.BorderSizePixel = 0
    dividerLine.Parent = mainFrame

    local acquireStartY = dividerY + 15

    local function createButton(text, iconKey, isPrimary, yPos)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0.75, 0, 0, buttonHeight)
        btn.Position = UDim2.new(0.5, 0, 0, yPos)
        btn.AnchorPoint = Vector2.new(0.5, 0)
        btn.BackgroundColor3 = isPrimary and Patriot.Theme.Accent or Patriot.Theme.Input
        btn.BorderSizePixel = 0
        btn.Text = ""
        btn.AutoButtonColor = false
        btn.Parent = mainFrame
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        local btnStroke = Instance.new("UIStroke", btn)
        btnStroke.Color = isPrimary and Patriot.Theme.AccentHover or Patriot.Theme.Accent
        btnStroke.Thickness = 1
        btnStroke.Transparency = isPrimary and 0.5 or 0.7

        local content = Instance.new("Frame")
        content.Size = UDim2.new(1, 0, 1, 0)
        content.BackgroundTransparency = 1
        content.Parent = btn

        local layout = Instance.new("UIListLayout", content)
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        layout.VerticalAlignment = Enum.VerticalAlignment.Center
        layout.Padding = UDim.new(0, 8)

        local iconImg = Instance.new("ImageLabel")
        iconImg.Size = UDim2.new(0, 18, 0, 18)
        iconImg.BackgroundTransparency = 1
        iconImg.Image = getIcon(iconKey)
        iconImg.ImageColor3 = Patriot.Theme.Text
        iconImg.ScaleType = Enum.ScaleType.Fit
        iconImg.LayoutOrder = 1
        iconImg.Parent = content

        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0, 0, 0, 20)
        label.AutomaticSize = Enum.AutomaticSize.X
        label.BackgroundTransparency = 1
        label.Text = text
        label.TextColor3 = Patriot.Theme.Text
        label.TextSize = mobile and 14 or 15
        label.Font = Enum.Font.ArimoBold
        label.LayoutOrder = 2
        label.Parent = content

        local origColor = btn.BackgroundColor3
        local hoverColor = isPrimary and Patriot.Theme.AccentHover or Patriot.Theme.Accent
        btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = hoverColor}):Play() end)
        btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = origColor}):Play() end)
        return btn
    end

    local acquireBtn = createButton(T("getKey"), "user", false, acquireStartY)
    local redeemBtn = createButton(T("verifyKey"), "shield", true, acquireStartY + buttonHeight + 5)
    local bottomY = acquireStartY + buttonHeight * 2 + 10

    local userBtn = Instance.new("TextButton")
    userBtn.Size = UDim2.new(0, 36, 0, 36)
    userBtn.Position = UDim2.new(0.5, -44, 0, bottomY)
    userBtn.AnchorPoint = Vector2.new(0.5, 0)
    userBtn.BackgroundColor3 = Patriot.Theme.Background
    userBtn.BorderSizePixel = 0
    userBtn.Text = ""
    userBtn.AutoButtonColor = false
    userBtn.Parent = mainFrame
    Instance.new("UICorner", userBtn).CornerRadius = UDim.new(0, 4)

    local userIcon = Instance.new("ImageLabel")
    userIcon.Size = UDim2.new(0, 18, 0, 18)
    userIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    userIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    userIcon.BackgroundTransparency = 1
    userIcon.Image = getIcon("user")
    userIcon.ImageColor3 = Patriot.Theme.TextDim
    userIcon.ScaleType = Enum.ScaleType.Fit
    userIcon.Parent = userBtn
    userBtn.MouseEnter:Connect(function() TweenService:Create(userIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Accent}):Play() end)
    userBtn.MouseLeave:Connect(function() TweenService:Create(userIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    local discordBtn = Instance.new("TextButton")
    discordBtn.Size = UDim2.new(0, 36, 0, 36)
    discordBtn.Position = UDim2.new(0.5, 0, 0, bottomY)
    discordBtn.AnchorPoint = Vector2.new(0.5, 0)
    discordBtn.BackgroundColor3 = Patriot.Theme.Background
    discordBtn.BorderSizePixel = 0
    discordBtn.Text = ""
    discordBtn.AutoButtonColor = false
    discordBtn.Parent = mainFrame
    Instance.new("UICorner", discordBtn).CornerRadius = UDim.new(0, 4)

    local discordIcon = Instance.new("ImageLabel")
    discordIcon.Size = UDim2.new(0, 18, 0, 18)
    discordIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    discordIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    discordIcon.BackgroundTransparency = 1
    discordIcon.Image = getIcon("discord")
    discordIcon.ImageColor3 = Patriot.Theme.Discord
    discordIcon.ScaleType = Enum.ScaleType.Fit
    discordIcon.Parent = discordBtn
    discordBtn.MouseEnter:Connect(function() TweenService:Create(discordIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.DiscordHover}):Play() end)
    discordBtn.MouseLeave:Connect(function() TweenService:Create(discordIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Discord}):Play() end)

    local changelogBtn = Instance.new("TextButton")
    changelogBtn.Size = UDim2.new(0, 36, 0, 36)
    changelogBtn.Position = UDim2.new(0.5, 44, 0, bottomY)
    changelogBtn.AnchorPoint = Vector2.new(0.5, 0)
    changelogBtn.BackgroundColor3 = Patriot.Theme.Background
    changelogBtn.BorderSizePixel = 0
    changelogBtn.Text = ""
    changelogBtn.AutoButtonColor = false
    changelogBtn.Parent = mainFrame
    Instance.new("UICorner", changelogBtn).CornerRadius = UDim.new(0, 4)

    local changelogIcon = Instance.new("ImageLabel")
    changelogIcon.Size = UDim2.new(0, 18, 0, 18)
    changelogIcon.Position = UDim2.new(0.5, 0, 0.5, 0)
    changelogIcon.AnchorPoint = Vector2.new(0.5, 0.5)
    changelogIcon.BackgroundTransparency = 1
    changelogIcon.Image = getIcon("changelog")
    changelogIcon.ImageColor3 = Patriot.Theme.TextDim
    changelogIcon.ScaleType = Enum.ScaleType.Fit
    changelogIcon.Parent = changelogBtn
    changelogBtn.MouseEnter:Connect(function() TweenService:Create(changelogIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.Text}):Play() end)
    changelogBtn.MouseLeave:Connect(function() TweenService:Create(changelogIcon, TweenInfo.new(0.15), {ImageColor3 = Patriot.Theme.TextDim}):Play() end)

    if #Patriot.Changelog == 0 then
        changelogBtn.Visible = false
        userBtn.Position = UDim2.new(0.5, -22, 0, bottomY)
        discordBtn.Position = UDim2.new(0.5, 22, 0, bottomY)
    end

    -- shop panel
    if showShop then
        local shopDivider = Instance.new("Frame")
        shopDivider.Size = UDim2.new(1, 0, 0, shopDividerHeight)
        shopDivider.Position = UDim2.new(0, 0, 1, -shopHeight - shopDividerHeight)
        shopDivider.AnchorPoint = Vector2.new(0, 0)
        shopDivider.BackgroundColor3 = Patriot.Theme.Accent
        shopDivider.BackgroundTransparency = 0.6
        shopDivider.BorderSizePixel = 0
        shopDivider.Parent = mainFrame

        local shopFrame = Instance.new("Frame")
        shopFrame.Size = UDim2.new(1, 0, 0, shopHeight)
        shopFrame.Position = UDim2.new(0, 0, 1, -shopHeight)
        shopFrame.AnchorPoint = Vector2.new(0, 0)
        shopFrame.BackgroundColor3 = Patriot.Theme.Header
        shopFrame.BorderSizePixel = 0
        shopFrame.ClipsDescendants = true
        shopFrame.Parent = mainFrame

        local shopCorner = Instance.new("UICorner", shopFrame)
        shopCorner.CornerRadius = UDim.new(0, 4)

        local shopTopFix = Instance.new("Frame")
        shopTopFix.Size = UDim2.new(1, 0, 0, 8)
        shopTopFix.Position = UDim2.new(0, 0, 0, 0)
        shopTopFix.BackgroundColor3 = Patriot.Theme.Header
        shopTopFix.BorderSizePixel = 0
        shopTopFix.Parent = shopFrame

        local shopPadding = 14
        local shopIconSize = 28

        local shopIconWrapper = Instance.new("Frame")
        shopIconWrapper.Size = UDim2.new(0, shopIconSize + 4, 0, shopIconSize + 4)
        shopIconWrapper.Position = UDim2.new(0, shopPadding, 0.5, 0)
        shopIconWrapper.AnchorPoint = Vector2.new(0, 0.5)
        shopIconWrapper.BackgroundColor3 = Patriot.Theme.Accent
        shopIconWrapper.BackgroundTransparency = 0.7
        shopIconWrapper.BorderSizePixel = 0
        shopIconWrapper.Parent = shopFrame
        Instance.new("UICorner", shopIconWrapper).CornerRadius = UDim.new(0, 4)

        local shopIconStroke = Instance.new("UIStroke", shopIconWrapper)
        shopIconStroke.Color = Patriot.Theme.Accent
        shopIconStroke.Thickness = 1
        shopIconStroke.Transparency = 0.5

        local shopIconImg = Instance.new("ImageLabel")
        shopIconImg.Size = UDim2.new(0, shopIconSize, 0, shopIconSize)
        shopIconImg.Position = UDim2.new(0.5, 0, 0.5, 0)
        shopIconImg.AnchorPoint = Vector2.new(0.5, 0.5)
        shopIconImg.BackgroundTransparency = 1
        shopIconImg.Image = getShopIcon()
        shopIconImg.ImageColor3 = Patriot.Theme.Text
        shopIconImg.ScaleType = Enum.ScaleType.Fit
        shopIconImg.Parent = shopIconWrapper

        local buyBtnWidth = 60
        local textStartX = shopPadding + shopIconSize + 4 + 10
        local textAreaWidth = windowWidth - textStartX - buyBtnWidth - shopPadding - 8

        local shopTitle = Instance.new("TextLabel")
        shopTitle.Size = UDim2.new(0, textAreaWidth, 0, 18)
        shopTitle.Position = UDim2.new(0, textStartX, 0, 9)
        shopTitle.BackgroundTransparency = 1
        shopTitle.Text = T("shopTitle")
        shopTitle.TextColor3 = Patriot.Theme.Text
        shopTitle.TextSize = mobile and 13 or 14
        shopTitle.Font = Enum.Font.ArimoBold
        shopTitle.TextXAlignment = Enum.TextXAlignment.Left
        shopTitle.TextTruncate = Enum.TextTruncate.AtEnd
        shopTitle.Parent = shopFrame

        local shopSubtitle = Instance.new("TextLabel")
        shopSubtitle.Size = UDim2.new(0, textAreaWidth, 0, 14)
        shopSubtitle.Position = UDim2.new(0, textStartX, 0, 29)
        shopSubtitle.BackgroundTransparency = 1
        shopSubtitle.Text = T("shopSubtitle")
        shopSubtitle.TextColor3 = Patriot.Theme.TextDim
        shopSubtitle.TextSize = mobile and 10 or 11
        shopSubtitle.Font = Enum.Font.ArimoBold
        shopSubtitle.TextXAlignment = Enum.TextXAlignment.Left
        shopSubtitle.TextTruncate = Enum.TextTruncate.AtEnd
        shopSubtitle.Parent = shopFrame

        local buyBtn = Instance.new("TextButton")
        buyBtn.Size = UDim2.new(0, buyBtnWidth, 0, 30)
        buyBtn.Position = UDim2.new(1, -shopPadding, 0.5, 0)
        buyBtn.AnchorPoint = Vector2.new(1, 0.5)
        buyBtn.BackgroundColor3 = Patriot.Theme.Accent
        buyBtn.BorderSizePixel = 0
        buyBtn.Text = ""
        buyBtn.AutoButtonColor = false
        buyBtn.Parent = shopFrame
        Instance.new("UICorner", buyBtn).CornerRadius = UDim.new(0, 4)

        local buyBtnStroke = Instance.new("UIStroke", buyBtn)
        buyBtnStroke.Color = Patriot.Theme.AccentHover
        buyBtnStroke.Thickness = 1
        buyBtnStroke.Transparency = 0.5

        local buyContent = Instance.new("Frame")
        buyContent.Size = UDim2.new(1, 0, 1, 0)
        buyContent.BackgroundTransparency = 1
        buyContent.Parent = buyBtn

        local buyLayout = Instance.new("UIListLayout", buyContent)
        buyLayout.FillDirection = Enum.FillDirection.Horizontal
        buyLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        buyLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        buyLayout.Padding = UDim.new(0, 5)

        local buyIcon = Instance.new("ImageLabel")
        buyIcon.Size = UDim2.new(0, 14, 0, 14)
        buyIcon.BackgroundTransparency = 1
        buyIcon.Image = getIcon("cart")
        buyIcon.ImageColor3 = Patriot.Theme.Text
        buyIcon.ScaleType = Enum.ScaleType.Fit
        buyIcon.LayoutOrder = 1
        buyIcon.Parent = buyContent

        local buyLabel = Instance.new("TextLabel")
        buyLabel.Size = UDim2.new(0, 0, 0, 14)
        buyLabel.AutomaticSize = Enum.AutomaticSize.X
        buyLabel.BackgroundTransparency = 1
        buyLabel.Text = T("buy")
        buyLabel.TextColor3 = Patriot.Theme.Text
        buyLabel.TextSize = mobile and 11 or 12
        buyLabel.Font = Enum.Font.ArimoBold
        buyLabel.LayoutOrder = 2
        buyLabel.Parent = buyContent

        buyBtn.MouseEnter:Connect(function() TweenService:Create(buyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Patriot.Theme.AccentHover}):Play() end)
        buyBtn.MouseLeave:Connect(function() TweenService:Create(buyBtn, TweenInfo.new(0.15), {BackgroundColor3 = Patriot.Theme.Accent}):Play() end)
        buyBtn.MouseButton1Click:Connect(function()
            if Patriot.Shop.Link ~= "" then
                pcall(function() setclipboard(Patriot.Shop.Link) end)
                Patriot:Notify(T("shopTitle"), T("shopLinkCopied"), 2, "copy")
            end
        end)
    end

    local doors = CreateDoorOverlay(mainFrame, windowWidth, windowHeight)

    userBtn.MouseButton1Click:Connect(function() ui.toggleUser(userIcon) end)
    changelogBtn.MouseButton1Click:Connect(function() ui.toggleCL(changelogIcon) end)

    local spinConnection, dotsThread

    local function setStatus(state, customText)
        if spinConnection then spinConnection:Disconnect() spinConnection = nil statusIcon.Rotation = 0 end
        if dotsThread then pcall(task.cancel, dotsThread) dotsThread = nil end
        local color, icon, text = Patriot.Theme.StatusIdle, getIcon("lock"), customText or T("noKey")
        if state == "verifying" then
            color, icon, text = Patriot.Theme.Accent, getIcon("loading"), T("verifying")
            spinConnection = RunService.Heartbeat:Connect(function(dt)
                if statusIcon and statusIcon.Parent then statusIcon.Rotation = (statusIcon.Rotation + dt * 360) % 360
                else if spinConnection then spinConnection:Disconnect() end end
            end)
            statusLabel.Text = text
            local dots, i = {".", "..", "...", ""}, 1
            dotsThread = task.spawn(function()
                while statusLabel and statusLabel.Parent and statusLabel.Text:find("Verifying", 1, true) do
                    statusLabel.Text = text .. dots[i] i = (i % #dots) + 1 task.wait(0.4)
                end
            end)
        elseif state == "success" then color, icon, text = Patriot.Theme.Success, getIcon("check"), customText or T("accessGranted")
        elseif state == "error" then color, icon, text = Patriot.Theme.Error, getIcon("alert"), customText or T("invalidKey") end
        TweenService:Create(statusLabel, TweenInfo.new(0.3), {TextColor3 = color}):Play()
        TweenService:Create(statusIcon, TweenInfo.new(0.3), {ImageColor3 = color}):Play()
        statusLabel.Text = text statusIcon.Image = icon
    end

    local function closeDoorsThenExit(callback)
        ui.closeAllPanels(userIcon, changelogIcon, function()
            doors.close(function() task.wait(0.3) if callback then callback() end end)
        end)
    end

    local function exitWindow(key)
        closeDoorsThenExit(function()
            disableBlur()
            TweenService:Create(container, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, -0.5, 0)}):Play()
            TweenService:Create(mainFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
            TweenService:Create(mainStroke, TweenInfo.new(0.3), {Transparency = 1}):Play()
            task.wait(0.4)
            if not screenGui.Parent then finish(run, nil) return end
            screenGui:Destroy()
            finish(run, key)
        end)
    end

    closeBtn.MouseButton1Click:Connect(function()
        if not beginExit(run) then return end
        setStatus("idle", T("subtitle"))
        Patriot:Notify(T("goodbyeTitle"), T("goodbyeMessage"), 2, "close")
        exitWindow(nil)
    end)

    local busy = false
    local function handleRedeem()
        if busy or run.exiting or run.done then return end
        local key = textBox.Text:gsub("%s+", "")
        if key == "" then Patriot:Notify(T("errorTitle"), T("pleaseEnterKey"), 3, "warning") return end
        busy = true
        redeemBtn.Active = false
        setStatus("verifying")
        task.wait(0.3)
        if run.exiting or run.done then return end
        local valid, errorMsg = false, T("invalidKey")
        if Internal.ValidateFunction then
            local success, result, msg = pcall(Internal.ValidateFunction, key)
            if run.exiting or run.done then return end
            if not success then
                errorMsg = "Verification unavailable. Please retry."
            else
                if type(result) == "table" then
                    valid = result.valid == true
                    local errMsgs = {
                        KEY_INVALID = T("keyNotFound"), KEY_EXPIRED = T("keyExpired"),
                        HWID_BANNED = T("hardwareBanned"), KEY_INVALIDATED = T("keyRevoked"),
                        ALREADY_USED = T("oneTimeUsed"), HWID_MISMATCH = T("hwidLimit"),
                        SERVICE_NOT_FOUND = T("serviceNotFound"), SERVICE_MISMATCH = T("wrongService"),
                        PREMIUM_REQUIRED = T("premiumRequired"), ERROR = T("networkError"),
                        KEY_INCORRECT = T("keyWrong"), KEY_HWID_LOCKED = T("keyHwidLocked"),
                        KEY_BLACKLISTED = T("keyBlacklisted"), KEY_EMPTY = T("keyEmpty"),
                        KEY_TOO_SHORT = T("keyTooShort"), SCRIPT_NOT_FOUND = T("scriptNotFound"),
                        SCRIPT_DISABLED = T("scriptDisabled"), RATE_LIMITED = T("rateLimited")
                    }
                    local errCode = result.error or "Unknown"
                    errorMsg = result.message or errMsgs[errCode] or errCode
                    if errCode == "HWID_BANNED" then task.delay(2, function() cloneref(Players.LocalPlayer):Kick(T("hardwareBanned")) end) end
                elseif type(result) == "boolean" then valid = result errorMsg = msg or T("invalidKey") end
            end
        end
        if valid then
            if not beginExit(run) then return end
            run.remember = true
            setStatus("success")
            Patriot:Notify(T("successTitle"), T("successMessage"), 2, "success")
            task.wait(1)
            exitWindow(key)
        else
            setStatus("error", errorMsg)
            Patriot:Notify(T("invalidTitle"), errorMsg, 4, "error")
            busy = false
            redeemBtn.Active = true
            emit("OnFail", errorMsg)
        end
    end

    redeemBtn.MouseButton1Click:Connect(handleRedeem)
    acquireBtn.MouseButton1Click:Connect(function()
        if Patriot.Links.GetKey ~= "" then Patriot:Notify(T("copiedTitle"), T("keyLinkCopied"), 3, "copy") pcall(function() setclipboard(Patriot.Links.GetKey) end)
        else Patriot:Notify(T("errorTitle"), T("noKeyLinkSet"), 3, "warning") end
    end)
    discordBtn.MouseButton1Click:Connect(function()
        if Patriot.Links.Discord ~= "" then Patriot:Notify(T("discordTitle"), T("inviteLinkCopied"), 2, "discord") pcall(function() setclipboard(Patriot.Links.Discord) end) end
    end)
    textBox.FocusLost:Connect(function(enter) if enter then handleRedeem() end end)

    setupDragging(header, container)
    TweenService:Create(container, TweenInfo.new(0.5, Enum.EasingStyle.Quart), {Position = UDim2.new(0.5, 0, 0.45, 0)}):Play()
    task.wait(0.6)
    if run.exiting or run.done then return end
    doors.open(function()
        if run.exiting or run.done then return end
        task.wait(0.2)
        if run.exiting or run.done then return end
        ui.toggleUser(userIcon)
        if #Patriot.Changelog > 0 then
            task.wait(0.3)
            if not run.exiting and not run.done then ui.toggleCL(changelogIcon) end
        end
    end)
end

local function setupJunkie(config)
    local success, Junkie = pcall(function() return loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))() end)
    if not success or not Junkie then return false, "Failed to load Junkie SDK" end
    Junkie.service = config.Service
    Junkie.identifier = config.Identifier
    Junkie.provider = config.Provider
    Internal.Junkie = Junkie
    if Patriot.Links.GetKey == "" then pcall(function() Patriot.Links.GetKey = Junkie.get_key_link() end) end
    Internal.ValidateFunction = function(key) return Junkie.check_key(key) end
    return true
end

local function setupWilkins(config)
    local wsCtor = (WebSocket and WebSocket.connect)
        or (syn and syn.websocket and syn.websocket.connect)
        or (websocket and websocket.connect)

    if not wsCtor then
        return false, "Executor does not support WebSocket"
    end

    local libCode
    do
        local ws = wsCtor("wss://secure.pandauth.com/ws?type=wilkins-lib")
        ws.OnMessage:Connect(function(msg)
            if msg and #msg > 0 and not libCode then libCode = msg end
        end)
        local deadline = tick() + 15
        repeat task.wait(0.05) until libCode or tick() > deadline
        pcall(function() ws:Close() end)
    end

    if not libCode then
        return false, "Failed to fetch Wilkins library (timeout)"
    end

    local Wilkins = loadstring(libCode)()
    if not Wilkins or type(Wilkins.configure) ~= "function" then
        return false, "Wilkins library failed to initialize"
    end

    local wilkinsConfig = {
        serviceId = config.serviceId,
        debug = config.debug or false,
        kickOnDetect = config.kickOnDetect or false,
        openDashboard = config.openDashboard ~= false,
        validationTimeout = config.validationTimeout or 600,
        onTamper = config.onTamper or function(flags)
            warn("[Wilkins] Server flagged tamper:", table.concat(flags or {}, ","))
        end,
        onSessionEnd = config.onSessionEnd or function(reason, msg)
            warn("[Wilkins] Session ended:", reason, msg or "")
        end,
    }
    Wilkins.configure(wilkinsConfig)
    Internal.Wilkins = Wilkins

    Internal.ValidateFunction = function(key)
        local result = Wilkins.validate(key)
        if result and result.success == true then
            return {valid = true}
        else
            return {valid = false, error = result and result.error or "Unknown error"}
        end
    end

    if Patriot.Links.GetKey == "" then
        pcall(function()
            local info = Wilkins.copyGetKeyUrl()
            if info and info.url then
                Patriot.Links.GetKey = info.url
            end
        end)
    end
    return true
end

local function setupLuarmor(config)
    local success, api = pcall(function()
        return loadstring(game:HttpGet("https://sdkapi-public.luarmor.net/library.lua"))()
    end)
    if not success or not api then
        return false, "Failed to load Luarmor SDK"
    end

    api.script_id = config.scriptId
    Internal.Luarmor = api


    if Patriot.Links.GetKey == "" then
        pcall(function()
            local info = api.copy_get_key_url and api.copy_get_key_url()
            if info and info.url then
                Patriot.Links.GetKey = info.url
            end
        end)
    end


    Internal.ValidateFunction = function(key)
        local status = api.check_key(key)
        if status and status.code == "KEY_VALID" then
            return {valid = true}
        else
            local errorMap = {
                KEY_INCORRECT = "Key is wrong or deleted",
                KEY_HWID_LOCKED = "Key linked to different HWID",
                KEY_EXPIRED = "Key has expired",
                KEY_BLACKLISTED = "Key is blacklisted",
                KEY_EMPTY = "Key is empty",
                KEY_TOO_SHORT = "Key is too short",
                SCRIPT_NOT_FOUND = "Script not found",
                SCRIPT_DISABLED = "Script is disabled",
                RATE_LIMITED = "Rate limited, try again later",
                ERROR = "Unknown error"
            }
            local errCode = status and status.code or "ERROR"
            local errMsg = errorMap[errCode] or (status and status.message) or "Unknown error"
            return {valid = false, error = errCode, message = errMsg}
        end
    end
    return true
end

-- The selected adapter only validates. The window reports its outcome to this caller.
local function showWindow(run, build)
    build(run)
    while not run.done do
        if not run.gui or not run.gui.Parent then
            finish(run, nil)
            break
        end
        task.wait(0.05)
    end
end

local function startFlow(run, adapter, config)
    EnsureIconsReady()
    if adapter then
        local ready, message = adapter(config)
        if not ready then return message or "SDK initialization failed" end
    else
        Internal.ValidateFunction = Patriot.Callbacks.OnVerify
        if Patriot.Options.Keyless ~= true and type(Internal.ValidateFunction) ~= "function" then
            return "OnVerify is required for custom verification"
        end
    end

    -- Only custom mode has a local free-access setting. SDKs must confirm access.
    local free = Patriot.Options.Keyless == true
    if adapter and Patriot.Options.Keyless ~= false then
        free = validateKey("KEYLESS")
    end
    if free then
        if Patriot.Options.KeylessUI == false then
            Patriot:Notify(T("accessGranted"), T("keylessAccess"), 3, "success")
            finish(run, "KEYLESS")
        else
            showWindow(run, BuildKeylessUI)
        end
        return
    end

    if Patriot.Storage.AutoLoad == true then
        local saved = Patriot:GetSavedKey()
        if type(saved) == "string" and saved ~= "" and saved ~= "KEYLESS" then
            Patriot:Notify(T("checkingTitle"), T("validatingSavedKey"), 2, "shield")
            if validateKey(saved) then
                Patriot:Notify(T("welcomeBackTitle"), T("keyValidated"), 2, "success")
                finish(run, saved)
                return
            end
            Patriot:Notify(T("verificationTitle"), T("savedKeyFailed"), 3, "warning")
        end
    end
    showWindow(run, BuildKeyUI)
end

local function launchOnce(adapter, config, scope)
    if Internal.Started or env.PatriotSingleLaunchActive then
        return false, "ALREADY_STARTED"
    end
    Internal.Started = true
    env.PatriotSingleLaunchActive = true
    env.Patriot = Patriot
    env.PatriotLoaded = true
    env.PatriotClosed = false
    -- Legacy output is published only after the selected validator approves it.
    env.SCRIPT_KEY = nil
    Internal.StorageScope = scope or ""
    local run = {done = false, exiting = false}
    local ok, problem = pcall(startFlow, run, adapter, config)
    if not ok then problem = "Unable to initialize verification. Check the SDK and connection." end
    run.done = true
    if run.gui and run.gui.Parent then run.gui:Destroy() end
    if Internal.BlurEffect then disableBlur() end
    if problem then
        local loading = hui:FindFirstChild("PatriotLoadingScreen")
        local blur = Lighting:FindFirstChild("PatriotLoadingBlur")
        if loading then loading:Destroy() end
        if blur then blur:Destroy() end
    elseif run.key then
        if run.remember then saveKey(run.key) end
        env.SCRIPT_KEY = run.key
    end
    env.PatriotClosed = not run.key
    env.PatriotLoaded = false
    env.PatriotSingleLaunchActive = nil
    if problem then
        pcall(Patriot.Notify, Patriot, T("errorTitle"), problem, 5, "error")
        emit("OnFail", problem)
        return false, "INITIALIZATION_FAILED"
    end
    if not run.key then
        emit("OnClose")
        return false, "CLOSED"
    end
    if not emit("OnSuccess") then return false, "CALLBACK_FAILED" end
    return true
end

-- Keep provider caches separate. Never post a previous provider's global key.
local function scopePart(value)
    return (tostring(value):gsub("[^%w%-]", function(c) return string.format("_%02x", c:byte()) end))
end

function Patriot:Launch()
    return launchOnce(nil, nil, "")
end

function Patriot:LaunchJunkie(config)
    assert(config and config.Service and config.Identifier and config.Provider, "Config required: Service, Identifier, Provider")
    local scope = "_Junkie_" .. scopePart(config.Service) .. "." .. scopePart(config.Identifier) .. "." .. scopePart(config.Provider)
    return launchOnce(setupJunkie, config, scope)
end

function Patriot:LaunchWilkins(config)
    assert(config and config.serviceId, "Config required: serviceId")
    return launchOnce(setupWilkins, config, "_Wilkins_" .. scopePart(config.serviceId))
end

function Patriot:LaunchLuarmor(config)
    assert(config and config.scriptId, "Config required: scriptId")
    return launchOnce(setupLuarmor, config, "_Luarmor_" .. scopePart(config.scriptId))
end

function Patriot:GetSavedKey()
    if Internal.Wilkins and type(Internal.Wilkins.loadSavedKey) == "function" then
        local ok, key = pcall(Internal.Wilkins.loadSavedKey)
        if ok and type(key) == "string" and key ~= "" then return key end
    end
    return loadKey()
end

function Patriot:ClearSavedKey()
    if Internal.Wilkins and type(Internal.Wilkins.clearSavedKey) == "function" then
        pcall(Internal.Wilkins.clearSavedKey)
    end
    return clearKey()
end

return Patriot
]=====]
local LICENSE_SRC = [=====[-- ============================================================
-- 卡密授权客户端（Luau）
-- 放在〔客户端脚本入口位置〕：受保护 loader 的最上面（同一个 chunk）。
-- 运行后会把 getgenv().__APB_MG 设成服务端下发的发布主密钥，
-- 下面的受保护 loader 再读这个值解密，所以 MG 不再写死在文件里。
-- ============================================================
local BASE = "https://license-api.18300463830.workers.dev" -- 例：https://xxx.workers.dev（不要带结尾斜杠）

if type(BASE) ~= "string" or BASE:sub(1, 4) ~= "http" then
  error("[license] 请先把 BASE 改成你的 Worker 地址，例如 https://xxx.workers.dev")
end
BASE = BASE:gsub("/+$", "")

local HttpService = game:GetService("HttpService")
local function JSONEncode(v) return HttpService:JSONEncode(v) end
local function JSONDecode(s) return HttpService:JSONDecode(s) end

local function getenv_table()
  if type(getgenv) == "function" then
    local ok, g = pcall(getgenv)
    if ok and type(g) == "table" then return g end
  end
  return _G
end
local G = getenv_table()

-- ============================================================
-- 内联加密模块：SHA-256 + RSA(PKCS#1 v1.5) 验签 + base64url
-- （和 client/crypto.luau 相同；内联是为了单文件直接运行）
-- ============================================================
local CRYPTO = (function()
  local bit32 = bit32
  local band, bxor, bnot, rrotate, rshift = bit32.band, bit32.bxor, bit32.bnot, bit32.rrotate, bit32.rshift

  local K = {
    0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
    0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
    0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
    0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
    0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
    0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
    0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
    0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2,
  }
  local function u32(x) return x % 4294967296 end

  local function sha256(msg)
    local h0, h1, h2, h3 = 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a
    local h4, h5, h6, h7 = 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19
    local len = #msg
    local bits = len * 8
    local padLen = (55 - len) % 64
    local lenBytes = string.char(0, 0, 0, 0,
      math.floor(bits / 16777216) % 256, math.floor(bits / 65536) % 256,
      math.floor(bits / 256) % 256, bits % 256)
    local data = msg .. "\128" .. string.rep("\0", padLen) .. lenBytes
    for off = 1, #data, 64 do
      local w = {}
      for j = 0, 15 do
        local a, b, c, d = string.byte(data, off + j * 4, off + j * 4 + 3)
        w[j] = a * 16777216 + b * 65536 + c * 256 + d
      end
      for j = 16, 63 do
        local x, y = w[j - 15], w[j - 2]
        local s0 = bxor(rrotate(x, 7), rrotate(x, 18), rshift(x, 3))
        local s1 = bxor(rrotate(y, 17), rrotate(y, 19), rshift(y, 10))
        w[j] = u32(w[j - 16] + s0 + w[j - 7] + s1)
      end
      local a, b, c, d, e, f, g, h = h0, h1, h2, h3, h4, h5, h6, h7
      for j = 0, 63 do
        local S1 = bxor(rrotate(e, 6), rrotate(e, 11), rrotate(e, 25))
        local ch = bxor(band(e, f), band(bnot(e), g))
        local t1 = u32(h + S1 + ch + K[j + 1] + w[j])
        local S0 = bxor(rrotate(a, 2), rrotate(a, 13), rrotate(a, 22))
        local maj = bxor(band(a, b), band(a, c), band(b, c))
        local t2 = u32(S0 + maj)
        h = g; g = f; f = e; e = u32(d + t1)
        d = c; c = b; b = a; a = u32(t1 + t2)
      end
      h0 = u32(h0 + a); h1 = u32(h1 + b); h2 = u32(h2 + c); h3 = u32(h3 + d)
      h4 = u32(h4 + e); h5 = u32(h5 + f); h6 = u32(h6 + g); h7 = u32(h7 + h)
    end
    local out = {}
    for _, v in ipairs({ h0, h1, h2, h3, h4, h5, h6, h7 }) do
      out[#out + 1] = string.char(
        math.floor(v / 16777216) % 256, math.floor(v / 65536) % 256,
        math.floor(v / 256) % 256, v % 256)
    end
    return table.concat(out)
  end

  local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
  local function b64uDecode(s)
    s = s:gsub("-", "+"):gsub("_", "/")
    local out, buf, bits = {}, 0, 0
    for i = 1, #s do
      local c = s:sub(i, i)
      if c == "=" then break end
      local v = B64:find(c, 1, true)
      if not v then error("bad base64") end
      buf = buf * 64 + (v - 1)
      bits = bits + 6
      if bits >= 8 then
        bits = bits - 8
        out[#out + 1] = string.char(math.floor(buf / 2 ^ bits) % 256)
        buf = buf % 2 ^ bits
      end
    end
    return table.concat(out)
  end
  local function hexDecode(s)
    return (s:gsub("%x%x", function(h) return string.char(tonumber(h, 16)) end))
  end
  local function hexEncode(s)
    return (s:gsub(".", function(c) return string.format("%02x", string.byte(c)) end))
  end

  local BASE_NUM = 65536
  local function bytesToLimbs(b, L)
    local t, nb = {}, #b
    for i = 1, L do
      local lo = b:byte(nb - (i - 1) * 2) or 0
      local hi = b:byte(nb - (i - 1) * 2 - 1) or 0
      t[i] = hi * 256 + lo
    end
    return t
  end
  local function limbsToBytes(t, L)
    local out = {}
    for i = L, 1, -1 do
      out[#out + 1] = string.char(math.floor(t[i] / 256) % 256, t[i] % 256)
    end
    return table.concat(out)
  end
  local function geqLimbs(a, b, L)
    for i = L, 1, -1 do
      if a[i] ~= b[i] then return a[i] > b[i] end
    end
    return true
  end
  local function subLimbs(a, b, L)
    local borrow = 0
    for i = 1, L do
      local v = a[i] - b[i] - borrow
      if v < 0 then v = v + BASE_NUM; borrow = 1 else borrow = 0 end
      a[i] = v
    end
  end
  local function invMod16(n0)
    local x = 1
    for _ = 1, 5 do x = (x * (2 - n0 * x)) % BASE_NUM end
    return (BASE_NUM - x) % BASE_NUM
  end
  local function montMul(a, b, n, n0inv, L)
    local t = {}
    for i = 0, 2 * L do t[i] = 0 end
    for i = 0, L - 1 do
      local ai, carry = a[i + 1], 0
      for j = 0, L - 1 do
        local acc = t[i + j] + ai * b[j + 1] + carry
        t[i + j] = acc % BASE_NUM
        carry = math.floor(acc / BASE_NUM)
      end
      local k = i + L
      while carry > 0 do
        local acc = t[k] + carry
        t[k] = acc % BASE_NUM
        carry = math.floor(acc / BASE_NUM)
        k = k + 1
      end
    end
    for i = 0, L - 1 do
      local m = (t[i] * n0inv) % BASE_NUM
      if m ~= 0 then
        local carry = 0
        for j = 0, L - 1 do
          local acc = t[i + j] + m * n[j + 1] + carry
          t[i + j] = acc % BASE_NUM
          carry = math.floor(acc / BASE_NUM)
        end
        local k = i + L
        while carry > 0 do
          local acc = t[k] + carry
          t[k] = acc % BASE_NUM
          carry = math.floor(acc / BASE_NUM)
          k = k + 1
        end
      end
    end
    local res = {}
    for i = 1, L do res[i] = t[L + i - 1] end
    -- CIOS 的结果可能多出一个 B^L 进位（t[2L] ~= 0），必须一起判断
    if t[2 * L] ~= 0 or geqLimbs(res, n, L) then subLimbs(res, n, L) end
    return res
  end
  local function r2mod(n, L)
    local x = {}
    for i = 1, L do x[i] = 0 end
    x[1] = 1
    for _ = 1, 32 * L do
      local carry = 0
      for j = 1, L do
        local v = x[j] * 2 + carry
        x[j] = v % BASE_NUM
        carry = math.floor(v / BASE_NUM)
      end
      if carry > 0 or geqLimbs(x, n, L) then subLimbs(x, n, L) end
    end
    return x
  end
  local function powMod(baseBytes, eNum, n, L)
    local n0inv = invMod16(n[1])
    local R2 = r2mod(n, L)
    local a = bytesToLimbs(baseBytes, L)
    local one = {}
    for i = 1, L do one[i] = 0 end
    one[1] = 1
    local aM = montMul(a, R2, n, n0inv, L)
    local rM = montMul(one, R2, n, n0inv, L)
    local bits, ee = {}, eNum
    while ee > 0 do bits[#bits + 1] = ee % 2; ee = math.floor(ee / 2) end
    for i = #bits, 1, -1 do
      rM = montMul(rM, rM, n, n0inv, L)
      if bits[i] == 1 then rM = montMul(rM, aM, n, n0inv, L) end
    end
    return limbsToBytes(montMul(rM, one, n, n0inv, L), L)
  end

  local DIGEST_INFO = "\48\49\48\13\6\9\96\134\72\1\101\3\4\2\1\5\0\4\32"

  local function rsaVerify(nB64u, eB64u, msg, sig)
    local nBytes, eBytes = b64uDecode(nB64u), b64uDecode(eB64u)
    local k = #nBytes
    if #sig ~= k or k < 64 then return false end
    local L = math.ceil(k / 2)
    local eNum = 0
    for i = 1, #eBytes do eNum = eNum * 256 + eBytes:byte(i) end
    if eNum < 3 then return false end
    local n = bytesToLimbs(nBytes, L)
    if n[1] % 2 == 0 then return false end
    local sigLimbs = bytesToLimbs(sig, L)
    if geqLimbs(sigLimbs, n, L) then return false end
    local m = powMod(sig, eNum, n, L)
    if #m > k then m = m:sub(#m - k + 1) end
    local h = sha256(msg)
    local t = DIGEST_INFO .. h
    local psLen = k - #t - 3
    if psLen < 8 then return false end
    return m == ("\0\1" .. string.rep("\255", psLen) .. "\0" .. t)
  end

  return {
    sha256 = sha256, b64uDecode = b64uDecode,
    hexDecode = hexDecode, hexEncode = hexEncode, rsaVerify = rsaVerify,
  }
end)()

-- ============================================================
-- HTTP / 工具
-- ============================================================
local httpRequest = (syn and syn.request) or (http and http.request) or http_request or request
if type(httpRequest) ~= "function" then
  error("[license] 当前执行器没有可用的 HTTP 函数（request / http_request）")
end

local function nowMs()
  return math.floor(os.time() * 1000)
end
local function nonce()
  local r = math.random(0, 2147483647)
  return string.format("%08x%08x", r, math.floor(os.clock() * 1000000) % 2147483647)
end
local function httpJson(method, path, body, token)
  local headers = { ["Content-Type"] = "application/json" }
  if token then headers["Authorization"] = "Bearer " .. token end
  local ok, res = pcall(httpRequest, {
    Url = BASE .. path,
    Method = method,
    Headers = headers,
    Body = body and JSONEncode(body) or nil,
  })
  if not ok or type(res) ~= "table" then return nil, "http_fail" end
  local ok2, data = pcall(JSONDecode, res.Body)
  if not ok2 or type(data) ~= "table" then return nil, "bad_json" end
  return data, nil
end

local function deviceId()
  local parts = {}
  local ok, hw = pcall(function() return gethwid and gethwid() or nil end)
  if ok and hw then parts[#parts + 1] = tostring(hw) end
  local ok2, cid = pcall(function()
    return game:GetService("RbxAnalyticsService"):GetClientId()
  end)
  if ok2 and cid then parts[#parts + 1] = tostring(cid) end
  if #parts == 0 then
    local ok3, uid = pcall(function() return game:GetService("Players").LocalPlayer.UserId end)
    parts[#parts + 1] = "uid:" .. tostring(ok3 and uid or "unknown")
  end
  return CRYPTO.hexEncode(CRYPTO.sha256(table.concat(parts, "|")))
end

-- 验签：token = v1.<payload>.<sig>，签名内容 "v1.<payload>"
local function verifyToken(token, pub)
  local p, s = tostring(token):match("^v1%.([%w%-_]+)%.([%w%-_]+)$")
  if not p then return nil end
  local ok = CRYPTO.rsaVerify(pub.n, pub.e, "v1." .. p, CRYPTO.b64uDecode(s))
  if not ok then return nil end
  local ok2, data = pcall(JSONDecode, CRYPTO.b64uDecode(p))
  if not ok2 or type(data) ~= "table" then return nil end
  if type(data.exp) ~= "number" or data.exp <= nowMs() then return nil end
  return data
end

-- ============================================================
-- 流程
-- ============================================================
local pub = nil
local device = nil

local function doLogin(code)
  local r, err = httpJson("GET", "/api/pubkey")
  if not r or not r.ok then return nil, err or "pubkey_fail" end
  pub = r
  r, err = httpJson("POST", "/api/login", { code = code, device = device, ts = nowMs(), nonce = nonce() })
  if not r then return nil, err end
  if not r.ok then return nil, r.error or "login_fail" end
  local payload = verifyToken(r.token, pub)
  if not payload then return nil, "token_invalid" end
  if payload.device ~= device then return nil, "token_device_mismatch" end
  return {
    token = r.token, sk = r.sk, mg = r.mg, exp = r.exp, payload = payload,
  }
end

-- 单次心跳；成功返回 true，并把新 token / 新会话密钥写回 getgenv()
local function heartbeatOnce()
  local r, err = httpJson("POST", "/api/heartbeat",
    { device = device, ts = nowMs(), nonce = nonce() }, G.__APB_TOKEN)
  if not r then return false, err end
  if not r.ok then
    G.__APB_REVOKED = true
    return false, r.error or "heartbeat_fail"
  end
  local payload = verifyToken(r.token, pub)
  if not payload then
    G.__APB_REVOKED = true
    return false, "token_invalid"
  end
  G.__APB_TOKEN = r.token
  G.__APB_SK = r.sk
  G.__APB_LICENSE = payload
  return true
end
G.__APB_HEARTBEAT = heartbeatOnce

-- 设备绑定接口示例：给当前卡密绑定一个新设备指纹（受 max_devices 限制）
local function bindDevice(newDevice)
  local r, err = httpJson("POST", "/api/bind", { device = newDevice or device }, G.__APB_TOKEN)
  if not r then return false, err end
  if not r.ok then return false, r.error or "bind_fail" end
  return true
end
G.__APB_BIND = bindDevice

-- 主动重新下发会话密钥（心跳也会自动轮换）
local function refreshSessionKey()
  local r, err = httpJson("POST", "/api/sessionkey", { device = device, nonce = nonce() }, G.__APB_TOKEN)
  if not r then return nil, err end
  if not r.ok then return nil, r.error or "sessionkey_fail" end
  G.__APB_SK = r.sk
  return r.sk
end
G.__APB_REFRESH_SK = refreshSessionKey

local function startHeartbeat(interval)
  local spawn = (task and task.spawn) or function(fn) fn() end
  local wait = (task and task.wait) or function() end
  spawn(function()
    while not G.__APB_STOP and not G.__APB_REVOKED do
      wait(interval or 30)
      local ok, why = heartbeatOnce()
      if not ok then
        warn("[license] 心跳失败: " .. tostring(why))
        G.__APB_REVOKED = true
        break
      end
    end
  end)
end

-- ============================================================

-- ============================================================
-- Patriot UI 接入：不再从 __APB_CARD 读取，改为 Verify(key)
-- ============================================================
local function mapError(err)
  local e = tostring(err or "")
  if e == "invalid_card" then return "KEY_INVALID" end
  if e == "expired" then return "KEY_EXPIRED" end
  if e == "device_limit" or e == "concurrent" then return "HWID_MISMATCH" end
  if e == "card_banned" then return "KEY_BLACKLISTED" end
  if e == "card_disabled" then return "KEY_INVALIDATED" end
  if e == "replay" then return "RATE_LIMITED" end
  if e == "bad_ts" then return "ERROR" end
  return "ERROR"
end

local function verify(code)
  if type(code) ~= "string" or #code < 8 then
    return { valid = false, error = "KEY_EMPTY" }
  end
  if type(loadstring) ~= "function" then
    return { valid = false, error = "ERROR", message = "loadstring unavailable" }
  end
  device = device or deviceId()
  local session, err = doLogin(code)
  if not session then
    return { valid = false, error = mapError(err), message = tostring(err) }
  end
  G.__APB_DEVICE = device
  G.__APB_TOKEN = session.token
  G.__APB_SK = session.sk
  G.__APB_LICENSE = session.payload
  G.__APB_MG = CRYPTO.hexDecode(session.mg)
  G.__APB_REVOKED = false
  G.__APB_CARD = code
  startHeartbeat(30)
  return true
end

return {
  Verify = verify,
  GetDevice = function() return device or deviceId() end,
}
]=====]
local PAYLOAD_SRC = [=====[-- protected loader
local bx
if bit32 and bit32.bxor then bx = bit32.bxor else bx = function(a, b) local r, bt = 0, 1 while a > 0 or b > 0 do if (a % 2) ~= (b % 2) then r = r + bt end a = math.floor(a / 2) b = math.floor(b / 2) bt = bt * 2 end return r end end
local _accd2a6c = (function() local g = (type(getgenv) == "function") and getgenv() or nil local k = g and g.__APB_MG if type(k) ~= "string" or #k < 16 then error("no license _23da73f7") end return k end)()
local function _426959ad(_f08491ad, n)
  if bit32 and bit32.lrotate then return bit32.lrotate(_f08491ad, n) end
  local m = 4294967296
  local p = 2 ^ n
  return ((_f08491ad * p) % m + math.floor(_f08491ad / (m / p))) % m
end
local function _222bbd3e(_f08491ad, y)
  if bit32 and bit32.bxor then return bit32.bxor(_f08491ad, y) end
  return bx(_f08491ad, y)
end
local function _a1bee22a(tag, a, b)
  return _accd2a6c .. tag .. string.char(a % 256, math.floor(a / 256) % 256, b % 256, math.floor(b / 256) % 256)
end
local function _82d16abb(_23da73f7, _3461d26c, _f2b3fbe3)
  local lrot = (bit32 and bit32.lrotate) or function(_f08491ad, n) return _426959ad(_f08491ad, n) end
  local xr = (bit32 and bit32.bxor) or bx
  local _319c3f88, _a1f7ccf5 = {}, {}
  for i = 0, 7 do
    local o = i * 4
    local b1, b2, b3, b4 = string.byte(_23da73f7, o + 1, o + 4)
    _319c3f88[i] = b1 + b2 * 256 + b3 * 65536 + b4 * 16777216
  end
  for i = 0, 2 do
    local o = i * 4
    local b1, b2, b3, b4 = string.byte(_3461d26c, o + 1, o + 4)
    _a1f7ccf5[i] = b1 + b2 * 256 + b3 * 65536 + b4 * 16777216
  end
  local _86244171 = {0x61707865, 0x3320646e, 0x79622d32, 0x6b206574,
    _319c3f88[0], _319c3f88[1], _319c3f88[2], _319c3f88[3], _319c3f88[4], _319c3f88[5], _319c3f88[6], _319c3f88[7],
    _f2b3fbe3 % 4294967296, _a1f7ccf5[0], _a1f7ccf5[1], _a1f7ccf5[2]}
  local _f08491ad = {}
  for i = 1, 16 do _f08491ad[i] = _86244171[i] end
  local function _f9404a27(a, b, c, d)
    _f08491ad[a] = (_f08491ad[a] + _f08491ad[b]) % 4294967296
    _f08491ad[d] = lrot(xr(_f08491ad[d], _f08491ad[a]), 16)
    _f08491ad[c] = (_f08491ad[c] + _f08491ad[d]) % 4294967296
    _f08491ad[b] = lrot(xr(_f08491ad[b], _f08491ad[c]), 12)
    _f08491ad[a] = (_f08491ad[a] + _f08491ad[b]) % 4294967296
    _f08491ad[d] = lrot(xr(_f08491ad[d], _f08491ad[a]), 8)
    _f08491ad[c] = (_f08491ad[c] + _f08491ad[d]) % 4294967296
    _f08491ad[b] = lrot(xr(_f08491ad[b], _f08491ad[c]), 7)
  end
  for i = 1, 10 do
    _f9404a27(1, 5, 9, 13); _f9404a27(2, 6, 10, 14); _f9404a27(3, 7, 11, 15); _f9404a27(4, 8, 12, 16)
    _f9404a27(1, 6, 11, 16); _f9404a27(2, 7, 12, 13); _f9404a27(3, 8, 9, 14); _f9404a27(4, 5, 10, 15)
  end
  local out = {}
  for i = 1, 16 do
    local v = (_f08491ad[i] + _86244171[i]) % 4294967296
    out[i] = string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
  end
  return table.concat(out)
end
local function _ef3cf7e5(_eb70889d, _8e0b878a)
  local _c8fc113b = #_eb70889d
  local _30f9beff, _f46d9af6 = {}, {}
  for i = 1, 32 do
    local j = i - 1
    local v = _222bbd3e(string.byte(_eb70889d, (j % _c8fc113b) + 1), string.byte(_eb70889d, ((j * 7 + 3) % _c8fc113b) + 1))
    _30f9beff[i] = string.char(_222bbd3e(v, (j * 29 + 17) % 256))
  end
  for i = 1, 12 do
    local j = i - 1
    local v = _222bbd3e(string.byte(_eb70889d, ((j * 11 + 5) % _c8fc113b) + 1), string.byte(_eb70889d, ((j * 13 + 1) % _c8fc113b) + 1))
    _f46d9af6[i] = string.char(_222bbd3e(v, (j * 41 + 7) % 256))
  end
  local _23da73f7 = table.concat(_30f9beff)
  local _3461d26c = table.concat(_f46d9af6)
  local _f2b3fbe3, _33c84226, _d8611f4a = 0, nil, 65
  local _567dfc47 = _8e0b878a or 0
  return function()
    while _567dfc47 > 0 do
      if _d8611f4a > 64 then _33c84226 = _82d16abb(_23da73f7, _3461d26c, _f2b3fbe3) _f2b3fbe3 = _f2b3fbe3 + 1 _d8611f4a = 1 end
      local _26a5673f = 64 - _d8611f4a + 1
      if _26a5673f > _567dfc47 then _26a5673f = _567dfc47 end
      _d8611f4a = _d8611f4a + _26a5673f
      _567dfc47 = _567dfc47 - _26a5673f
    end
    if _d8611f4a > 64 then _33c84226 = _82d16abb(_23da73f7, _3461d26c, _f2b3fbe3) _f2b3fbe3 = _f2b3fbe3 + 1 _d8611f4a = 1 end
    local c = string.byte(_33c84226, _d8611f4a)
    _d8611f4a = _d8611f4a + 1
    return c
  end
end
local function _ae2090ec(tag, a, b, n)
  local st = _ef3cf7e5(_a1bee22a(tag, a, b), 32)
  local t = {}
  for i = 1, n do t[i] = string.char(st()) end
  return table.concat(t)
end
local function _57a00403(tag, a, b)
  local s = _ae2090ec(tag, a, b, 4)
  local b0, b1, b2, b3 = string.byte(s, 1, 4)
  local v = b0 + b1 * 256 + b2 * 65536 + b3 * 16777216
  return (v % 2147483646) + 1
end
local function _fccd75de(seed)
  local st = seed % 2147483647
  if st <= 0 then st = st + 2147483646 end
  return function(n) st = (st * 48271) % 2147483647 return st % n end
end
local _2b420219 = {}
for i = 0, 255 do _2b420219[i] = string.char(i) end
local _31faf2a7 = {}
for a = 0, 63 do
  local row = {}
  for b = 0, 63 do row[b] = bx(a, b) end
  _31faf2a7[a] = row
end
local function _1b54cdaa(...) return {n = select("#", ...), ...} end
local unpack = table.unpack or unpack
local _d799906d
do
  local ok, e = pcall(function() return getfenv() end)
  if ok and type(e) == "table" then _d799906d = e end
  if not _d799906d then
    local g = (type(_G) == "table") and _G or nil
    if g then
      local _5c453fea = g[string.char(103, 101, 116) .. string.char(102, 101, 110, 118)]
      if type(_5c453fea) == "function" then
        local ok2, e2 = pcall(_5c453fea)
        if ok2 and type(e2) == "table" then _d799906d = e2 end
      end
    end
  end
  if not _d799906d then _d799906d = _G end
end
local _894a4bbf = {}
  _894a4bbf[1] = "╞▐╠▱╘┉◒┖╆┨◰◔╚◙▞┍▟◬╒┌░◆▅╍△◁▇◑▸┉╾╼┘╹◪┼▪◘╔▞◺┮┻◭╊▓╱▀☀▢▜╚▏┼╛●╢◔◈◙┵╲╨┥╌┓◭◛╚▭◶▋╼┋◛╈┷▧▰┞▣▐◜┨┫╘▴○╆┐┫┲╭▌┿▢┿│▅╀▤◌┞◆└◌▲┊┰▓╚◫▹╘△◶╉╸╜╎┧▮┍◭▿┐╊△┷◂▲☀╔┽▭□╉◱┽▿╪┗╈╢◇┃╙┧┗╣▜▛┌┘╤╅╪╷◼╠┑▢◅●◔◐◐╤╷┇▇╜▽┕═◓▬┆╿▬╹╏▾◑◁□╫╚╠◅╎▃┖╢┤┬╲╟▱◬▼▱▗┠╥▢▔▨╿╬╆◂◢╈╷╚▮▌╂┛┕△▗◝└◨╱◎╆┉┸┠╡◦╼╎▟◔╄◅◆┃▹◼┤┨┘┰◿╽▱╪◚┞╜╭◫┱╼▕▔╨┚╇◊▒▞┛╩▵┻◁◛┯▚▸╉╱┢◆▁┮╧┞◜△┊┪◾┗▊△┎◦▌╆╵▎▵╧┞▊━◍▭┽┚▻╽╭┥□►▰◂◫╱┸├▚┮◻┣┒▎◞┩╂┟▾▮╀◛▂◃┍◾●◍▌◳╯╈┿╳╪◆╗╙╈▒╂┶┲"
  _894a4bbf[2] = "◭▋◯┐◒▛◗┦┨├▽▊◣┛◞╕╲┻◕◗▿▸◸┽◷┙┒╗╶◚◜┳◼╧┒▲╄╎◧◞┛╣┾╾▋┌┪◷◣┓◼◻◢╨◼◪│▤◜◛╯◇◸┌╩▝┓◊◼╬╓▂◴▎╩░◪◃═▗◔◀╯▁▿▿╏┎┶◁▥◒▘╸▛▱◓┺╦┽╉╰◯╲◿╫╲╛▤▸┊◗▚╨◈◹▿◑╼▂╖╓☀▬◩◺╴╤◪▕▆┙■┋▨▴◡◙◲◂╨◝◷◅┄╝╂◮▮◎╀┒╻┪┥◸╺◸╮▉╥▰▙◙▆▖┸◒▵◥┍┎◙┚┳┸┾◆┰╏○█◡▽┾▞◠◧◝╇◬╢┨┆◐◽╦┐◻╀╉△┄┙▋╈◗▖╈╶╭╀▐┿▲◝☀▹◼▷▝╪╭┚╄┝▼◯╂╅▎╰╎┄▼┟╩◚▄▿◫╂╢═╇╈▮▗┱╄◜▧◇┨▔◦╗╞◽┟┝╗▐╕◼◒◨▎◪┛☀◹╪▆◒╥▒◣┥▐┦◎◂┲▦║╘▼◒▘▶┝▪◻┾┿▲▄◯┯▃▟╝╦▛╲┨▬◡║◅╕◪◳╚▸▆┟╶┥╄┿◥┟┘◰▮┷◗◇◷▮╎╎╀┧┒◟╈┈┩┸┺◀╲┗┵▹▻┟◊◆◈╜"
  _894a4bbf[3] = "┸━╴▀┈◆╿▋┡◭┻╇╷◈▇○◲◭◃╶┓▕╒▰╀◟┟▸◰◀═╺◱┍▋┓□┟┦╞◿╸╰▥☀╟┽▓▆◧┟◛╟╛►◨◪┎▅▶◖◬╉║┄▼┊├▛▬●╽▍▏◬╮┇▼└▨◅┇╹△╃▅╣╈╃┩┩╾◁●╀▕◻◣╎◍▶│┴░═◺▞▗▊┷┶╕○○▶▴◐░▟╁┽╂◒┊┟△╾┊◖╎◕▰┐▙▖┉▉◽◿◊▕┧┵◰■━┳╏▸◔◘┲◽◉◾═◘┰╳┇┢◮◆╗╹╵┾▮◓◁▉◪┒▱╼└┵┮┿◅▯◝╸▴▅◘▵▐┒▴╈▭■◸┝╰┆┹┃▋◩┲├╎▽►▬◉◢◲◁├╖┅┗╾╟▶◅◹┝◈▾╖◟║▮╙┱╞╾╁▪╽◺▩╌◀◎◖╽◜◃▝▁▚┗╯├▙╘▝╷◫┸┺┫┊◂▼▍◫│◥◄┣┃◆┠◻╚▣▐▋▽▌╔╖╂╡◤▻╿◕╘┫┙╔║▃▴◙◜╈╉━╛╗┷□◒▟▁◰╍━╌▻┽▽┨□▀▖┏╯◬●▯╚■┞┉╬╏╘◌╭┇◎╻┇◘╤▄╇◦┪╡◆◥╎╭░┱▎┼▻◨╤┕┢╔▾"
  _894a4bbf[4] = "┘▕╧┲┖┣┻▭┛┕◬╴╆◠◩┼┷╄└○╧▚╷┉╱▃┎┑┝╦◔►◘◝┶╳╗◂▚└▍▬┦▊┗█┤╌┤╏◰▙◹◩┦┊╆◚▰◨╄╂▦▷◐╲┬╅◍▉▥╹┟◿▴◹▨◑╡╧◔▩╘◜◯╥▵◉╌◡╴┫▏┬◤╓◑╤╀▪◭◻╎┹╓╝┋┏◵▿◩◡╝╼▾┈▜◷▿▏╵╒╊╽▀◄▔┃╂▲╁▝┍◧┋┢┊╺◦◥◬┈┎▒▭▝╎▐◻╅╟▍│▨▅◇▱▛╞◘╴◵┇▿┎◥┑┫┥╿╇☀┢◚▏◞╓┮┋╳◧▞◤╖┣╣╜▥◟◻╮╪╒▃┄▚▨◽╓▌┪◟╫▅◗►▷▗▫╎╶▏╭╙◍╝◨╾◝◗◊╀┓◀▶▃◫┧▇◗▾┙╅╢█┣┱▹┾┳▪◐╋▂▞╌◔┘◀▸◚▹◠▓▚╬◭┦◷◅▖╠┦╈╟▽◧╁█□◺◈▀╛╵░▮◝◺╎◛◰◥╞┰◺▲╭╪┗╘═╮▊▼▶▭╕◀◀╀▸┱◬◖┄◄━╅┷╂►┆◮┧▿╥▝▓┟┹◀╹▽╂◈▧▻┲▁┚┑▻▪┿╮╠╿▱╗┒▙╗╓╬╏┅┗╜╤╣◁◸▁"
  _894a4bbf[5] = "╅◶╞╀╆▧▒◬╲╰●►▿╙△▊▄▙╘│┑▰┗◽▃◖╚◀◭╡◙╞◩◎╽◍╯▩╓╠▀▲◛▾▶▚┑▽◄◧╣▀▙▘┟╟╨▵◰╯╼┨◬◲☀▣◘◴╘┪▘◂◚┹◜╭╮◨┉▯◣▘△▙◕╤▄╲╶█▔■◺┏◍╔◤╂▬●░┡◝◼╴◩┇│▶◁╊╳┙┱║╧▪┿╡┻□╼┦╜▵▹◜╁◖╧▌┩◅▩┋┓╼┱◊━╈▬◿┸╛┩◅╇┭▿╠◔╈▊╺◛┟┻┇╤◥▙▹┛◗◟☀▏▅▸┮┃◐▭◞◼◽╰╁◳▕▸▔◴╠▲◉╏┨┵┧┩┰┞▤▜┑◑░◔◃╉╍┹▓▴▸◖╁▌▕╟╼╡◂◤◤┿▴┦▿┦╯┎▀◒╘╁◌◂◦╄╬▔◸╁◤╠▞┞▬◒┍◐◕▿▄╳◼║╄▝◪◜┰╽┐┫▽╱▘◒▾▓╰◰□╯┓╟▞◀┌▩╎□▂▙│◗◔▤┢◒▰▔▧╴╖╗━┨┅◌╪┍┳┌┥□╦◸◉┬╫◸▗◿╭◒▦◁☀╸▁┻┐┿◙●◇┛◤┏╌┾▲┤◡┯◨╟┓┎▭◞◦◉┮◅╼▸░▖┆╵┫▧╘▯╛◇╗┇"
  _894a4bbf[6] = "▃◔◡◣▶╳▟◗▨╂◴◣└▇╧═╘◎┟◅╃┯┊╣┴╔◌┯◼╥▓▅┨╊┫▇◲▷┲◺╒╬▼╯╍◒┽▿◽▏╢◵◍┈┐◞╺◧▄╸┤┵└◹▂△▧▖◉◠▙╫◃◣▻╓█◫╚╳╗◀◐┵▊◲◡◵▿■▂╷┥╺┼╗◊╙◰▒▛├╣┨└▐▃◽━◌◼┥△╞■┒▒◐▜▘▏▄▮┨╢╯╄▏◽◂◟╹◌◅◔╧▖┯▌╖┆▎┩◨▜█▻│◎◮┡╥◟◼▞▙┭┝┆┒◴▄┃◙┻△◝■◮┢╖▞▁╔┾◺╭╀▙╧╢▔▕▯▸◚┭╨▶═○◿▊┾◯◁╢╙▢▾╔┋▅▊┤○┪▰┚░▽◡┢├┎▋▦◣║┳◙▶┴┩◜◵╮◜▵╩▆○╁╌╂◂▥◍┩▅╬├╯═┘╮▻╰▉═╇◑╗╙┙┺═━╊╸╔┩◛┟▬▅┭■▝◰┳◲╦┩╅◟┏╵╚╳┣◭◈◁□┟╩▐╪┲▪▇╠▞◪▪◃▆╠▊◮►◤△▇┃┆●▊►╪◠▎┫◶╆╨╄╋┾▌◓◮┱▱┛┛▥▄╺╕╨║░▫╣▔▖╛┕◕┡◴◇╾◒▦▲◷┠●┏▧○"
  _894a4bbf[7] = "▸◐▫◶┞┭┭▐╅┚●▌┨╰▔│▨╎┪▬┚╻╫◿◃┒╴┾◶▢┰╜▕┴◠◜║┍▿┦╹▲┦▀◤◓╋▭◩◌╍◖◖┑╆╶┽╤╛▕▆┪┰╔╒▆╟◎╓┉◷┸▯◚◆╭◴◠◥╨╱◀┸╫┒◎▧╪┚╁╦┋◸◪▘◲◷◀┎╼◣┺▛┎└┕┰┼◉┮╕▥▞◃▪┥△◼▢║◊┼╇┽◘◭╔╅╗╨╋▄╞▕▌╋▴┥▶╦▸◄◨┯▝┟┾╹┩┆┞╞▮▞▫◊╻◥◦┴◪▮▧╨┹▧▬╤▢◭◼╿┄╌╼▏┎▷◱◧▗┕╤╰┞▃╷╇╁╰▟▝◖◓┙▪║╣╀╩╫╃▨┃╀╦┩◈╭╁◩▻▢▆╳▯◄◙◙◾┈◂◙┤╧▽┏╖╈▞┑╟┅╚◸┷┒╪┩◻└◳▃╺▍▣◀◱╒▇◪▚◮▆▫┷╉╏◠▋▆┖┌►▖╤╞▎◩┬▣├╷▪═┡┄╍┣▤┸┷┌┸▌▁◔▢◌◡▾◇◝╕▖╇▿╼╟◧◚▿▋▚►◸┌▔╴┯┄▌┿◵◹╣┦╶┤▃◇▞▫▢┆┸┌▮◯▯┫◴╢╁┯◰▲▅◟▟┼┢╞╊◒╯◴▯▩┼▰╽▁◚"
  _894a4bbf[8] = "┕■▧╹┘◨╈│◃◑◄▐◙◫◴┉▿◅┐╛▚╁▽│╖╊▝▍┆◛◹╫╆▲▰╫▘┯◅◖▭┋╙╖◆╠▧◱▊▫▹└◌▼┴▇┡╆╥╁┋▴▆╇▾┤▛╬▐◬▱│◕◂┠┽╟┐┕╽▗╾╣▻╦▷╭◐□╛◕╘┢◥┐▝┎◤┢╙┑┓┗┵╳┏☀┭◡┥┃◉◪┲◴┱◁┒◙◄◧▚╊◀▦╭▎╿▗┚┵◸┡◝◊◧╜▕◄┟╜▧◠▸├╒◓◃┽╫└◹▦╆┧┋┸▢┧▿▒╺╃┞┤▔╈╇▬┅▅◵◗┧□░▹╮┓┅┍◩┠▇▉▕╒└◣▊◀╉╖╽▨▘▩║╍▁━▍█▪▱╇╒◃◾◂╫┓◺◣◂╕╉┴┏┗┃┶░▃╼◭┙◁▏◿╋╌╈◯◼▶▌◦◨◴┠◑╄┌┙╯╎◅▜▧▸╦╟▧┱┩◦◬╟◝┠▹┺┾◺▨╴╳┒┯◼◵◿╺╬┿▶◿╖◣▦◾▏▟╄╽╗┒┊╱┝◽┄╞◼◒╹┅╭▀┖┞╗◿┩┮◂╽▟▱◿◈╾▅╣▽╸┚◹◱┥◦┞╾┦▓☀◰╚┈◟◲╩╖╩◱◃◛┆╎╎┱┲◉╉└▒▌◄╜▼◭◥┃"
  _894a4bbf[9] = "╧┨▴┻▨┣┝▭░▻▞▐█◽┄▔◧▛◳◍┓▿◰┄◥╦◉║╂┫◹▙▶◽╄▹╃▋◮▚┆╳▇▜▂□▏◼◈┈├╧□╽╯◷▸╈▆╍▮╚┗◤◼◻╽╥◇►▾╷▵◳╆┡╖┇┺┙╨╫▋╴◀┧┮◟▕╻┚┸■╟◓╝◷┴┴◂▩▗▔▁┽╂◑╃◸┑╳▗◹╉◓◔▏┇■▹◄╮╎◇┛╥╉▐┺▌╆◩◼▝┠▶╤┍◝▍◸◤◹╸◱▧▋▢◷☀┧◶◺◀╒▫╍╬┘▋▧◛◙◠╢╌◮▒╩◿◥╋╲▎▝┰╳╍╲▌┕▭╽╩▬◼┉┉╕■△┦▄┴┽☀╾▷◂◐▮◍┐▟▞╂╛├▊╅╔┗╘┱╵▼◬╬□┥╊◷╈╳◹╣╶▱┇┼▮╵╭┰◿▄┳╔╸▅╄◺╱┚●▛▐◇▋╖◈◤▥╢┎▊◮▰▚┡└◃▤┤◲▟╊╹╢▌◣└┢▆▞▿└◽◺◂►▍┝┷◨╴┴╣▨┫┒╺◾▯▟╄╹◴╬◾╥◪╺◽▍█┶◣╾▋◝┺┖▆▰◓▟▖▜╶▎◇╭╜╒╨╖◲◛╎┒▔◪◻◘┬┍╘╾╞┗▣┷┑◸╤◼▨▜▻▋▏▨▖"
  _894a4bbf[10] = "◂◛┼┿◦◙╏▫┒┭┆◁◊┩╳┰┇╄╦╞╍▄┵▲◨▋═■▤◪◬╱┾┡┿▽▊▖▓┮┒╋┻┸╅▻╄│◎◢◬┏╩└◪▊╁▤▆╈╸╚┪╼◂█┧┮▁▄▓▁◀◓◩▓╻┠◁┽◒┙▢╵│╥◟▮┞╿▶╧┦◒▦╌◇┮┏◑╷▴┱◽▯╅▙━╴┻◾▤╤▤▛╅│▆◊▁┫╀┘╽│▫╁◶╊◓▘╎┏┟░▴╸╠▛▝┗╊▶╅▱◉◤◒◮▣╲┯┩◵╢┩┱┆◛▮╁╵╭│╏▅▅┘┙▐╱┉▲◪▶▓╬◁◐╦◖▛◯╋▛╺╓▎╅▶▢▬▵┦╒▋▍╷╬╜╡◐╽◤╊▹╸╬▤◴◼▀┓▬┯◷▕╃◃▾╩┏◮◣┓◪┮┄┉◻╸┇╉◥◖╍┽◿║▇△╔┥╱◻▚┮┖┒▮▁┲╀▀░▪╞◒◴╬▆╛╼╣◜├▣╜┄┉◑▃◸◮▇▸▌╠◜┻┈╅╬┱▆┑╝┸▼▸┩┆┵╟╋╤╅╋◌▦┩◙╂▟▞▛▀◥╧▕╣◳┌╩╻┋◸◁▚◷╙╇◶▪◛┊┧┸┪╣◒◵╴│▻◂☀┵╡◠┬┊╱▒◇┬▌┄╝╃╲┫├┚"
  _894a4bbf[11] = "▭▉┖╀━◎┷□▞╔┒┞┚◱▏└■┐◡◮◛◎◬▵▷△┨┽┲├▄┥╬▔┖╞■━▕═┡◂╻◶◕▸╠╘╜┋┥╓╚╃╞┿┲╛┸○╗▸┌◬▾▇╟►◎◸╓╤┴◤▷◣╰╢▖┕◟┖╊┇╠▵▁☀▗┒▮╀◲▮┌▄▶╆◞┏╆◉┺╞▨╀┃┰●◙╼┌◈┝◂▼▊◗◽▔┛◉▶◄╃┦┍◬◍┖◳┙╧◃◲╝┆│◑╽▞┠╙┯●▲●╸◊◍╻◾┗◎◂▶☀▆┾╠◺┢▩┲◮◩□◽╱▥◂◥◕╧┹◟▚╮◉◟┪╇▃┍◨╟▤╤┷╕◥▸╼▎╬╯◹╋▻╗◤◳◗╢■┟▕◅◍┙◨├╜◹◺◠┯◂┅╍╨◡■╘◟╪╡▌◗┡◼▅╳◠◟◶╥◌┎◓◥┇▓◳▃┻◯▲▁┱▭◵╞╆►▞┲◌◖☀▵▵◶╝▴◶►┃▽┟┛╩◃▀╏┦╓┉┿▌◐╠◫┲◄◌◛╍┏▨┬▴▚┻◆◫◽╧▬╵┨▜◳╆╳◀◾◨╲┚┰╎╥▕┹┟▴├╟◀╉┹▘►┡┡▸▄╛║┩╎╲╁◝╰╸▥◍▯▆┯┾◷┗▧▣▼┨▧◳╴┴▚"
  _894a4bbf[12] = "╓═▻┑╧▦╳┥║◄▜▁▮╺◓▕┉┻┎▲◁┒◚▵◍◘▖◩╷╜◨╸▬◢╶┬╱░◷◕┣◵┟┺╉◺╸▦┥╛▨▲┗▯╖▨◐╤▫┚╖┷┤◟◵╟◙○◳━◝╁┛◊┡┉◰╋┎◻╮┏▗╭┝╡◢◤┨◮┰▝■╞╖░☀▱┞◴▖┮╻╩╇▄┞▬▕╁╏◳△◱▲◮┒╼╬╶◚┻┾▢╽╏╻╧◲┈╗┬╒◅◘▁◳╍╺▻┐┢◥▱▩┰▚═┍╗▔◊▆╢▊◦◙╡╫┓╪◡╮▿◾╃▊◁╜▶═╖◕┪◻┊■◛▙◅┾▴◭╜┄╡╫◷╌◷▱╚┊╦┗┛┌◘╗▜▦▫▽╝╡◻▘┎╧║╸╛┧▞┱▰╴╫▜◱◖▟▪╜▫┥╍▟│▲╲◍╞▤┹═◄╓┟┷▊◡╡▛╚◩◳╧┙◇┉▨╂◒■╈┬▦◎▞▋▕□▟◰▐┅╂▥┦◾┈╉╢┍◍▀▋▙╧◄▝▍┎╽┒◟┛┌◚▘◫┅┽╦▙┙┽◪╌◵╮◤◗╫▨╡╬╸▵◄◂║▃◆▭╞◰┮╝□╙┎┫▣┑◑◭▖╧┘◤◭▐┬┹╒╉▘╖◾◺◰▔┤◹┩┎┙┙▲┌▵┃"
  _894a4bbf[13] = "┼━╀╚║▎╕▪╯╘╵▞◿╙◚┹▣◺◚◟┫╧╆┱╡┫╚╫◗◢▲╌╧▧▣△┵▎├▕▀┟┫╇◘╆┶☀┃◹▧▙◚╱▩╄▶▝◰◒▂□━◨◱╸╩▾┠▒▘┗◸┢╮▦┧┎▉▔┐◭◟◠◘┓▀╰▩┵◾╔╟┿╥◆▉◔╾╹╔◁╿┄╖┠▥▴▸●◭┡▨╭○┮▜◙▢┌▵◔◾┻┿▶▦╊▋◱╼◿╮┪╘◢▯▦▔◌▃╉┪┢◍▃╶◵◍▋╺╵▾◪┛┻╀░▿▁┄┦┒▃│▌╖╛▤▖◓┌►▵╼▦┱╭╻╾┓▲╝▷╺╵╅◠╵╂◧┓◺╗╬◈■▍╊◛◅┮┙▮▢┩▉□╃┱╦┨◥◺◥┾▓┧╈╲╇▃◩╥┱┞◬┵╓◖●▣▪╮◷▛◹◴▅┢☀╛◥╔┽◡╾╡╃╤┛◟┉◊┷◎╟┮╲┌╉╼□┇◻┼▍┟╍┰╸◱◵┸╥╁┈┋◻▶┥▢◸◸▘▋╫┛▣▜◠┒╱○┍┳┊┶▓╛╗▰╞◰▘◒◑╫▲╸╜○┈╒╿█╞┠▝╙└┒╗□◒▣┗◛▱█╿▘╃▩◝▤◉▶▽◳▼╥▐┱╵◐▿◖╸◢┮╞│╕"
  _894a4bbf[14] = "┯▭▟◇▼┙┲▯◓┱┤═▅╗▾▮╋▝▩┼▖◑╥◸╟◬▯◷┸╮◸◷╣┸◧╲►◗┥┬◔▏┱◮◝▾┨◕╴◨┇◕┒◍▚╳▉╵◭┄▐┭┪╵╛◐▨◍╔▊┡◕╔▰┰▊◯▫╽╹╰◙╴▵◥╻┑◤▌▚┰▆╋◢◝◈┾▓◺╮▪◣┐◐▱◠╳┶└▻┄◘╰▲━▿│▻◩┮▆◓╚▃▹◣╊◉◖▧◩┆◲▘▱▢◙╲┴▖◟▽┈╊━▃▥╣▃╵┭├◊┻▨╕╻╸▛▁▽◦┐╏░◧╺◩▯┈┌╄╖◵▦╺▉╟▅◝▲╻╀╦▹▎◒╿╇┨▀╣╟◅◅╪╠┵╉▅┋◗╟┍╢◔╹◺█╀┬◾▜▻◓┬┙┵╭▅◪◊▆◢╺┴┝▪╉┛┧╇╊◭▂╦█▯┆▶▜═╜▹◶┋◎○▰┑┥▏▤╴╽▵╟▮◁┽┒┠◳╂├╅╜┙◍■◇▀▷┃╜▒╚╛┙┡▤┪┆┍▞▍■▞▟┺│╳▨╠╨┄◫╉┪▴▚┆╢◛◥◝━▲◰╵╧▜┧▉►◕┓◊◱├◬◸┼┽◖◚▬┹◢◾◵╻╚◥╂▘◂┶┡╕▪▵╁◙▮╞╞◽◲◯◻▞○┕"
  _894a4bbf[15] = "○◐□▍╩┧▐┭▘├┴█▬▏▙╘◝┲●◡┥║┐▽┰◙┻◼╎└▓┣◕┧┋╍▐═◶◼☀◊◃╝○◨╚┋◩◭▗╶▯▿◤╃◻◦┼▎◭◡┚▉┄▗◠◕▁◧╄◇◖▁┌╹╕╿┃╊◽▒┆◘╍┲┤◉╸◒┤▟◶┱▯◵┮◬▻╅┢┅▃◧◈▞◠╫▿┮┨◅╣┯┃▫┺┪□☀◱█◘◐┻▤┳◈◛▼┖▢░╶│┃┄◫▀┳┢▀▱▸┱┣┮╿┭░▭▶╝┃╊┕▵▃■◳┖◘◫╮╢├◙◅┼┵◯▬╰╸┫▴┈◜╖┗◱┖◪┱▮◈┙╀▴◔▽▪┤▱┢◾◠╷╣▽▮◜╔▶╇◚┙┕☀►┷║╎┦◽╃┻╰▄╜◃╖▀▒▚◉┞┱◍╉▓▮▟▍╗◍┆┐║◣◴◆┐┰◣╽▇▀┃├┉╇║▞▛◒╨╓◪□╝┝▜◒►▁◴╦╪◅▩◵◛◕╓◗◓◁▐△┈╏▰▘╣▁▷╛╫┥◃▣◱┈▹▬╏▶▫┛▝▚┈◒▌┬◢┧┝◌╵▢◶○╖╱╖◕◊▌╴╋◣◐╘├▨╙┦┯◮╍╦╯╚┊┐▲◫╂◱╡┇▝▋◇┾◁├◟├▚╴╁"
  _894a4bbf[16] = "╔□┼┑╗◂╿▷╋┎┑▞▞◒☀◹┽◗┺◁◭▞┖◑┒╯▣╛◻┬☀┓╢├◈┍▮┪╮╻◶▽╊┗┱◆╒╥▿╧╌╒◃┢●▟◆║▖┊▌◳┕▁○┎┝◶╩┝◘╤╠◿┊◺┏┥▨╃▤┞┧◒╒┯╰╉◵▧┫╨┕╆║◚╰▆╿◮┸▉┱▁◻┶■▲┉┆▒┫┡╟◟┳┐╇╸▿┹▲◺╿╋┤◸▔◆┃▚┽┳┸╯▩◕╒◂╍►╝▫┓┪╳◵┛◙╆┪▭╷◦━╛●┶▮╕▴◆▰▢◠┝▻╈●◉▽▩◧◴▒╠┇◫╷▋◛▉◥▃┌◳╠┑▬◣╮┹◳╈◧◕╡╃▪▵╎┻▅┍▇┇◝┠◀▞┧┤╲╎◇┏╧╞▛◀▿▊┟◛╼┦▛◽▄◷┗◇┗╨◂◬╫╗╫┟┦╓┻┄╴╔▐┗◒◊│▮╬┹◳┇▵╙╇╘▟◞▨╏►║╩◍┟◌◎┱┫▎╃╷◥╣▖└◾╎┞┫◉▷◿┏▉┓◌┏◽◦◚┝╶▣┃◯┞◥▗┖╨┩╿╻┶╅╝┦◠┢◍┶▎□◳▲┐◨┬▧◺╚▞◸┱◭▲┈╏╔◈▻┼◹▾╎▉◪╺◰◑▟▦◠┭╵┨◿▫◪"
  _894a4bbf[17] = "╊┢◩◢◈═▐┷▄▬◅╡┃◚◐╮◜║░╩▜╚△▙┄┿▬▜◃╅▐◃┌▛╙▎┭◨┧┓▒▨◩╥╟◄◿▂╏◂┫▵▞┾┦▌◅◧┨└┻▅┦┠╛╃◍▐╘╸▅◮◻◒┋◼◌┴╉▵╉▰▮◅┸╛◘┺╁╅┢◔◁▁▩┥╓╽▻╟▆┊╟☀◲◞╳╸╾╷┧▇╠▧┨▊◆◘▍▘◶▽◫◀┾▆◲╒◟┩╘╥┞╀╇╵◐▸╳━┵◹▧▭┸▐▅◗▦╨╮╦┯╕┋╻━▟▤╭▻╸◿╚╼┺◢┯┎╬╜◹╠┖╷▪┱◗┴◇┆◣▅◡┧▲◛║┓╼└┒┛◣╯┧╏▂┑◖◅╳┃◇▜◓╀┙◭■◑▒▚▤╸◾▄◗◄◤◬╌▂▜┝┸╣☀╁█┲◰◟▗▟╼◪◙┵│┛╿◵┥╿┿◅◾◎◝┓◙▌┬╣▋┈◌┊▯▅◨├┦◢▅╺○┱┼▪▧◲┤╷◚◭╈╤□╡╭│▻╃◧◈┮◈▖┆▂┕▁▋◠╗◝╮◜◸◥┺┻╓╊◖╻◊◨▄╖┯╔╈╈┕▐┾╾╷╾◤■◓┉◜╪┷┸◵▐◮◖┉╰╿▚┳◖◸┰╊┪╪┵╣▽╻┨╞▀◿┚"
  _894a4bbf[18] = "╧╦▂▫◦╙╫┇▎◺╬◨◫□┝╤◞◭▻┬╔▤◑╆╡╡╘◩▻╵◩┅┥╅┯□┋▚▵◉▚△▝║┹╲◗◈▙◂◝╤▇▨▤┍▤▃◼╸┄╌◽▶◔▾▛▝┭◕▐▌▀╷◊▂┾▾▹◄◶┸╍╢◕░◓▷║▻◬◔▽┃┿╵├╴◧╠▧┧┈▬┰╣◀┪┷▬┶┢╶▜┝╂╟╶╃╸▐┳╸◫█╍◇▍◈╙◝◟╧▣▯◙◠┨▴╄▾┕▒╧▁◇◽◂╶╍┚◮╭◍╔╩┑◈◠◡║◹┥┛┆╟░┡╖╄┺╊▵╸▋╎┮┷◖┤◚◭▞◡◨▤◺▙▙◓◈┿▗▆╲┗■╕╪┠◪┲╘◸◇╉┉╰╫┅┼◖▇┇╽╞◜┯◘┸◢▝╞┓●◉◓╌▝▃╟╆▼▓▪╤▴┙┧╧┽┣►◱▷┖◧◿┰┧╚▯├┸▸▋◃┞╱┖╩╉◁▋┣▫▌▐╏╿╶╹☀█╻┷┻▒╱┬◺▰╄║▭▼╞▏┝┖▌◈◩■◀▊╳╼◓◹◜╀┠▜╪┍┹▊┠▜◸◗┞╥▏◼◷◔╛╓◷▀┙╸┱◲◦▧▙◛┴╬┲╜◠┥┘○◱◰◾╿╎╞╇┭▀▁▜╜◼◐╯╵"
  _894a4bbf[19] = "┻╡◃╱┒▴◠┸◻◽◯█╉┇◘◢▨┯█╘☀╀▔┎◂╼╪◛┈◖◨╖┑╲◘╆◀┲╜┛◺▷┪◵○┦╨╝◖◲▜▇◘◧┅╸▄◒▌░◫◌╇◕▭▷☀▰▣┑┝╾╙◒▫▰◠◍▬▼▆▊▌┢┐╸▸┈◱┬◃▶▿┘◐◙◢▎╇◆┚┦▵▗◬▷◤╱▣╷╙▱█◚▋┠╉◖╄◃◓┙╛┬║▏◶╮▼╘╋▧╜╭◢╽╅┭◯◺┳┗◗△▊□◧┡▦┒►┛┏▶▆╚┚▿◈═▻◊◒┒▇╤◮◁┒╷▞╘◟▴╷▣▀╣┛█╳◦◸▣◅┭◍┘╲☀╮╥┢◆┷▯▰┎▫╘◙┕┗◳◬░◂▵┤╺┪◥┥┙╰▆▣▔╦◙◴┟┧◾▽▛┣┥╛◾┋━▂▓├◓┈┺╱╹▾◉╣╘╮▱┥│╶╯┞◛█▐╡◷▛╷╠◧╡┄◻◐◣┚╓◛╾◆◠╉◷╅▓▼╥▮▩┉┬╈◣═┥┦▚◖▹╴┟▢═◂▅╫╘▬▵╽┽┴◓▔╇▴╏┝◄▻╹◄┚▰╉╟╏◉◕◨╎╳╕◢╅╜╙┄╁┊◭◂┧◐▐◍►◕▲╇╣╙◾◛◕╆◊◹╝┳┙▭▆╊"
  _894a4bbf[20] = "┃◈◅▕▚◖▌▭◘╊◿▐╫▔►╾◝╃╾╅┳◕░┓◽▵▐▊◲◒▷╃▋◂▄┈◟╏╣╴◳┝▌╪◟┟▘┖╢╺◫┱◛╋◚◱◥◩▫◫┃◖◈┹┑╢◗◡├◭◸╥╁┋◧╮╰◈┪◸▇╉┖┖╞┖▮━┿▍▱╇▘◮╷╚▫╩╼╚◷▸▗╹┓◀╞╎╱◞▪┫■◤◐▂╮◒◗▁╏┿▇▣█◯◇◛┇┤╈╥╶└╲▼┉▅◦╩▸◴╜▤▨╠△╹┷┙▢╱◐╊╗◼▤◄▷┓◓▙▪┬╨┸╎◤▔▚╴▜◁●┕▦╒▂◜▯┈▄┘◝┑╭◿╆┶┇◝╴│▐╢┵▀◾┲┟╩◑▁┋◒┼╨┄▝◳┿▸┝◞╁◈◳╿◟◎┅▐┫◱╯◼◢▥▇┷◱╣◯◞▇●☀◬╢┚╇╇◛◹▥┮╅┷▾◍▐╳▢▜┎░▜╸┝◨◴◢◚◵╌│▬┲▤◆╚◳├╁╩◵╘▮┓▋◴╘┞┚▖╷╵▴┐▼□◡▛◑╯◑▕┙┈┢▣┳╀┼▷├▮◵▨░○◄╲▏╅┱▃▻▬▘◖▼◖╜◱┒○◎◛▐┅╋┈◘╠╸◒◝▽▢◠◅▵▍▶◊┽▣▾▼◉◭◿◍"
  _894a4bbf[21] = "┠╔└━╬┱╻▶△◭┗◦┫◝╍▵▰┛┰╢┣◛◻◬╯▱▪┙╻┲┋▪◾▎╖╖◥◑◝◓┅◢◔◛╽╥╵◤☀┤┕▱┻┼╸◛╇┊◵▯┖█┫▅┨┆╥╞▐◆◔╃◣╮▯┾╓◛◟◳▋╫┸◖╭╜▶╁┭◒▏◨║◢▅┹▍◙┳◿┏╾┚◓┰▝▦┨▄▸╏┾▪☀□╞◟┞┧▵◯◌╗╭◼╗┛┱▩┅┨◇▉◳╁◎▸│╲◊█╵┮◚▫╡▕╈╣◣┩◟╛┺╏█▐┄◻║╴◄╆╕┣◀┆┏▴┺◒▲┠┨╿═◕╿▸◑╖▁╱◶▋╞╝┨▷◬△▦▮┛◌▒┋▻▊○┆╢╇○◫△▎╉╻◗┭┥╃◈◁▐┆□◘▙▇╁┌◎◱╈┭┗█╲╶◡◡╺┊╒┞▃╀╛╣╝┇┐╨┋◔╎▬╀▾▓┘◬┥▓◫▏╄╜┓◗◠◮▤◇►◊◅◢▨◃◊┭▮◰┠▍┡▬▾▱▵═┝□┖┖╋◴╨◨▟▲╘╢▜╔┶▱╲▜┨▁○╨╃╌◺║┍▜╍◨◗╿╝◖┉◅┙╄◹╋╔◗▭◆▪└┬◱▊╺▾◍◹╥▘┸◎▢┍▼▖▫╱◥┳┟▲▇◄◑"
  _894a4bbf[22] = "╡▻▷◍▟◑╱◄╱◖╧╇☀◟◂◫┩╘┶▼▣├╢┨◔╿┬╾╖◧┨┽▢╈▅╰◩┙┹┘◗◇═┷╶╺╻◫◀┻╣╉┄╀◎├┎▫░▐▷╸▶◿▟▿◆╉╃═╷◻◓▚┧╠╏▛╴◩◔▋▴╣◁┖╜▔▛◫▏◬╩╡┋◦╋╄▫▦┶◕◰▬┷◉╤◴┃◘◐▊■╦▿▮◦╒◱◜◁◘▰┺╷┿╬▃┱╧◢◚▸╃◵╰▇▄▒▓┑▩╀▸◤╶░◱○◦◗▟▢┳┯◄╧▥◕┳╜▀◿┮┘◛▁◳◿▞◴┞▩┋┝◍▯╵▻┣╅╴◵◙┌╙╴◃▞┝▮◉▒▕╕╁◹╆┥◢┖▨╖╀│╫▄┛▩▛▚┋◇▐▗╬▿░┥▩▇╖◬┾├┹◸◙◍▶╝▚◴■┍╿◟┡╖┆▒▶◤◞╬◕╳▫╮╼╣◤┢◌╚┯◞◲╳◺◽◑╖◠╚◍┐▆▓◰└▥┏┣╈┴┋▣◻┒╅┐☀╖○◛◕╆▄╀┷◲◥◬═┪╛▗┲►┼▔╹╚◿╆▩▽┯█▎▵┍◭▴╹▫╫║◰◭╺╚▅░◵╿◯╌╕┕◞╫┠╱╀◨▗┉┼╦╞┝◩▫▎┊▆◈┢┘┑◝▀"
  _894a4bbf[23] = "◩◯┩┧▇┩╘◷┷■◸╓▄◂◐┝◚╫▁╡◀◉╏╖┛┠■◲▌┴▬╗╭▃╄▣╀┢┣╅┓◊▮┡○┤╊▲◥╨┠╙●▞◶◆╕┷◀▆┓▹┃◳│▥┴▭◱▍╂├▓┢▌╢│◰◬▃▖◺╟▔┢╆◿┛╅■▱╫◎╭┪┒│╣◤▟◻╽┋▔┐◧◠╻╡▜╪▨◺╔◷━┾╿┤╼◱◙┫╭▋▥▋┌▴┬┈╆◐◵▣┄▒◞┈◲▋◯╗┒▖┖◍◛▁▘◲┯◞●╝┸╗▀╚┱╽►╌╻┎◻╢╛▓◂◿◟▨◑◎┋╯◪▵┭◇▼╷▮┒▲◬◟◅┻╘┞◭┐▬┼◽╮░◢▫◫╾◷╀┊◫╘┗┫┵◵◹◊┒◆╗╮┄┆▎╌┛┕◄╭┩╥╱▃┾☀┒◫┼╃▄▁┽╳◌▗▛▫◔╄▬◶┕╂┲┡┦╕◞▼┶○╼▯◳╌◬◊┻┬▶╹▔╰┡▧╫◜╎◑┕┛╰◾┫▙╠╽╗▧▰╢┩┿╿▎┡▿┚┮┮╦┫┏╼▫◳┢┰◡◊╵┥┈╹╁┌▌┡▇▋╈◝┫◵┞█▭┅▿◌▌┮◀◐▅╎▐╨┞▁▫┑◣▿╆┐▘┃┤┠┳▶╱╡◚▒┼"
  _894a4bbf[24] = "◦╞┬▃▭┘▬┝◕┽┄▓▓▫◝▛┫├◬▣╇◊◨┨◽┯▌◠▄╮◠◟◒┘▖▟◂◝┾◔▕▌╸╦▪│◐┋└▹◦◳┽◝◒▥◀┄╒◫▔▣╬┏▴╬┦◉┫╰┥╲│◡░╘▙▝◔╎◾▤╴┱▹╴◦╻╜╏┗┄◇▫╚╫◅╨┿┛◔┮╿┿◜┵◴◑◬◗╽▝┲◽┆┦▩┍┏▨▷▧◌☀▁▬●▖▴┬┶◝┇┥┙▽◐▮┕▻◪┞┴╫╂╴═┊┬▙▁◡▄╋◵◉◡┺◑╈┢▂◠▥╜◡▐◜◣┅╮╗╊║┒┱├▋┬◍┻◑╾┃▐┌╼┈╼▾▼┍┥╽┳◼▾┮╶▔╈╰╠╹▅║╗◚►▧◾◓┷┥╕╋╇╬▨┳□┳╌╶◅◉╹┬┥╯╃◝◴┐┦╉▽◛╝◧▓┆◠◒░◧╴◪◆◮║▗┗┦┏▼┇┛◄▉╭┢┞◬┲▨╮┢◠┡○▰┠▂╢┌┷◕◓║┓╖◾◊┆▦○◁▮╱◳┭┃│◟▋┤◺▯▅▥▓▂▲╆▞┇┫╽┬╣◘╋┞◶◱▶▒◸┩╽╓╩╣┖╲╧◁╸◨☀┝╝▷█▷◠╲▤╼┄░┖◛╶◫┧◇╴▍╪◾▱┙"
  _894a4bbf[25] = "╈╦┕┘╾▊◓╷┪┐◻╢┚◇◚┖◨╋▫┘▙╻╟┅╮◅╝▄◡◶▝║◴┼╀◆▷▰╚▗┬◭◧╿╈╽◴◰◔▓┢◉▁▏┫╂┖╓┺▢▬◽▫◡┿╂◼┲┮▭◛▦◥╜▉◖┻┏┲▼╋┖╹▖┆▷╨◫├╃┿◭▊╌╩┊◥▪┘☀▬◵▌╜┝▝┚◃▊┪▔◫▬╢▲▢◬┘┰▋┴▜┫▘◮┧◘┇▛┾┗┇╮◄▝▾◦▔╯╍╝┩╴╡◿▖┷▧╋┯┅◞╷╾━╖▋◙┴╤◱◰▌▄▟▽┲╞▷┹▗◸╋◯◫┫▆◯┖▂┤╢▯▫◁╵◌▉╬▚▪╙╤╟▔◑▪╄▀╃▔┭►◃┸◎◨◅▓▤▊╎◙◁╺▏▭▐┭╌◾◴┢█╰┘◻╰╙▄┚▞┫▞┋║╞╸┙╂◳□▣┱╀◓╢▮▪░▿◬┵▩◂╈╻◕▞◳├◑├╼▪╢╾█▆┫▁╈◳◗◁┒┽▬┬△╌╂┠┻◚▔▉▂▶▄◶▫╵◑▐┱◎┉┇╿┉◦◲◀▝┻├▘╉◄◘▦╢╊┝▨▾▊◒┇╝▫┍├▢▩┩▛┆△◟╛▩◼◼┱╲▗┃◀▞▶┅◜◒╂▖╪╜╂◦╅▇┲"
  _894a4bbf[26] = "◱╪◴◿▫◓╜┝┒▇╕◹▙┍╗┿┫▆┭└◍☀◫╧┌┕▲▫┒╏□◵╉▚┖╰◮┛╧◖▔┎╓┡◽┘◯┥╸╕╼╄┄◙▄┣◅┖╬◅◅┺╷╛┨◬▓╗╴┠╓┐┪◦╪▐◘▵◵▓┨►╉┏◔◅◂╊╿┟▮◢◱┻╝◪┻▾╚◼╬◫┯┲╙▻╿╚┃╪╶◦┎╅◻▾┲▦◵┛▟▄╰▜╌╎╔╔┐◳╢┛╖┗◰◐╏◙◻╲◼▂◡◇╞┡╥◦├╚◃┈▉╢◧▪◔┧▲◊▋╮◷┪◶╮▄▘╠╣┏┿◻◸▕▞◞┐▣▓◭▞▩┑▟◃▆◆╳┭▪◡╋╰┟┰◤◊╽┆┺▥╍◦■╧█▲┢■◜╗◥▨△╣◮╬▽╀┌☀╝╤╉▰◭◁▱▸┗┱┺╣◼┧◳▿◦┱◔╛▉◳▋◗◂┯╀╃▾◱┟┖┥◅◿╔╁┿◫▤◐◐╓╩▚┘▹╕◟▗▝◛■╶╈┈▋◡◊◹▁╬◁▌▸▜◇◫◛◛▵╻▊◔╚◳┙◎┕┘▪◼◣┙╏╰◭◟◕┣╋┢▄◍◝▆└◰▗◧┆╻┾┽◴┰▱◛◯◐▟□▾◣┦╅◌◲┝╽◣▂╇◅▏◅╂╔┩◩◸┮"
  _894a4bbf[27] = "┯◊◙△◯◬◎╰┴╈▂◡▲◭╳▾▱△╗╤◫┅◪┮┌┕┉╝◿┪▏╬┮▆┛╳┨◷◈◿┅┈┷◕▘╡╆┅╜┃▃▣┤▃╯╴╡◊╫◂▶┻▀▛╂▴│◠╮╪┗◫▇║◤╰◚┳┽┖┞┻╽┥┲◠▪╫╭▼◥┻◄▞○┳◀╔◊◎╠◟╼┪▷█┎◊╩╟◯▅╬╫╊╦◣◞▂◳◃┯┷┰╺◙╕▃▀◰◐┛┤◔┧◔◲▘▏▭▼╟◹╗◓▘├█╣▓┽┖◂╋┠◙╽◵▧╝┽╙☀╦┕◹╘◛╆▱╍◴╅▾▆┨▚╰◿╚◱▃╔╏▞◩┋█◯┉┉╶◑┯┑╓▻╪╆▧▿◣▲┉┗▬┸▤▾╕◖├▂◞▀├◛◌┋▊▃◞╺◓▄◾▾└◨◷┤▊▃◀╉▫▍▾┵◹▖┣◇◙◂╬◧┖╁◟┝┘┬┕━╋┸◔╳◎◰▭┼╈┐┢╕▨╕╢│╫◔┨◐▨╍╷▙┶╺┯◲┛►╍╳┏┭◇╭▪▀┍◯┥┆├█╈◚╃╆┯◇╩▤┭◿▱△◚┌┦╵▔◤◲┝╈╝▔╩◮┓╪╕◼◵╴○◝┝◷▨◇◸◑▝├▒◧▽▉▔╃└◭┹╦◁═╰▰"
  _894a4bbf[28] = "┃▤▕▌▫╻┮▙┳╹┳┳╓▆╵│╶╀▪◔┿┹▆╕◎┻╄◩┧┮┴▢╆╯◕┹▫╋◞◯╨▞◾◷▗▵▓╌▶▫╣╺▨┮▝┰╻┽║┭▘╵┸╥╖┙▞╸◿╬╖□╔▓╮┋◈◢╚◕▽◔◟◇┭▚┱┠╇┪▁▒╠◹╌◩╟╚◑┉╠◢▏▾╙◫▼◪◄╛◱▖▱┱┦▅◉└◼◘╼▌◕◁┰╊╍╼┃╂◖╕┸╻◪┬┳╗║┷◿◦◉◪▋╎▾◔◲└▔╈╄▧◰└▇╹╁╂◉┺▓┊◙┣╊◡╰╳╃╚╃◾┪▴╰◖◁═▛▔╜◑┄┸▎▰├╭╾╉┳╈┞┒◇┽┛═┅┍╭▲┰└╙╩◐◝┖╗┏┃╰╏◔◈│◱╷╩╗╛▤◤◟╀┡◙┊▂┿╽┼█◭┠╧○▜▹┳◒╙▐┤┪╽╆◯└┑◱▅◜▭▾▎╿┩╿┆┭│◔▅◄◃╵┎▋▾▨│▰╳┭◴┋╸▷┪╆╉□╵┿▘▝╠╒▽▘┒▣◲╜┏◎▧▂◑╾◞◪┻╤┌◴┲◩◱▾╔○╅▭┞╉┢◼▝►┽┟┿▵◐▖▄◿╈╽◉┶◐┕╂▎◹◦┙╰╼┫▓◤▾┅◄◣┚▯"
  _894a4bbf[29] = "╁┪╥╤▍◴╰▏◽╕▶╗╭◉╳▻▯▾┨┵┵◱◎▀╷▂▐▖▻▫╣▬┴┗┩▛▖▞╇╖┞┒◫┭◌╢▬◨┎◺◛◆◴▯┟╒◁╃┨┡▋┥┆┦╚╛┆◠╋┛╿▦◃╣▤┨◤╚▜◟┨▮▢▒╂┛║◗◈▩╯◹◟▲│▚◟┌▍╗▰▌┼◭╁◜▾◇╽┼▆╜╆╅◯◭┹┦┤┰╯┫┘◐◊◆▼╓▪┲┃◁┍╈▔╏┺╛◛┺◕╮┝◡▐┍◞◨▙┢☀┨┇▼▤╘┎◯○╉╞┛▣├◱┇◞╌▪┮┣╥╍╢◬◸▦╛▏◛▌◕▤╈╄╘◮┌◩◿┃╝╈◷┆╂╉▎╓┯┊┇◭▱◕┇╭◍▄◗☀┏┏◀▛◫◤▨◊┛▅╢┾◪┣│□▟☀▷┤┛┇╟╬▧┡╔▜┋┠╕┤╹▄└▝▟┟┝◫┏┎█┕╞◽▻┬▯◲▄▇┭┱├║◼◳▕◠╨◺╳┴◗┅◒╫◉┸◛▫▋◒▘▂╅╌◍┩◈◰▧▫╷┲◙┝◳◺╨┗╈╰◅┇▐┫├┵╳┺◝◥┩◁┿▭▃▇▋▄▘▂◵┈▹╬►━◍▱╔┥◵┋◗┞┕╆◖╩◧▶◾◙┶╕◑┸┛▤╂"
  _894a4bbf[30] = "┘╼╜◫▷▵┶▯▜┊◩╄╁┠▋◯■┫▱┮▒┦△◭╦▻╵◼┥▩◆▍▞▆▅◄┤╪▻┚◐┇◎╜├┡◆┚▭▏┕╿◵▒╚╈┄▶┰╗╇◊┪▂◧━◊╃┥◸◑╠▘┯▯◀◳╺◩▎◻┮╝╘┖◹╦◼┿▰▬┳┻╩┡◞◛◎╣╨▸╰┝╦▴╤▢┩┹◆◭◘╃▐◜╶╕╖▏╚►◉┧╧▟┴◪╬◺◰╞┽▩▇◌▷◬◧┥╵◛┾▎░╕▖◚◁◸◳▽◺◢╀◞◂▏◄▲◈▝┩╱╋┶◛┵╼◬├◼◬┖▉╈╦▞▰◇▨╜╧╿┉▴┱◌┑▇▙▩╁◡△┓╴╦┥┲◸┼▙╧┼╻╗▗◵╋┋├╗◂╃╸◳□╹▚┣╲▩◁◉╵░┎█┳╋╗■▕┄◍◸▋▓▯▏◑╻┎▗┩▩┈◌╡┗▯┝▁◸◙▝┷╡║◂▭┏◃╄┪◹◴▓╄◓┷▂▽▩◉◁╂▩┉╈┵◘▽□▣▁▛◱▉▮┻◡◸◙▟╅┧●╶┕▥▇◲◰▥╝┅◫╡╠◷●◡╟◱┯◸╔┿╼╯╿╷◅▯░┿▽◕▙╫╣◽╕△▉▆▱▨┪┴◿▍◸◙▬╮◴┍╡▬╙▧┨"
  _894a4bbf[31] = "╎┶▅┅╘▤►┒┚╌┽╱╅◐◰◌┭◘▻╎◹▯◳╤╙╵┻║█▸◊┏▗▄┯▯◤┲╌◑▅┣╱▸┐│┸╌◰╣┽╮╱▹◞╫╕◨╞┬┤△┼▞◨▪◧▕◵▰┆◽◸▕◦╁▁┥▤╌◣▤▁◉◇◦╭╘◊╧╏▤┞┢╁╶▞╬╚◼▟╏◐◢◠╾╽╊╆┒╞▛╣◪◎╋╵◬╫╼◴╁◮▅▸╴╂▨◉┫┢▣▅╢◶◪◩▎╊╻╯┨╯╂┢╕┓◲┭┎▲┅●╙╊┌╜▽━◽┣◮▋╰┞◽┞▾◛■◥╢▩┯◌◵▤┺┲◝◥┷◘╁╄╺▋┅┡╬╏╸▪╢╍╌║╚◔┥╧◇◎◙╲┊╦▽╷◺◇┵┣▧▟◩╤◠╉╾╜╓╴◵◀▉┩▦▁◝┡╆┟┤╊◇▩╵▲▼━┃┇┺▄╈╙┅▟◙◴◊╩┘╲╒▞◚╗╄┟╝▚▙◯◸┨╘┚■●┽╽◜▌╮▸◞╩┴╞╵▇◠►┫┆┚▭◉▪▂▾◂◩┵▖╂╣╞┤◚▽▁╥╋┮◈▝╏┩┡┪┑┣◥◌▔▫┩┋┝╄╜╚☀╬┸┽┃◗╡▞◍◦╂╲▤┽▖▙▫┪▙◳╣▢╇┛╌┤╿▋╆"
  _894a4bbf[32] = "╾┐◅┢┱▒▒╴┖└▁◅╥▷┕┎┷▉╁△▅╸┹◶▸═╟┄▦◘◽▓╠▻▯╴╺◯┮┕━◲┏╋╻◚┷│▫╅┄◸╇═┓▦◞╁●▅◧◜┉◅╙┰▼▿╠▤◲◌▴┱▲┣▭◵┪┃▋╦╏◿◔▎┨▇▰╸◺╟╮■╊►┩╚◜╏┣╓╗╆☀╟╦▮┉┺╠◼◫▪◢▻┲┽┣╭▟╒▌╺▱└║△◫╤◠╙┐╵┒┽┌━◬▞◃┖┩▣╌┊╯╔◱◊▟┹┧◜▟◯▄◫▕┶╦┯▎◁╒▖╊▄◠┚╌▹╘◅┗╃┵◌▰▄╈╚╵╴◝┗┓▖╼▻╚◚▓╄┒┬━☀◘◴┏┊╷◆╔┭►╬◔◰◤┄◪┨◤◵▃╅▭▩┬┯◥┍╶◭◍┏●╝◻▧╓▚╉◵◙╥▓▪┳╈║▢◟▄╧╟◇◊◩┽◙▓▰╻▔▒▐┮▂┣╥┨╭┃◤┟◱▣◕▵◴╌├╚◢▚╟╯◭◄◽◣╊┡●╥┞█▨◣◣╼▒┸◣┸█┛▞┴◽╂╒┄▦▲╚╭◪▤▁▰▬▟┝▦◼╹◸╦╇┼▬▴┯╀╨┡◧┃▚▜■▬▇▴◭▏◑┌╒┫▞▖▄╡┨┄▜╢┾┚"
  _894a4bbf[33] = "┳│┉╇╠▍▪┍┱◟┗▃┍┪┘◉┝┰▣◤╃◒┎◾╒┟◘◿╭◁◄╦┟├▶┭╾◓☀╕▛┓┩┉┱▆◴◠┻┫◙╵◱◣│╽▣◮╷╂┣├◲┛╝◑╹╲▕╂◹┩▧◘▔┬╵╊┯┘▄▚▴◍┚╚▐╋╽◪╄┨┶┇╋◾◅╛╞◐▭◫┸◃┞▅┖◞╶◺┬►┉┘◥○┧▚┤╦◂╤╄┈◺◗╏▫┷┾◴┲△┳◔◥╗▻▲┈┓║▪╏▒╡▆△▕╣┯◒╺╻┐╂▟▄◷╲╜└┕■▧◞◛╭┦┋│▥▚◱┳╺┊▢▓●◡║┑◙═▛◭╣▦▀┠▚◮╓◁▪◄╴╰▗╘◨◙▌╹┫┺╻╬┗╿╵┥━╅╕┵╋╂┲┰╁▄▉◷▹▿◒▻┌╰┧┙▘▔◝╍◯▮◌╳╳▂┕╁┗┋◠┤╏┵◬╫╣╽┧┋╰┣┏◓╳▣╴▶◊╤◻╓◾▊◞◮╒┧◛◻┘◉◱◒┟◿◦▁┊▿▛┢╋◌▵╘╩◇┐▦┸┖◴╬┎╫▥╗▿▮┰╡▚┴┰┽▷┟▘╗┠◾┌┨╎◖◊┘┥┝◒┸│▹╭┻╔╃┢▛┊╷▶┉╒╝◳▞▞╮┺║┭┙┎┈▀"
  _894a4bbf[34] = "┯╵┙╲┼┫▻◞┡┴┍●╄┘▵◜◌║▢╒╯▱◆┦◇▵░┩━╩╕╻◳◈◕┧┰◘◃╿━◶▓▁◻░┒╂◻▞▢╿◑┓╷┃┆▮┌◵┠◌▃◖┤╤┪┠╧◰╩╗├◌▌╥▾┶┴◸▂◰◜◣╒╉┼◞▀▭◆◙▂◴◡◤▏┅◩◸┆◓◜┐◒◲◶▄╪▷▚▻▂┅╊◁◘┖┻◆╊◖┋◢╖╆╮▽╒▷▰├┴╟▄▢╬◑┦╎◼┶◭┋┽┪▖╄╆■┡━▛▗┚▙◷◦◐◂┍▆┍▞◗▄╦┾▛╩┳▂┈◤▅◙▫◔╂◒◪▾▟╽◳╊┕◜┒┹┚╄◰▸╉▋►◔╰◛◸◫◢┃┈╘▙╼◷◙◯╩╂┻▁╖┍╫█▊◗▏▐╙┣╳╾▝╔┑╻┺╒╨╀┉◡┤▚┲┲╰▃◡◦╕◞╿▃▱▵┖▃◤╊┩┆▌■▢╀◳▉◼┉▜◺┈╝╌═◌▐◁╓△▘╔◤▷▒◈┎▨▭╼┒◎╌◽◳◽┱○└▖▵◂▎◟╯╶╬╢┎◇╞▏◀║◈█╟◂◁▩╓╡◎◝█┒╺╶◃╉▪◫▕◡▴┄◃◦◨╥┹┲╖╸┽╣╧┚┷╻┎◠┯╜┽┤┌▥"
  _894a4bbf[35] = "┗┟┶░┳╅◶┋◦▌▬▛▞▸└◶◵╞◛◉╽█│╈□◔═╔◱╌┙◘┾╌▚┛╡╓├┉┾◛╲▸╬┯┌▔◴┮◬┷▴▴◽▽◯╏┣╻╈◬▄├☀╯╉▗▗╭╯█╧◱◄┱■▓▁◆╅╸▞▊▹◆▘◲◉▚╀◅▜┹▖▢◉╋┻┺▧┸╇┛▀┙▯┎◭▵╓┥◳◆┇◓╦╨◪╨┘┝┸╱◞╃┎○█▶╟╉▴┟◑▂╺▲◯◉▵┕▝┮▎╿┌╥╝┵┺▿╇╈┍╛◺╞┎╻◉▒╇◞▛┱┇┎▀┨▝▉◱┙┍▏╲▇┨◺╧╮╷┗╡╌◬▙╔╺▆╡╽└◭╠┿├◧◾┖▵◵╷◣◬◱╯═┑╚▇═◕◎┠▬▜◙╊◭▼╥┘▲┯▅▛╅▷▂▪╮▝┣▪◵╭┚╶◞◃▓╄◱◶◚┯▂◱┃╯▤╾◫┝◹╼▲┱◐┞╎◜◯╃┃╤▧╍▨◣╡░◌╆▧╜╲◮◇▗▵▽▁┠◸╃┫╳◎┳┶┧◾◌▵╹┃◶◴◤┩╕►◈┑╔▶╭▋┡┱▯◔┤▾▾╶┴┊◫┢╗◴┋╞◝▎┬╷╏╥▵╗◊◈▥◨╘◓►◤╮◦╣░╒▲◬▍╴▱╉"
  _894a4bbf[36] = "◜╇┏◹┈━┷◲▬╉◟╪╂◺╤▤▐╡┞╨▏╒◘◍▼╓▭╩╵╧◗╅╘▧┼│╺╔┊╭┻╈┌╞┯▔╺┎╧◊┞╔◎╯│◼▎◁▖╧╧▦◣╮┺▾┠┏┙╛◓╎◓┢▼░◝╞○◗╢╔╇▕┦╿┭▴▜◥●▵┛◆▊╺╯◄╴├╘┰◎╙╾╞▿╄░▖┆╳┾◚●▁◌╧┅▬┅◜▾║◓◱┱▂┐▶▻▖◓▢╻╠╸╿◯┴╴╾▲╯◶▀│┕╇▩▲◠┴◯▖╥╌●▖◶◿▒▆▃▾▛◙□┢▸┵╫▶▀╷┈▹▟┮◫┎▱╔▫╘┰╼●●┤◼┋╤▋╔▯╋╿┳┏╥▅┙┒▍╓▔▫╉┒┽▚◴┲◳◨┵┇╡◤╠┼╈╈◃╨└◕┃┫┳╢╴○╫◽┿╆▙◙▛┨╓┣┢╋▽▗╚┧┲◐◯▩╢◚┴▵◳╆┶┳◂╣▤▼┧▰╅╗╶┓◩◈╵▛◦┈▃╅┟◠◆╎═▏╤▍◅│◒┽┸▦╟┤╙◪╡◮╂◧▚►◨╵═►╽╹╆╽┟▽╆◬◻▽▤╬▯◛◡╴┒▐╛┞▭┘▒◴┖┪╚◇◠╆▚▖◸╋╠║▾┆┾╯┞▵▒◽┛┏"
  _894a4bbf[37] = "╔┪▥◑▒┬├╛◩◎╷╼╜◉◍▘┨╩◬┑▶╆╢╛▂╮┿╄┸╉▥▜╸▬◷╦┦╫◹◾┮╰┬│╆┾╥▧┭╪▇◠◢▿┠◁┇▤◴╧◾◉▧▽◮┿◅◺╧◵┭┼╏╋┠╋◟◄◣▐◻╳┕╵◇╫░┭┿┳◙┦┯┒┓◽┄┵┪▸┤┫►◅◬┻┄▛▞☀◃╸◇◯◤◈┽◸▱╮╞◤▴╏▨╡◫┘╗┰╴◚◐╌┮┫◜╾◂━╲◙◬▂▸◙▦▛┟╲┢▆╹┊┚╌├▗◔┸▨◲◐┴▬┅╕┓▆┘▟┸▌╠◂◅▇╼█╫◖■▪▚▏╅┉◒╃▙▹▷╧▮╤☀╍◖┵▎┑┃┬▇◀○┳┋◈◗◧┡◧┾▄╸┚└╛╲▞┆◸╉┢◨┹╔▘╋▃◜┛┳╪╕◍╍╦╘│╔╆┘▽╀┄◙◽╕◰▁┘╒▶◄┌┮▾▋┉▾▗◦▬╢◲╉◦┶╔┧┝◍▢┠◕┤◯▯╡▩╲▣╎┪◤┣┛▆╢◬◵►╧╟╍▚▌╄┚■◥╼━○┅▾▵◢▁┮▩█▩┈┠┾☀┓╹▛┐┭┳┒╘▶▔◝◡╣◃▂▋●▞▸┤╶┸╬◔▬┿╋▪┓◸╗┤┻◿┴"
  _894a4bbf[38] = "┚┃┺═┑┗┒╱╥┦▤═┮╼▋┲▔▞◁╵┿◊╏╵▇╳╥╀◢▙╮▻╍┻╟▯◻┐◫◫┅╃◤╜┣▇┛▙║┞▯═►▹╨╟┛▃┯◈▍┚┙◂╟┨▸▧◠▯◌▩╓╠◫▇┋▛▨┫┶◡┥╸◛◊┯╀╪▹┖╢►◟◉◅▊┚┌╯☀╞▴▖┦◴╋◕┓┌▛◞╞╒▲◳┋╀◸▗╳┷◯▍░◆╺╬┈┼├╠┉┡◁◩┣◴╏☀□▧┣▉╯╵╋▟┘▱▧▯▬▁▯◼╝▘┐╟◇▀▞┾▼▲▩╸┮╔◢┏┏▤◊┯┹▧◷○◉◡▉┢▆┕▸╊◉┿◄┒┥▜╇╴┖╾▞┨━┊┑╙▆█◝▖▖▤┲▂╦◀▥◱┹║▚◬▎◯╴◺┒╿╱▅◝▊▊╔┯◣╰▔▻▞◜▦╰▹╁▫┼□◝◊╕┨▻▎╴╝▍▀▭║☀▤╛◞▘▇╚│▣△◖╥╰┣╌┷◈╉╭┇┇◴■◝◂▨○╋◄▎╊◗┉█╨┥┟┍╃▾┊├▩┷╠╁╰◶◡▶▖▮◽╤╦◍◨┷▷▥◮□▞╅▚◄═▍╹▿╠╘╓┋┼▛◠◅┮◳┏╀┷╨║▴╹◟┗▙◮┐╌▁▹╓"
  _894a4bbf[39] = "┡░┴┞◃┷╊▬╋┯▱╘▫╛╓◆▲◧╧◂┗┊◡┙◄◗┚┻◷╞┲╩▁◫◟◓┹┤◊▤┼▂▦◜▥┬╕┓┈◴▒◲▘╥◜╍◡┊▜▂┈◤╇◨▧◩▟┞☀┰┪╱┡┆☀╡▒▅◹╽┎◂◮◦╄┾▥▝◃◿┈╾┄┳◩◰▗▴┾╯◜╰◉┯╈▖▹▆┮╪┩▱▐◐╖┕▆┓◼┄▯○◿┹┄▘▊▽╋▦╮▞▞│╢╱◉▲▔▆▝▭◙◀┙◥☀▟▿╞┙╞╥╽┴╗╅┖░┳◙╫◷◶╶╁◥▰◿╭┭┼▮▙◾▷┢☀◦◄◥┨┃◃▶▹╖╤◍◞▉┃╿┯◥▎▽▏┺┐◅◦╖▨┪╩┭▂╧▪▧┫┢━╬╸▲▝╓┟╸┉┷◓▯╙╯╫╌▾◽┯╆┊■┺○▘◩◩╣┥┐◌┩┖╠▁▯┺╘╸╂▍▕▀╰▃◓┎╥◮▞╼▸╏◤╵┱╅▻▴╊▁━◓┛┽╧┲╛▛◮◜◈┰╡◜╘┺◹┳◨╚◪◪▕▞▶╂◮◝╎◯▷┖┸◴◐◈┓┖◌▙┐◚╰▁┩╹┱◮▥┛◼╦▿╃◖╢◑▾┉┹▥┧╪◶┊┈▯╺◱┐▸◭╞┯╿┩╽┆▗◓"
  _894a4bbf[40] = "▫◊┗╙┇►╈╸░◓┺▻╣◠▩┣▬┩┧▼║▚┦└┯╴╲◤▵▀┋╙╦┊▭▵▎▐☀╵◛▕◲■╹▟┗◚╢╄■◡╍┧▙┋╶▷╭◿◴◪▖╒╖┏┠◁▙▔◆╵▉□╱╺◘┇╳┶╋┸╫╁╢╱◜▔▇◃▽▝◐═▅◷◨▘▄▣┿┾▀◠◾◜◩▘╟┴┏◘╧◩╭▄┚◼▷▪▶┟┽╫◈▶└◲╧◠╵║╝◥┚◺◻┒╼╊╛◳╳◂┠▷◜┝┈╝╘╟▙◤╧╡▼╥◇┗┢▪◦▃┹▶▪▂◰┓▕┃▣┄╌◀◎▢☀┝◣╞┟╲╉◇▧▸△▙▢┾┇╯╊◃▓┲▞╿╨◑╄▩▃┿▘▂◴╾◳◯◊╫▍◫╇◚▬▝▩◃▝◪┻▮╴╘╸╉▾└▣▾┴┪╵╀╠◾◤╅◄┓┥▛△◀◰┨╗◕╻◒▚◊╻╏╆▬┚◫◐┪►◀▮┍┘◛┎┏┃◧▛┡╜▕◵◿┉┬◉╯┚╾▎◆┺┬▃◔┌╵╠┙◕╤┹╩◱◃┿◣╿┽◙╒┍◶◌┪▀◨┲◁☀▐╏└┽▹╞▶◤╹▋◓▌☀┢█►▝▤┍▫╞▌▄┝╽╊┎░◠◛◬◃▰╬╵╥◻"
  _894a4bbf[41] = "╠┦┸╦┾╚▕╜◰▿◭╳┾◵▢▙╕◂◇◬▔◁◢◶◬┘┍╚╝◾░◢┿◛◔◠◡┆╏┕┍╡┑╉╥▔┍┖◸◄┬┪◡╆◺╵◐╞▹◔╏┡△◈▨◫▣┋░◪◷┿◂☀◵╜┵◗╄╩◞▁▝═▆○╋╽◒┼◥╿╆╓┞╫▪╵◭▸╣┐┦▬┳▛┆░┺▴◬┢┸▢▮┺▦┞▧▤┾╼╓◌◵┵◓╦┠┬╦┵◣╵╡┡╃┏●◺▌╥╡◩◝╠┽╝╕╞┽◇▄┛▙▢◢┫◌▁◢▕║▾━╩▰┄└╍┒▮╰◧┾▘┞╠┩╾◸▥┐◔▝┷◐▿▽◝╫◯╹╒┑▛┗┩╧┱▋◸◓▐┟▒┪▭╸╵┇┲┘◝▬╦▥┡┑┡◊┳╅◍┖▶▙◭●◶┱▧▀┘◯◶╷◅┏◻╌╔╚┵▙▋▨▽┗╋▢╻╭╋┍◚▔╁┞▛▤┶◦┶╭◘╙◪┩┬▬┼╃▥▌┛▁△━◀▔╄◞╉╧▔▿┈▗┤▏┕┿┄┞╸◄◐◿╉┹▾┧┖◥┣▵┶▧◦╛┻┭┶▁┉◢▩▾◥╢◼◮║━┤◰◸▋┎▉◓┣┃◅╱▧◌╣◂╚╭◖◷◼◵┵╎►┬◖▌○┬"
  _894a4bbf[42] = "▔╜◜◵┉▍┓┍╠◃◮┴┑╯◷┋▏├▬╥┠◡┒╎╖╃╪◔▬╙◲◰╥╦▻┗╚║◃▕┚▪┷◘◺┐┵┘┎◹═▋┋┭▝╱▫◈▞◯╦┇◑○╰╂╥△╗◐◐◿◫◭┠╎╞═▉┼╓◐╄┴▇┒△▎◳◍├◅║◉┈◍◃┲╗┖╏╀◳◣╋╢┃┚◕╒╆▏◊▧░╅╺╆╙┰◽┘◷└▿┯╞╕◞◶◕◯╋┘┨◮◑◷◀┫◕◆◸▕┞▦┇◌░◆╫◩▪╛◞▀╜┵◇▴◽╝◡▋▜◲▴◧╔▹◝◷☀╥▋┒◇╗▃▽◶┛►╚◦▥╉┨◞┫╔╛╮━◇▃┰┤┡╀╫◸┅▆▸╎◳┑╮╆◫╮▩╗╢╇┤┓◖▩┠╳▹┮┲◀◑▨┾│◪┑╚╕◨╒╍╗▀◲├◹▩▶◅▰┍▙╺┳▒╺▁┡╒┞╭╃╾▁◲◗◹▅╟◑╞◘◳◼◄▚▙┡╞▴┶□◖▉╱│╺┻▒◇▟◬╬┲╼◖┄┅▓▘◻◙▜▇┅├┼●┱◠◇└▍▗┆┨☀◧▻◃┶┎▆◭◠△╬◚┱╢◱░┤▧┰▫╣▊▮▤◸▕◶╹╯╡╠║┥╞┕┇◦╓□┆┬◯"
  _894a4bbf[43] = "◢▃┉╀╟╙╀▓╬╙○╃╏┉◌╙┐┼◶└┽╰◍▔◿▍▮◔◪◯╫┯┲▮◙▎└◹◧┌╍╗╁◇┭▧◇▏▶▍╬◣▖◶◽╞▚◁╇█┦◖◛╒┾╢╅╟┙▏┍┱╃▕┪┕▭┆◬◣┩◽◜╖▓╳╛╕╛▦╿╖╃▪╲►◦╶█▍╰╄▃▼╝┃◪▖┯┿◡◠┠╹┗▝╡◹◞╩◃╮╘╧●◡▫▥▦▢╙┍◵╳╩▗╡▚┲◡◌┙◉╧┞◜┞├┉◴▵■▩◯▹▗┄╮╋┬▓▧╽◽║╽●◰╹◸╩╴◡╼▎┧╪╌╎◸┦▉╒╋╢┓□▪▋╌▜▉═┱▫╦◖▼◵◢◑◈╫┲╋╨◥◈▎◴╷◰▰■┾◖┟┯┘┃┯◧◸╟┏▵╙┶▯▜╎┄└◳┶╿┱╗┣▀◔▚┰☀┭◣┆┡╱┒▌◛╿◲◅┅▹▷╛▓┒┻╠█╞◲▾┸┢╚╁┯╢┡┻┯┯◕╙╅◱▝┚◲▤◷┕▋◫◉◆◸┡╏┓░▌┑◓╷▆╵◯┓◖◚╘►╖▋▢◙◥╒▼◎╗╎┯╻◁┊╅┅◉╲▩▕╰▮▅└◷╉╟▂▒▆◭┶┱┌▷┡▗╫◁╿┕◎┭┫▁┊"
  _894a4bbf[44] = "┻╮◪◁┘╂▴◛▮┃┛◰◾┕▦◉┓╾◽╕┥■◍▛▙┰◹┫◼╝╿╆┝►◳◚◷▟◷◷╞◙╝╄◢◒╋┺◂╇●◽◽┾▷┰◫▓▧▕◱▌┤▅◕┵│◿▞╬▣╉◘┑╀┊┮╲▟▅▮╙╌┎▗◈▗╍▆◤┎▟▣╣┦☀▰▚┸◙┑╬▾┟┍╦◚◨◳┋▀╕▣▞▃◵╵┮◅▌╻▔▢◒┵▲╳◴◁┺▦▣▴╥╹┥▨└○◚●╒◬╱┆▸┬┿◳█◞└◠╋▫▉┱▘◿┖◐◇◎├┺╠◢┨▐◼◵╢◪◙▔┌╌╂▟┺┄╪╲╧▄╲╘┊┮╻▒▴◸▷╣▲╌┝▞├◟▗╸╳┳│▞╟╴╖╓╊▨◐╤┞┸╱◯┙▷╡┨▯◪▌┿▁╦◅┖╜╭◽┳┺╌┴━┑┕╮◢┻┻◎▱◰┊▖╬◞╹╥┨▸╺╘◹┇┽╻┋▃╗┛▩┅▛◣▴◣╰■╛┇◣◤╀┳◬╢┏┧╱┐┆▅◎◤┛┢▹╥◇▊◯╻◈╝▰┒╀▱◂╌┽┌╇▷╦╆╧▭◸░━┨┒╬╵┃▦▝┢╶┑△┺◸┘▖┇◓╀┮╚◊┒◪◮╷█╊►┮◯╃○◭▄┗▞╷"
  _894a4bbf[45] = "▓▕┗▙◱╭┷▸┎▔◐╥╶▮┞■┐┰╇┍╌▫◵╁▆┘▱◅◷╃┢◪◣╪◥╝▤▔▣╉┈□┐◂░▷□╆╧▿◠┕▝◮●◸╚▟┛╏◻╋┦▰▴□◶╀◆█◖┆╥═▧◔╲◟◦▋▨▮◇┐╤◓╤◲▪╃◍┋┗╏◚┆◂┟◼▣╮┚◾◻◙◾╅┰╓◤▵▣◿╨▘╽┯◀▸▽╠▅┞┡▢▫◐◑◄▪┃┃█┲◽◈▭▙┞▸◇╫□┓◭╗◖▦╆▌╏◸▬┥▋┐┓╜◃┳◳◓┑╒◡╫▽├┪▘┴╇┒▰┥◶╤◸╁◈┴▄►┱╨┘╌║╟╳┑▲┯╮▶╋◹◕╰◉╚▜◺┡◁┛┷┖◮▙┚▭▫▂◡┫◔◈▦╉╲▗◴◼║▱┿▹◹◔◓┬◉▾○◸╤┝╠▆━◂◓◉╦◘▟▆▐┖╰▁▧╕◰▾▷┯◻◧╙◽◯╉▽◑╻╜┨▏◥┴◳○▀╽◙◓┐╵▲◠┭◄┉╚╼▇┯╙▟┶▾╊◌╈┋◄┼╄┅┉◚╍╣▀┰╻◑◭▫┕╤┆╠◿▪╙┝☀◃┇▍▼╩◍◚╛╗▉◴┉◉◬┲┞╉┛◷╫┻◭┧▻┈╡◹◜▂▄╝┦▶◜"
  _894a4bbf[46] = "▾╊┭┉╰◀╲╔▍◺◡╿◪▽◪┹╋◢┝╩━╫┾┕◠◍◩◗◐┣╸┰◇▩●┺◑┸┑◒┴╘▢╦╈▬◼◮┷╵└◓╕┽┧◾╄┫◼◅▷▃┹╲▲▐◔═╈╫◉━▨◲╙┓╣╫▵◫┧◶╆│┧┩╧◵◆▬▂╚┵◩┐◞┒◌┠┠▜◠◠┖▉┐◐■◬┥◔└╤╨╗┢╍▜╾┩┱┌━◐╠▂▂┬◝☀▯◾◁║◭╾▏╉╡◸◡┫►┸╰▆◂╝▂▎▛▍┏┉┆╼◚▲╿┚▅╙▋◬◵╉◴◇╒╏◕┦┳◼├╱▯▣┊▽◙◨◫◐╿▥╢╋╟╰╋┲◐◔▲◸┣║┩┣╭┲▪┢◂▨╀┧┴▢╇┖◢▨◣┇□╤╠▘█┘◦◐═┲┭╼◭◔▥▃▒◎◕◖◒▘◘┠◱▂▞╓╃┚▏◎╎┆┡╼┺☀◞╞◪▒◈◹╍◰┦├▱┯┪◧╿►┡╉╿╗▥╂┱╍┎┎◾▐╰◍╀▌◜◀▵◬▼┈◥▊╦▀╚┦▇◉┩◭╀▊▨░┰▻▶◶╛╫◪▻╣╡◳◣►┑◊▱▊◪█◃▰╥┋┣╹┱▗╱╬╀◳╻◰╽╣╔▂┽◷┨┩►▥╨◓▏▗◀"
  _894a4bbf[47] = "◖◯╩└╚┈╧╺◩┫├◚◚▥▚▄▹◼◇◸▼╶╋▟▯╄╇┆┺◝┛┏┱┗▦▕▫▫┗◣◣◐▏╻◕╚◷▩╮┓▲╓╂╥▋▰▿▷┻┒╛┩▨◤▹◆▝◙▲┭◽◒┼◩◝┃▕╝═┭☀┷┕▌┫▣▴◤●│◡┉◦╍▘╔╆│╻◔◘▤▽┎◊┾◶┻┯┍▸●┕┥┢┋▫◽╱╏╯┃┸┭╌◝▤┠╗▓◇◟╢▞◃◔▼○┗▋━╊╝◚◅┄◁▃╯■▪└┾╊╧┇╆╞▲┾╦╫┤◶◉◸◠◈▶▽╟█►╃▉▾◧◩┉▣┍╻▮▊╼▢┴●┼╌┍▮╲▂━┾╧◻╍┆╿┯▛╮▼╖◊┇◻┄◶╊╫╋▼╟╽╝◀╎┎▋╶◀┆◷╯╈◐▛◀┫▾◟┅╖◊◅◳▇◎☀▉┕╡▱◻▩◢┬▲▪├▿▾◽○┥▚┇◓┷╩┾◙┘┲▭▵╦┕┪┿◗▘╤▛◣◱┞◔╹█┄┪◥◫◸┤╖◔◱┒┍╟╴╃◳╮┻◜╆▿┭╲◀◆━╙◄▣▻►┧◲╶▙┞◑◫▇┎┡┌╝▕◽▱▍┉┞╩▫◯▦┆▞╦◿☀┟╄╪◒☀◟╴▮║◬┋╆◮╩"
  _894a4bbf[48] = "┖◑▐▐╈▜┚◘╈┅╠╳▟▪└▽▽▢▔┰╞◯┢╲├▘┃╋◧◒▱╢┶┩╔╺┣◿◘▯◨◞╬▌▬╾│┅┝╙▜┽◓▇◱╍╢◉▂┊╘╙╭◿◈◔▖║◤┍┿┙▨┘◉━▭◡◽◲┥╹╞╼◌▮┋╥┾━◓▟▆▽┄╞┙╃▣┺▊▀╌╊╋◾┢┭◊▷┟╻◐◬▤╁▟◍▿▗└◾╗╎▇◷╥┓┉┎┙┙┮◺┗╲╯◲▀┷═◤┗◶▇▋╹◌◳◻╈┱╀╙▴▓┛☀╨╎▄╶◄◿╠┐◦▹◂▷┓┎┃┄┾┆╼◄◍┻▇▹━▞┓╆╒┫╄▞▼◑┟▌▽╰▐▤╖▜▮▛╫┺═┪┧▌╻╻▷◝▙┺◖▭◚┮◶▍◂◲◉┭┄┨┷╷▜┾╵◻╵◧◾┶╖◕▿┾▬◰╶◯◃┖╞▚┆◢◇◺╱╀▻▫┨◿▉☀◜■█┰◪╱▕◼▃┫│╩╊┨╇╛╀╺◎╚▂▶▭╒╪╞╾┱◡▃◀▾┚╄◻▛╎◀╨▼╫┟▇▵╦◳╶▖╄◆┄╗╥┿┓▙┮┪═┬█┻▒┤╕┒╠◅◫◝□▄┘▾┴╽◷▭╩┏╸◑◭┲◖╇╦▔╬━▿▁┒╫"
  _894a4bbf[49] = "▥▤╟◻◘┉┊◪◞╃╳┥►◺◗◓╓◗◰◛◵▌▟┻╈▀◤┗┆┵╵╥◓▕◚╳▯╡┸┷◺┚◾▗┏┥┆┡◒╷╎▜╁◜╝◙╾╓▭▊╮▻┛╜╖▼╒╀╟┗◎┣┪╳┭╠╌◵◊◅┃◐╃┭╭╝╢┒▍◫┝┴▜┢◂◍◚◕┏┨┢▙▦┭◈▹▼█◢▄▇◢╩◲▴▗┷╅╈┎┑◹┵◦▇╷◙┣╶┓●◓╗╼┢▃┳╛◝◛╝▇◠◶◚◃┦╼╎▧◻◥▎┿┑●╲┴┚▴▵┻◉☀▄▸╾◙╂▻╘╳▲┽┅┍◞▏┥▰◆╿◭╋╎╣◽◨◄▐▄●┆┻▉┒┉░◆◅┏◎╙▥◺┼├▼┖╵┴◄┢◤▾╉╗╓┎┨╟◨▭◐╗┧☀═▁╸◔╰◒╋◼◛◾┧▌┵╦▸▙◳▗◆▪▱▷┈╲┟╠┙▵▹╿◞◵╚╸═▍◪╸◯◬◈╘▷╮●▰◣■▉◁╼┲●╍┚◮┎┊┻╼◫╭▴┕┤◩◍╇▾┥◬└■━▆╳▴╃▄◹╢┪▯╪◇┶◷├▊╆╯▽┷▎▕╳┾▯╴┃▩▛╼┕▴■┱▱╯▅╄◿◲╒●╶└┑┄━╉┮◊◺▪▢◆"
  _894a4bbf[50] = "╾▯◾▥╶◵╓▴┨▚◞┥┰◯▾◉▐▨▰◭◯◄┑┦╺◆╎╥◝▿╣◄◟◛╏◶┢▣◵┐╮▱╱╄▋▙┗▵╝◥○▰◩╇●╌▀┟◱╄╡┿■▾◀◮▝╄┰◬▹◒╫┅◭■▲┶└┯╅┐▔◖◘╛╣┛┎◆╰▍┏◁┵┏▆◦┄▌◰┌╮╓╬☀◂┻◚▹▷▭╀╝╃▼◩◓▼╪┈◒▆▙▽┢☀◰◎╫┳▄└◢┈┩╄┴▽╃┅◳╉╶╠◀◈╲╒◊╍┚┿▍╹╛┱┝□◳▻▃▨█▕■◢▇□▚╺◿┻◝▤◱◴▟╇◌┪△╡┖▷◯▚╞◪╘╙▹╝┶╯├╭◶┾━▦◚┱▆◢╅╇╺◻┴▣┏◕▸╅┞◔╈◶┖┆╪╙◉▇┫┒◥┋△▖◢╇▤╨◴▼▥┭◡△╉☀◱╌△▋╨▗╽◇╮▌◰┑▞◳╯▗╟▞┪┺┰╸◊△▩▾▃▩┓▉┚╟◶◱╙◙╰┉╱╧▔◣┵▗┉╝┱◪◸▰┿◳▕╴◯◉◱╯╒╃┄┓▐▣┓┶┽▻┪┃╨▖◸▱█┪◸┬◗┗◯╴▀╁▸╀╮◲┤┫╗▬►┹├┈◊▹▸▀►◬◊┙╅◪╵◟▎┍☀"
  _894a4bbf[51] = "▜╘▃┊┃▊◁▎▣┺┘╕┇╀◽◂╗▕┃╀┉┦║┄▉┃┾╶▇╶◓┧╩╠╹╺┊▀◙◍┾▲◅╭╶╴▮╒◫╝◄┷▤●▕▫╆▞┃◽◜╔◎┍▽▝┎┠┕┉╖╡╘▣┘►◠◾╞▖◝╀◒┕▯▿░╳┇┧╱╞◘◿┄╩╝┲◐╶╩◴┏◚┶◳┷▀╿◧◶▍╠╗╼╋◳◼╳◳▅▝╧◝╻▒▆╻◢▥╰▌▲┾▅◄▝╇◃▞◗▫└╻╩◹▞◃◲◯▣╝▕◔╎▎┼◔▇◅╢▤╎▘╏◜└┸┿╓▏╒╆┿╔┇▶╁╵◗┚▮◖▊╗◲◘┯┺▓◅┦┗▟┣┥◶▶▏╝┓┷◀◡┵▁╃┶┽◃┖█▩◑┫◲┄◗◦┚┍┢┶╙┯┉╦◂╰┠▏◕█☀╪◝▱╄△▝▹◺━◀►╱▹━◨△┥◾╦▙╈▸┽◝╍┨╈►◤◼◀▚┃▽┿┥╷╀┾░◅◦▩◹╟▾┾┻▧▟╸┬╣▎■◎◍╣╊◞┄●╍┅▴┏╗┛┵┿□┩▨▟►▃▒╓╆◗◻╣◛▯◘┵◵╼▾◗┵▍┇▰╱●▕╕╲◺╊▋░◭▎╷╨◫╭▘═◫◳▌┓╗▣▃┭◀"
  _894a4bbf[52] = "╱▼▤╲◛╲◪◘◭┖◛┃╎╀╊◄╿┤◯■┉▂●╉◲┿┛┉┛■╡◃╟╋╏┤▟┡┳◇╾╃░◞◱▴╍▙╻╽▟◪◎◢▽┈▦╓┨◟▗│◪▆█╓╴◬▮┕◈▨▎╆◡╁╘▒◛◊┋┰╈┬╊▔┛◧┸▤▘┟╬╈▼◧╨╚╹┸◠▵╜┑▄╇◓┉╃◿▸◼◛▷◨╠▯▄◣▍┳►┈▎┐┾▣╔◘◳◠╨┮┡┐◟╛◑╻╊▩╄╂┐▾┺╄┙◪▹┿╶╯╡━◌◈╱╄▦╱┻┧◑╷┦╮┘╈▦╲░○◳╁═╉━╱▵◟┭◦┇▸▽○◖┵▟◐◥╆▏◭◲▛╈◿◼╏┷╼┨╤┭┝╡╃╄┭┴◌╃◉▋╠┭╝◶◺╠╢▢┓▹╍◁╦┼┽◣┍◶┠╎◣◦╶┷┲▉◌┈▇▷╂┳╭▎◪▴╱▄╙├┲╻▝▸╦▊◑▿┞◹▇┵▏◙┶┙▯▇┒╊◊▲┽┣┴▹╵◸◾▂◣╼◮┼▔●◴┿╏◬◱▱╲┇┅◇╮┰◤╕┥╀┐▦╎╖╌╓▂◷◸╖╋▗◷╪◅┈▿┡◶┲┚┤▞◑▲┏◷◍┭◊▰━◶╘┞┬◔◔■◵╗▏▸▘╤▗"
  _894a4bbf[53] = "◓╬◌╧╇▝╛▯╹╥▶▪│╫◹┐◮╀◱╓◭╯◚┫◓╘░▋□╏▵┶╥▮┠◁╷┱╄╷▧◿◈◔╛╓┚◭▄☀╅▹┗◫▪╇▻▧◥▋◣▸▘┴▔╨┕┈◣╷▿◓◭▚├║◿▓╦▇◸◁┯╞◟◭◓╶┚◴◝◻▋◛┥┨╨┥▜┎╲╫┼┴┸◉▐◃▨┏╳■▁◌┩▂▦┅▰◧┤■╲◱▟◯┄◆◤╦┘│╢┤◗▣◙╖╦╤▁┐◇╤╶▝╗◍┻╭▼┱╎╠◘◕▁◭◔▩┿▢◅◑▦◵□╶╯▣┃▨◴◨┢▋╋□┿┺┪┯╯╺▕◾▣▵◧┢◓◎╛◓┽┹▾└▖◈┓╖╘☀◗◑├▊║╛┩╞◲◂┬▅▅╹◣╾┉┽▨┨┣━┰◕┓╇▃┆╱◛┌╄▉┊◇▚▅━╄◳┻┶◴┥◎┋╫┿╟▜┍╤╚▚▕▵◯┘▴◨━╗╶▿═╫▶╂╛◂▰┠▋┆◇▓▂◷▥┝◄╊╢◽┣◥▀░◰┌╨┙◻╦╷╘▃┇▉┏▃╧□▰◼◂◡╢◮╽▊▼┄║╯▼▎┫○▃╏┃┶▞◓▴◰╌▯◔╫▹╓┫▪╘◺▴▭◄▛╜◅◹◃▽◐╳▆╽"
  _894a4bbf[54] = "╴◘╇▩┚╻◡┺╦┑┋┗▸►◐▋╓┛◭┹┋╩╃╝▯▐◅╞┢╿▢╤◣┚╲▆◮▞┐◷◝▩╇┆◨▄▓║╮┛◝┌▪┺◳╣▲◹╓┘▱┉◕┺╿┛◙┦┼╗▣◠┯╛◕┞◧◟┋┐▒┋▶◺▥╷▢▿◅▘◸┊┺╋╘▉▔◵╻□╺┰▔┰◧┗▾◴◪▥┬◬╭╶◛◲◟◛┅◭┼╦◹◄┺◼◩┯▬┺┦△◺▰█╙┪◸┩▼░▄◍▕┍╷╴◙═◒┈◸║◈┶▌▍└▗◊▪┮╋┠╄┭┉■◨▯╀▜◽►◭◈╂◚┵╌┴╂◜┽╰╮▆▗▜█▚┠╯▌╀◥┤╀◇╺▊┣◑╾◪◶▁◧┍╍╶▩▒╮┤▣◩▄▨┖◺┥▢░▓▓◉╰┎▕▘┹▓▋│◹┄╩◽┈╖◈┌◬◄╯┌◗▌▅▞◡◆╩┄╈╼╢▲╨╊◔╼▼▂╨▭┙╉▘▴◴┥┋╔◻◹◜┐▤▩◁◇◿◔╇◪▪┛┫╮┭╋◌◼▘╖╧▹╹◃▸▎┖◎◐◆┶┓◧◑├╠◈▵╷┌┷┽╱▵╪┝◻┵▐╼┟◄▃▘┱╽┞╣◛┢◲┷╗╻◴◁◖╘╉▕┞▃◿╀◡╚◃"
  _894a4bbf[55] = "├□▛┿╭◐╮╕╾┾▬╭╶▻╗◈╟┻╊┖◀┥┥▒┺▛┆╲╘◞┶◐◻▒┃▝◈▧┤╚◗╜◬▜◸▮┌┥▧▽◷╯☀◚▚┧◱◼┐▤◈▌◉▊▗▇◺▄▇╦┨◼◷◻┙╻┞◦◽▻╟◛╽┿◼┽□▶┲▸▂┢▄◆┒┷▲▽┒▏╆▓╆◪╍┑◱╫╆▖┨╾┶▭┌╽▐└◌┯▕△╒▼╕□┰◦┚◭▞┿▜░╬▯▷╕┄▮◥╶╆┠┡┴╨┏▼◔╟▍┞◉╮◆╉▨▩◨┷╟◆▐╍┕◙▍▱┬┼◑┾◄◼▔╉┌┱╎┭◨▂╋╖╥▲┓▿╠▙┲◔┃◵╶┮┼◓┄╍▼▔◟◇◞▃╘▫▖╏┶◁◗◜┸╯╽┊┇◫┃▊╮┭◷╚◮○◕◪╹◗▃▥┻╺┴▍╠╩┚◔╓▽┯┴◧▋◬░┠◯◊■╵┧┮◯┎┛■◲╬╽▫┸╗☀╜◁┙╏▍◐╹▅▓┩╰◳╊◡◎╵▎■┠╃┗╚╅◭◥▽┸╳▩◴┃┺▝┇▐╠╊◾┰▨╧▩┌◗▌┝▋┕│▩▘▞┺◬╊┓◻┵╲▘◻┾┭┑◇╡│╰╘╦├╋╹╒◯◄▏◿▰▔╉◠◦▝▸"
  _894a4bbf[56] = "▘╘☀┍╹╻◊┄╁└◪▬◉▥╣▅┏◆╂▗╋┏╭┏◘│╲▼▁╡◿◞┠◁▤▵◵╂╄◑◝┊╤◠▂◡▧║◝●▷►◹╾▢▷╜◜╰▂╋╒◦◴┝┐▊◑◻┻┾◌┿▾☀▱▚┨◪╛▨╟▹┐╉▐◛┐╫◄◨◆┊┺┶▰◟╟◱◸╃╄┤╶┿◝◪◕╩◮▔◈◼◳╳╺◾▬◁◆┛╄▼╷╷▌╜◍┏◈╠┘◙▘┲╤┺┆┸╣┨◍┊▎■◑◲▆╹▚▒◩▟▝┺╱◇┸╒▴╢▙▘┹▫◒▔╖╊◃│◊┎╲┫┸┅┡▶▾▃◳◩╋╙◊▒┢▃▃◜┩═◤▢╔◌┆▁▷╖┚◈▚╝╪└◿║▉╒◊╶┼○┗◿┩░┰◶┿╇╦◥┭□◤◐╤┠╽╓╚▿■┨◜╿▮◙╇◦╦◡●▱╏╡▹┛┮┈└◁◦▆◸▲▂╂▎▭┃▵◦◷┻◩▼◙◨┽┈╏╎◧┮◂▽┝◚╽◚◾┐▗▟┍╇▒┕▔◤▷╢┠╾◞┩╠●╳◤◣▱╰◓◣┮╓┠╗┍►◺╃┹╞◼┗▵◺┦┪┏╽┱◱◅┸◍◵┲◟▂▮▖█▗◖◴▨╼╧╱◨┇╫▫▣▷╚╱"
  _894a4bbf[57] = "╟┒╵◱◗┷▴╡◟╒▟┫╡◍◙▧┝△▛╋◬┱┎▽╆◘┍╏╬╰▒┑┥┓▖╱┟▾╈■╶◎╉◴╫┭┬●╚╮╶┏▉╼┛┃▹▌╵╪▙╔◔┏▛◲┎┺╪╅┟┠▀╠┮◴◃◗◳╲┈◿╅╬╏┵╙▔└┠◴▆◥┻▹◅▤◈┌◉╗┸◔┌╦┅◫◘▮■◌◛╮◅▖┣╧┋◳◅▬┌┮╮├◖╻━┮╿◖▇◼╲△►┄▷╇╳▚▣┃┭╙╹╋◡◙◪╇▚╶◤◱╜◵╵◝╘╜▚◀┌▞╜●▮╊├┹┙◬▍▧┅┈┃│┝╎┧┰┫╤◒▐╴┑╚┙◧◻▌╗└┦╵┣▷╗◸┵▮╾▀◷┎╯┝■◓◔◦◷◙◽╃◈┄▖╓╛◵┷╛▅┭▧△┲┴▣▼◳║▫△▦╁►▏◕┖┳┈┳╌▣▶▧┊╫◴┳◰┷┟╙╇◂◂╺▟◨╸┋╿◅┮╦◬◴◇┛▐◨○◿┾▓◓╮┻╈▶┧╃◺╆▰◥▓┫╰▏╉╠▎▍▪▂╎●╇╹┰╬┋┞◦┌┈┗┕◠└▦◤┑◤┗╧╥┬□╧┌◀┓▒┿┭◉▂┓◓┴╝◳╰▦┦┍╿▴╪◐┸┧╃┨┑╚"
  _894a4bbf[58] = "◸▟◧░◠▥┢╽┓◳▕╜│╨╮▮◥┦╌▩▙◇╊┖◹▥█☀╿├┱◸►▆◕▀╨▩▹┫▘▣╷▉◪◳▷▿│┤◎┾┫▫┽◚▝┰■▛▇▹┏▕▂▥◶◽□╖◦┈╤╒▽◕◽▰╪△╝╊┘╞◐▃╯╇╚╏╾╠▆╗┳◲◹╅╬◻◴░▰◿┢╣▌┢▲▞╻┲▄┰┦▉┏╇┌╯┰╗◾╊☀▦┲◾◤┒┳◙█▞◌┑◒┩╬▅┾▱┤╛┦▚○╋▔◁╮▌▖▲╢╕◿┽▱└╹╧▰◦┍◈┯▇┉▰▞◐┟◈◭▭┼□╦╿╼◪▔▔┎┹╥╪┬◺╘◞◊┽╸┲┿◫□╖▎┼╮◕◵┽◊▝▕◟◨╀◌┮╘╴┯┞▒┬◼▢┥▆╚╿◩▁▪╓▬┎┳╼▀►┺┽▓╰▙┥▤┨╈╇▶▶▊▕◅▃╤▻▾┍◙▉▾╷┮▞◳┘┚▹▃┖┾▃▀◯▭◕◿╚▿╱◄╗╱╘◱╌└╶○▭◰┾▎┎┸△╌◟│◍◸▕▂╪▃┢▁◷▃╩▄┄▀┉◇┰┥┓◡┍╗┾◟┰╨◙▂╲┐▕◛╿┆╔◚╏◠◻╥◓▭╦▂┲▹◔▊▏▝◢┓╪╹╷▎┓"
  _894a4bbf[59] = "┊◬☀╁▛┝▤├▣▯◮▶▜╌◔◤▂╪│◸▎▫▬┻└╙◃◧━╓┨╁▏▞◮▼▻▞▽▂◽▃□▪┬┠┶╌╫╶╃◶▭┦╋╊╣◝┫╚┒╋▒└╈◅╰╹▛◫▛▙◂▙◒◢■╫▰◖█┢◛░◎┵▋▰◸◙╟╕◺┚┰◝◄┋►◎▧◑┗╫◣◓╬┣┨▦└━◡┛┯◟▮╸◯╏▥▱▵┡◜◍◆┆◒◱◸┴▓╭◄╁┤┙▫▭▼▪◀◼▋▊┫▌◭┿▟▉┪┄▪╔┑┞┫┝◝◂▝╇◊◱◡▞◎┣┯▩◐◄◸◮╪┩━╱◶╔◢◟◄┠▝┐┣▌▙▖├┺╋▚┱▿◤╡◣╖◆╱◗▊╙┽▤╰┇▼◵▔▇▖┊◮┸╀┈┬┗┲╣▍╒┖┟╗◢◱┠╇╸▕╺╾▝╰╸╥◜┄◸◳◵┲▹□╚▱┦▞┾◽┤╒├╖╜◫░◸┕░╵╾▰┇╂╱◧▩╕┠░▓┽╂▕▻╄▗┛◞╒╤▊╥▱╨■┺■═◶┬╿█╎◹◖╓╮▻►▌╏┸┗▓┬▛╴╇┩▪┖◕▶▏▀◩┍┓○▓▥◊╡▢┧╣▵┛╍◁╦╾▰▼╧◎╇╽◮┤◱◙◾◍┇║"
  _894a4bbf[60] = "▃┧◢▩╡┈┇◫▕╍▻◘┇▐╇┖┫◀■╩╘▟┩▼╪┻◄╢▓◁◴╲◧╞◠▔│◬▤◷╴◠┇┆▓►▪▜│┡┢┠┦◒┞◒◦┚◍▢╘◴◖╼▹┪┛◷╔╿▄◢◗▞╷╻┏◖◝╟◀╆▚▩▐╀▷═╨┩◼▍┫▽├▏◫┌╽▏◰◦╭▚▥◎▉◎▣◯△◢▹┲╗╸╲┵╆╔▋▝▖◯╘┏╴◺△◦╡●╮◓◸◐┖▓┈┍┙▬▗◱┄■╽◵┳┟☀▇┚┏▯┠▌┎┯┛◛╠┇╗▙╎┵╵╟◈╀▊┊▇□◄◘┡◝┠▷╎▫◑╉┧╨╺▖╅▱╤◥█◍◥┞╢◎┴┳▎┽┷◟┯╼╡┻◡◪╳▤▎┐┧╟▛╦╁┕▯╍◪║◯▂◥╋┡╉◇◓┐╇▥▝╊╂╷╃╲└┗├╿┚▩╓┣╸┺▏┫▁◛╬╪┥▽╶╈╊╓┒▯╓◅┃╦╵◨┈◘┰╹╶╀▓▚▩◚▵╇◳║▹┆▁▤□◿╹◓╃▵│╉╝╹┧├┏╬▛╜◦╸┝▻└┙┣╧▴╂╛┦░╦┣◣▰◬▗╝◈◔◽┣▀╉▧▁╖▻◳┮▓━◭▋▀◳╘╳◤▪◜▖◀┶┪╭"
  _894a4bbf[61] = "╁▗▐┴▸◪╹▫╨▬▨▼●◽╻╎┨╭┆╢▰╤┛▇◍╃▀■◐◌▗◅▧◮◷▄╊╩┛┖▵╬▗◨╽▆▃┗▼▌◱┨┡╠◺◑╵▎┧◓◘┘◕▥◾╊┓☀┾┄◥┗╨◡◒┗◜◶◛╼◗╮▝┗◿▽▉◤◎┨┻▷▂┬╙╊◥◘╩╠╛╅▿◿◵▫▰◾┟▦▿┄╭┨┥▘╋◳▲╴╗◄╭┴╷╾┺╤■╹┕┸◳═╧◌╚◦╇◚▿▆▖▇▌┮╏◖▖╆◭▴╭╁╰▾╝☀◎◽◦◆▗┴◖╲▉☀◖▾╅┆▋┗╄┦◬╂░║◙▔╏╦╊┱▃╶▻┒◁▮┋▔▀┋╞◸╖╁▢┼▞▖╟╕►┈┫┗┎╻┚◳┫┤╓◳┒┰◲◒░▏┓╚◵▟▬┥◾┿┸◃◓▧┙╰╥◒╧╛└┹╠╝╀╸┑┪┳░▌◛◷│┓┕◽◩◪┫╆◛┌╷◍┄╇╜▉▒╂┩┡▗◴┞╏╌┆▼┈◈╔▤╧┵┇├◪▥╘╸◷╸▆◆┴╪┏┸◟▰◦◍◰▏╤╵◉╁▥◸■┾◐╱╣┗╷◅╼┕▶╥┬╰╥◳╆▇◔▎◼◤┸╨▍╇┯┬◜┸█┠◅▆┰△╱◣╯┭"
  _894a4bbf[62] = "║┧◓▌▝┼◘┺◍╘▭╔╎◟◉┝◻▖┚╷┑◤┯◫┃╺┊┶◄▧╺▦╱◖▭☀▘▌▬┞▌▙╌◈┊┐◅◿◢◤●◳◺▇┩◍◛◤┇◖╚▸◽╈▽▄▖▔╢◿╏▰┭▥◔╎┘┳╎╔◵○═◇▓◝◷▀▒┘▛►◳╛┱┶┇╋┲▌┖┥┭┎◌◖┦▔┵╵┒◊╦┯▛╨◊╙┏▙┘▅┟┯◰▃◧◊╿╿◊┧┳◔╁╄╹▸▕◄┠▣┦╕╃▹╗▍▅╼┮▂▪▃◐╛╆┱╁╢╬▰┞╙┮╴◡█◢▸╄╇▧┷◹▞┵╅◘║■◷◶┽╟┉┘▆┚◃╱◡┻│╪◾┼╺┤╧◚▏╺◝◿┶◭╴◭╘┡◕┱┋┥┝└━▚╼○├▖◦╗┨┍◨◅▭◐◻◸╍╿╿╃◟▮┈╽□┝▤┲▰▾▢▩▟◢◀▰╒┉╍►◝┧╒◓▅◟◮◨╢◲┧┤▥◒▐╟┟◵│╹┎┲╾╩▟◢◖◢◙▓╱▙┃┡◿▌◷╓╆▬◦╊┡▙╬┭╊╻╿╎╫╧◙◚╇▢◑╖◍◽◷╞☀◈┩▌┺┸▇╪◚╅▔◳▄▮◄┳╱▓▷┓┆╊▰┯◂◭┝═◘╓╍▷┿╈┳"
  _894a4bbf[63] = "◘┗◒╬▩▖┴╖▟┶╢▒▔▸◛╖▦◢╁▚╹◞◂┆┍╊◎◗│◟┻┟╏╦┞▆▛◴◺▤▖┯╘╜╛╵▞▰▦┞◻╲╏◘┟▭◨╒▘┠┝▙◆┷╱▻┨╯◘╡┕◴┰▜◳┋◇┰▲▼┒╉▽┆┚╱┶┹◀┦◖▬▰╒╴◍╷●╫┬┣◛◽╺▆█▐╈┐╸╦╫☀╒╦◎◄◚◣╵◨◨┣◿▍╋┌▰◒◇▕◥◭╄┵╡◰▣◮◲║└▷╹┛╆▩┧▕▖╵◎╰◽╰◨┖╅◒╨┲┞╈┖▄┈◈◫◠▧▮◿▪▣◤╁┪┄┒┛╸╏┤▮▊┉▂▵◞┝■○╇▾╵╍◜▏━┮░◣╪┲┤╫╠◐▍╪▙▜◈╪┫╏┥├◛▋│◅━▘╾╫◛├▔◫┈┡╹╓┞╖╎╿◒►╵╡╥▂◡╖┺▩◰◈╬╬╦┙▦╕┪╀┈╃┪◙▣░◔┌▆┌▆◉◶▶╭▧▏╳╔▾┠╖▼╀┡◧◡┼▅◖◼┫◔▙┧┆▣╤◑◒┆◦◆╓▁◱◭┲┻╿╥▄▻▔◶┷╺◦▘▢┛┶╼◟◌▽▙◽┊◅┹╹▢◼▔┐◔┰╎▧╡╀┍┾◪┐┽╢┬▪┅▓╲╉┷╦"
  _894a4bbf[64] = "┿└□▉┑☀┘◵◹▔┬◊┦█┫▃╯▪╷░◚┻┳◳☀◇▸▩◔╕┠╟┡▭╚▘┚┈▐▦◑╭┠╫┡◌█┾┯╣┌┬▚┙━☀▣╤▁◥░┋╃▾▘◠╏◭▋▧┷╆┄╿▴◁▏╞╅┓◵▞◭▰╹┾▥═╄━◕◱◰┹╷◪┪╟▾╆◓◹╟╭◈┳▏┳┑╾▴╸▔┥▁◑║┝▴╅┉█┞◒╁▹╠◿▿▙╓△╌╅▇└▶◰▌┏┴▵┏┈┻◮╱▗◯┣◒┈┝□╱◦◐◉┌┹◨┼╃━╫┌┟┈╹▖◴╎╧▤▩►◡╄◛◎┸┿╥▶║◼┓▽◱╨╣╙▗▫╥┻▬◨▮◠┊◑╄┶◟▙└◡╃☀◟┩◕╥╌╻╝○▹┑◼┶▯◩◖▩◢◂◍▰▄╦◊╄╣◗╷╍◻▊◓□╷╛◾▓┚┲═◙▅◐▿▿◬╔▪┵╝╡┲▶╍┉┯◘┛▕╌╿│┇◶▏◷┲┊┑╛◓▦═◔╒╹┥▗◪◶╔◢◼◐◫┡╣▍╉◅╭┘╄╫┤┎┄╘┎╢◌◦╛▾▷◐┅▯┅◊▦╮┫▉▷╢╚◄╳╿═◴▄│▇╌╼╥╜╜┭◰┿▞▵◣◀◨◨▮╮╨◞╎◓"
  _894a4bbf[65] = "┥┋▽◫▫╚┬▚╛╄◓╂┺┓◝▧╚┿◣┖┴▶┓◪▸▻◚╯┉◡┯▭▥┴╗┆┍◜◢▀╀◱┬┵◐╅┙▊◽┲┮▍▧┸╈╛╏╲┼▀╫▦◊╺╵╨┒┡┗╳╒▢┆▇┗○◾◢┲◬╁◕▊┳▆╸▿△╯▝│┅▢◤◃▣◱┹┐◜╫◩▒╰▇▶◬╢┆╯◠┛◠┝▉▆◃╹╞▶╦╧┹◡┣┠▘╒◉◆╯◱╶◮╉◓◤╷┉◪◢▷▂▼╶╾╄◷▽▂▱┃◧▇▻▒▯▣◶▣┇▝▲╺◣╨╘╼◖●▤└╊▾▯▨◲◺┪◖┄◇▛┎▬╂▩◻▆┸╕◟└╞▔╍┓╸╁╮◠╢▻▄▝╔▄▼┢┘◈╭┢┕◒╔▟╯◡┿╷▖╻┯╶╒╊╔├◱┮▚◂◻◅═▗◺┦◩▂◢▨◌◜┽▅◘╋┉┫◅┓╸┩╔◸╎┕╬◿┫┿╙┪╗◞▴┋◲┑╀◔┍┨▵┬╆▪╥┸┛┭┕╼┖╥┖◻┥▜◇◔◩◺▪◊▏◄▮◓◢◂►╵╖┩┴██┶╶┻╽╢┋▯◍▹◬◌◨╍┋◛◱╠◎▓◉◡◠◠╈┈╠◫◑▧▆┃┎◳╟┟╪╋◚◝╒△╜┬◍"
  _894a4bbf[66] = "◮═┏◳╠┤▼╚╦┖◻▄└┡◁╢▤░╮║▖◷╵┙╝║▒╤┵▐▣◡┅▘◲▧▲▬◀◾◥╘╝╝┧╳┉╠┛◨●╤━╛┫◘╺░▽┌┗┢▌┎▋┍┌◹▍╧┇╍╞◄━╩╺▱▜◞▴┎╽┐◻▆▁┋┪╰◶◨┐◨╂┪┏┗■╖▜╆▁┎╼◭╒╼╿▱◯┕▇◼▴■►▖╘┫╺┭┏┈◛┭◞█◽◻╽┖┦▆◞┚■╳◄◎┸◄╃╣╆╨◗◬▆┼▫┇▴┲▙◛◹▝◥╕◘▯║▁┓┧▝┬╕╬╠┥◶◷▻┤╎◚◩▰▓╷■┏◁▪▊┖◒┊╄▢▿▗┓╎╡◁═╳▮◓╈┠◘▿▣╟╾▒◌▩╟╮╈┱◎╿◤┨▋━┫┹╜▧┓╌┌◼◗◛┈▆▸┖┖┮◡╗╵┞◤◂▿┈╢◑┾┾╦╔◘┆┪╷╉╘▱▚┛├╎◐╮◘┤◕╼◆◜┞▢╤◉┱┰◒◨╔┫┓█◸○▇△◔╋◸◆┹┐◊◛◐┎│▧╩┢◍╱◯┘▱┩┸━┬┟◬┽◂▉┺◂╼┑▤╂◪☀┆▽◲▪╣◾╭┐▗▣▅◀╂╍◃◄◂┪┰╪┦◶◈╚▐▐╧┤◧╋╠"
  _894a4bbf[67] = "◬◣┯╛╍┫◺╾◸◘◛│┴◔┥┬◟╝▫┕░┦▂┱┓┚╎▾═╕◐┄╧┴◆┫◝╺▃▃┿╞┖╤╰■◭○╮◢◳└▨◓□╛┚▩■▧▄◎▅◳╲◚╨▔▢┩╌┚╽╝╣┪◈░┽╥┄▌┥╮◰◤◇╶┤▙┈┟◌╠◳┸┟▔┧◅◑▦▸┨╥┞◐▃└┆╉┾◑╫◳▗╃┲╘◧▹▲▙╝◧▜╧╧└◤▃┷│◬◎▨☀╶┎═▫▜└░╭█╍╕┖▉┸┌◨▋╾┤┎╼╁◥┏△╈┆◷▙╺▼▭◳█╨◆┉┵┖▙╮◥◌◖◲▴┞◅┭┙┇╉╽▨▗╌◗╶▄╖┵┏╟┰╻▘╊◁▙◙╀▰◾▌█▖▩┇▂┟│◒┉┒▊▚╊┄╘◾▷░▛▾▂┞▖◙▚◵╻◵╇┡╪╆◽┢◯◞┲╏█▼┽◩┋╛◡╧▭▖╜▢╘╉┶╭◼▅╖╨◔□┿◦▷┣▼╣◢╲┋◰▖╼┄┕┙┣┶▻╒┰┰▆┙╃▨▫◿◀▙◍═◜▮◿┎▛┦┃◀┴╀╭╈▩┰╘╋▭┙▴╶▽▿┹◁▵╻┏◖╶╶┋◘►◙▷┐╌░╵┑╽▿▼╣◺◳◸┇┆◐▼┥"
  _894a4bbf[68] = "┸╱╰┗▃┅▗▔╛┾┘╭◲◺┥┿┎▁┢╄╈◫▹╴◩▖╣◨◷╘╸▥▦╻┬╨┟┒╰◄┕◲▮╪▔▖┦╂◐╺▼╖╌┚┋╧│▩▵┌◞┉▯┼╋┼╨▚╪●╯╬╄├◭┣┭╴◗┼◉◙╗╳▹╿┓╣▴│◂╧◨╔┬┹◱▤┰└┩◞▏┙◬├┊╹┹▝┈◒◨◂┒◰▖◃▓▯▁╃◅╭▾▢┈▽┲┛╂┐┇◦◷▄┐▁┮╖▅╕☀◕┿┼◝╜▊╲┲▊╭╄┡╣╒╝┳┑└◛╦▷┓┾┷└◖┌┾┮╾┥╀┚▅╗●┭◪╎┆┄╞┗▣▥▾◈▉▔◕╖┕║╶┹╽▥├▻◀▧╶╡◌▛┣▿╹◰▞╂◓╉◷◝╭◖┺╞▀┎┪┐◊╓◎┽▫┩╪▊╕◀╞┥▽◈╋┵╆╂◨┇▹┩═┭▣▻▶◌┓╓◤╃◄╽□△◕▱▇▝◥╊▃╩◣┞┖▸▯○▣▯┠▲╚▿◈▂╲┶◢╲▘┃┌╏◸▔▆▨╼╆┳┟╤▬◪▤┯▥▬▍┉◲▋◉◸╚▅▬━╡┻╰◹◒◼┧╁┴╒┚▙▊▌┮┛◳◒╈▃╻╔┳◌╙▘▢▪▐╛╾◁╾┾╱┸╮"
  _894a4bbf[69] = "◥┺◆◊┺┹◼◡▥┋▷◷┍▵◝╣┡◣◫◑▌┋▿▯┸┕▄┓━▆▾▸◆╶┚│▊╯◩►▊┤◼▃◭━╷╹◝◣╡╯▝◂┝╤▴▻▹◈◂╙▚▒▌▃◴┱◐▽╃┘╅┠╏◼◖▐◰╆┐◧┌▗▁═▙▆◛▒◥╰◜┽▅▀┍▊▗┠◔◐▢┚┊◹╛┤◽▿╰▬☀◷◉▀╛◒╈╜╈╜┎┆◍◳╜▆┎◷╝╄○║┪◼┼╎┡╤◳◤◈┰┗▊╷┟▩▗┺◯▴╝▩◀┿┦▮┊└▌┈┏┥▗▷◯┧◱◦┡┛╄◹┵┠╕┩▘╠◛╊◼╯┳◵◇┐░╥╬┒▱►┢┄▼┈╡┑┶╴◢╮╌├◠▵▼◒▶▌┿■▮╻▕◤╨▢▄▨╯▁▼╵◄┾▀◌┣◷■▚▨┙▃┑┅╡╜◽┒╠▬┩╣▦┚◆╽▏◧╄┙╆┓╙▖▼▕╔▎╬╵▂◪╼▄╴┴╚◆╦┆╍┄▇╴┻▾╳◃╥▒┑◴╍┑◩╋◟◄┧▋═┤╬┳╿◉◷▔▃╌◇┽╦▻┕┬▰┈╛╛▢▢▱╟┱┑▭◤┰▞╸╶├╓┎╚┨▚◾┧╖╶┏◎◮▮└◀►╿◭╛╻┨┯╹┨▐"
  _894a4bbf[70] = "◻┣╈╮┃┍◂┑╻╹◶╘▂╸◊▏◉◸╧▦╽●┨◩┨┡╲◫╧◦╈◣╦◄▘◱╙┒╚◇╇┒◼◯╤▰╨║▅△▴▲▔╌╷┬◗┈◚●◓◯┭▉┈◯▖■▟╞▲▯╧┊▵◺╴▸◷◞▆◰▉╁◓▭◔▢╈□▅▫┆◄▝┡╓◁▗▓┣▗◯▜╧╀┴▴▒◶▀▟╢┾▛○╴◞╆┳┤◯▰┛╕◶╿▨▨◾◕◦╙┰╶▗◉╿╖┶◬┽◵█╻▶╏╾▋└◑▣═◟▞┶▱▘◵┛▎┛═┪╵╉┢╭▢╠▃┡◟╘╨╘┥▖▗┴╩▭╳╢◰○▔┸○┐▧┶┋◰▤●┦▨╘▫═┢◷┦╠□╣▮▩◪◳┥╁▉◂╜▾╲◢┠◨▛╤┏╹▃╰◱├┃▥╵╝◽╨▷▐▩╛╅┠┓┊┗╧▌┅┥┤╣◤◹▎╚◠═◬█◡┋◲◇◥╓┟┄╊◜╌┚╤┠┶▘▌╮□╉┤◹▸▊▋▭┅●╊╻▄┘◑◩▯▸┄╗◟╧┵▴╜╱╭┾┓▭┥┊╀◔◃║▌◕╔╿▏◳╭◲┼┻▞╙◨▪╡═╆┳▉☀▉▶▜┅╶└◷╟◛◿╅┴╳┕┺╣◄▔◻╦▛▒"
  _894a4bbf[71] = "▣╽◻┶╌▞├▙▥┭◦◑◽┌╠◵▴▨●◹╽◠╭▕┘║┵╗┍◁┴┆┊▻▁╄╪╿◸╷┬▥┬┄◧▣▭╳╅▖┧│◌┏▵◣▁┈╣◜┵◤┶▊┸▬◱┒▛░┱▉┓▽┢╓▵┣◡▍┙▛╌┺╝┩▲┋┱┍┃▘▲╇▲┼┬┇◗◐◌▒▇╗◛╀┲┯▬┪╞▎◵▝╤▇┷┈┚▦◕▉☀◡┛╯┪▘╆╲◹┆╖┼▷╳◔┈╧╯◍▯▎▅┇┾┝◗▾┛┸┶◔▃╣┿◒╌▞△◡□╜○╫▧╜▊○◿╵┠┵╳◪○◼═▱◒◙┸▾┱╲━▧┡╟╏◪◶▟◡◗◡◨◒◴┬▎▃┾◰▩▒╚◊▩┥▋◲◸╪╻┩◧▤◎◥╎╙▨□╮┒◼╨▩┐┎▃▄┧▫▪◝█║┺◪◙╣◵▫└╿│○╿┑▜╴◒▿▧◛┰╨▝▬┉●┍┥╆▬▴┼╼◐╿╀◅▋╆┷╥┧╫▇▷┎╥╼◇▤┌◹○▿▟◴▎▜◬╪╛▮◃╝┴▤├╓░╨◟◸╴┋◾▎▙◇◦╵▹┏◊▗◮◰◓┠◬▊◍┆┭▨▌▆◼○▁▞┄┰▭▋┹◣╩╪▵◙╃▝╤╦┡┴╚"
  _894a4bbf[72] = "┗▢▔◿┿▜┎╣▦╜╙┷╶◯┙▔◄╆┥╊☀▯▰╓◑┮◸▶▟┾│┟┕╤▼┋╬╿╈◶╫╻╶╋┢┘▢◑◾☀◌╂┢▚╨▙╦┓┰▒╁┠▐╆◅╰◟┵╷╈◣╧━╸◦╪╩┝■◍▀┯◱┠▂┗┛◐◡◥╧╂▩▣═▖╺▮│▰╇╝┣▹◯◯▖╷▨╊┾┖┽┴╘┝▞▹◹▄◙┝◕◅┄╈◶◿▷▢╝╖◺◵║▜╗┪◴▞◫┏▁▖◁▱▗┕┣◍┋┙━╔▥◬┾┨◐▲┒╏┠╸┸◫┾╰╇▖▒○▍◨◑╨◱┐┙▭┾◞╃◻◎┿▅◮┌○▙╢╱┙╆┈▤╋╺◝╦◯┫◆▫◱◿▣▭◈▱◴□▎╔┄▻◆◢┭╊▥╽┪▽◎┨┭╊◑╤▶┤◱▪╳▫┫◑╍◊┴╌▶┖┣┘▏▯╬◅┼▽╗│╗☀▅┥┑▹▧╚═◯▆╔◂▸◾╎╕▆╈┒┗◛┊┲╌▨▮╋►▿▙▕◡┅◬┕╁▉◿╲◧└◶◁▥┎▁╞┠▭┃▖╕┇╥◅╒◩╠◂├▟╇╷◭◪◤┏◍┫▝┺▹▗◝┉╡◔◶▩▄○╋◈▟╊┃╆▢┋╋◉▙▰┺╳╇┐▃"
  _894a4bbf[73] = "╯▐▵╝◞┐◣╉◗▆◹▍╈◷┽▖▵◱◌┝╻╙▭▷┸◶╅◺┤┈▥▫◒│◓╻◊╂◞◛◽┞┍┨╥▗╍◯┓◵╀◴╡▆┤╜╵╽┛◅◘╖┡╃╥▯▆◢└┎┹┴█◹╅◘◥▅◲╱▼╮◻╧╖▚▋╝▗◩◤▘┯◘┎╎┽╇◟╶╄▥╝┪╼╞▆━╆▸◆┒▮╁▾◻◺┢┌◈┡┕╬▶◂◸■▨▗║▧◩╿◷▭╤╝◄╨╃┘▻▹┚◩◆▪◛◉┳◚▅┨┐╭┺┼□╥┲▚╀┢▽┛▣┾◐┰┞▇╡▜╁◀◨▪┴◆◥▏╣╎┡┲▵╶▅╙╔┻▲◺╃◲◴▩◗┆┱△┕░┰◲◤╋┖▽▨╴╪╦┅┃╯╗▴▟┐┱▦◞┖┥║▂◮┘▪╏╪┿┮▅□▼▨▆┃└╟╦▥◛└╴▨▋╭▕╼▋▆◐┪◘◍▔▵┅▝┭╇◯╫╌▕◙╤╖◂╱╗◟▌┦◑▒▾◐◂┎▽┺╻┺◥┱▮┓╣▢┚┬┶╰┷╵▎╬╋░╡╶╺▙┊╎┨╽▔╦▇◚◌▴□▻╀╴┐╢■╇◊◜▓◑◲╒▩╜▯╆○◒╞┤◸▫▚║┦◐▖▅┨▪┃◿◄┘█"
  _894a4bbf[74] = "◫▂◢┚╅╫┰▊┖╣┲▎╴╛┚▜◐┃╣┠◕╄◯╮◱◡╞┾◙◠╉│┉╅╯☀▙┄◱┓◳▀◚╙☀◗╪◘◁◐╱╊┊╎╼◫┡╂◧━◤┃║▔▖▿╹◜◶╰▥◖◼◟┄╰▵◛┭┦▘╙◽┃┙▱┵┹◿▙▣▐▾▴╝▽╓╢┉▋▢▁▽╟◥┩╋┎☀╽┸┗╡▉◶◪▻╳┚┓┡▞◺┿▌▇┳◻╹┚╇┚┵◲╸▼┊▪▯◜▟┌╷▷┳╁◝◷◱┻◍╬╊╗◻▜┙◾◴◌╽┓┋◂▬◰▴╺◔▱▮▹▯╇◹▯▟┅◷▏╮╉▭◎◨┊╃┈◂◪┈┭╵►┷▝▏╈◔┾◓▇▫╒╾┋◭◟◴┇╡▒┢◡◨▿▔◢◀╶╔┛◄◮▸╖▁■┴◍◬◈■◡◾▌╦╓▖╇▕┳┍┛┪▛◸●╒╌▮╟◬▣◁╊┒◱┮◲◄╰┳┵◧╴╥◗▍╚▎╎▨╥▟◦┓◊╠╨▸╉◵╵◛┙╛╲▐┨◼┸◜◃◍╭◇▵╒┚┩▀▎╃▉◥▲╿▣╊╻┊▐╹╗┺◚◰┄┈▦▣╅◵▞▍▧╘╥╌▥╯▚▞◘╩◁◙╼╳┨╪▚▶◱●◌◥◼◌╇╪┸┭"
  _894a4bbf[75] = "┨┳◗┝║▘┷╨┤◷┵┚╊╶╴▐◶◱◸◎┴▉┕▔┕▦┏╕◬╍◺☀▧┒┧╟◽◾╄◻┢◢╃╯╮▔┾▕╎━◀▣╾╒☀◡┭┳▮┰◎◲└◌╷┻╚║╖◘▨┗┗◇╡╥▹▾┹◕▾▚╭◌╥◬╾◄▸▎▅╵╘┝◸╩◦┴╦═╭△┼◈╔▤╳◡▿☀┏▕▔◼○▾┺╒◳▜┻◍┏┷○┰╇▟╛┋◴◪┬◷▢◦┫┎□┑◪╃▔┈╒▆►◴┲▄┏┯◒▬▛┉╊◴┿▉◨╫┄▕┡◈◍║╽◜◛◫◑◱▮□◹▂┕┩┎▶╴▥╛◷▼☀╖╌◷┺┰┛╿◲▴▀╊▅┨◵◎┖┠╩◶┱◧▹┝◯▞┷┬╼▩◝╩◫┈╠╍┷┄╄┹╾▅╬◛╤╳◊◌╫╓╀┘◒┸▛▲┊┧◠◱┧▇╨▝◁┪┌┛╭╃┮◠╛╂▚◠━┹┢◊◀┾◎▘┶▘╴┾◨┉┴◾○▦┹┛┰╎┖▐┆╩◄▦◖◉▖┈◁◤╔▀▐◾┡┽▽◍┅▃╆▀╿╺◊╓┡╳◪▭╛┸◢◾◹▬╔├▲►▷╂┈╦┪▀┡▓◯◾┦▐┌╉┒◍▫┡╲◈▅├┷┌┄▽▓"
  _894a4bbf[76] = "┬◀╃┑▏┃◝◊╊◮┌◒◥┫◼╉■▌▐┽╭╶▧╜┙▸▎┢◔╧◷╸▶▟┷╼╵▆◝╚┧╔┪╊▥╬◞◓┉▛┽╻◐▂╴╍▤╅╫╧▅┶┚╰◤┖▶╉◿○┶▏┕►◫┨◰○┶◰▸╁╟╨◽▫▦◇┳┊◐◰◩▒▋╭◻◓◸╹◻┻┋◝◄┿╭◶┷╒▯┵╄╘╨╺╝◨╭◎╶◫╞◬╣▔┷╞┉◂▩◡╽▣╽╱┱▿◧◞┘┄▀┇▰┗╨◵┰╃╹▜╎◴╆▙◰▰┒◾┴┾├┬┽◪┾┑╫┣▀║◙╢◹▅▛╼┛┆◎◱╓▽┉▮┪▦┣┌◛▷◧◩╪◫╾╶╱┐▌▛╈│╂┕▥◖◧╢▚╲╤▣┄◛◾╝▲▧┉╘◍▄╌┖◘╛◦◔◶┍═◛◴◺━┚◽╈╬◠▮┘▻╭┬┿┡▷╯▘▙╙╔╅╉╦╌◲▟┳┲◣┊╜┕◔┝▚┰◾○╟┠╰┠□▯▾╇▤◸◑╥┫△▵▭┿┻◿█━▥┨╌◕▓▖▦╄◡◚◎┙╂◾┹◂▌◿┬═◿╵▒╏╜┒◨╤▧▽◉╁◨╙▂═├◟◠▀┥┦▵┟╠╏╙┛╫◅◄╬▧┦►▥┑◳┧◵"
  _894a4bbf[77] = "╘▯▔▦╚◜◆◘├┡◟◯▂▄╺┍▰┬┼◗◩◢▿┘║▩◝◲┴◕▇▛◪◖╇◟╼▁◛┉┖╤◉╆◄╷└▖◞▜┬▾╭◑▋◵◫┬╾╕┐╊◇◂▧┣╺░◳▫◍╟☀║╔╪▥▏◙╺◱┻◟◊◛┽╗╰┻╩◑█┖╹┺┑◴┶╪┮╥╜▐╄┰◉◣▘╮█╾▍┇◝▮▶╏▫┄◇►◓◄◛▶┎▧◑┵▃▩▆┨┷┯▼┗╄◳◸╛╹▶◐╶◧╢◳◰╥╡┺▞╉◜◵╬▛◄▪╃╙┽┟▩▹╎◼┬▩◫┿◷╞┞┉╹▃╔┆┅├▧▁▸◢╲◊◹▕◤◜▏▕┷╖┈▽◫┃◼◮┘▔╌◌╪╦►▤◍┴┡┍╩▿▱▯╺┐┖┐◸┝□┗╞┏┺◨◱◑╿╭│┿╱◍╛┭╢┡┥╀╫▀○◒◃┼▛▵╷◠◚◱▛◰○◽┏┦╠▹╥┴┤△┬▞╏╯╌▫▜▱◣▶▫╥╇┰▽╃◥◨◰▘◖◱╨▧┎▤▋┥☀┥╊┗╎◾┽◥╟◺◫◔╯◂▔◜╚┏╢▊▻━┈☀╫╸╎▆◉▊╸◼╎╣╔◉┯╋▴▸┵╅┩▽╔◴◃╣╸◂╮◉◴┵┢╋╙◅"
  _894a4bbf[78] = "╇▴╌◮◒║▋╊○╵◑▨▘┛╛╾◓╖▉╺┢╷╽┙◴╳┌╕┇◪◷◉╙◽▒╭◡┬╀╪╩┺╛■◪╰╴◈◝▜▇┰◃▰◸╗╃┅┯◇◀┼▛◥╅┒○▕┼╊┐┻╆░◼▮╨▁◄▦◽╢◕┻◄┒┹╠▱◤▘╰◌┊╴┣▟◝┻◝╭╋◳▘◐┦▕╙▍▾◶◶▊╗┗◪╻▻╷╕╅╶┇│┽┮◕┪◡┣╳║▿╄◱◲◎◾┅┒▍▮╍┟▔┟╶╸╘◼┤╧◶┒◷╱▖◺║◭◿▧▢▉┟┵▗▢▦┷╊┙◨◰╅◴┨╰▏┈▱┧◺▶◽▙╏┫╶╓◸▜╪▥╱╤▖▝┸◊┙▊┷◖◮╶◐╤┸▬┮╧◲▪▉╞◽■╢╮└◃╫▞┚╰▿╌╦▅▄┭┃╭╾╮▿◣◁╾◛▌┚◩►◉╻┽│┖◝▛┨╾╉○╭╙◕╒┯▟┦◭▸░┯┟╙╰╣▘╪╁╄╁▹╻╵▌◗┣╬▍◎◝▆┕◢◚╝▩▄▫╨▤▚╈▒╁┻╩▆▕▻╥◽╚║┛╝┇◣◈▃◇◕═▞┱▽╌┃▇△╀▘╱╴◜╬┲╭▦▍◷░▃◐▅▶╧▎┶╨╇◄┫├◊┪█╝◁"
  _894a4bbf[79] = "◮▉╯┈►▹┖╟┴▚◁┚╘┭▇▹┬╩◷◕▷◤┗╇┳┯◣╭◂┺◀▫▍●◫┘╱◞▤├▬◙◎▢◔◪☀┄┋╡◭╷┙▅◓╰◪◼▽╉┐┴╝┿▞▇╒◻┧◆┇┆┮╟┆╲╃┋╒◦◄◬╵┥╬▼╲▲▁┙▟◩◆┿▞▔╖╘◢◘╽╷╘┸┼╖┤┈╯┕┙◲╝╵◜◠╟┠┧◎◃◾╌◽┗■◆▾◇╉┲▮┸▊┺▦┅◆╜┤◖▔◘╬┦╽┰╲▌◳┓◣┵┰◓▽├◪┯┇◷┹╅╽▹△┼╺▇▊╶┻┝┏╽▶│◺►▾╪┌╤╍┵◳▭╫◱┢▛█┇▉╃◰╥◐◳▚◮▻▟▝╳◱◵┇◚◎╛┿◥▌╬╟▊█┊◾◈┪┿┫┠┽┄┇╊◵◮◡╈╌▋▅┟▷◷╟╎▀◯▪◞├┝╒◉┲▶╮▐◥╗◸▯╿▢△┃◥┛▇┑┳┋╓┎◈◪╣▂◛○╔╶╩╃▥▁╒╻╻▦▃▤◣◻┒○◩┖◼╲◻╪╾┉◊◨┻◠▛►╣◅▥┫┑╴◤▨▃▍◻▜┍╝◨█╗╇▾┷◼╪▎▘╬▮┊◰▟█◺▊◧┻╊◷◲╒┊▹◊┯╸╏┈◜╦◝▬"
  _894a4bbf[80] = "◛╖┴┌═◆╴╜◻┅╽◀▥◀╝┢▁▗╕┿▸▩◴▁▥┸┰┊╘◾▒◝┨╱╋△╉△╌┑╆▯◪▚┺┉◖◕▍┾▚╏╘┗┽▓┦◢▶◗▴▕◜╍┖◶▍▾╊◂╫╰╮╺┒┈▭┡▼◶╲┮◓▆┆╴╻▞┑◟◅◓┊╁┡▜▌┾◕▩┎┋┅▄╺╹◙╂◩╵└┳▏┅◂□┿◕╋┒◌╕┮▀▎╌◶╵▥┹╭▯┶┍╩◤┗▆◟▟◼◓◭▮┨▭◮▲▸╂▸◨┫╂◨◳▓┼╶▧▀◻┹◬◼▴◫┲┉◎╫◜╆╒┱■╔┞┆╄╪╬◦╈▍╧╢◓▤╮◸┛◔▔╍┿▰▣┍┿▰▇┎◭▶╯▤┥╆▎▓▁┲▥▘╉┌☀╮▩░▇▭┦◫◇◘◗╷◖┣┊◨╃╪◶┐┭▰╨╰╒◜╯╵◗▶╼▩┉◱┼◵△╲◘┅╏▭┖▴╳▖▤╻◣┋┳◴┟━▪◳┧╜┅◕▃┭┝┬◍▦╣┽╉◓┺▩◟╊▭◣╰▝▝┵┱┟■◀╟◕◎◀◇╜▿╿├◺═╨◳╂◤┲◾╢◱◈◈◹░▓┻┗◥▤▇╤▊┟┻╃◉◇╲╒◥▮┡┖◠▟◴╎◴┷◞▭▶○╂"
  _894a4bbf[81] = "┝▩┢┨◴◺╎◯╒┚┒▹╓◠┵◷▌▖▻▗▎▷╝┴◥◶╕┴◉╧●┤◖┤◻▂▉▞◓▂╤┝┃┻┚╶╔◠▗◺┫┶○◨┤╰◈┢┶▽█▩┈╓◨╫▚◅▏┓┾◉┦╘╲▏╔╮▙┗╣◢◎┇┷▌▴▭□◃┼◝▴┶◖▭▒║┠┊║◀╟◐┦╻┚┟▞┠▵◾◩▮☀╗╟░┒◗▬▍╥◢▥┦╬╹╔▁╄▍◫◎◂▝╙┆▂═┵┰╕☀╼▣╩◒◻◈◬┥╍┆╢┭╒◚╰┚╠╜▧┳◀◛┚◶┳╰▧═╋║┮◧◖╡╬╖┲▐◙╬◃┡▅▨┖╩◦▫◟╻▁╒╪▋┄▢╫╚┤╏◿◷▀☀╕╜▘╬┱╊╰◥◡┤◼╌▙╝□◙╚┌◐┖▋▭◉◁◰┬╙▇╚◲╫┞╿╦╅╿▐◧▯┷╈◶▕┪╌◳▻◽▊▉◨╋◀╷┢▂╩┋│▔◠◔▌┉┻□▗▦┛▄◟╜◷┥┡◣▽┇╔◶◂╦┞◼▅┊△▬═◌┄╫╨┲▽◲┤╛◰◂┋┸▂┗┯◚░┰◼▂▼╨╫▋◬┿═◃╍▥╷◨▢┱╌◝▛◍╔╒┤◒▊◪▚□◨╻▜▟╎╜◺▯╉▔"
  _894a4bbf[82] = "╋╗╚◻◺═▔◮▃◒┘┯╏▿▙╆▪┗┠◖▟▇◟├◣┒◱╘┡╶▾▇▯◫╛▋┦┚○╸╎╘╽╌╪┛◄◨◝╠╔┅◩◢╚▒▇▥┹◐▏╄◒┹◹◬▸│╞╝╮╺◈┴◚┹┣┦▜◍┨▱╧┧◈◸▩┫▬▟║◕╞┰╏▵▦▿◳╥○◘╆◷◚◡┭┬◪╸╛╔◵┑┤○┭◘╨▞╯▇▂╣◩╵◀◳┓▧▿▖┢╩█╚┚┟◳▟┙╱▁┡┒╈╔◛░╗◙╇╙▔┧╲◳▜▇┒╾◶╸◭╻▻▊╺╀▏╠▾╚◷┌◤╎▘◍◊┚┭╿┟╷◲▎█╬┭◥┮═╣╗╟┷◴◸╟▢◔╰┦├▪◼◤╳◛▗◷▾┻▧┋╛▀╚╎╣╌┤╅◬▨▁┗┥▽◭◖◮╉╀◳◐╇╬╮╮┇┸┓╥║▃▮╮△┟●┭◺◷◮◾╨▕┍▂◸◃┇╬┃┊╛◩▯▏┢┞┥◈▛◽┇┱┇┊◫▸◇╈┫▵◨╮━╓◜▵▪▚◧╫╏┡◒◝┠▃╅◂╸║◣◊┈╛▟▦┠◦┙◳╃◻┙╙━┇╿╒╅◈┳═┇▧╁◥┎▝╬┅╻┰╢▤◵╦▹╧╳╊◐▋◊┐◙◛╰"
  _894a4bbf[83] = "╢┨◤□╥┊◊╭╭┼◯◯╭┖╣▋■╭▍▥◨▔┬╌◂◑┢▜◠▏┶╸◓┪▯┵▱▽◘►╫┫┣◛▎┍╭◒▩┞◪┮▨◞◁▐┓▀╈▂┻┽╱▃◦┚╣◤┏◦◆╰┹╪┿╱▕◾╵┷◲◢▯▝▁◸▻╊◗▌╃◆▍◂◄▎◜╄╒▎▱▭◞▃▶┭◡◕▎►┺○▩╝┶◀◩■╌┘╋▓◡╞┛◥◃╍╼┙│╯╻▦╗╨┠◯△○▅╷╁╅┖▒┖┒▨╞┽◱▄◳┪▨╝◐◁▣┫╎┈▷╇◦╢╣╴▔╪┊╠╯▁◮▀┣◟┣┓┬◀◯╸╨◸◕▹▖◻╕╀┯╶╈◤┫╃▲◻╏◬◅◜╒◔╈╀┏◀◜▲╵╠◉◅╰╹║┝╤◣╏╥◟┳▘◒╤╸╃▻◙╊┪█◍◛▨╡■◤╌╟┏┄▕◅┈╳▰╏┴╤┯╣╣┐▉◩╴■▒┟◞╦╦▫◞▕◲◌┱┖╋┙╱▥◧◸▄◱╻╁╾╠╥┋│╫┥◧╫◠╆▙┉▐▋▷◔◀◉◹┼▬├╋┆▢▻◟◡╒╥▒━▷◗◪▮◻╤┘◑╁╾╲◺╥╕░┿╈◸▓◸◜▵◗▫╥▄╓┫┕┾◢◑┴┕┊╌"
  _894a4bbf[84] = "▂◥◊◳┡┅◳┧◙▖█╝╔▓┲┣╙▇◥◬╴┑◬◄╀┛╉◚▀┓▽◫▋┐╙▧┆╧◧╟┃▶▶▛◻╜◳◓┼┧◥▊╫┘▼┄┑╻╭┭◎┆╌▤╂◨○◕╗╯┧┦╱◻◲▝◠┩■▹┤▋◖◒▂▌┪▟◉╹┴◎▭┗▉▴┍▹▤▼▄◬┛◖╆▿┧┬▤╩◞▄┫╣╜┋◛╧◸╽╀▧▆░┉╊◚▮╖▋▁◃◊▰◩◢△◒╦□╤▞╷┨╉╽╞▊┋╇╒◑■▌╶╌╪▴▿◴▘╚◘╱◖◱╈╴▫┈╭◂▄▌╌╈▖◁◰◌┪┮╞▨╅┤◴◟╯▼╽┞┬╠╂◨┼╩▓▖▃●◑╨▷▶▎╰┾━◍◎▶┚▊╛╲◯╘╲│├▹╗◫▂┞◙◪╓┵┽□☀▚◱◘┨┌└┎▕◛╫◞┼▪╀╬╾╻◉┏◌◾╷╏▫▥▮◷╀╨┢▧▏┸▣▞█╾┗╞╜└○◭▛◺◱░╅╿▉▨┇╇▶◩▰═╺╥◀△◩╵◹┛╤┳╢╰┰╛━╅▞◄◣░▥┟╹▻▄◊┽╚▪▵╸┈◹▿┬┥▘▊┞┥╯▝╞△▄◼┾▅◵┌◣╇▻◦▚▻┾╫╹┲◶▣▁"
  _894a4bbf[85] = "┃◛◩▖◃╖▝┌◐╚▧◶╗╓┝▻┉╎╙▓┙╽▖╥┲╂┃◔┓┑◟◁◸▩┑╓┥╺┅◔┄▷┈◕╝╙◃◍┗◔▖╌▧┡╿┓┺▱╙▂╝╘◽┶◈╟▅╋▐┸┥╣◄╡▄┤┸╁┗┃┋►▣▓▶◗╌╀▭╭▪┝┰▿▾╖▵▗▮█╪◼╏┮▣│╓►◥▟▒┓╮◩▝◵╖╾▵▫▞◌╆◤▯╽╊▱┣╿◽▀◻╀□┳╩╺┣╏▰╥◡╞╽╮╶╄╂╇┗◍◎▢▽◀▙┝┡▬◆╩▾◣╝◊▦╯┽◠┳╲◒▦╂╿╏┶╞┉◑┵▰┻┿╪╔┾╊╝╮▎╆┕◰▌┯╉◍▴◆▀▲▞▒▘◒▁▇┗◖▶╈◲▗└◐▩▱┅┆▤╚╛▉┨▞╂▉▮┹◪◐┪╓◕◣┯▕▶▯╃┐├╪┱◰◘╓╂┙┊┲▎┤╥◨╹┆◱█◲◾▚▩┘▷┤◚◙┋◩▕▣▇◝▩╾╌╃►╝▶◁▰▙┽▆╔◮▿┏▏┇┒▉○┄╮━╁▜▗╋◃☀◹┽◤◨└◍◲▝◓◌┠◇◵┵▭┢▻▦┑┟┖◀┃■╫┾┷╝╒◗◍◖▆◬◆◻▹╿▛○┕│╸╌◖╺┥┲"
  _894a4bbf[86] = "◓╲╛╼▨█◐□╪◹◗◚┕◨┤┓◢◨╧◟╦◫►┪▏◂┯◻◛╘╴◳◘◜▃╰╿╼◖◓◣┞▋╒◉┄╄◉┉╚┒╙▻▕▿►◑┖◈┲┎▉◗▌┨◦┢▋▙╋┖┽╌┝▾┧◱╓╬╒╛◦▵▒╼◢◰╪╗┚┋◸▞◺▐╬◚╵┞▬◘◦▧╫╛╞►▰┼╌┩◤┝▮┡╃┣┶░●┦│▬▄▟┭╹▄◃┡◁┓┿◒◂▚▙▔┷▐◲◍┴▣◥▪◺╥╝╬▓▃▎▞╍▂║◜▘╻╰┅◳╼◚╅┻█╳╉┝▉┎═┍◂┳╼▄╂▼▴░━◲┗╟▙◠╳▙◙╀◧┃▢◊═◱╏╬▙╸╲◼┙◉◈◒▅□▼◭╬┒┩╢◠┛▾◲╀┬▙▁╧◑╠◳▐▷╽╃┖▕┠╒▽◩┪╝┞▚◥┑┻◔┧┬┄╌░█┽▐╟▹▥╈┖▕╫┴▵╕╖┛┣╸▮╭▧◄━┷╷╬◞◒┹◤┕◂▏┷◮╍║◾▛◥▟═╬░█┅▅■╘◪┏┾┫◑▬◶◙▊╘┑┯╥◚▬┢●╦◲▤◨▚╠┛┭○┴┌╎■▾╟◍▫▘═╠┧╇▾◤▚◽◶▏▕◛╡◨╧┠◞╧◂"
  _894a4bbf[87] = "╤◍┹╟┸◹╼◻▇┿◒▿▂▶▝◵▊◤▧▱◚┉╊╶║◇▄◧▶┟◀◐╫◑╢▦╤◣┵▙┄┶▞╫╚◩◡╥═╍◹▕╷◰▁╅▐◶▵◷◉▞┺◇◮┫◄▷◫▫┄▩◫╕╜◭╛╏┳╖◷┖▕╲┏╁◆╸╣▜┼▒▲┉╟◵◮▵◊░┩▝┌▘╍▏◙◶▄▎▢▀┌┼◎▽▗◐▶┉╯╳┖◲┩┊░▟╮▬▢┷▂┞◓┦▨▊◰╠◈┎╒╔◻╍╚▤◔◀┵┤╮▤▦◺◕◻▒┌╬◆┾◾◐┲╺╳▨◷▙└╇┸▅◩◶╫╹◀╳◮▊┩╘▘┠━◑▶╍┘▹╢▽┑╄◸┶◡◨┨╌◃┡▂▽┝◠╧┓╩◃▏╞┭▱╈▤┨═▤┐▬┧▙▫▀△└━◽┨┛┺◵◵╦╣╟┽╖█◙╇▂┌╪┥╦┉╁┏╃┭╧╮╬╟▸◊▻▱▲┃┎◨┍╔▧▝◳◟▩▱╪▏▢┄┍◂▿╵▛▯◃║▖╀┞◸◼▹▦╵┚╱╖┑┸┛◂┐◁◽┼┺△═╉▣◹╰┟▾◆┽┶◒▴┩╾╁┩╾╬█╵╍▣╒▐┺╬◯╱╁╬▤□╤►◽▀└┈▖╶▕╗┑░▌╜"
  _894a4bbf[88] = "◎◲◃┅▒╨▯◱┡◭┷╖╀▟▰■◰▃▍╗╌▽┹◙┐▪╽◮┊┲▎╍┅┵╢◞╭▎╅┌◽◹○▴╳◲╷▽┾▰╁╴▐╬▀◍◁◤◔▊┕◷▌┤▴╕◚■▱▊┧▏╺▬◡┯◬╽┩╰┽┞◥◸◛╴◫╭╜╇╿┬╫┲╃▮┹╱▩◘▆◯┲◓◚◕┪┸▏◺◒◃╟▶┼◄▎◽◍▆┢◐◭┊┵┃◶▏▍◸◂▤┄╖┕◰◁◴▶╎◾◁╼◪┱▌╵◵╁┝┴▨▪┸┣◤╫┤╿╮╢┣┇▉╠▋◿╌╵┠┘◝▋▽▫◦▐║╜◤╶╃▮▀▴╓▱▷│▲╗▪▸◬▃▾╿├╀◣┤□◦┽▹◮☀╷╬▞▙┦◺╍▉┘╦◁◱▇┻▏▴▯▤╽◟├◾╽┒╪┿┛◷┬◦╬▲▨│◭┈◡◖◃▾╪┠▼▵◚◹┺╬◼▗┱▙▪▶┆◓╰┒◬◯△◵┳┸▵◣▄╲◼◝┤╵◭▉╩╗▅┆┇╘▆┞▶╆█┼▙┲◶☀▲┝●╥▓▨◅△▘═┒┅├┡╔┖◻╊◉◉┩║○╝◹┷◦╾▇▟╭◿╠◙▁■◔╠◤┏▚▕▛╨◥┻▛┲▒┛◅▂┓┗▭┠◗"
  _894a4bbf[89] = "▿╯◂┽▢│▫┖▾▓━○▜◶◩▰◼╷▻┊▥◩▅◩▮▛╦◧○◃┰╝◇▘▀▔◝▽▬▮╺▽╅┖┙╭◺├▻┨╛◩▛▽◮◦▌▗◧☀○┉▵▓◕◍├○▮┤☀▍┌►┚◎┌◵◓◊◵┖◮◌▱■◼┏┎┶▐▙╸◴◲┲╧╫◣◈╝│◾▍◌┟╞◽┥╭◨╅╪▖┼╲▛┼╨◗▄◶┿▁┅▒┐▖┹┒┴╽▸◷◔┿┯▿┷╮╕◍▒▄▪┖◾▋╰▻◖▢◲┶◍╫□△☀▝▢┰┒◊┹▛╣◁┗█┣◟╏╬◈◈◙╌┱┄┳▅╭╉▣◙◜◨◶▩▜►▱█┠◭┽╪╈◞┲╌╈┿├▞□▗╨▁▯▯╌▻▉►▘╅╣┵▚╌┣╁▴◴┥▩╵┹┙◶◰◲╠◑◰┳╹△◲╃▰◷◹│╿╥╰▥╌┾╬╢◧■┘┠━┕▎◫╺┧┒▾┊╈┙╽▼╏▴▆╅◥◷◶━┚┮▽┰△▮┳◈◗┢┩▕▫╎◸┿◖╟◎┣╳▣▦◌╙╦▻▨├◲▞╡▧◩┸│╸├╩━▒╙△◸╢►╉◊╠◛◿┈┳▂╖▫▲◸◬┉╧╈┨╻┥╒━┻╷▜╛┐◈▻◟"
  _894a4bbf[90] = "═┙┢▗┛┻△╪╰◽┻┴┛◿◺╪┾┌◄◔▜┸╔▒▁┲┠◒┼▗┝☀◀┍▅▉◛▾▯╧╾◪▊◃┫┌◣▱╸┉◱╚┚▤◣◯▔┺╡┏◠╞┥┋╻◥▓╭┇┳╶▌╀█◈◕◒┟┓┭┌▆▁◜▥┫▰◹◢┶╯┺▗▮◤◊◮◐╻╎◆╞╛╓●◹◀◫═╗┫╂▊▚▿▶▎◢◓▖◶┩▊▎╣►┎╿▸▭┖┷◧╰┉▿◜◙◔┴◫╙┷┏┑◭◙◞┖╢◿╧▁▲▃◙◪┧◥◺╝◎┬╨┯▍◊┕║◫▇╦◉┻◾┇┕╛□╍┧┄╊╔▏▊◬◲┚┡◹╥╢┷◶▿╄▐╂┣╸┸┨┞◴┆═┰┠◙╞╁◌━◒◲╋╘├◶┅┰▜╼┱▻┵╡┩▴▋▛▫░◍╨◇╳◚┾┳╣▧◲◤┙▃╗◨☀▛┃◖▦▯▩┊┛╱╀▐╉╠╉╟◬◶█▏┗┢◺╖┷►▎▍◝┽▓◶◳▤┮┉▬┢┭▴┲┩►◳▇╠╙▊●╌┘╤┓◸▄▕▂╣╂╜▹┅┺▹╾█◓▍◂═▇◊◱☀╿╾┡╬╦╗◢╤◪┾┴├╞╤╜└▷└╛╁┦┿┵▌╿▣▿╠◯╆▫"
  _894a4bbf[91] = "▒┫┩┪▊╪╎◟╙◅◅◪╜┿┈▮╍●╟◧╺☀◔╌┍┄◞▻╢┈◚┆┷◤╱├▐╭◫┲┟╨╨░┦◙◞╿┰◪╍╕▄╕╗╚◜┥◙┅╸╌╅┋╟▛╻▌╡◮▓◤┽═◜▥◌▢▸╬┊┋╜▻◽╻╭┓┩╩╵└▆┼╕│▞◚┃┭╤┃▗▮╬◶╜╩▪┇╘╆▹╀╊╒◉▕▊╃◺▬╗╘┄┞▸┱▿╟╩◮╘◇╹┄╲▀►◖░▁┧◑╣┆╮╰◽▩┺▸┰╘┸┄▮▜◤╄┕┑╳◖◕╙◬◲│◹┐◠▶◔▮▲▉◡▲┶▃▣━┴┟▭┉┉▒╟◠█▐◉▖┬┧▗╳┍╚▽◉╿┫▶┊╫◓╛◴┫┦╺▔┷▝┞┋╶╞┥├◩◥┰◎┳▬◉┊▯╻┻╤◼╡╈▗╱┓◊▧◾▩╴◠╫┄●╯◪▟◉╻┃□◕▼┓▉╊┩▴┥╁╳╊▆╗╹◵┦╾┰◕┍▨├┺▷╽◜▷┠╩▅╡▞╟╦╕◪╅┨☀╞◀┘▂╏▍▃▮╁╬┍▝▅▅◪▖▪╲┽╘═◊│◇▍►▋◚┬◙╽┩◚▘└◵╯╼┎╾╫└┕╛█═┓▜╻═╠◁╰▊╬┈┪┝"
  _894a4bbf[92] = "■◘┉═◝▸▕╍▉║━◢╲◗▖╄┲▪░╄◞▱▭┇┡◫●╍╂▬┛▴╩◊◇◀╢█┚┃◛◊╳▜◉║┑┨┧╸◙▜┡┴▻▜▓▰▭◑░═▔╚┧▔╼◹◥◓╕╗┞▂┥╰┷│┇╳╧▤◔╀╁┃│◝▫◀◷▵▮╱╨◅┾╶╿┨▜┿╆└▨▧┐╻█▕┪◫╿┳▝◄╀┡△╃▢┭▞◬═┄╵▖┊◦◞◈◆▙╀◇╡╞┾▫◜▾◨╰▏╔┄╯▤┱▾☀╩◩◸◙►◴┷╊◦◙╌╁◹▼◜▯◵╀△◲▜╝▛◹▍┙◪▘└◗▵┨▩╽◧░┋╴▇┳╮├▉┵◧╧◽┒◕◗╊┧╃┋╰▒├┩╁┚╜┙╃◓▘◜►┃╻┼┓░▲╀┙╔┧◂┆◔┃□◗╁◵▷╂▄▌▓╅╇╌▲┯┮┴┡┊▟▊▍┭┫◩┿◾▻┾┏┤━▦╀◳▻▖◅▵╛╥▌◇╜╅▧┿▛☀┠◷◃╽╳╚╚▫╣◜▥◀◽╀▹▰▴▔▃║◊◉◶╒╣┊▏◥┈╸┥◘◆◖╂▢┛░╍╙▍╾▝┈┅◳╿▦◤└▚┧▚◮╘╻═▩╒┌╪╧═╎┥┧╇▞┥◽◼▞╜"
  _894a4bbf[93] = "└◜◧◬▘●╍▥◶┒▝└◨◈▌◚▩┭┝╙◕◵│╙┞◭▱▔╀┹┷┚┯◷▄┋◦◤┵▩╩┡◾▏▪┚╸╰◨▼╯┩▏◊▍╏┵▷┃┇┧╞┾┹◑╺▱╎┌☀◧┋◢┪◃▲◐┓◢◚■◧╕╞▢▾┍▙╣▉┼◎▆╯╤┽◼▒◤◀┎▓▸╙►◟╸◻╒◗▊▷┾┐◐╮╸◩╁◌▵╜┬╷◘╨☀╺╷┥▲╉▹┈└╮◓┒┡╆╩╠╈┽◃▇╪┧◚◯┬▨◝▌╲╹┵◼◭▌◶┉▼▗╠◰┵╙┽►┠┿╘░◕╂▅▼┦╇╃┟╎╔▦┱╼╒╥┋╖◇▪▞▂◶┾╜╳◵▛╙◙◄╸┲╰▢▒▉▻╎░◗▼▔◻◥◽▖▭┻▗┗◥▍╂▸┡╖┱╂┉│◯╰┯╹▼┯▇▟▾┺▴╆┸◯▍┎┗╍┠◰═╵▖╱▀╮▛▍◇▊┪└┉▫╆◝┤◷╭┟◫▅▓◲━┊◇╿┐▦▽▎┮◄┶╲┳┎║┺┧╳╷◇╘┆◨╉┪┬◁◸┲▅━☀▿▆╪◃┴□█╦▕▿╶┉◙╕╌┝▮▖◬╠┴┾◒◧┺◞╛┧▛╲╠◱◷╜╈▧▩◷╿╕◲▿┮┌"
  _894a4bbf[94] = "◱◊╠○▉╹╶▄▯▻◓◩▛▃╶┇◗▝┰┄▭▶╀▋▄▵○┳╽▨┥▄╜┓╮╡╈◊╧╴╂╘▝┖╲┺╊◲◦◷╥┇╵◢▜╼┿╛└◁◠◣►┤┮◽●╰◒━▎◸◝◿◎▦▐▣╳┝◃┽╷╩▩◝╠◶▉◲◔╫◱◂▅◗▍╬┽┮◕▞┚┺◍◼┕┉┫▒◉■▞◻◱▍◵╀┝┻┎◀■┅╋╙╶╫▥┌○◵◬┝▬▎◷◟▋▵╕┈╟┸▮◊╞┯┚◇╖╴╀╚▜┌╰┹└▉┟◀┍◢◴┩║┫╔┃◸┅┻█◃╽◣┚▵╊◮●┘┋▐╴╪◃╉◈▌◐┈═╞█╔┟◡◣▗●◑┮▭▣◟╭▨◸╃◗┓┕▫━┟╒▩┛◙█┴╟◫╬▾╺◑╛╺╭▪▋▮╵▴╏▰┵╢╹▧╧▬▐◑█╩◖┏◣▏╆▇┖╨╡╛║╫△◢└▅╡●▮╗▣╖■╓╅╍┺▁┃◩┞◌╪┹┛┅┲▥▌╀┲○◙▌◁└╖┎◨◹▥◐◐┢╅▟╮▯◛┱◁☀░╧▂▁▉▜╹╼◽╱┓◜◎▓○╅▨╙╹╤╩┯◨◇▛╙═▖╾┾╭◮▎╭╍■┎◁◺┓◬◁◔"
  _894a4bbf[95] = "┫▨╲▂╚▌◈┧◴▕╿┚╦◛╆▝▜┻▍▘├┠◾▒╻▲┞╳▲┑╬▛▨╔◎╰╷┏▖┢╞◳▸▴╫╢▞┘▤╧┧▴▆┾╟╃▣╁▰╂▴╰┈▶◇◗┎◧◱┴◅◉╼╇╯╰┋▴▩▵◔◘▓┋╡▂▋╠░╪▦◌┠╃┠◝▝┊╍┙▋┕╁┍◬◓╉◘┾▇▨╳┽┈▿◇◊╷◈◓▆▤┊┹┱◶┫▾▲╭◓◖┤◿┲◄▫┴┲┋◆▏▋▕▹▞▢▃╳╺◆◚▚◐▒╅▝╠┶◚┟█◘▹◂◷▤◧╔┿┧┻◲╵═╍╏▋▲◬╆╽◦╮═┧╶┽▬▒▿┽▯◨▞▔╨▘▅◉◕◸╸╳┉▴◌▙┕◫░┗◟◚╿▐▢▩┬╚▣┞┯◜▽▞┃╠▏▭▀┱▉╻┆▂█▰╮◜┭┿▣◳╓╺▓╫╳▛╸▼▇╹┤╧▬◝┷┨◯┐◯▶╛◚▃╿▮╬╩╪┭▧╵┝┦◵╏┣╪┈◹◕┧┍▩▜▿╀┉┥◹◊◶╯╄┨▭◌┣▂╥╍░◧◅◘▞╹┡╘╵◗╂▀╥┲◤◳╶▆┄◒▨┇┘▢▔◜╉▧╾◳◳╲▲◮◑▌◢◤┮▤┒┆╀╪▣┐▉┱╒╨"
  _894a4bbf[96] = "╺╋◳╱░╢┹╮▫┾╚╢▽╀▬┾▜┹█▟═▷▣◇◿┍▛◣╒╭▄▦▩┇◮┉▄╶▦▤┠┳╯◇◊┳┃◯╔▋▭◴◐◩◤▐┻▄╗┣┅╲▭▕◷┛▨╴◵◁▝▘◱┖┶┦◌▒▣┯┰▮┑┯┑◞┴▸◈◃●▹╋╸┷◰╪●▸╆◠◚▷┠╱◸◖▆◸■╻╩▲┍┠╞▦┓◩◌◍◇▩╜┩┳▛◽▐╆◆◂◄┣◮▌╯◻╲◒◸▿┣◿▩┐┓◱┧┗╴▤┽┥◰◨┹┳╮╳╿▵╩▂┈▹◼┪┯└┞▐┑▙┙▹╣△▎◲┝○◶▄●┤├┃╝▿▝◗▓║║▭┇◧▲◤╢┍◱▬┼█┧╂╺◌╂┢●◼◾▔◛├◃◐▌╎┦╻◜▷┳╂╞◢┇┘◩┫▔◔▷┬┈▌╌▋◈▦┗▛▶╬║╨╠┬▚╮┢╚▲╴┚◢◫┃┯▸┴▀▒╷┫▕╕┬┎┇▼╅┑◍▝╒◒◯┨┰▛▊╸▽┾▘◣▵┰▋▃╋▒◧┑╜◰▾╓┌┤◶│▗╈▖◓◕├▞◞◦┚┊┅┨▘▍╿┿╸▢△┞◱◳╸▹◪╆◝◁◶◎╼◡▏╎◓╠┨╉◸┹◕┫╂╹●▹"
  _894a4bbf[97] = "▷╨◈╕┡▐┝╍◞┡┪◂╛┌═▶╆▀◀▓◇◭●●▝◺╕┅◓◉╩╠◛╂┄╁◒┢┩┷◑┫▌▢▀╸┉┴◼◅◙╖┘╂└◽▦┛◺▗◬▣┰◶△◨┄▉◕━◖▨╏╅╼◺■╢◑◔▽┐▍╵◄╛◔┷▍╇╓◝┿╿╕►◰◢┝◕◼▷◣◆◹╕╺◂☀◴▸◪╂┭┟◺○╏▕◤┐┢◵│▌▃◢◳╀◧╂◱▸◖▰◎▏●╽◝╨▏◮╹◵╞►◱○┒┿▛▟┄┘╬◧╼►◫┢┮□◯┦◅◗◨╮☀┭▉┚◍╳▬╭╸┚◨▐▾╛◣◝┰╏╬▷╂▁◒╔◅◓◢┲╛◇▄┱╂┢┤▃▍▱◡╢◻┩╦▉╿▧╩◊▸╗◓▗╎┧◶├▎▣▝◥╼◦━┗━╚◑╶▒▼◀┴◠▰▆┒╣△╀┟▌□┬┯┖┢┯▥▢╪╖◻▽◝┹▢┥▙△╳╲╣▎▸╂╉╄◸┓▔◕╱┷◆┍▟◿└◒╱┱▀━╞▫◅◛◑◀◫▇┱◚◱┙◻▀◊┗◫┎╄▜┛▖┃◞╸┹◂◝┄►◵┏┑◷◕┅┮▬◊┷┫◶╋┺◌▮┏◵┬▧◒▢▫◸┹▊◇╨╯╔├◪"
  _894a4bbf[98] = "╎┦┓┴┞◆┕╬▸▹╄┡┮□┡▍◨▂╳╖◰╞┛▼◝◤╧┅┫◼┏▥┃◹►▣▦◵▥◖┯◃╏┋◧╲░◼◤▞┺◠◸◡▴▊▆○◙▏┵◴┰◒╄┑╧┍┦◹◘◟◪▭┩┘◜▨┾◎┇▻┍┕║┛▎◥▽╧◟◽╬◛┿◒┐▅╓◶▖▊╯◪◍╤╈┕┶╅┦└◣▥◥╤◍╎┼◔◠◅╵╷◟╻▴┌▣┟╆┄┩◺┓▞│┞▉┯╷◑☀▬◜╺┟┭▀▊┸△╖◎◉┿◳◫◃◒┾╈┗┣◚▩┡◱◲│┓╻◱┍◉┊▟╂▍▟▙╓┽┱◯◥┰◀◄▹◾▻╧◅▖◰◈▂┧╆╇┝◤┍▴╺╸▼┙└┃┺▯╠┊▓▓◻╌╅◉▘▇▢┹╗┍╥╎├┘◣┰╽◆△▨▗◂▦▵▂┍╚╚○▯◁▞◥◆▪╤╤╨▷▙┱┪╇▫◶◶╪◶▨▿┰┯◌╉┽☀▥◡◁▐┆◠◨┵▛◥◇┣╯▙◢◼▎┶◫□┌▻◦◎▗◤▷▅┘◧╦┥╪╍╣◹◡◊┢░◲◭╇┣┶▍┝◳◁◫┈┝▯╌▙┹◰┷▁◷┣▾▰◅╀▶▭┭┓▙▭╄▱◣╪◔▀╶╍┴╲"
  _894a4bbf[99] = "┣▙╓╖◒○▟▣▹┾▜◯╇◍◒◘┬▫▓┒◽╾┡▄▙▆┫▞▢╯┵╨├▶╍▬┉├▗┼▸╁◂╵╤◕╱▩╤◂┼┺▩◝┦▧┦◔◦▙◼┡►┩▋◆▾◷┥◃▩○┡╘┃◢◓╅╺╥□╝┼◈△◕◙▵┼┠▻▮┲╶╒╽╒◆◍╅▞╒╝╢◥┾◽◕╗◠┼╒┾◭╴▜▽┉╧┰▉┫╛▂┪╖◔◣◚▬◂▚┋▧┻┽▵◇│▻▥◅╜┰◃┰╜┢╈▗▂╉┋■╚◛◡◔▐╰■╌╈┍◼╜▢╎▬╃╫▟╿┇┓┠▰┹▮╖╺╙╖╓◡┿┼◒┝╻◨╃▋┤◌▎◭╎┿◩◖▉▙┊┽╼╝├◗▫☀╥┈▵└┭╄╊◛┊━┈◗▗┫╕╤┅┭│┹┞┱◑▼╅┒▫╠╚▉╰▘▍◁▇╠▯┩▩◣╡┐┡◒▥└┋◹◪╗┥◦┯╖┋┝▞◠◧▧╕┹║◾╣┡▓┘◷┊╹◎◺◷◽┊└╁◝╖▩▕╞╝▃╌◒▭┐▴▄╧╽▃◧┓■┵▭◺▿▟▹◛▲▤┄►┿▄╭╺╕┻╛▱◕┫▰┵╣┽▬┒╝┻◘╒┇┍◓▿▌▍◪╲►▨╁◴▲◕┑"
  _894a4bbf[100] = "◛╄╔┥◟╏┾┣╯▓◜║┒○█╇╼▫□◠▽◿◧╦◪╝◤╾▐◚╮▔╢◥╦┍◮◧╂┅▮◴┿▾▏└╝◲╪◅▉◠┤▘┸┮▋┗╲▉◦┲╫┪╦┄◥┱┘◛◮▕▋╆▢▲╞┼┽╴╌▉╮▄╶▤▩┝┕◝◵◀╴◝◇▦○▽┆◜◦◖▻▌┚┫◮◹┢┋┲◠◭▮╪┤┧┭┿┐╹▦┃▊▜▘╟┙▗◖┘║┣▁▄▮╚╺╇○◷☀┻◚┟◔┥▼┐█◷◬◬╼◌╤╁┼┌┵┑┢◳╔╕╭◦╍◎╢┴┠╶╅▾◄┋╆╂▌▻┥◆┖◀◂◪▜╨◴╒┩◦┿▬┥╷╪▚◖╼╋◆▵┧▹▗╼▱◔╫┩┩◿◈▖┥▝╣╝◵┹┆╹▔◼▢◞┳▌┱╥◄╌▒╀┒┋┗◖╯▗┈▁╕┴╁═▯◟◻╈╅┑◊◷┟┐▜╱▃┰┞▁╙╋▢▭┹▂●╬◃╫▲╈▶┶━└╻╌┖▎◐┬◄◳◾╬┲╆┏╼▂▒┟├▿◗┠╍▞◥▕┉◪╝◓╓◥◷╌║▢┅┨┬░▥┤╲╁╡▂◚▖┯┥┆▝╓▨▒┦▢┑╄╠▋◺●│☀▵◣╧▿◺┊◂◩┥╡"
  _894a4bbf[101] = "╸◻╆▻◝▽╏◣◆┘◯▟◉┿◗╻┼┇╩┥└┗┎╞┺▪▸┚◡◦◁▾└╝◨☀╅╿╅┭◥◦◳◝◿◘▛△▘◦◵╴┾●╕▰◓╵┱▎┲☀┋▊━◬▰◶▆▜◤╱◦╪◆┡┼╪◜╓◐◡╗▞◕╈╎╤╖█╰┶╩┗▸┼╯▃╮╸╾┘◞┌╹┒╹◸╃┌▸◟▍▟┼◞┺╱▴┹╧┶╠╄╽╵┡║╂◬▥◓◝╺┛▣╣┛┞◓▵╒■┹▩╙┠╊┑◧▸╜┛╊┛┨◆◄╸┓▭╺┾╌┱╎┳╻┪▶╩┶╶◻┸╋◮▎▹┙▲■▔╩┱┲├◃▋▾▸┳│◒╕╠├◘╅┐╚╲▽◲╥┄╃◵◘◙╡◥╦┐◕┅▪┾◦┠▨◧╬╽╺▹▟┬◬◘◍┓◿◭╏┋┠╬▙◒▄┟┱╠◱▦╶●◾▒◐╺▉▍┕◜▜▏◞◳△┡◴▋▶╉◪┵╥╍◽▘▿┳▥╔◍▰◙◸◵▤┸◙╚▷◘┋┣◴□╖┰◌┡▻◤◆◰◆▨▙┲┿┤▟┾┲◑┚╢◤◧▧╙╃┾┤◮▇●◓▂┣┐▃◱┲▤╤▪╦┌▚◾◮╶◭█┢■▜▤┯◨╗┘◠▛╃◸◒╝┄"
  _894a4bbf[102] = "▿╏◂┊◡╚▶╣◿◉◱◒▿▐╈┒╳▇┽╭◽▂▋╳◀▛╇┊▃┋╏╏▁▭┪┙╟▶┃╲▘●┳◔╶╼▞╀┃▏▌▸┻╁╻┈◹┼☀▂╲▩█▕┺▯┆┈┌▜◳╎▣┧▧┆┢▚◳▖◤╽▴┾┠┹■▜┋┠▁┼◸▽└┤▫╋◤◙△┰┘┊╡▹◵╹◛╥╳┝▮┍▾┏▶▫╘◩╣▲▒╺╬▇▘╂╳▉▔└◠╝▹┞╟╏┳┕╄░╃╅╹╵┐▍◬▩▝◻◆╦╶┾└◜┒═◽┫▩▀▵╚┴╷◉◆┃┰╗╥┎▧▻├┋═◶◳▐┴▅╽╰┧◗█△▨╮╅┰┖◦╢╈╭┵╹╵◑║◢◼┳▂╤▲╨┑╛◖╛▐○╯◁◹▀◡┑◝╊▦▭◒╎◶▿╤┢◷┇┯▪╞┮●▫╓◰▉┯┏◳┮◞◫◩┑▅▆╭║┡▶◝▣▀◤◬╂▂┓◆╂◗╮◴╲▇◧▾▫╉▎▨◁▟◾┍╯╪╦╠╺▖┼┇◃╱▙┐◣╞┺┎◺╣┪╭┢┾○┲▉├├◦╖┼╖┥╘╒▩◗▹╫▻◩◹◠▄╿┡◹┣┈╣╿┵◟▣▝▲▎▸┈◚▼┭◫◪▹┿◀╦◝▉▦"
  _894a4bbf[103] = "┳┲▄╛▞╜╝╲◘◄◃▲┿╍◾◜╂┸▬▙┡◀◗▁◮▨◾◆┺┓┆▎╎▻◫╮┎╿◤┛╘├┽▖▾▢╗┮◍╺◪┤▲╯┐◁┣╹┍◮╩◝▩▲╉┖▶╷▶╍▪◛▒◹┦┝┟┦╦◸▣╍▵┻━┋┺╡▽┤╆◆▁╕╪╚□┫▱▚╃▖▪▒╂◊◔┋◡◫◵◐═╥▍┧┭┩┊▩▃╴▴▫◔╇▼◜┏╮┛╌◞╝◴◞┯┠┱▭╤◭╈╹▻┞┤◈╌╟┾┼▤▽╷▜◐╭╽▦◀┐▜◞◳╽╀╫╞▴▔╡▯╈┪◪▉╏◶▔╏╋╛◛◟┈▆▷◔┬◦┬┡▝◎◸○┰◭△╂▥╧▋┇╨◁╍▙╶◆◣▪░◵╠╙▚╀╆▹╬╅▊▼▢▭█▦╽┛┨◦╩╓◪╸◀╻┝◀▆┋╹◻╰◮╰▛╷▢┹▊░▞╦┏◘┉╀◕┋▚╏╓┯╋┨▙▃┬┒╧┺╛╖◉▅◭┕▃◤◂┖╔╙╜╖◫┧╬▼│╼┝┨╾◘▤┱╊┆▨│◮╥═▶╼▍▿╳┮━┩△╬▏┟┞▆┎╿◄┏┙╲◻┖┹◪▍▚▤▀◻▪▖┻█◨┚╚◴▰▝▎╤┉▚┵▭◭◜"
  _894a4bbf[104] = "┪╷│╯╓▿├◶┾╜╴○┬┞▮┰┙◕╤◠◕◎◊◓▘◪▞▸┻◺▥┼▉▴▎┖║▣┆◞◑◀┗╉┯▒▜┧┗╃◡◊◚┌◡▊╿◣╮▗◍│◬┝△┕╬╖┼◧╦■▢◼┤╺┌▆◃▆╵╟╆▤◠┅▱┯◱▫◕┍◜◄▵▻╉┚◅╖╯┕╯◿╓╯▪┘◝╰╴▊◸◣┻▒┊┎◃◜╀▤◯╌▛▓╢◿▒▦┩◀╾▱◈╼◖┕◍▝╮▖╾┱╺▲▙╎┻▙▴◁▶◈┱┃◠┄┥╷◆▘╊╔◄┸┿╘╸┃╭┮◪◬┱◩◜┦█╹╹▿┼▟▶▂┏╎┷┦╟┻■◃╃▫▁╋╭╗┆╠◄▚▰◳☀╆▷┪▊◿▋╜┗╝┠◀▿┵╏◯╛┃◝╼▵△◘◈▵▼┵▋▹▵╉▭╼┉◾╟╵◲●▜║▰┤▅┹▀▆╒▶━┯┳◥╩╙┥◿░╳╅▥▄◟┄◓◖┈╹╪◨▄┾┱╍▍╾╛┣▇┛◐║╆◃╞┌◨╦━╜▘┸╞◞▫◷▶┭┳▜╉╠╞╱┓╦◡┯━╊◌╺▇▝│┋┨◚▒▟◇┾◬▵◖┿▶▍║◆┶◚◩▩┵▮◊╧╦◛╈░└◺╉╴┯┧"
  _894a4bbf[105] = "┚┑┒┖╤▢◕╧◁▖┃┞◈╀╍┴┮◗▊╇┪┯╨╀◟━║┚┤┷▀◫▰▜╛◿┨┽◨┒◶╵◀╽◲╡╺┆▘╥╴╽╽╣┖◮┩◅┝┅╲○╈◧◬╮┩┠▏╲┬◡┞╜◛◎◿┉━◪▰◆▄◶┗╔▕┸▊┰△┣┱◍■▔▥▮■▐◅╢◒▤▴━◷┠▥┉╅◗▹◄┲┴▲╆╍◌┰◷▇┐◭┭◴▽╮┭▍╷◭┝┸◛╡◒◞▚◯▹◠┛◺┢◷║◌▧╿▙▮┗┿┶┆▝┙▋╨▸┩╒╾┠┬▲◂╒◴╧╭┧┏┰▓▝┙╂▜╆◈┭◘┮○◌◌╫▟╎▧▽◉╨┽└┠◪┲◷▟╌▱◁╱╝▏▔◁╲▦┷┸┶╍●◜◜┗╴◺■▐◺┟▥◔►╸▆▖▢┦┵▯┧◘▧┕╸◾┇┌╅╲◝╢◿◷┝┏◐┉▒╡▾┱┘◊◐╢◃┣╗╰▤╪┷◩▛╌◳◊◜▱▎╵◢╊┩◓╴┋┭╯╝◷┃┸╭┒╞▷╄╎▁■┛◳┩▹▝┍╥┍▔◄┳▥┆△┝┎▉┇▷◵╥▼◮┅┾▢◀═◺╂▆▻▖┞◢▬▯▘▦╻◷▌┋┎◞┠╙╤▹└▤╌☀┮┮"
  _894a4bbf[106] = "┫▘━║▿▇▍▨┩■╬┢┴┅◯▇┓▷┲◨▮╺┩▕▘╌◲▃╶┌╴▧▻┷▯◢□▤◖◥▏▨▷┤╏◓◝╞◺┭◓▼▅╣┛◶◚┤▫╌◳◩┒◮╍╤▝╀▥▼┞┰◼◺┲╼┢▒┩◭▋╍▗┬▿◍▂┚▋○◂▢╬◅■╜◳□▻◔╅┧◜◁▥╤┗◦┏▩┪▍┳▮╭▵╋◑├╒┧╃◻┥◫┻┣▄╢└┉▕▓┈▭╝◞┭▬┆╞▷▸╂┪▌╃☀┳▍░╋╵▜◚├╝┟▆╳◖▮┢╻▊╵╚┦╂┃▫┧┏┕▿◪┆┟◁◁╇╎┾╈┮╘◁▲┶┈◞▱╀╶▎┒▷╓┡┷┺┕┠┽┻◠▇╮┅╂╈◩┶╂╚╹┡╈┅◻┠◧╲◞◬╵┊▝◖◜△╨╾┈◯╫┡◲╬◊◯┛╘◤┓└┈╜╀╺▧◴▰▻▨█┥◪◃╵▟◵┱╽┨◬┇◨▗◍◵▮║┺▥╟▛▨▪◒◊▊╼▲╹╔▟□◱△┾▰┦◔▱▢╉▖╝▦┕╘┇┰◉▞╘▁◨┫◗▀▗┹▙┴◔◣▘┖▖▪╪╘▒▨▖◒▢◂◝◚◵○◐╯◵◱┞╨╤◐┋┊◉◰▝╃◯┻╿◄┊┧"
  _894a4bbf[107] = "┙▐◥┖╝◼◊┞▎┟◥╆╧◰┙◮┈☀◵┥◬▧╷┋┼▯◸▧◤▦◔◖▅▇◲◀▯▟◺▞╦◧┍▦┪▶▙┆╡◔╱┦▻╡═▶╣◬▄╵┫▶▿▵◅╨◉▾▤◳◍◊╦▆◜◂▒▸◍◘┱┺╿▔◖▊╧╕┑┑╟╕╏█┬▾┗╿◊┢▍╣▇┦┍║╤░◮╱│◪┯◹◼╠☀▢◞△╓╴┦╢◎▴□┓◫►◡◯◍◉╇◳◚◐┩╵■╫▮┳▋◘◭▴╒◵╵▔◼▱▎◴┞◪┤╮╬├◪◾┟┷╭║◱╇┍╥╓┶╂┭╕▊╨┼╳╖◦╪◤◃▢●╞╭╭╝◷╁┐◱┊▪◁╣░┝▩◒┧╸▇╪◞┽▐▢╧▆░╧▮▵╰◈◌┅╩◽═╰▂╊■┍┴▮■▉╋◚┛◅┍▖▕┞┶▽╿▭═┺├▬╱┊▝╵┖◺▥◠┼╥▷▪◴╸╒┲▂┅┅▩┆╋┏☀▲■◯◬┳┚▄▄╸╉◍╵▭┵▘╵▊╰╎◨┏┿◔╲▄╠╯▱◞▓╅╙▲▯┕┫◒╠▫◪╘▶╮▗▿◰●┉◴▐╡◫┸◗◃▤┸┱┱▊▾┻┣╸◾◙◖▟▞▂╠╦╬▽▨◗▀◢◑┩"
  _894a4bbf[108] = "▫╶◱▶▴┮▉◓◐▩▆▕╬┐◍║╋◝┡┇◃╧◲◴┓╕╘☀◄╊▗┓╙◖╒╣◫▽▟◍╳└◉▝┃◟━◂┆┛┝◔╓├◵◡◻◀┲◖┺▰┬┒┐┕◩▝┳╸┮╃╗┅▇═╾╇┨▃◢▉╎╴╯▞┓╻◾╨┅╴┍◫╼╕▶╷▚╉◞┧◒╂▞☀╘┬◿╚▵┋◀◁┭▦┧▰▉╹▔◀┴▧╌╲┍█╥◐┧◪┵┝│╟╂╫◉╃◬▲▙▍▱◈◱◝╞┭▞╷┺┑┺┎╾▥◶▚┪┋┴◦▴◖◚╾◾◺◆▎◕▅◯┋╈◁┞◡╞◘╢▚▄┰┬◸━╒┴┓╀▔┱╔▶▁►▧▋▐◱╦╱◿◣╏▌▋□╎►╍╹┐╛▰◆▵▛╣├╚├╤┛▫◠◰▨╏╏▬┉◭╲▀╃◾╪╠◖▖┐◰▻╫╼╷╩▥┞◛│╠▇◨┱▞╻┥┐▉╥╯╱▁◪╁╶◑┙▕┳◸╜◶┃┗┦╮◼▮╏◡╷╹◒◖┙►┵┯▆◘◰╳◇╇■▫┆◑▌╚▂┾┉◆═╷╍◊╢◦◮▝┵▛┪▵▹╈◨▣╮┵┻╎┅┘┙◨╚┛━◬╱╨◜┮▣◓◨◟◠◤┠╡█║╅◆"
  _894a4bbf[109] = "◕▚▪┎▸┨┿╬◀╜▱◱◱╉┙▊◅╪◫┭◨┟◸◵◄┞│▢┱┒◍◳▉╒◑╬▙▂╳╿▒╦┳◕╪╟◧▐▝┭┈■╱┳▕◚┬▬◄┖╖┢▖┳▉▶▼◅╻◊◱▄▴┚┡╉╒╺▥◵▇▝◊◶╸┗╃┧◬▣┦◒│▪┲┟╔╣▽◪┓▿╣▜┙╜╪▸╟╃┯▏▨┒◝╱╠■╢┄╛╲╹▫┕◶▚┘▃╟▓◇▝◘╮▵◊▄┛▩▣┯╌┻◓▉▲╍┭◉┼╠□▣╙╔▣╭◕┏┩╒┲░╱▴■▓▿┃┭▧◉◱┰╱╹╄╮◼◼╿▞╖╯▕┓◝╺╘▓◶╰◔◳◓◥◄┯┻┼◈┫◂┕▘╙▞━╭║┄╡▷▤▄┮╛▧▽┖┫▣◆┺┒╿┴╎▀┿◜┮┥▻┉┾◬☀┐▅┒▣┎□▭▮╢╝╌╿│╥╅╖▀◟╧╭▂┏╒╔┰┞▗◎▤╲◊╣╙┱┃╄◞◷◖▂┽▎▒◆├◤▎┸▖▘◅╂╘◒▽▅△┙┖┍┠▄▛┭◁╃▖◷▬◉▲◡╣◷╪▞◾▣►┖▙╽◄◹◗┯┋◸┣▓◢┤┣▙┢┘╙╇╒▩┖╙╲┾┶▚┖▋▝╏╊▕▊┾▞"
  _894a4bbf[110] = "┩│▔◿╽▥╣╎╄╯◡╅╛┈◇◛▭┚┨┒╦◩▕┵╤┧╕┋┧┉◨╞┄┆▹▖╂▎┈░┙◯▭┷▨╄▜○▽┆◢▉▿○▬┰▘◓▞▴●┊▷◇△╟┃═╦┹◓╜◑▕└┣◢◭☀▌▏╹┛┄┬┃◈┉┭◑◄▟◪└◻▍┟◄◔◁┝━═╫▦╳▗▪┰┪▽▐▢◂▚┩◅▸┷◱╷┗▣╹╾┍╮▫◠▩▏◧◴┦▉╧◦▧▿┅┍┖◨┴╟☀╱┻┺◃◉┉┐◭▮╮╌╠▵◛┕│┊┲╬▢╒╅▜┑╳◃▪◚◝╽▲▧◃┅◃╋┱◉▕◮┺◁╋◗┘◳◺┚▵▎┨◞◙╮○┹┄◴╥○◷▧┹◿◾╭◉◆┠┆▍┝◼┓◻┨┗┡◸╤○◔╙┽┴╘◗┲◡▝┸┚┹◊┉┇╱┹▎▷┯┭╅┽╘▹▊╽╿◎▪╠└█▁◪╂◥▋▣╭◨▸┚╓┣┣╏┾◮▞◤◑━█◢▘◟┗╴┬╎▷▝┨▨╤▦▍▁▂╜▁╧╴◉◧═◜▊▢◾▀┆╹┈┩▐▫╼▛┿┨╂◵◊◩◺┐└╮▜◕◐╹▞◣▊◑╙◕▵┠◒╧▚◦▤◎▯◡▯▭┿┳▮△┋"
  _894a4bbf[111] = "◫╰▧▴▜░▘◃╪┃■◘◲◃▙╇┸╮┬◌┋▁┃┖╴▞╱◨┅┡▯┯╄◙◇┭◄┴┸◑◺◞┖┙◥┴┸╍▕┳▓◠┥┢┚┚╼▥▞▷║◼▐◼▻▫┾○┍◒┆█▶╫◠▣▒╉╜┪┧▊┆╹◇╪╤╯┦◾◯◢◫▥╱▢▆◭▂◱┳╃┶╎╗┻╿┤▬┬╏┘◞◷┒▌╟◷╇◂┭┵▴┆◷◈◄┺╯●▋╨╳┧╰▻▓╏◲◔┖┘╎┰◮┹▟┸┾█◃┪▴▸╞┒▄┶┖╸▗▁▍▪◗▰◹┌┓▴╘┸╳┨▴╰┺╠▐╝▮▶╦┏▔┆╸◮╘▰◿▫◍◘┳◱╯◣┝▬▤┢●┆◱║╌▱╳▘▲┄┺╞╻◼▓◣▕▉┃╳▸▱▆▚╚◶┳▐┅▅◶◻▶▐┰◥┬▞┥┿◂◛▴╡◯◑◪┠◉▍▦▿▾└╰╝┋┗┗▹▍╇●│▣◧┏◶┯╅╖◘╝▞┳◛┙▟▷◿╾╆█┤▐◣┟┍░━◀▵┰▛┒◙►╌◜◙╿▬└▞┋╤◍◫┩◑╍◼◟▧◣▉╎┢◚▐◴◵╡▥▟┖◽╤└◄◱◀┩┴▾▔┦┫┮╁┹┦╋┺┕┊┒┨╼╾┺▬"
  _894a4bbf[112] = "╇◾┋╃▱▩╙┤◇┅◫▇▲◫╀╛◴◢▗━┉▎◪▘┯▝▲▇▟┢▗►┥☀╛┊▗◡┗▧┶▗▟┄╸┟╔╹▒╃▆╱╩▨▍┤┉┩┩▯┳▽◕▦╗╿▥◱┶┓▃▿┢◍╋╖╢┙┢▫┾▪┑┒◸▎╖▓┎╲▆▆◿◣◷◢▻╋┠▗◵▵╎╖▤┐┸╥┹▵▥◔╒◖╜◗┭╅┋┹┲◞╴▎┲▻◞◴┵►►╉▼◾┖◵▱╄╿◾◶╪▲▹▤┽╽╜◛╳◌╶▵┇◬┣▽▹◧▄╞╶◰◗◝┥╒▼┘▆▓┐◨┱╵▊┌╿┡▖▰╛▥╝┐╇◍╠◦┫╄╖┽▧┠▅◪╘◔┺○◝┸╆▟┰┱▊▥▉┓┪╉┛┾▢◾┥◒▩┋◕┷▁┴░▭◑━▎┮┑◿╧╜▅◱╤▂┕╮▫╜◑┘▼╦┰┕╃╭╁┭┫╳┶◟◴◬┿┊◤▬◥┊╚▒┉┥▛◱◹╱▔◎◗┡╄◉◍╊┛┾┍▄▧┉━╥▶◡◅□░▭┶╊▃◮┥▊◴▉▢╦┳╩◭◤┿▭◲╟╓┮┆▪┡┐◮┽▤╩╊▔◃╠▕◷◠╘▴◛╡◨╁◁▚◠╙┰╿╺╊◩┫╋┠┼┶▢☀◾▃"
  _894a4bbf[113] = "◣▪◑╈◊╬═╏╉▙☀╱▨┮▨◭╪╬▃◱◝▕╴╅┲▯◎◩◩◸►▗■╚▔╰┲┰◈◂◸◭◌╗╣◿◀╥┓╗►□╘▬◓┤╈▒╴╼◒◭┦┦▄╷☀▘┗◠◁╴▱◌▂╻▞┽◃◩┇╯▭◭▙╅▝◯◨▬▐┅╯╹┎│▴┠▱┩╤┷◛┶◝▐╪╓◯◗◪◂┈┾▲◯◑╞├╴◤◨╄█▻┭◥╻╫▚◓◛▬▤►◸▇◛◐▚▢◸┚▟▘▿◈◛▋▻╫◤▿╘◛▄┯╕╔╻╋◝┚◠╅◁╖╽┕▋╘◧◷╨┗╼◴╈╒┠◐◶▝▃▟▁╌▉┿▊┕╶╫╣▱◩╰╜▧╁◘┷▶◣▏◱▟◭┡┒┿┿◢▀┱┧◝╠╽◙╪■▅┬▪▯┻▜◆▯┥◴▻▩◯┨▊┮╮▢☀┮╥┗╼┩▏╈┞◳□╜◻┎╣╩▋▵▾▽╔╝╖┳◶╅╬◓▼┌╱▚╴◌╓◗▧╣◧▹┗┪▆◥△□◐◐╺▊┤▍▢▃┎╈┾┓▼▴◎┴╃▏╒▕╀╱◧╹◑╺╁▅┈┬┊◾┤┋┻╜◓◂╊◆◲▀▣╝╪△├◐▲▱▻│╋◸◹◜◳╸▎●◃◬┶◍╆┝◚┤"
  _894a4bbf[114] = "╲┳┦▷╔┅▙╓▣▱▿▵▌╳▨╮┍┦■▦╺▤▜▹▙╈◉╋╠◊┟▵▥◯┎◾▩┆▜▯╹█╖◪╱▬◼┇■┉┠╇△╢◥○╡└┪┷◰◩▯┮◆○▀◔╎╉┞◞┴╌╍┤◅▧┾╀▱┣┧▽◪┢◁◜◇◂╜▥╔┶◔═┱▪◟▾╟▩┋┃◄╧▝◧◒◼┪┐◂╙╇▌╚◔◦╷◘┭┚┎▯▆▉┨╁◷▃┽▊▩╿▞◐▆┘◤╡▄┗◵╷▞┦╓╀╛▆▥◤╳╴├◓┤╶▭┮▋◅▖◈┢┛┪╿╺┍┻│╟╧▨╣▵╀◼┯╊┑◛┙┠▌╏◭╥┈╙◽◌┍┵╹┹▄╪▷☀┑▱╗▉┅┾◇┟┤▖┏╒┼○▆┴╄╨╍◹╍◂┋╿▻◺▚◃┇┧┕◾╳▉◧▁◹═▟╋◸▓┞╮◨▇▽◰╬▹◡╬▊▒▜╫◼┿◰╧◛╠┿╓┙◉◘▫╈◞╬┓┈◚◈▉◌╷△◔▋┍▱▴╉╻◌◪▁┏◎╥◮◀▻◣○┭┾◢▣╥▣◸╿┴┮◺◩┳├╵▬◒╃█◜◲╏┃╸┺╀┊╈▦┷╾▍◥═◹┗▞╾◽╶┒╺┚┇┻┶◔┱▃◒◟┝╩├╎"
  _894a4bbf[115] = "┕╼▝╈◘╝╏◖┘◮│┈┩▏╀☀┺▵═▶▣┤◗┫┟╆│○◌◱▄┋┐╅▓▂▎╡╏╪◌┣◐◨┊◈╤◥┮╰◑║◽╄◤╪╏╧▐◮▞▻╵╥╡▧▮▞┲╝┚╰╿◓◁▿┦╛┶┃╏▚◠▖▂┚▆◨◗╲◫▀┌░┳┼┋▥┱╀▘╤▁░▭█┆▗┲┅▊╕╠▔◚◿△┆┖▼┾╀╚▊┰◡└╡◘◹┰╏◴┋▨▌┿┑◂◄┾┙╓◳╂╆═┘◬╭▟◃◉◨▿┊╠▔▸╹◴▛◝╅◫◄◦╧├└┺┫◎◇╎▮┃┪▵▔┉┽▅╞◡╾┻━◬◢╃◱▮◻▨◊╿╢◅╟◁┯◞▏┮┝╯▰▱▜◊┇◶┈┩┼╻┢▻◮┹◅▐┫╾┹┴┕◵╾┊╂┯└▘◍▏╀▄┷┄╋▋╳╺▫◅╊┓┢▰◁◬┍◳◊┶╵┘◎▇◄╭◶┼◊├╚▥┛┘╥╣│╪┷◈┷◱╈▄┰╹┫◥◹△╄◸▱△┣▣▾▆◆═◘╺┖◅╽╏┙┦┣▱◢╈◵▵▂◴▋▹◬◺◎┨╷▍▲│◎◿◨◝▗▉┪┯╠╥┽◱◱┻▎┝╀◤┧┗┲▉▴◗▜□▫▤◹┱◭"
  _894a4bbf[116] = "╲┄▒┐■◂┭╟╋┩┲▴╹△◟╙▍▾◶◉▜▦╇╃┆┑◍╋▧▁╛▮◳▥╏╿□┥◽╪╜╋◌▼╍▬┇◩╏◗┉◻╫◎╋╲╖┌▟◤▤▽▟◖△▹┟╤◅╷▄▀◵╶╂◝☀◸▟┆◭▪◌┶◭┹▛╺◫┓▆▞◡▌╍┯╅╓┿◱◹◟▛╼▲╨╦╭│╒◻╃┪┺╛▅┋╄▕▆╔╽╬◢╍◮╇◦▼┊╎┤┬▛╆▼┠┺╙┫◂┗▷▵▭╰┪◵△╥◥┙┙▤┡◣╘┗▰╦╨╺▄▣◄┺┏╫╨□◶▙◉◶▻╢╒◚└◧┤◴┓▵┓╌◯┍┸╅╏╲━▓◸╌║◨▱┯┳◯▤▢▭╇┮╍╈┡☀◵▤◮▱┑△╦○╖▷╨◙◠╯┭◨◹┬◩▦┐◻◴╒╲▙╖╓▩◬│▕╪◺╱▉◐╋☀┬╉▲┓▎┼□│╣╎◉◪┴┕╵◒━◂┲▽▪┢╴╲◊╎┴◪╿╁▅◛◬┋▷▃▔▭░▿┬╂▯╼▮▩╭▘╇━╈╖╷╿┢▎◍▒╉┓◛┻┷╍╮◈◡▿╺╠◮╘▲╒╡╕┷┦◶╤▭◊◹▲▩┳┪▔▭╔╔◌◠╒▼◝┊┍▛◳◍▒◕╟"
  _894a4bbf[117] = "◳▞╉┄▶╣◰╻◶┩╔▓╌◓▼╭╝╔◹◵┴╁▔┎◠◶▴╒◯◖◕╛◣┚◀▧┊▬╈╢┪▸┫├◴▶▉┆┡◊┘┟┼╇╚◄▀╌▌▨╁◖▭┎△┏╓╺■╌┱▔╟░┟▟▨▥◦▉╙◭◟╖┉◎◊▥┸◱┿▅◣┢┇╷▇◰◶┆╍▀▏╾╳▎▅┞◘▔╻╣▧┉┐▖┲◨▁┯╿◌┱◟◸▩▴╄▎└◷┴┺╢╬╉◛◚┩┹┰┮╿╫╸▷▊◅▚◑▀╘◌╂┍▼▥◯◇┣╾▐┗▵◻┬◵╬┓▢◸◧╉╘╃▔▣▥▌◒◵┒◄╞◣┞╠╝◛┣▖┠╺┡╁◦┒▯╙╚◹◐◯░┇┎◹╌╣┾▮┬◫┊╺▬◌△►┆◣╵╶▊▙▨▫╳═◥╧■◻╿┡◖▼┷┎┞▘┃◝╲▞▕╳▖┷┢◱╲╉◆▮┤▏▹┞▶╧╵┑┙◱▪┷◍╴◾╤▸◴╸╖▚╣▌┺▵╍╤◅┼◭◜┾▎◹┝◉┶△╝┙▮◎┃┐┟▥╨╼╟△●◵┨◿╷╌◳◐◶▄▁▪┽◭╼╧◙▖┣┩◎▫┴╹┮◒╢┖╮╮┻◷▨◗◄►┚▢▏◽◳●╆┎◱┪╘╡╦"
  _894a4bbf[118] = "╘╢▭┩╼┈┃┖╬═◊▥┳┐╓╟┦│▼○┅┢◜◍┖┾◶◇▜▱◲▎◧┈╂◒◡◤╛╰▗◥▮┾▥▨╎◻╊┭┶◔▿◌◱◞◀┹╰◴╆▚◫◑▌○▧┵◺▟▙△╪╦╞◿┱┾╰╜╞┹▊└╰▨▊┪▛◵◼┳╾◄▋▁┫└□◢┘◢◻▉◓▣▢◻╒┬▚┏┭◔┧▇◤◠┳┈┝◯▭█╉▌◶◣▸╔╿▛╥◓╌┋┚◧◈▚┓┨╢╢◯┠╵◣┋╦╧◝▀▙▫┛▣◪╾┧▰╣▃╾╭▷▴╺◡┃▞█◟◐◁▢┠◫┢┙◟╿┋╟│┫▭◑┇┵╼◱◬▲╞╷▽◢┇┋◓◩▿▼└▱◯╵┄▸█┎┦┐┭◀▢╍╝▿┞╘◭┽▂▍▧┮▽◺║┱◡┟▓┹▏┤▨◇┶╂▇◠┯╶◚▵╶━◻┿▌◝◨┊┦┥┕▘◚╈┳╛◍◚┰▇┗╁▫◿╴▩◼┝◈▓☀◙◔◰▍▩◄▄╞▩▒╌▭╾▲┗▂█╰►◇◅▣▟▬▢┓│╎●┈▧┟◟◪◿┘◔┼╊◶◜◺◗┅▦┼╀╰◝╡╓△┈╵▵┷┦├○▖┹▸╷┡◀┧◸┍◂┚┆┋┙◌┟"
  _894a4bbf[119] = "◼▌┻▷┣╰╲◤╚┪║╻▫◜◀┦┧╜╦▏▯╗◼◜╷━▫▸┎╅◭◼▐╤▥┯└└╚╳◹◫◞▔╬╥◎╱┼◕╌▲◭╽╸▦▼▾▻▲╉┛◂▕┫┆◝╁╯┅▭╩┢╒▮▵┶╸▂▨◾┾┯▫┍┚┰╪┧◐▂╵◉▃▕┸▭▩╱╧▝┡┄┆┩◂├╊▃┾▪┌╗●☀◓◙▧╘┗◁┎╥╞╙▭▯▬◦▓╼┐◦┓┗▲┊◀┲◾┕╜◳□═╝╃▖┻◼┑╢◪╆╿┘╌◢◐▇◳┐╉◀◺▿┝▙▩╌◇┐►◡╡█╬▔◥◱◦╿▬◰╾△╴◣▊◺◽╀▽◳●┘█◠╈┼╫▆◁╏◿┝◰└╓▢▧▰╎◕◹◹◁┝▍╺▌═●◫┼▰┍█▖▔╫◣▩▃░▥╷╉╗├╆▭╦◞╬▬┅┅╂┃┶◘┠◧╂◌┍◲▏▦▥╄┧■━◵╴▉╨■▌┗◰◷◌◞◝╹▉┝┑◩╧┧◶◞░┏┶╪▖█┏▵◫◤┈┾┻◶┩▸◣◔◗┋┫╟╬┪╲◝◝╽╢┬☀╺╵┅┮╨┈╭╯▢╰◖◞╡┲┥┸◂◀╤▐┘▆╳▖╜┑╣▱┷│┙▔▴╈◰◲◘"
  _894a4bbf[120] = "◃◼╠┌▀┛▮┛◺▴┣┧┵╛◘▣▾╀▣▦◄▉┆▚◽▚┯◆◡┋◭╹╹╒┩◝┼◪◅▶┏┟◐◄▹▅┙╚◷◺◢◨┴◃▻▜╏◣┗▆◝◱▧╴┩◂◨╤◰╔◀╜┦┰◑▨◺╫▋╋▼◐▽◷┧┚▟┬╌╲◻▿◧╅◔┅┗◵┆╹┳┍▝▛╇╛┹▔┕▽▜◍◨◟╆▏◂◚▟■►┤◌┝╉╱┬┵▀☀◛╒╀╛┧▿◾▭◸┳◘╄▿▶◻╠╩┍╪◒╪▷◣┺▱◷╫◸◹┞├◳╷┺◞▻▂┮▽╮◨▵◳╌△◇╡▩▘▣┈╬┼◂◲┾●◉◇◿┪◴◭╈┺◤├▦▭◗▵┧░╀▉◃┅▙╖◕▧◎┱▍▔◵▆○╠▴┎╫┎╁◿╿◝┃◂╪┊▎█┨╯╻╚▜◡╕◙◽╵▇▃▧◭┉┱▻■█╘┷┞◮◉◡◰►▴◝┆┪◅□┾━╼▍╭◑▢◓╶┋◢╁┾▯┹╹▉┞┯┖◒╒☀╞☀▕┱▁╿◳┹▻▚┕┪◓┅╛┇┛▯╽◾◼◓╬╅◼◍╏┴◫╄╷▆┖◞┬◷◯┿┗▔▱┟◰┦┡╪▌╨╳◽▅╾┓◭┶╅◡╡╼│◡▛▞┒╽"
  _894a4bbf[121] = "┐┎◘╥╗▐╭◀▷◕┴▶┵┗▐▥▪┯◙▁▨┊■►┟╃┖╛◷╀◚▱◜▕╣◊╂┸╨◬▕◒╨◕◛◱╳║┎▻╦┖◧►┸╿┃┳◈◺◄◫┥╝╁▟╺╋╡▂▐▰▗▝◫▞┌╜◤╀┖┒◖◻╟▤◟◩◔◰◉┤▢╧◶╀╳▰▾◘╰╤┉┮▵╖▸┐╖╛╫◌▸▣┱╚╣╹◜◤▂╇◇◉◭┝◠◼▾▭┻◥▵◲╛╆┩▞◃╖╓▟▢╼┎╇╵◨╙╢┓┩▲┠╬◜◴▲╾◚┞◇┍╶╷▘◩▫┢║▅┒▇▕◾╗╅┯◷◽◛◺▹┧┸╌▓◩◱◠╥▧▍┫┘●┦◲╳▂┒╡◮╖╬├▬┨◱╌╝◨╙╅╧◄│╲▎▿┶◌◦╬╁◖╄◼┌▽▍◖◡┉║┥┈░└┘╋▦◶◦▼△┩◃◹╛┥╅┪◗▂┬◵▎╦┿╥▜◽╱☀▮┬▥╁▥╾◹▌▷┈◁╳▜◧┮┴▄◦╚▰┱▸●┚┍◒┖┤◂◖▫◛▜┙▬║◲◽▣┰◺┑╳◶╲▹◲▙╺◨┭┗▰╾◼◎◚◘○▎╾□◣▂◔◪▱╻▛╟┰┍╔┈┌┟╈◂▝┈◥▞◈╸╫◿◰╍◎"
  _894a4bbf[122] = "▾╀└▹◾▎◪◛╄╧┒▕◽◿▕▲╆┏▚▒┬◙╻┍╞◠▪▚┌▣◕═▹◙▁▇▥╔┝╿┷╈◼╞┏╚◤╬▢◷◬▦◀▹◈◉▏┑╦╕◅╧╿◿╣┒▵▣┼▿╓╵╉◂╆◞▂╳┚◰◎▷┸▾┫▹┥╪▩▉┩┓╄┲◵┗◜╄┒┠◧┠┏┍◻░╡┻▝◡◹╕╞▵◡▾◳▲▊◜┋▱◯═▝▟┅╢▭◽┮╜┠╁▛▇╂◺┖▟┭◊╋◈┲▩▪┙◴╁◠┾◲╝▢▟┄◴╰╟◎▾╒┳┟╩┢┯▧◹▝┠┇┟▮▱┪▥◫▾╊┡◝╼┅◁┲▍▁┚▇┮┗╯╻◶◕┛◧┥╪▔╻╜◭╫◾┩◎╏▸╨◈╅◜▗╜┴▭▪╆◧╫◘▎▶┖◢▟◺◀┻╫┥▂┍■╔▪▧┒╜╅◖◞◩◧░▅┇◳◊◗┩▦╒▜◱▽◅◀┩┶┇▥◧▫▄◝┍┣◭▅╖╕▔▽◓╷┻┾┡╊◿┼╪▒▢▀╶╋◣╱┭╞▋┛╩╜○╵◍◢╣▢▨◅╔▥▩╘▞▿◣╱├▴▦╩╄◱◩╙◞┥◤◤┨╅╛╦┉╒╻╅▒▇╛▬◂▻┈╏◥◷╮┖╩┮┴◒┭┙╮"
  _894a4bbf[123] = "█▾▦◡╢▜┬▰┅╬▇◅┱┝▦╽▀▬┨┉◧■╮▥▮┊╓╞═▝◬║╇┈╊◓╆╱▿╴▄▥┽▃┅╬┢▜◠◖◃◩╸◃┅╾╱□╋▎╏╱◻◄◾┺╘┍╪╬┭┫┚╁▇▓╽◖╪┗▔┮╛◂◘◡┲╠◟╽╊◿╥╀▬┝├◤┃┸◌▫┙┉◾◖┲┢▍☀╏▅┣◩▯┱┮▴╵┅│◐╦┬┯▿╹┝┩┆◅◑┡◌◟├▘╰◡◉┊╀◱▨╰╦╝┃▍◚◨▞□┡╳┕○│◰☀▴┭╇◧◆▢┭┈┈▯◷╪▖◞╲╭┑╥┰▻▭◟┿┘┟┑◣☀▉╇◚┿◗└◑◊▲┩╟▒◫▢◓▘◝▔╷◞╘◝╜▆╪◸█┑╟◍◯░▼◚┹▊▩╉╤▫╶▜▀◝◖▹╂◄◦╧◹░◀┮▫▨║▗╔╉┥╞◆◍◼━┴▄╽▞┺◁◡╪╝╎╧◚▲╩┶◇┼▘╳╯░▖◰▷◆╈╷┣▱◂┍□┘◲╛┄●└┅╬◽┡○╨◿┺╚▊┝╢┌┦╎┼▿╭◍◂┟╩◑┽◬▎▮▮╪▯▇☀┇▸◦╛▟┏◎┣┼◠┪┲┉┱╮☀◑┩◰▩┞╰┱◂┳┤◛╙╗╅"
  _894a4bbf[124] = "┾◦┠╕▲◛◙╕╤╄╌╃┱▜┪┏╝◿▚┾█┃┋┑▘┿◁▿◾╼┷╏○▬▸▃○┩▲◯╠◶▯◮◆▕┳╼┞╕▌╝◟▌◟┶╠├▏◐▵▦▖╫┌◽▄┣┲╵◭╌◨┞╒┑╶╉◡◝◗▚╅▾◼◒┴╄▛╡╳◭◜▰◽╗◫◴╼╤☀┗└┎◂◎┃◧◯╴◦╾▃◗◕└◺◟└◯╲╡▹▤▜┌▾┹▯▀┽◰┚◯▋◎▝┉┥╾╜▣▌┪▙╉╲◃┃▼┬┻╘◈┚╹◁◾▨▇▱╢▵▀▴╴╯┈╊┩┃▸▇▝╤▱╟▷╍▐▛◶┄╜╶▕┭┐╳○◒╿▧╜┞◰┟◆▥┎╍◼◞━◖╔◬▣┨■◰◒▇╵╤▜◸┑☀▍◱╲╽╢◸╅╉▢╎▘┷◄▸●╈┾╖╎▱╈░▌◩╼◷◭╵▛╚▎┫╫╪◿┼╎◈╳┩┲┧●▜╈╬▧◘╜◂┧◰▜└┌▬╊┼╦┰◂◿◹▂╅▯☀◳▹┍┹┻◸┟▭▦┺╫◷┮┾╄┼╉▎├┝▀┝▧◫╴├┌◻┤▲◅┩◂◝●╸◩◘┄┶┈┌◜└◨□│┠┸▝╩┹╲┋╳◤┶▊▁╍▔┑╬┱┐☀▣◯"
  _894a4bbf[125] = "╸◘┒╔╄╏▀◮╾┡┩╰┸▧◖◍◡◺◦◨◊▔┄▂╏╾┎┘▊╿╬◊╂▻◫▍╨▏╧▥╫◤◷◭┄◓┉▯◍▿┻╗▌▿╛╲▲╯▏▛◡◊◰╥▗◜╍╏╫╓◘◑╓┵▊▐┘╋╅▇▙▣◷┨◱┟◄◥┫▫◵╹▣▇▻╊▐┥◖◦╴┸▶▇▛┭█▵╋◜━◟▌◀┹┣┯╵╇┸┑┠╝═╱▎╛◃╪┥▨▻╇┑◆◝┓╺┇◠╽╃◿╼◶▣▝┳◔▹┭┷╽◐▪╦◪●┋▴▣╶┠┵◎┰▥╤╻┽╋╙◐◦▽▵╽╔▏◚╀☀╕╆╨◜┺◍┕┖┃◎╺□╻◈▏┡◡▊╆░╵▭┱┆◸►┯┢┈◺◨◡▻┥▍▱┣▿▶╨╂╀▏┦╄╵┌┫┫┉╍╞╨╅▟▤┢┥◲┽▸▭╯╩▏╶◞◐▵╚┗╔◱▿┊╩□┞▮╤┘╢▸▚┸▉▫┼┇┉╨═◪▃┒┸╋╸◖▒┅▛▧┻╡◾╅◔╳▯╵┭◙▧▍◌◼┿╎┩▁╿╉┵┤▉╸▒◈◧▼┄▕╜╆▪▔▛┑□◸▫▓▙▅▤◊╰◛╂┐◫◅◘┣▱┦◵△▿╛◪┧▵◈┊▱╆◟┾┪╾"
  _894a4bbf[126] = "☀▭◹╝▫╡┟▘╸╫▝╠◐╔┝◿▘┏▞◼◥┸▲▉╠╎┚╛┳╆◖┎╺◣╽◲┙╮╽◴┴╍┒╾◇┿┨╦╆┫╋▵┃╝┐╵┤◇╂╯┚┃▆◍▊┵┧▪┝╚╋┆┿◝╻▆╖╙◕╖●▩┘◷▮╲▧╳►◓◺╃┳┡┇┪▤◧╚┌┫╅►┗▧◟╧▱◉┑▛╍□┗▃◮◠◷╀▣╽┸▍┲┬╕▆╨┠◮▤◌▗▵┢◥╜▞┋╠╞▾▵►▿◽╎◦▹╣┆◙◧◃◉┋╂┒◧▄╉╧▉╢┟╎▉┾╗┐┽☀┦╇╗▟▽┓┆▢▙▬╈▢▮◱◂╼▰◉╖▛╟┙╔▚┨◨▼┟╓▸╎┡◖▄┌╅◇┐┴◹╫◾┴▖▣├╝┄◠┻◛▸╟◖◇╣▎◶╵╂▨◁┰◠△┿▍┇╅▔┄┞╒┌░╱╷╚╉▞╳┱┲◲◅◫┘▢┣◽◁╌┸▇╻▹◨◄◙▻┐▄◓▐◧◵▏◠▥●┰△█◠◼◸╅╔◉╷▽┺▬╲┕┃╺◸╒┛╟▃┵▁╜◣╈◨┌▅▐╯╶▏◢╥◜▰◎▙▁▣┥╓▍└◹┓╸┞┰■╞▅━┬▶▥┲◣┿◾╁◝┗╰╊┪┞╮┧◿"
  _894a4bbf[127] = "◻┵◬▗■▹╃◜┪◞▷░☀┷▇▎▬┫◷╀╎◞▛◮◴╈▞○╷╅┳◶▗╟○┨◼◃◗┐▶┤▅◂├╪▤╱▦◇◅◽▐┉▓╕◵═╝▋╂╈▊●▙╒╎▛▬┓┐◷◶▝┵◔◲◹╣╎╋◔◦◵┅◹╁╿╂▚╘▹┘━┫╉◇━◼◖┟▂◚▲▗┒╭╓◷╀▷▔┸◥◱▣╦▶┈╺◗╟┝┍▇▦╯┢▉▩╀┚┫◡┺╵◡◣╔▨▹░┓◴┋▪◫╭│▕▯◪◭◶╠▮▻┰┱┼┅▛╻╀╻▆◰┶▭◫┛▰┺◖◥╥┰╦○◾◧╩┾┳◌╧╖┃◗◾╼╝▇▉┒◕╗╢┮■▲◊▘▦▃▢┣═╡┡┽╱╢╥◖▰▊┄┌╷◌╜╣◦◲┆┅╲┛┒▍┈┶▛▘◝◒□▸┘╝▰┃◶┌╬◊▊╬◒╶┒╺◇▢▭◔┉╞▵┽◎◱┼┟┨◣◮■┶◝┲╲■╁▮┑▙▅╒╇╎╢┫◌┨◎◼▒▬╣▢▙►▕◁☀┺▨◑◳┄╅◓╭◘○▍◓◤▽┦╾◣▲╰◦┙╬╤░┵┢╛┐▂◍╝┺▊╎┢◑┑▋┒┓╒◞┆▨┹┓◍◱╾■┬┖▦▙▏│╒"
  _894a4bbf[128] = "◻╎◤╄╅╫◳◐━╰◽▼╡┸╸╲║▅╠┱◼╴╠◢▾┑▲╞╉◠△┌┈┙╝▖╔▂┊▰┬╅╕╵╪▇◛┟┘╕┋┨╟◹◝◛▛╚◦╤▛◷┬╴┹▩▵▤▎╣╽┭◪┸┓╡▋◱┴▞◥▧▓◥◙▞◡◚◨▶┄┞◙◹╙◒┼┽╾◉┊┡┎◽┅◶╊▚█╖▙╊┵◚◔┯╎▚┩╱╔●□◻◝◠┧◗▷╘╥◛┋╜╮╳▬┈┫▵┓╚▎▜┴◼◗╯╍┄◢▵═┙┙▶▽◾▱╯┪△◘▨┦╼▒▣◿▓┗╹╫┾╁┞┄▸▟◣▆▔╭▛╤▆╩╍◂▭◚╻◈┯◀◱▚╬┐│┮═┘╮╖▟▣┑▖╥╈╉▁╠▴▙◧░╠▏◑┽◚┬╫▚╻┒▝◀╨┧▢◟◎◭┗╫┎◔╼┚┏┘◝┡◉╇◔▼◭◗╽╴◒◯╛╻◳╟◷▝╕◧┒▿╷╨┫┅◄▤▝╴╉╓●◮▔┘┾▋┞╓╕╾▁◭╧◉▽▣◶┊◊◱╃▟▀▭╨╷◮╹◛┢◱◲▶▙◾◧▻▒▢▍◎╩▜┯▻◇◵▣◓▬▛☀╠┨◰◁┡╔█┶◛▵┗◼▮╖╱▌▓▛▌◻▉╆◉◮▍╁"
  _894a4bbf[129] = "◦╡◷╥◓▫╪▽◷▄┝▉►╱▍◭▖◠║◐▯╬◳◈╁◌▭▬□╢▸▛▲╪┐╩┆▉░╚◟╘┕╤┮├┋◢┅◮┌◜▜┪┠□┠┤◞◡◽▙┇╝◨╪╍◠▞┞└◃┻◭◴╚┍▾◾◗▻┌┒╝▄┍┄▜◛╗▕▣┕▶◸╵◕◜┭▯┍◎╧╰┧▊█╕╤◆▭╁◇╟◂╌╟┅╖◗▓┫▓◍┈╃╶╼━▙┭▭◲┧╁┩▋╒╧╭◍┴▷▓◸└╊▔┝◬▛┑▁◀╓╓┈┰┊◪╨╢◔▒╱╼▲◯◀◘┙╁◶└◲◬◣▫╣◺╏┽╚◂▦┤▥╸┷┰◯╶┭▝╝┛┹▚┪╃│╼◕▉▖█▖◮◜▗┺╁┠┣◲◥△◓╋╤┰┠┾╙┈◰▻◦╌╞╮┙◡◗╓◚╾▸┋╺▾┼△╩◽╅╝╝◝┏╽┐▢◖┆▆▊▋┎◚◤╃╉╨☀◽┬└╂◩◬◲◜◆╰╠┷○■☀┏╢■╥▒╌╽╬▮▔╤◐┐▝┴┓▂┹◮◕┾◾┟╸┸╖◆▌◕╶┐┑◫╥╟◢△╫◢┓◫┼╁┗◘▔┵◆▰┳╦◁◻◲┰◯▄◄◍│▟┮◧▊┿┃▌◤▶▌┑▶┤◳"
  _894a4bbf[130] = "━▍▣╳┹┩□┰╔▐╵┥◭╿◃▱◉☀┋◴▀▷▾○█┺┏◺╰╯┓◕┴┞█▿┥◳◐◰▥┽┛▫◖╿┠┪◵▚◷◻┮╆◸▽┨◖▓┱┯◭◑◠▰▐╔╥╜▲╩▾╣▁◝◸╉┞┼▰╴◿┯▩◥╾▶▇◁▷┶◭╸◲◱┢╶┬┻◭╙╻┾◦◕┎╣◟◷┕┊◆█▉▘◡┆┨◿◗▓▋◡┉┭◬▲├▋▚▯┉┼◄╣▼◜▥╓▯▹╚╆╼┦▚◣▇╇┌╛╦┴┰╺▉▭╾◌▉◻┒┳◟╛┹◞┧╸┢◊╛╺▦╩┇┝△▰┅▰◥╄┋┪┕╺◩◙◧┬╇▊►┮▩◣╟◛┋◺▊╔◺▕┴┬◕□▏▪╌┲╰┰╷╴▤◠┥◂┰╒╩┄◜╩◯│┋▶◆▲▕□╁◀╓┍┤╥╚◅◼◛◒┊◅┒╈▜┿▍┋╖┶┸┓┠▪╔┗╗▘▥▽▜░┐┤◽┥▴━╤┽◠◧◗◗◽▿┦┬╀◈╤▏┑┼╾▇┞╔╦▞╩┽┢◘╫▓◒▰╭┣▎◔◂┯◳▊▣▒▉╇╢◷►┧▬╃◁◉╈◌◛▏▴◢┘╙┡▷╩▞◈┰┓▩┱╄┞▃╧╴◡◎┷◃┒◘▞●"
  _894a4bbf[131] = "▃◢░◥▸◒▰╞╂▛▇◣╂╞▼◂┐►▚┤◗┆┪┕◢┥◆╂▾╨▜╝╙┇┫┵╅┾╩┺┱┨╋◳╤◱╶◟┾╷▍◟┟╏▖┉╌╘◺▛◉╂╦┓┡┊╵▖┖▛◵◎▢◖▔╳╲▶╎╪▏◯╄▵◾┠╢╨╛╧├◩▞◕▓┞╿◜╛▯╙▯▃▛◾◟╋╄◱◆▩◾▚╵▔▏╊▹╥┯▻◳┉╺◍▭▁▔◞◄◡◕┙▂◼╵◤◫◔◿┈┐▴▜┃┬▾▎▓░▌┖◅╩▎╵┋╒◁▎▤┋◇▽▪◛╛╪┸▱◡▚┹╾▂▍┍┊╎┡┩◄▚▤╃┼╁╅╏┴▌●▖◉╭┊╄◶▝╡◾▖╙╊╼┋╮╢┑┢◆◲◉◙╋┖▒▆▇◦▏╶▍◕▅┇┗╬╣▅○◦┳╴╾╘▗▂┵▭╠╽┡╽◆┅◪┛┴▉▰◁◤╱▹╗▊◟╶●═◫▛┢╠◴▸┸◸■╙╢◡┉┥◿▧◕┞●▜◧◈▪╺╌┮▂┪╲┻╀╬┠┊┤▯╎●◐▊╬━╹▵┟▂┏▒◣╳▋└╏┋□▌▁◇■╹┊┿▂▋▸▝╼╉░╊◱◹▒▲▍◀┧◜▤┼╫╱╩┙╪╷╜▣╯▋╣╾┒"
  _894a4bbf[132] = "╒◪▌◒◔╶◴▟╪■╳╰┿▉╫║┭╚▙╤◕┹╡◒╂╸▎▮▅▍┟┎╥┓▮▷┘◔▎◡╝◭▀┏●═◥◿╾┟▏◲○╸◊┥┐╱▩╆◽╆┍▜▆◟┦╂┠▫◃▅◸┠▃▻▚▬┹┪▎┻╪┋◖●┾▭▦╼▩▿▥▣◣┱╞╢╵┴▞┗◓└╬┸◖◄◾┗┱╡└┅◜▛▤▴◠◗╆▟╖┤┙┩▻◓┧▝▖◐◥◞○◕◔◽▘◞┹╿▘◄◜▱◪╺▏◵╖◗◈△╼◕╅◶┣◜┱▤◚◟┑╗◚▗◃◦┿╈╕◆┷▓▩╾○◃┷╝▬╳◄╘▚▹▢┪╭┪┨╧◱╵▟╳┲◞▹◦◄╇●◼◧┹╦└▿┟┴◹▓▣◥┩▔◐◝◰┐▼▦╛╍┕╊╬┥┛┄◎◣▄◢┙┣■●◨◒▫┉┹┫◴◉△┛╇░▋▆╋┅╤◍╁◷╲╍◖┎┆▓▽┖┸┲┻┫╲╄▐▓╙▰╖◒╀┒◦▿◉◶╼╎◒◊┚┻╽╎┎◇▭▼●┫▌◆╨┿▩▒╾╜┯┸▞═◘┑┟◠▮╳┑┕┾┧◺╈┰▤╊┕╒◭╻┊◡┶┄◼┯╡▗◨▢▅╬╕▪┆╎◮▋┣◖●◆"
  _894a4bbf[133] = "▾◆╈╣△╨┵┕▓╒◡▀▰▦┌╓╼┩┢☀╍╦◨▖┚╨▷╕△╧╮┆┕╿◽┊╾┞►┯═╭▧╝╺╬▥┴┗◮◜╬◔╄▱┊┘┵◕┿╉┰◲◮╛▋◿◟◇□╧╊◴▫┩◑◼┸◬┌┹┋▝┎◾▿☀◿┃═╌┟▎◘▅░◊┧◒◂◝┚╵┣◺◉┈╪┮◨▵◫╳▂┓◲╉◴▮◨╭╛◑◴▞◍▜◕┪◰▛▸◞◻┊◌▩▉╪┦▲┿▿▯▷┒▂◞◺▶┠◵┫◻▼█◎▦╤╤╓■●┏◉▊┬┗▪╒┰▇╕◙┘▫▞▪◳┞╞▼╫╪◓◚╕┤▄┤▗▀╒▍◱◊▂█╮╱╂◭▕┹╆╥╱╃┦▴╟┊◠┅┽▋╪◃┰◳┏╨╏◬▎╃╫┫╱◯╴◂△▇┧╗◼┞▬◭◸┝┪┊╃┅┫◕╅╒◯╺◄▙╹└┼┴█┰╟╗◺┣◫┄┢△◇╚◲◳▄▆◐▬▴▋╵╕╒┟◆▥◾╅▯┠▷╵┽┦▨◷▕◰╊┌◈▖┨┅╷◎□╫│▬◓◀┋◸╘┆╞▴▨┺┪▧◶┼◚╌▬╛◔╄╼╚◅◛┝◐◩►▢┠▍◿◌├╋▯┲╨◕▣▬┾╿▋◎▱"
  _894a4bbf[134] = "▿┤◲╋☀●►◒▫╰▫◰╫╟╄┘╨┏▉┭┧┵╒◠▹╞┨╉□◅╙◢▆╒├▝◯◱◓┧┤┴▯╷│╫▚╂◍▫◢▨◛○▾╃◹▱◥▨╗◼◈◧◵┏▼◁┛╷◢◩▻◮╟┤▞◿◾◺◺◕╇│┃◐╈▂◺◐◔╌▉◙●┝▒▼╪◂◎◻◆▾▫┱◳◅╚╌┦┧▹◊┦╥▌◘╵┸◝╗▾◟╝┲▂▜┲╪╉╴╨◀╫◰┗╃▮▁┾●◕▂▝└▿┭┺◃┐╢▣▵┻┑╻┻○◥┸▴◕▄┹╨┘╻◥╣▐╷╫◹◿◡┘┛┤┕◝╕◅►╈╃┸◢■╬╟╎◉╋◵▝┬▘▟┺▧╭┱▅◯▛◿╻┯┚▦╭┛╘◕┼▹▀▯╭╖▨▍╥▗◑┓▎┶┳╮▖╶┕◭│┵┭◝┛╝┝┑▧▗▐▪╠┓◤╤▖┵╌┐▊◩╵◇┭◖╷┴▕▲╩▀◵◊◂◟▃┢┨▗┞◤▅╺▢◹┦◵╌▬◅▎▻▶◵┙◜▍╇▊┓┶┰┄▓┤┾╟▰┢◫┪╷┾╭╠╗═┵▥◘◿▭◨▗┚◽▜┼█╜◉▰╄┃╔◲┑◕╁└△▻╍◭◴└╗━▗┺└┿╲╤╗┱▢╼"
  _894a4bbf[135] = "▄╽╢◀╻┛┥▢◣┧┰╞◓◣┙▲╋╹┲▌◌┥╾▍◙╱◼▽●□═▉▗╉◃├◴║◥╠◖◗◼◳╡┻▾┊╏▜┋╜◩▐▰◜┌▞▨▞▪┡╮▉▋▎┶┚╘▾╿╂▃╝◍┃▊╧╳╎╱▉┢┵◂▫╜▔╠╜┚◚◟◄◿╢◘╞┕▀◰╭╬◔╈┑╸▖┋▜▼▃◄╈┱┦╴▐┦▝▫◎╋▧╢◍▷┹☀◘◭╿▯╥◎◽╌┸╮╸┎╨◥├╲┆○▋╚┸▉▒◱┛▖┮┦╛◎▼╔◤◫┼╹◺┄┯►╩◛╧◉╞╂┬▄┈╳╺◷▴┢┯┚┗◨◤▖□◂◸╇◲◵╨▇╩◠╣◕╳╪◰◀▵▵▗┺╘▋┷╳┊┞▉◶▂┚╁┥┟▅└◃▀┓┓◄┿▫┦◜▏■═╄▔┷┽◛┏►┙╣╵◔◛┰▲┷┅▭◛△╖╗┶┋▀╠▹╀┺╙▯◶│◍◢◗▜┻◷┊▗▛◶╹┄╦╁▟◃▱▸╴╓▨┈◩└┕△┦╉╙◯╬◕╨▃▢▘▍◈┒╁╱◂◀▱▖╆●◐┡║╤▚┍╓┿╝┎╚┸▁◀△┌◘▴╟┷◜▕┆□╤▦┭╀┡╱╡◈☀╔┅◜┝◙┞"
  _894a4bbf[136] = "╅╊┨╔◮┄◵╠▫┑◸┺═◱▂┛┻╮☀◧┥╸╦◺◪├┡╿▐◵▊┤▉┎◯▧╾▼◅◉┅┿■╗╍◡▘┄┝╫╞▓▂▸┩◈▞◡┍▃╨┐┘╻◜▽┽◪┛▵╾◒◳╢┈◒┱◊╦┘◖╧╬◶◶├▟┍◠▦┖◤▏◤┽╜◅╵◔◒▙┝┍◇┌╍└╦├╫▮┇╚┸╽◘┞▗┯◍◠┰◅╰┴╫□║▿◕◸╲▖◎◟▭┡◥◧▱╃╖▔┃┯▂╼╳╘▫╸┩◎▾╩◧┗▜►╺╮╬▊▍▂▬┛▼╧╈╬╘╋┞╇◷◴▊◅▰▅▘╷┝┕◕◖╣┅┭▸═┐◣╯▦◎◛◙▶╶┃┋╫┩▪▔▫┚╟╳▤▸┝╛▬▘╃╄┌◻◃◒▯│▃▢╷◧╠╈▃◨▦▶╲▶╲╉┱▶☀▔▉▄╕╲┥▟┛╱┠┲┖┞╗┢◌▽░╼◘◨▰◛╟┕╰┚◺└▼◩╾◸╳┤╍◌┣◣▗▫╻▧┽┮□┷◊◐◒◪▤▬▼▥╴┱╭█▖▹╆▩┦▩▤◲▖╉┄╢┗╷△◢◗▁╜╴▿◨╸◃┚▁▷△◥◘▙╜╓╦▴╵╬▀▓◌▗░┡▝╊▛┗╊╆▪◇┫▐"
  _894a4bbf[137] = "▏▍╪╷╇▨▂┞○◒◣▋╍◫◶╹▍┯●╞▋┷╜▚┚◌┯◻▹◞┻╴╬╿╀▦╖╿╀◛┅▽◬╽▋▩┃┣▬◊╴╁▹◊▃╅▌═○◳╽◵▕│┒▇┐▫▁◓▭╔┶┰╭╮◔▟◴▿┍┹┆◀╖┒▨◀┵▤◬╈╮◍┕╔╚┫┋◵▾╢◩╺╔╿◛◕┢▛▰▐▌◗╋╨◥╸▁◙╺╢◕╌┛△▋▔◤╼╱▭▏◈╷╃╗┨╆┒┮┎╦┎╙╉▩╋┎▇┲◌▨▽╎◵◘╧┰▢▏╁╏◾▥┼╂╌╰┐◭▪┭┣◁◎┪◞┷╓▙▄┠│┇╂▿╳┾◷┵◬◷╥╉◼╞▜╠▏◞▰╫└╨╈▼▟╀╷▩┓░▎╒◪▕╀┧┸╔╢▇▵▷╛◀◲■╀◳╞▰╂▝╼▽╔▍╴◲▝┞◥┟┞╏┛▄▱▢△◼▂┱▻┧▼◽◅◢┯◦△◘▰│▚◄◹┟╳◸╸▻◎▤┱☀◁▪◸╩╭╍╀╛▞◪╒┞┎▦▊◣▾▗╹▣╆▫╥╎▱◠┉╥┅□┙▉▉┢▷◙╺▘┒▘┈╱◛┻┺◗●▻┴▋■▿▂▾┷┅◪◗▋◭◶▅◭╟▉▀◦╲●┌▢┋╗◣╣"
  _894a4bbf[138] = "▱╴◨┈┢╨┴◄◩┿╠▎▥▨╬▬◀┪◱◬┚▬▊╇┳╨╦▂╵├◂┯╢═◇◉┨╚▒╸▪◖╰▎▁▵╬◵▭╧░╍░▝╮▐▒◱▛┍▿┎╠◣▓┲┪┥┕┊╉╎╖►╊┭┘◟◁╭▀◷┪╹┳╲▎▦◨▨┯◰╦╈╥◄┃▇┏╈▬╚┓└▦╌◬┞╉╴◡╻◖◲╙▖┲┞▔╄╛◺╁●┪╜┃◡╌◝▐◘◶╏╷╂◗▤╙╌▴▘┑◛◸►┤┬┢▅╋▶◭┰┓◑┤▱▛◇▘┏┆╇┱╇◼┍╘▿╞╾▂╾▽○▛◖╜╢◙║◲◉╷▗┖▋╗╔┗╝◡┠◦╫◢┙╮▿┃╖◩┩▧╇◧┬╴▄┆╧▍◛◘□◭◂▢▢◧◎╓│▥◹▜━╻┏╥╤▇┿╣◬◐▖◜◵┻▪┋▬▭◼◡┢╶◯◧┨┖╵▽◒◷│▻┇╄╨▹┥┏▱▢▂▓┧◑◤┒┋╛╰╽◺━╧┦╕╬┘◁╼▃▩┄╛■┣◂╙▨┾╜◈◹◦╋▍┪▪◳△┨┛╁╄┆◕◕◛┉╚▞╯╲┼╩◷▂├◗◭▓╺┶◉┱┮◆◙╩◛◸┼╭╾╀╫▀▉┡┠┥╥◤◟╵◐╡┰"
  _894a4bbf[139] = "◄▝◦╹▣╭▧╲◉▸╈┼▾╔╿◗┬╿┾╫▘╽┊┕▼╨┟╯┿┋▆╙┽◙◄┣┱■╩◩▊┕◭╅◸╀╢▣◈▮╂╰┖▏◛◚▾┺┩◲◌◶▼┷▊╨▆◝╥◕┕┻◕╒┻▭▸╥▯▛▒◈▾╸╫╊┷◫◫╩╵▹◥┫░▂☀╰◅┆◤╬╊╆▇◳┲┣◯◻┱┪▛╡╒◑┞╌▄▶╞▒┯◘┊╣┽▖▧╖┠◰▲╺◳╜╰▜╯◾┅╾◓╳▪◸╺▙┷┘┧┶╾◻◅►▇◠╨▴┙▋◣◘▂┯◙╮┄╿◃◪╭◿▔╢◄╓┅╣◅▆┙╾┪╣▫┓▕┋▵▛┋▽◊▗◼┬╪▯╴╾◪╹╊├│╁┦▢┍╳▢▗◘┒▍╘┅░▞◙┼▏▍┝◎▒┼┑▷▉╱╶◝┞╷◪▖◌║▬╞┣┖╢┒▕┯▭┷╞═▇▿┏╠┳▵◜◘╾▾╁┏◉●▃◚▿╎╯▮◽◓◄▬▤◨╯▞╵╁╤▂┏╇◾▤┎┩╌┱◻◎┄▱┈◂┧╟▸╔◂▱▌◓╾▷╆◼┨╪┓►┦┗▖┦┘┑▀◭┠┭┬◦╉▄╩╮◝┬►╸╕╉┍▪╯┝┭▩▻╼◖┐╛╙┪┨◝┆┙"
  _894a4bbf[140] = "┓▉▦▮┙▞▜◞◞▷┋◰╔╹▵◮▸▚◒◨▖┽▟◃┢▆┈◓┎▫◀│◿┧┪▜╂╘▨◸╆▚◢━▔◢╜━◐◧╃◘▐◨╶▍◊╃┝◅╅╛┌┊◚╔◣╂▜┛▏╺◕▩╯╆▥┕▇◮░▲╻◖┐┌▁◆┨◵╍┫╉┈◮═▔▶╋━◿►▸┄╬┲╝┢▪▟╬◾┢◊┧┃◬┍◪┱┶╺╯┻░┴◠◜┖▵╼▞◆▃◞◴╘▢╬▘▌┢○◢═╴▒╾═┊└▸┭┶◼◢┗╵┟╫╯┙▀╋┌┯◹▮◘◗┠╕◍▘┓▛╮┟┾┃╅┎○▮╙╘◩◝▭▴◁╀◃◪◌◇▧◇║┐╿◕┦▌┆◸╶═◇▀╴═╤▂◹▖┊◅╤╃╷╟◼▗█▼◚╾╨◥▩◙△╛╹◪◩▾◜◾▏╎◔◸◟◂╛┓┛○┲▯◅╩░━◱▻◰╏▪▤╩▨▂◊┣▘◜┗▐┵▩◳▵╬┄▚▸◵╉▰╔╥◓╲╿▾╚▃┫┺╷▓◠◐▫◁◡▰╁╸◊┭◁▄┞◥◸┊┛◐╒▦▭◈◍▷╢▉◫╸╌◶╘◪◸◦◷█┆◦┳╩┴╺╽┠◗┌╫◆┎◼┮╘▱╢▎┥◩┏╳╕"
  _894a4bbf[141] = "┵═╌▦◎▃╖◽└■▊╣▾╉╟┴┹┠┡▴╅▊◧◘╙◱┹◓┡▏╀◝◺▰○◑└▏┱┒◺╿╅◁┢◱╌▔┇┍◴┡▙┅▖▿└◬╏┳◮╡◰┅┺╶◄▁▾▣└┽┲╍◤┛┖│▸◕┳╡╼╪╯╟╙┏▸┩▐▭╞┢╘◖□┕◧◨◟◡░▕▍◢╴╴┒▾┓▀▹╴╎┖▁▢╯▞╔┇◻┿▬╶╞╣╞┗╱╃┝╡►┳┿┊┿╟◐┱◱▻◰┗▬◘┸═▟◊◾◵┌┬╘▃╰╯◅●╔◴▦╦╸▄▛▥┠◕┎┒◻┞◻┅═┭◑┭◠╏┒╩▔░◳╲◵►◿┈╗▟▌▁┉╝┴◭◠▁▫╹╦╽◥┒◗┗▼▱▯▣◞▹☀▲┃◹◳┐┖╸▃◩▂▄┆◨◒☀┕◺╾┝┤▉┌═▭┾┎╖┟╊▤◽▽◱╢◲▫◢┩▢╸▷╎◵┉◳┊▊◇▫◙┇╊╓┐╷▘┎◸╡┝┾╃▜╊┚◌◩┇╉┢╩▉╋▿┊◽▐╦╈╸╝▖╀◤╍▐┐◄╈◗▻╽╪╈╪◙┢▢☀▗┻◑▥╤◼┺╿▯█┴┇◲┺►▵▹▗╩▲┶◆┟▐┩◱┇◩◒┎┰▷╹╭╱▼"
  _894a4bbf[142] = "◷▶▘▒┓▸▕┥╫╶▔╔┊▘╧◗╛▟▃▭▬┽◅┖║◣╾┦▆╋╷▥◭◦┉╞┨░▫┩╀▟┗╱╹╻◮◞◮┛◸▂◒▅╠━┲┻●┅╽◓░┏◜┽▬╍◱└╲●◉╠┱╞◢┿╦◄◍▣◕◤╇╤◭┪◉▘╆▰┟◛◍◚◵▟┍▴◧╭▯┺◃▂╏▁▊┦◯╕◱◑┑╝◰▯◖◎▟╶┷┃▯▩◒◬┺◜☀◿╎◬┖▂◎╇▞▧┄┪▂▅▔◂◐╗▼┮││┵╼▩╍◰◈┺┟▾┊◶◙▾▕▷▪◱┕▤╁◺◲┬╮┳╭╙┩◣┠◤►▭╺▊▹╵◱┚┼◦▊┹▣◧▗╩▍◞☀═┼◥◊┵╗◔┬▝◵▎┭◍▜┒┌┨◧◁◓┗┞┥▥◗┆╳◧┽╡╟╜┧▱┽╋◕▸┍◿╥▀╯╷╼┩◜▿▆░╘▾╬┕▒◶╁┹╜▿┾◸╤◬╜◪╡█▇┉□▮╥╓▱▣◽┛┷◻◸◊┵┨╶┳┉▇╏┙▥◽╁◚◡╝┗▒▄┢▪►┿▓║◔┶╬┚◰◊▔▔◒◷◔▎┯◅└▪┋┟┵▞╋╤▟▄□◢▊╔◑◿█◧◡┼┍╅╿╤◎◴▾╇▇╤▨▝▫"
  _894a4bbf[143] = "◇◀◩╔╡┳▣■○┳◳┐╦▗╔▷▎└◡▣╍╡┘╠╤╅┣▋┅╇└┉◣▓◥◢◸▽▣╲╄▀╢◝╷┋╌▴╀◺┕╎◓╴━╘○┈╢┏╰┶▍╨┙╉▼┥◿╜╫○┟┮╭┏▻▀▟▥┕▛▪└▿│▾┯╘┤◒▝▮╫┻▛║▀▊╜╋╝◝┋┹┫◚┟□╚┘▶┃╅◣▢◸╷◺◢╥▚□◑┝◉◾╌◜▃□△▃╅◚┕╁▲▚▂┻▃◊╥◌┏┩┯╛▥◌╆╊▬┟▱◸╥━╷◶◍◄┩┱╩┬▰┤┞▅◯┄◔┑◴◣◯△╲┇◺▯╏│◯╤╚╯╝╨◉┇┮▁┵◩◫╔┢▸◞◲◎◨┬▾╏░┳◹╥┩○╼╓╄◵┳╈▗◞╂╥◛┋▃◦◰◶▓┒┚┱╩▩┗┭◔▽▊┟┳▖│┪◪▓□┭┴│┡▏◙▗▰╟◴◹▌▉┕◩┷◴╮◙╽╬┭╨┦┎┄╨△╨◞▃╆┍╛◂╰▒◃╢◞▜■┘▔◌┪▴●┱◶◓┘╶┟◒╨◶◪╋┒▰▝┘┤┑╱▙▧╟┟┚◘╘╎▯▀◱╮┅◐╩◧┥▝╩▩◧◗◲◍▧╍┈┬╵├╹◽┕╴┽▞◈◺◲"
  _894a4bbf[144] = "┅╹◈◭└◢╖▌┻┧╴◗╕┴╸┦┛╹┰┹┵║╆▢▒═▂┗◮┘║◬╘┠╰┪╌◨◑▦┙◄▞┨▙┘△╷◝◫╊═╵╃┦◌▓◽╫╔╴▲◾┓◀▕┴◆►▟╲▶▬┈▫▕┓▗═┿◦◇┗▉▖┆╖╚┡▙┫▢▻┖◁◧▧│◰┷◑┾╒▰▙┯╄◬◇◱◵┛◮╉█▇◇┕┨◂┍▦▕┶╔█◷▭┙┉╆◍▱◍┷▙◨◕┙▁◑╙╻◥╙┙╅┈╁┅╋╴◭╆╪▫◷▫╛▾◖┐╴▲▮◰╧◘┥▉▜◔┗┌◫╉▛╥○╥▂◔▂╄╔◅┿╦┃┎├╜┓┹◘◇◭╾┬┭╚╞║▸┃▏▣╤╴┌▅╏◻◮╸╟┃◤╵▶╍◇▦┓┢┤┏╢▣▗╜┕▶◉╏◝▁◭▝┇◱╜◍◢◠◭┤▄◼▘◇╸▒▊┴▴◳▼┄╛╼◙◾▦╹┛▗╇╻◃┩┛╾╶▥┽◯◲╮▙◉▖▶◝╯▎◨▇◧╀┙▨╱■┏┒╀╸▜╳┿┹╙┌◞▘▢┆●▀┉╩╦╵└▐◮┦┬┶┵╤┌◒┈▘◯╝┵╨┞◯┭╒╢═╧┫►╿├┥▍▧▵╴▉◗▒◘▌◚┰◢"
  _894a4bbf[145] = "┵◬╟△◮◒┚▂┱╪◡╛◒┱╗▿┾┗╣╣╨▹┿┋╨┟━◌▧◑◰┅┮▶▢╵╲◊◔▚◕◔╍╙╣▒╽━╁▶╪◫╻◪◽◈◸║◭╩▂╝┹╁◟┩▗┐╆◹█◹◟◦◁◛╀┩◫┧╯▁◥◍┦▅▮▂▟┆◓╷┾◓◒╌▲╻┲┚□◕┨◚□╂▦╣╸◨▄◯╆┺▜◐╃▨▒▧▩◤╔┾◕▷╿▊╥▙╉◑▲▶◴╾┅▲╡◂┃┘◣◒▲◦╾╴◸╴╲╭◎┷┺○┬━◛▢┌▬╩┢┰╬◩╲▸▲▂┫◇▯▮╫╵╙◶◙▏◼┌░▼▤◸┴┱▦▗◬□┵◭▴▗╁◺►╃╟┎╣▒╊◂╀┫◅◥█┋▔╙╀◥┨┫◁◖▟▞┱◹◦╙╔╟◷▄╅▧╤▕▏▔┅╄╤▧╈◧┶▾▛┈▙◗┹▄◻│┶☀◸▼╊▆┰▜┦┫┄┶◒◿▸◷┶▐╽◛◓▭◆╭╡▝┋▷◓◤╄▰┴┏╼▘▾▿╨◀▖◠◼▀┭▮▎▷╺╛▘◯▽◬▔┪▂▉╏╠▕░◕▜┒◥◻◰╜◖▯▙▝▚┳┦◟╊◿▖▚┘╾▆◺◩╧◠═╒◔▖┵┼┼┞▾┛╻▟╁"
  _894a4bbf[146] = "◸┢▿┄▕▎╉▜▎▓╅╺┒╜╡╁╟╯◻╊╦┱┦◞◣╵◽▥┵▯◹◊┡▟┛┻▝┷╹╖┹▘▶□┇░╘└╔┪╰◡╱┄▼┰◴◛▅┈◰▷┄█◶┑╜◧◝┾◽┮◓◤┴╠╛╕◔▱◑▃╼┐▍▔┹╮▓◉◄╒▪►◤║◊○╀▏▷┎◑◹◽▸◻╷◰┈■▢◌▢┸▱┎┎◎╔▆╺△╞▜┑▏▊◛╏◤◹▽┄┺┽▀┉◗┰┼▹◈◟◆┱╌╖◒►◹╔▟┣╩▝╇◧◯◗◗◭▾┰▒◰▎▇◞◌╰▋┢▰▇▉◼▫╘▍┨╜◭◳╪┸▀◆▀╰╲◁┶┻▆╜╅┒┓╧╩┖◴╳╖╼▘◼━▉┨◐◡┴╙◬▪╈╻▗▖╽╣▅▐◟◆┩◝╵▖╒▰└╝╞┖╞┅▵╂╠┭┮╞◄╀▟╴╘▉◹╨╧┚◺◷╠◙▽◵╄◙◢▞┓┪◙┛◂┄└┵◬┘▌▧▕╉▥╙┋╅└◇▥▀╙┨╭╏═░◂▣□◕╇┢┷▚◇▨│▉▎┊╃╺┤◛╯├■┯◤▘▣╡┅┨╲◶╍◈▲●╖▮╌┟┲╬◒◠┼▣┛◆┙╝╂▎╮◻┺┷╼╟◫┢│┚▖"
  _894a4bbf[147] = "▲▛╆◊▤☀┒╹╭╨┅▓◼◙╦┅┡┞┒△├╻◠┏▯▝◊╟◜■▸◢▚┺▎╣◆▸╰◒╾┬◍▃◻▀◲▮╀═╹┱◽┈┦◆◖╅╒▊┛░╾◇▵╙╅╶▕◦┐╟▒╇╪◉◀▲◐◶├◚┾◜┼▩╱┊◥►╳◭◂╒◹┧╨◴╹╁┸┯◈╨◐▊◳╒◨▐▊╝▖╯┨║▋╊╅┄┛▞┤┦▫╢◨╼▏▰┮╺▏◫┺◽┌▗◍╷▤□◻╚╀◵╜╮◘┧╦▉┇□╋◉▥╺◧╁◊╪╂◭■┫╻╒◍┿◺▍▫▻┿╯┄╡█┩╢▾┏╵┟╚╜▙┮◿◎◁╕◿▰┬◸▟▉▀☀◉◳┹◉┻▖◌◄╴┧┠╲╨▐┟▕┪□▼╸◦┐┵◰┺╡▾▆┐◴╲▛▤╏╆┐┢╇┿▢┶╿┻◛◞╉▽▨▫◜◷◑┿┍╵▩┻┑╼┿◽▇╙▝◞◽◢◦◃╻◉┚▄┩◕┶◵┓╘┇╰╕╝╢╝╹╸▹▣▛┠╽▖╒╈┹╭┓╏┳╘►╵▗◉◽◡┎╬◸╭◘▀▀╁╇┲╹▼◮╮┄▝┦╞◜┭┌▚┉┍▤╜▞┾┞╭◍╌╮┺╭┙│┞╤╰▔◾▕◇╾►"
  _894a4bbf[148] = "◱◠┫┾╃◙┑◳┮◎╁△╿╂╵▾◺╢╭┄╁▥╴┙┴▣┅◼┰▷▾◰╘╞◬╡▣▎▉◌◵◺▞▰┹┦╯╡┚╬┱┺┚◱┻▕┯╷◧◇☀◬◬▐▋┺◙┚┤╿╷┆┠└╝◃▥◇╩◟╥╭▋◘┿▘┆◃◷◃┟◈◱╨◘┩▫┵╫▫▜◾◾╮▵◕┳▍╴◳╕┍┳▲┳▌╗━║◾▥╚▾┏╯╺◖┼▰╫▝╔◊└┃┱◍┧┢┖═┧█╜╌▙╁▉╽╃╄╋◻┕◆╍▌◞╎◈▹┣▁┩┥◦●◷▇▯╩┭☀◹┕┈▚▮▬▽╸◘┃◛╗◠□▛◤◈╵►◸▌◱◃┽╖▟▁╂▪┫┼┤▯△┳▓▬▪╥┤□┰┅▱╵┞◯╖▢╂┰┳╓╣╟╈┤◷┿┃┑╓▥◉┷▚▴◲◯╸◍┶╘┈▭╽◍╓┉▭║◰╍╃╙╸◾┞┽┴◮◇◰╼▧▍▍┃║◀╴◷▼└═▽┇▛▁╇◔┿┷╜◽◦┫△▛┈╔┣╁┅▭◩▕┺◻☀█╽╪┭┕▮┨▏■◢┵┷┺╪╀╡┹┃╥━╁┞╾╨┋▞▣┢□▙└┎┸◛▏◲◵╮╴╱◷◼┟◾┼◷╖┧◄╢◕"
  _894a4bbf[149] = "╺┨╝▓┱◪╉┵▹▃║▜┲┛▯▋▌╵▃▂▬╚▕┯┆┤╱▗╨┭┕╟┃◒╫┗┓┭◖◢┉◭▄◪▂◭╫◥▍◮┭▓◯◃▧┲▸◣╜╗▴░┚◟╢┽▯╱◴╼┟╶┵◡╚┅╆◚┾╓│◃▧┅╯○┚┡◺◟◳╋▶◂◵┱◃└▻▪╣┛╈┖╞▘└┍╗▴┪◒┨▷◪▷▻▬▆┯╷◍◊◺┢┪┬┟└╢┿╎◚▣┟▤◻╈◨┖┘▚╒╆▬╛╸▊┓╝◙┻║▟◔╼│●▦╵┮◭┣◅╊━╛╆◔■▒╱▞▹╙╲◠◒╅◩┇╩╕╪◙◉╦◖◧┣▻◔┤╶◶◸╲┃┆◎◙▧▨╝┈╸▛◷┯╽◹◕▪┝┚►◶╨═┡┞▾█◘╘╩┥▗▕╇╟▕◟◘▮┸┇◾◟┉▓┎╀╪╨╄▣┞╾┛╺◻◆╜╕◒╚┝◹▙╴◀╇╄┌╿╅┉╉┏▚┿╨╊◪┗╭◐◷┮◯├▜◟┴◃◕▧╮▒┈┵◾◆◎◰╝◹┙◾◍┻╍►╴◻◱▥┆╚┾▶◼┍◍▼◗╿╙▩╩▋◚┌┭┼╕╛┘╜┅▕╗╲◜◴▯┫┬◕╤┡╰■◫◾┄╿▰►◑◢┭╟"
  _894a4bbf[150] = "◛▗╲▤╠▣┑◰▴┢◰┋┤╵┥╣◉◍╋┯◴▁┚▂╲▏╯┨┣╎▘◨▐┮▕◉╮╹◚┳┿◥╤▔☀◿╾◀╇▢╣╥◝◳╖╖╀▄╷┰▝┡◉◯▚┬◪▒╥▪╺▔▔╼☀◠▶◦▌┮┚╓▓▔▓▅┌╶╆┵◵┶◈▀▷◶◫┏╃┟╋▣╍╧◌┏┨▂◭◯╫┭◽┑┛◩◽◬╥▵◀┓◾┪█╾▮◱┏┞┢╙▵◨╖┾◫╄▽▵╛◖▥┓╭┟□▉╱┢╎╏▚◉│▧◌┚╠┚╟╬▹╵┃▕◼◛▯▴╖└╳◞◕╣▭▍▜◳▛▮◲╅┄◐◍╀╿┏▁┍┚╲┱║┇◩╚╫┩▢◒╉◺╅╨┝▱╡┙╓◗▂▮▸▜┘╛◭╙┄▖◾◕▁╦┎▂◨┨▝▬◨◿┫┞▲▂╲▖◀╕┤┗┌◛►▅▼◮◿◟╁◠┧╖◍╋▮╜┌◕▥▻▁╜█┭┎╏┿◧▣┴◅◪╤┇┩╃┝╦╓▱▦■◁▪▿╱▎◒▱▲◾╊◑◢┌┚╎┌╲╭┿╵◫◢╒◵┸▚◅╇▭◰▬◡┩◨╦╈◐◁▞▛╿╙◊▲░┩┪◃╹◽╙▏┇◆▌╼┯│┖╽│╵┿▜╻┗╂"
  _894a4bbf[151] = "│┋╜▘▗▆▦┩◠╼▘▙◎╬◔╣┮▎▢◬╿▎┢◟╿├┫▖╿◽┸◐▥◢░◖▔▕╯┞▁╵╗◖╱◵┎▖◀◑◝▩┟▩┹▀┶▼◑◶┓▚◟╅┣▆◑═▰▰╁◒▾▗◛▱◦◟◷◞◊►▾┕┕┾┑◶╴┄◑╴▹┥░◖◧┑╷╯╱┐▲╖╤┻▬▥▫◀┘◡▢◱╂○◇◫╛┏◉╹▋▅╛◥▸◧╁╪◝▉▼═╯┟◣▏╃┧◮┒╴▩▫┼▽▁═◂║┉┬│▀◛╟▥╱○┘╬◶▪▱╄▇╟▚╒▇┠◈◡◀◝◥╛▹╞◢▗◨◝▌┣◎◇▢▚◬◎╰╽╮◪▶┯◚◜┢┑┲◣╬▻●┸╼┲╗◿▆╠┼◲┍╇╹■╭▷◐◴╒┐┬▋◶╾◯◊▖◮━○▤◗▍┉◛◺┴╃┖╝◪╯╭█└◗▌┗○┥╤┿┨◄◣◱◜║┍╳╺▸╊◽╠┱┏▛■┓◞▢◑┍▹╀◩┵╞☀╲┟┣┥┏◒▤╞┨▬╥◮╴╳▟▙┊▙◢◝┲┟◈┩╆╸▓▾┐◞╟╽▧┕┞▟◆┻╹┇◐┻▒▵▆╨╲◕┐╌◔◙◲┟▥◚◅◡┗▾┑┴▘╕╎▮◅┾"
  _894a4bbf[152] = "┘╳▄☀╧╯┒╸╃┴╹┴▨◪╎╩◈▾┕▚┦▴◚└┶▬◺╀╯╤◩◈┘▂┞┬╅┰▍◷╔╩╈╽◦╗╷◍╕╤╢▚◓▋◯◊┙╨▤┙◧▦╃╛◛╟╼╙┫▜┇┟┲◩╭╄▏☀┅┳◯╦┧►┧╥╃▔▞▜▩◓◀◀╚╖┛╎▩╂┺┕▤○┇◾▤◢◄◸◃▰╮┡▊▲◧◗◀◺┡┅┺▴◈┃▅◊▎━◛┎●┮┌┫◁┄┫┑▰┋▪┍◩╭┉▛│◥╳▽◃┒╲◖◐◣▌◶┆╳╚╜┾▣┗┸◸◒╩╓▤┞◵▌▱▎◢╬◦╾▅╯▻▋╅┚▐▁█▟┃◾├╞┟▔▷△╸▰◾◤┓┼┢┛◫┳▕╅╒╪╩╪┥◛┎◣◢▉┢▝◐╢◜◦▨▵┍▣▅═◕╏╫◗◎╁◁┢▕┳╤╨╀▂▧╍┢╺╥╁╭╵┚▁╆┝┼╅│◡╔△▧╺▒◗▹▿◺▽◼▄┳╰▜◦┳◠▾┎┱╉▹◷╄□◜◛▬┃┬▭▹◥┝╪┦┡┸◞▏╁◇╋◨◨╬◥▏┣▜◎▣╗▘┤◇━╫◞┧◽┟▹┡▔◀═┝╒┠▬▕┼◸┇╘▓▩◪◯▄═╩╖▃┈╺▖┹"
  _894a4bbf[153] = "◾◉◘╸◝━╄┧◯╉╗◝┡┉◷┷▗▋└╤▌▉┖▷╜╶╓░◙◈▢▜╄╕┕┼◿◅╂◼◽╶╕◽╫╸╯╱◔╴◤◮◊◬┺┌▭║┃╽▶╢◛◛┞◻╭▶╦┙◾╡┯┿◐◅┌╥▉╃╯┇╆▚┘◬◎□┺╘╎┃◎╏╧╣◟┲┼┼┒◥▶◇▚◹▿┄╦▸◛▁▘┺╟╟╦◲◣╏┻▴◗╻╍╛╎┏◷┍▢╠┿◉▪└┽◖●◯◨╉○▸▦◎▀◎▏┈█▌▫▔╭■▭║▨┯┯█┖◠◡┻◞▄┹▚◧┿┵╳◒░◊◑▃┐╊◀◌╔┴◙▲┏▬┶╊◡┄╦◇◍▖┻▃═┆╇◓◞╯╄╱◜╔╲┅◅╵┣┚▕◌◳┆◾╯┎◬◂◐╚╨◅◨┗┾╸╃┴╷╡╣╢▽◼◈╂┿◺▜◲▶╃◟╸►▆◎╒◖╋╊╗▬┝┴┺▓◌┲┢╹▎┕╊◼□╋┿╻╴┒◹╃┗┏┎┪◜▅▆┷┋┋╼╒╥╍┧┄▢━◞▾├▿▧■◤┡◝╿┢└▩▽╇┒┯▘┷┽◹┺┶◤┑▮╰╇╵┿▖■▢◥┳╢╊◿╍┣┓▎◵┗▍▵◡◉╔┝┥┟●╼▵▒▲"
  _894a4bbf[154] = "▷◇╞┊╹╆▎□┕┻╴╫┷╏◫●━◜▅┃◘┗▜▻▙╽┽┇◲▵┒▫◴╥┅╶╷▕▒▟▓▿△◘╂┸▝◔╷◡◞▢├▷╰▪◱┩┍▖┘◮┈┚▯▉▼╔╰▁◭◌◻▜╈╊█╈◮╜△◸╳╍◙▻●╄┾◍▌╔◅┙▮▞┸╭╏◔╡╟◺┾▷╫┨━┉◆┣►╹◵◧◶╏┟═━▝┡▏◀◆▒▗╿▖▐╸┰◨◧◕▰╍◩╚▨▷◾╞┆▅┛▉╙┚◺╘┣┣╆▯◄◝╳┗╶◉┫╕▁╣▆║◅┓◃╉▾┣┅┝┟┪╨▯◗╳╈╲┃│╉┐┳◵▴◸╅┠▉◓▲╷╤┐◮╛▞┻▝◐╭┠╨◸◖◍◈╎╈▣▤┹╇┤╞▝▭◘━◳╽◵▔┣┭□▭◬◞◩┋▲╪▝◆▿╺┌▾◩╍▨▕▋▙▴┒╞◾◗╟┆┶│◝◶╖◙┊╩░◱▝╅◻┻◦╇◑◤╻▯┪┿╛◣┫▝╍◌◄╝▄┃┭◝◲╛╗◆╶┇◨◆╞◨▸▕╙◮┴┝┵◘◆┃◱◧┝┸◾◌┹◹◝▗╯━┊╚┰◐◁╜┊┈┆▰◴▭╆▃○┥║┕▐▶╝▬◥▵▽▥▋╗◗▗◀"
  _894a4bbf[155] = "┣▟╆▾┄╂◸◥◂◇┵╸◄▝┆◕◷╄┑▎○▼┰┌┻┄▂◴◡╤┯▏▅▖╂┐◊╌◵◽╄╨╺┩╟┤▆▸┝▂╸◤┝◊━◀┧▽▌▧◗╃◜◳▌▟┾┸┃╤┾▿┄╛╥╿╁╇┧▙┌╌╺▆╝▵╜╜▨◁╷☀╔╼╴▴┣▣╇▔▅╦┿▵◐┵╍▹┾◹═▉┄┞┗◽┘┥┓◨◦┝◂◯▓┷◓◞▦▸╒┣▱╓◂┣▪┛▔▱╝◻○╾▸◎▿╲█▔╡╻┽◪╌╥┖▴△▨▊┸□◧╌◜▣╯┘╎╗◨▜▻╢▫┭▬╮◡└◻╸▪▯◉◜╓╽╻┄┴╕┫◈▣┠╚●╨▏◵┃╜┩┘╽◻┘▘╒◖╪╧◿▭╽▶╌╲▸▅◻└╔◄┾┛┋▚╋▩◡┎▘╣╒┊╧╮▌╣╓▫○☀▹☀◦╨╲▃╦◵▇┫◡◜▹╜┢☀▻▩┖◖┚▕╨▝◔◮▏█◡▔┺╭◔╺┎◜►◟╠◕◘┌╯╓◉┏▢▒◮┵╒╯┲▷▧◻╻◂◉●◩◕▦◙╮│▦◊▍║▢▄╡┇▯◐╨╅┦┭▬▚◣◯┎◭╽◯┴┤◀▾╈╼╭◳◀▪▽◘╚╽◍◺▛◍▎░"
  _894a4bbf[156] = "╡┓╙╨◟▐╿╱╵◇◂╚▧╋┾▛◕┻▐▰◴┇╣╍┎│◠▛╈▫┅┺◝◵╏◖▢▙┺◕╜╈┬◰▮◈┇◷▙┑╷▣┬╼◑╵◗╋╠▶▪┛┰╨◪▋▲▧◖◈┪┶░┊█╾┽╢╁◸○▐┧╒┉◉▣◮▆◈┉▱┩▞░◠●╨┛▒▣◭◯▌┫╄◁┼◈◔▧╍◉┹◄╣▹╺▒┧▅╊╆╼▲◨╿┉▄▨▙╙╧╊╩┿═◾╮╺▣◉╡╌◡┸┊╿◝╈┞▴┟◾☀╸┊◁▃▟◂╶▎╇◴┳╔┠╋┉◟┌▄╚┇▚◺╏╇╼┥╥╪░┯◧◱▐▭┆◍┣╣◝▃┍◗◧╨╆╬┧◯┧▘┛┴┼◰◡╢▅◮▇┒┪╀△◪╤◍▲◼▭┭◧┻▝┫▨┞╤▶╇┾◂◫▾┃╗▱╃◣┖▶◩┽◟┼╋◱▤◅◰▵◛◗┫╧┳┲╖◗▗┋◶╅╗▿▥◝◥╕┴■╆▘┫╞│◘┘▎┝◦┪┓┳◢┉◔┦▕┥┦┸┸◽◠┿╿┈▽┏┱╕╍▪┈◸▐░┗▵◢┨▔╤▼◥┮╹◟◡◖┋▀┹◚┑◹╤▉◈▊◭▕▖╺△▜▶┎▄╅╕╩┧◱◼╃║┻╆"
  _894a4bbf[157] = "◼▌├┪╁╅◔┡◣╏◴◍╿┕╀▗◫╰╹▧┒╝◷╣╧╗╾◉┢┝┧◧╨╠▚╉╶▇◿▻◪▴┠▒◊◳╣┆╨╙┞▘╣▢▦◞┩▂▌┣◪╴▬╀╺┊╆▀◄═┎▝▆▆┫╽◧┼◶┃◼▂╋╰▗└╎╴▩┼━▝◜┱▙▉○▏╅╇◶◖╡◐┞◐▚╮◎╆▟╛◭╋●╊◹▗╼◼┟◼╢▟▢▴╭╃▜◕◔╁◎┍▻╔▀┾◮╢╓┐▊◇◀╍┤◲◪▤▶▁┄◕▒╊◐◕┢◬┻┩┊┹▕╶◃┫◺┟◾┡┮╿┾╬▕◌╜╚▛╌┱┗┨▷┞◥▦╯┦║╹╗●┯╘┗▏┈╿┶◑┤◼▷┯▔◈▏◌◢◆┶◍├▭▁┍◑▚▶╫◽◶◌╞━◭╘┩╞◅▪▫◥◖╒┚┸▫┋┤┕○╝┸┋▥▒◯◰┽▀◦┓▘╅╞◪◒◃┺╴┓╈◻▏┄╷◭▼◥▤◒◗╛╴┎┾●╫┼╢▃□☀▉◤┠┦┞┾◧╱╡◢┌╂◫┟╵┩▱◨╞╛▇◒╝◱◝┎╌▂╵╠◁▗╒▘◎█╣▄◰━▾►┿╿╅▾■◆┠▀◥▶┬┫▒╮╪▆◹◕┩▮▖┫┍╤▹"
  _894a4bbf[158] = "╌▜◷┉╛▫▍▗┦│►╯┫╡◰╹▓▋◉▖╷╵╰╂━╝┭┅▘◤◾┮◠╢▫╹▵▸┅┷┹▷▮╳◇╃▶◐┑◙◀╙╈╼◩┯▣╋┽◝╂╠╁◒┭╄◦╡▥╖╩╾◫◲┋┭╵◢◂┨┮◌◌╞╟◙►▞▂┩╯└┼┱◳┊◭▝◛▄▛▚▿◞┢◾╂╵┗┅▟◹┧┸▰◺◯▲╏╈◑┧┻▬▛┌▅┋◵╴┰▂┉□◵▢▚╻▂┊┕┥┖╢▛▤┭◻╼▃◈░╧╝╬┍╳┌◯▪╇╪┶◙╈◘◽◂╛┛▃◙▔◥▷┐◞╡┍┯▞╹◓◇■▻╞▄▬┃◨▭◧║▼◫▗◽╫┰▔▲╛└◁╺╋┓╁╼╆▌╺▊▭╡◤┨▐╜◕□▫╔◦◹◗▘◀▣┗◥●┄◉▪▶┤╦╄┃╕┵│▖▃▜□┑▴┨◿╺╶◿◨╜◑┩╠┇◆┮◯╌┞┌▮╹┞┎╌╒▮╂▲◮╯◷┤┮┡◎━╤╺╺◜┏┕◧├◦▘▔◝◠╯◤╆▣▉◽◂╘◪▁┈◸◭╊╞┭◛▫◼◦▕╋▓╋┃▕▨▸◴▇┾┼▂╾◟▦△┧╬▆┷┳┐╭╌┫┾╎▻╻◂┬┋◟┤╨┎"
  _894a4bbf[159] = "╗┓◵╄╢▶┅◛▚▥◅▞◻╟╕◾░┦╤╎▷◳▅┛◮╗╅╯┯▶▙┦◬▆╁▊╥┨▙╍◞┝◢┒△◜▛╭◱▵▀╷◺╇╝◛◦▵▘◬▻┞▎◼▵┈▃╔▐◲╿╱▪╙◡▥▂╹┐╙┯▷▹━◀┹▛▔▙┽░╄◬┌━┛┞┅◤○╬╯┱◊╣▨╝▙┟◼┿▥┭╻▀◍▽╏▊╛◶┞╾╌○◆┃▖┪┩◴╱╺╖┡▮▴┋╛┌▢┞╦◂┆◼┻╃◫╺═▎╾╚╗◒╫▤╔◲◫◻╌◺╵╖◷┰◵╒╜◖◃◆◈┋◧━┰░▘○◒╧▄┪┫◱◐◂◾▛▥◵┘◭▆◯┻╕╽▪▛◶▵┵╿┯╴▒▄┵┾◁┛◚◦◼◱╯◒╲▱┶◨┣┕╆◍╓◪╋◘▜┅▗▮╉┝◖┯►▞▝┬◶▥┗▪┕│◫◀┄┕▋█┡━▹▒□┾▚◤┟▢┓◘▢┍╒▆◔┸━┺◼┰┪▒╃◢┟┇◪◶┫▁▻╵╠▀☀◵▾◢╓◛◥╝◃┈◊▰┵┷═┕╰▖▕▽┿◍┍▍◯◇╠┒◙▌◱▴┰▝╜╍╨┫▁◐◷┩◜╼◎▇◢┛▻╪◤┬◉▭┝◘╶◱◌┄▯"
  _894a4bbf[160] = "◺◢┖╄□╢╫━┠├▭┗╂┉┼▯►◓┡┻╇┋▱◉◁╪┪▷▚▼◸┄◁┋▴▍╱▿┝┵┢╱╥▟◩◵╏┴┴╼█◛╱■╕╆━╚▣╙┾◾◰▃╒▀◷▕┮▥╯╣╖╰▧◗█┼┖┾◌▽▵▩◺▏◾┇◗╩┷┬╌╓▲◽▰◧╮◓╎▕┛╎●▾┄◊◚◳◲╳◙▬▲╴▚▊┅◿▐┎┽◼┟╈╺║▷━┗└┙▱╓╧┿╛┡◳╃╴╈◮▼╴╉┐▂◓▛◛╒╷┕╃╽┻△◙▱╆┕╗◪█╕┻▯◩◭▲▋▄╷╸┫┣╍╻▜╫◘┓╼╭◾┗◸▃◳◅┺▛▢╆◔┎┾╁╷▥╂┺▚┹▲┷╰◚╡╺◶▲▔◉┗┥┃◷▪╇◤╫▓◧◔►╶╦╵╔╁╙╉▟◠┣┛▴┘┐╒◢╄◲■┝┵◭┣╁◑╬◸▀▦▝╇┃┤╻◧◶◻▐╻▴◠◭┟┃▣◚╖▸┽◭╓▸┴☀┎┗▹┮▃═▬╌┬◿╈◡┡╿╧┓╎┉╔◬╵▟┢▜┖╃◡▓◲┱╞┯▅┢╫╔◎╸╸▼╢┅☀╂◂◆▆┕┤◺╚┫◺╔┠╏▚▶┚╃◃▸━┴╷◁┹▸▌◢◠►"
  _894a4bbf[161] = "┗◩┺┢┚╸╏◤◗◒▖◚◺◀▐◢◔▊▌┴┅▀◀▔◐◌┗╜◣┱┰▜□┮║◹▵╟║◃▎▐╉▭┰╋┹┰▥▕╫▚╋╔◪┣┟╾┙┗▤▇▲◇╂▋┞▀◢┵▱▊▿◝◾◨╚◜◅◭▄┤◞╸▔╇┑╍┽◟╁◟╔╓╏▫╀┷┈╁▧╒┇┰╖┑▗╣▪◲╈◢╽▸▀▀┅╼╿╻◹◢◇┽▝┺◦▹◉◫╦▟▁┆╕◚◫◱┍◯╌┭└┮◩┻┥┊▪┘┓►╰╔═▥┋╻┭◝╃◭╺╪╲●╍◺◺▒┦◌╦►◯◞◥└▿┧▯◔┍◒╁▤▏◑△◿▮╬◕◿╶◼│┝┗╪▏◐▾▆◤◿▩◯┸┼║╮╵╽▭▽▷╍━◹┋├┉┋▽╔◥◐▞▯╵┄╍▧▲┬┼▓▢┴▭▥█◴┵▓╫◰╦╄╲┄◢▞◰◙┊┃┧▀◆◶◗◓◊◙━┇└◻◽▫●◤╩◘╣┷▓┡┙┐◺┯▕◵║▵▰┗▵┋╅┥◻╞▄┥◸╱╵┋┷◰◵╸▅┩╦►◶┧▨┊┺┞◿╨▷◙╦◕╷▥╞┵┓▎╝╜╼▂┻┌┭◹┓╨╒┻╆△▅◍┨┥▕▉◑◯◡●▙┚"
  _894a4bbf[162] = "╟┍╀║▲┅╏◾▦╸▉╎▄╮◖╂▤◣╔╲┗┍╾┲▝╩┖▹┚┸╴╓◁╼◪◳▿◧▶┾═▵◧┳▓▗▥╕◺◉▝▐◆▟◗◝╬▯╣◊╢┦┓╤◵▸▋◤┸━╆▧┩━◤○◁○▷╿┏▤╆╰▟◨▚◳┾▔╺▪▤◳◘◜┍┸▼┙▰╲◨┛◳┟╤╋◠▘▄▩╷◉╚▶║▂■╒┻┇╇▦◂┭▛▘◕╾╏▂◻▊╠╴╚╭◚◆╂▒▖╉◻►┖╂╶▸┅▭┣◗┲┲◇◜△┝╎◅╪╊△▋▔◽╋◑▼╖┯┡┭╾◈╞┵┟┠╷├▾◙┪╠╇◸┪┎┞╷◜┖╖┕╷╿╭▿╢║┄▤◱╨▯◳╸╀┪╽▢▴▘╥◭╕┋╃╨╵╢╱◘▲▜▨┠╆╦┤█▄◣╓╔┢┮╛▒┊▎◁▪┲┝╿║▕┍┠◁╘┇▼▋■┾◣◄○╚▉┼╉◧▿╏◃╁◦◢╾●■╫▣┩┆◪◎◲◻▓◼◭╇◸◻◮▭◆╇▵╤━╂╂└◗━▹╴◭┥◌┃░╋┳┋▃▯◀╱▪┵▧┏◀╀╠═▭◅┧┷◚◮┺┻▕╵╶┩┥◂╪╯▧╱◂┪┣╮┻┺▔┖◥│╢"
  _894a4bbf[163] = "▟◧☀◿╠┱◅┄▙╿◬◍└┒┌◘▧◬░◉╗┄╘◈┰╚╡◈┧┥◗┗◛╛◩▅╕▯▥┹┻┘▹◊╯△┪┻○◥▨▔╫▒◧╷▗┲△╾╴▥▁┟◆▀┏▊╻◄◂◚◪◰▔╒▱▭╿┼▶▎◮◂▶▖▀╔╇┎┪▮▣╒╉◤◟╶┰▹▕◜○◼▕┒■┄┡◱▬┥┗◅▭╚◣□▆╯╪◶╁┭◈■╃▦◠◤◎▗╧┣▹╄╒┹╤┉┈◟▟◼▦╎◵◮◐▇◭▝☀╡┶╄◞╚▸◔◑┿╁▼◟○┰◔►▞╶▃┅└◼┚▕▘▻╌◁◖▰▒◹▣┮◧╶□░◳╇╈┒╒┶┭╬╚◆▗┍◽◲┨▢▰╞◁┐┯╹┢┕◂◺▹▵┙◹┨◂╁▖╼▤╖◠┞◭└▌╳┸▪◡▟┋╊┯╽◜┕┱▵╣▌▱◈▜╺┹┿◑┊╳▏▜┅◁╵◛▾▣◸◵◌╞╂╍▛╠╰╅▋┡┛┑▒╱◾┪◥┮╛▷╘◡┑╜┒▮◩▵▶┤╀╵╚┨◚╡╬◂◇▘┻◴▱▮╋┙┇◵●╯┓▟╊╹◠╞▜▮╎┰┮┪◴┫◤╗◬╇┛▜◔╵╔▵┢┄◘▔┰◅┟╪◝░┛▱╊"
  _894a4bbf[164] = "┷▫▀▀◠◑┝◄◤▛◳◗┿┴╊┖┃▊╮◾╄▞▍▘◩▮▼▟┣▣☀▴◠┨┙▜┱┓◴┝◊╙▸▮┷▟▝▙◜▣┣◝▮◒▼╤○▦▄◬┌┄▕▔╌▗▧┶◈╪╍┋╔◸╘◴◦├╒◷╁╿▢╳◸┻◤▎▚╏┥┵┍◦┤╧▼▆▮◔╁◄│┕▋╩▐◷╧▔▞▞┦▷░◫╦◜╂╘▖▛◟▀◚┏◾◺◐╃┥┱┥▌┒◡╲◧╕┽╴◉╨╽◥┍▃╡▻▔▋┆◂╔◾◇▙▌▱┾◥┿╶┺◵◜╝╗┺◚▏╣◺◹△▒┐┾┈◼◬◚◚▲▽◎◳╙▧┄╊┏┪┷▰┅┌▭╛◢╩▒┾▜┃▞╒▰▤╀◷┛╍▸▼┍▏◈▂◑┏┃┒╝▃◦▸┻◘╱▱╉┧━▽△▝╋▁◖┽◝╀▴▘╢▯┒╆◗╝┨┹┤┷╘◍▾▗╝▴┈╂╿■◼░▍◢╧◵▎▣┒╧┻┩╶╨▍╎┧◁◒▿╶◓▫◼╦┲◩▶╿┚◇▷◷┏╒▷╄▕◿╉▴╄┄◉◆◢◜◱┗◑┮╪◅◁└▇▂╗◠▉▢┰┝▥╊╯◷▋┶◆▔┣┍╆▪◥▂▎▢◵╸┠◷◖┎╥▬□╗"
  _894a4bbf[165] = "╌╴┣┋╘▞◦═◒◐▞◨◫▓◪╅╍●╷┃╧◽◊◖┫┃▾▜▋╵╗▊╜╂◓◞╻┖╂┱╫▀▗▶┋┝╳◰┷╯┸╺▘┩◀▪◡┖▙╇◅◻╼╶▯▃┌╍┤╨◚◬▗◉╞◷▫╵┐◛◦╛╥▓╿▉◩╛┺▭█┋▽◒╖◺◷╷┾╜┺▲┩╹╒◷│╇╈▍▏▧▶╧▍┶▪┐▢◁▸▷╕◠┏╱╌╱┑┝╯▁╠┖┖◅▚▴▉╄▍┝║╱╭▎▰╬◻▻╠▣▞╏╪▃╊◪┥┇┪◺┬▥╗◠┆◜▒┺▚┶◡┽▉▌▚◪◹◩╩▰╄╿◤◾◻▬◟▸▹┲╩╖◅◨┵╽▯╤▂┝▀▽▓◁┖┴▭╰┥◅▫╤━◅╷▔╸◈◱╂■┶▽▴┋┘╜◙◯┲╇▯◂▟╖▴╷▪◃◰▼╄▽┒╤╕◫╕╵◠┞┽╗╞╴╊┨╾◮◹┡┨╴┿▅╴┭╄╡┇▼▃◥┆╌┾►┹◩┳○┿╾┉╢▛◈▐┍◛╧┆◇●◦├▥◂╒◛▄╰┄╛═┦┺▗╓◗┒┫▽▮╼┼┦╬╽╴╀▹┍▌●╟┎┡┻╘◷◕╞╆┠╪▕◿▲┖╃╬◘▨◂┼◐┹◣╝┴┝"
  _894a4bbf[166] = "○◂▣╛╛╒◨┘┊◀▷╍▲┤┟▧┶┍╃╣▧◎╭◕▛◫╏░▊╷┑▇┶╓◪╮◹▉◍┒╇╋◜└▒╶◔┙▍▅╙╶╋┃◁░►◝┳╒▷◥╕╵◝╪◭┸◀▇┳▄▇◽▗┣╨╠╦┈△┗▊╛┕┅◊▇◪█◺◥◷╉╼▯▛▕╄○╜┫╀◇╯◿◜◫╮▟◁▓╉□▴┳■┻╢◠▶┘┺┊▎┼◀▮▪╜┐╃▰┸┣╗┬━╟▢╔▤◀▌◄┪►▙◙▄┦◤┑▤╔┭▦▞◓┋╳┓┒▥┧◇╷◜╄◜╌┴◠▊◽▎▯▷┙┥╰┎╈◿┶◬●◪◾┮◤▀┾◯┾▶╚▜◧╓╓┩◧╻╛▹╭┪◮╾╌◬◩┷▖▲◠▊╿▹◹╪◤▇╄┖╗▋▹┦▎▼┤▱┍▧┖┴▆┺╯▾┺╮┈◨▖┼╊▣┘◩╤▥◸▻├╊◁┏▴╡◘┆◍╭╲●╏◛┩╟╸┼◼┊◲┸╧┌▚◦◸╰◿┍┝┤┛╂▚◼│◕◍┢┚░▅┗▶┘◆┣╡◩▪◂╉┏◮╔▏╣╡▶◌◃◹◞▘▭◴┧╄╧┫◊▰▙░☀◃┿▔▥╢┺◚╸◪▘◚◼◣╤▩├◔▌┺▨◪◅"
  _894a4bbf[167] = "╂═┍◑◴▆◲▲▋┰╤▔┃╒╛╁╄◓▪╴▞╭▊◞◢┩┵═▁╹╩═◽☀◠╬▅┺╤◈◰▃◢│┿◻▀╢▐╠◠║◊◵╦◆◟◃┈╠╗▼╙▰├▌▁╬▴▄╚╣▀◶┦┙▜▖┏▱◈▿◰╽╙◇◯◐╊◒┚□╬╟►┶▌□┭┈▫╍◂▒╵╫┟▍◤▍╨▕╦╒▟╼╽◡╛◅╉▂▋▉◮▥▟◩▼■◒┗╦▷◱┨┠╓◫▾▰┛┡╺╛╫┮┣◕▗▆◓┽◴▞▥═┥▄◫╗▢◴┮┠╫◌╙┑┰▦┹◺╃┩╙╢╝▋▕┣▀┬╶▀┙◤◛▜├┆╃┃║┓╠▣░▛▣◲▥┌┸▇╻▦◔▧╸┢╩┆┌◝╦◬▯┈┲╲▉▖◈╦▿◃╘┐│╚▽┻┌┋┈┤◚╿╉╭┢▎┴╞╥┨●▢╢▭◆┚▌◻◰▍▾┘▼╂┈╿╅┣╴┌◘┧◤╍╩┊▩╕┙╶╂▴┈╈▆╩▲┦◮╏║╙▍┒◪◴▔◲┪◼╃◺╜▢┻╰━┐▒┳◐┥┟▱╱╽┙◊╩☀╘▍═┌▲○╮╜┙◎╼◴┑╱▝┵╠■◳◔╘◄┽╧◖╊◰▹▴◄╶┻◈▯◖┿▘"
  _894a4bbf[168] = "▚◉╭┛═┕┼◸┇╼┱╌◭◦▿┢╅▞┇╕◄◗┝╮┴◓▹◼╨╮◺▻╶▿◚┟┇▯◑▿◱╃╇◦◢●◘┡┍╶◊┠┭▁┣┇╵◈◝◟├▊▨◔╴┋▕◗┧●╯◱◃┹┺┰┋▵┽╇◀◆◼▍◍┑╩▚◸▊█▻◡■┟╫┕┢┿▀◪╩▲▂╆╻▅┍▎◌◣◀◱┚◙┊◓◉└╒●▽◂┅◾┳▨◺◨┷▮╛╔┌◯◸◸╤◶╺◫╾╈╼▐╠▁┴┕┶◃┑┭▍◅╴◛◣═╋╤╕▜╹◂╫┆┕△╔╵◆┉┋◦◧◍▮▐╳◯▀┩◝╥╴┉├╧▖◰◼┌┝○▃┫╥◆┢┤◐┓╎┺╜◺╈┞╿╦▃◾▥◎◆▢┲█╉▜◻▍┢┑┴◌▥╌▤╅◾▗▀┼◳▄╟╜┧◐▉╙◯▲◈▩╃└▂┰┼□╼◻▐▵┨◌▫╲┚╌◪▻━▧╉┑◢▻━├┝╎▔╆▁┲▙◌▥╓┕╶┢┶◆╀┅●┷╸►◅▪▧▋▀◬■┛┬╮├╃▯◶▋▜┾┕┖┽╴╸●▋▊┠░◑╂◩┯◅◼╀◫◣╷▲╌◠◘┻╞╭┭┇╽┝◣▹╃▭╧┫◶◌◉╦□╃"
  _894a4bbf[169] = "▘╻▤╛╫◙╎▅╘▼◜┬▜┧▨┌◹╛◴▇◐┵┊╹╆┢◀▴═├▰╚║▖▆╯╱╾◜▪◠◮◠╌◾○◪╝◃◰╦◇╎▌▎╘╘╨┖▒◁◀◱◐◔◉┺┚◰╿◼◄▕▭╴▗◱▹╽○╌┌▟╜╡◮╩◙▅▙▻╘╪╝▝┻╺┼◡┦┶┼▔╎╋▴╎┾▹◎┪┳┤◖╆▄┐╩▱┚◤╳└◚◶▁┓◣◢◼╆◛└╴◬◖◡◍█▍◕▚◘◈◫┱▇╓▶◥╝┰△◬▧╥▨▵╬┏◈▔▜┑◨■▗┿╫▸╿▵◎◌╧┎┡◡╇┈┶└▛◮█├┉▔┙◽╴┮┝┵╬◶▭╻▼╊┊▱◄◁┳┡▚▜◺┟◆╔▘┨◰┣╏▽┞╧│┸┄◹█▉╙╙◺▛▫▭╉┘◊╍◓╀╘╞◉┓▜◽►╖┒╸│◜┐┃▷┭▷╥◳◌▋◌┧◟└▷▗╝┼╹▢▥▗◦┰┒╄▁╂△┫┣◜◠┍╊┯▛╖◠▽◐○◑┻▆◸┇◀╼┾┺▶◭▲▊◱◓▘╢╗╍╥◼▜▏╚┆╋△╆▨◲◃◚╶▷┣▙▉◱╢┃┬▏╦▍╒▔▃╾►┒┪└╺◵╿◠╗▿┧╊╒▼◩"
  _894a4bbf[170] = "┄┏╌◯◣┳╁┅╮═┄▞┻▐◎┷◡◿▪╉╡╁▘┒◭▐┻◪┥▄╞┸░◸┉╗◛║┓╋▇◅◛◁┝▩◘▬◟┻◃╌╰▢◀╤┓▎╸┹▵┫┝╌◆┑╲▭▗┽▶┎◔▥◁┱█▄╥┋╵▘╗╵▕▃┟┵╆┬◍┟▭▹╳◭╖┚┹◤╛▧◃┕●┺◦◬╡┢╳╦◲┅┈╅└┝▃░▜◴┐▻▵▆╊◔╉╀◕◻━▵┄◤║◐▎▮╫═┯◷▇▃◁◃╃◥▲┇┧▗▿▂┊╕╴╹┎╢╴◈◆╍╂◗◂▩◄◈◱┾◔┫◦◣▍◕╭╇╊╛◷▸◓◳╝┶◅◓■╜◚╬┣◍▌╀┚┨└◰◘┴└◉▐╡╓▇◺┎◇╱╃┏┺┶▩╁▴╻◫┆◷┴◀┯▭▩◧╀▏▙╘◕╣┤◐╈◛■▢┟◬◗┗▨╛◷▬◞╯╔◧▷┄◸┡╞▀┓◄▟▻┯▕┳╶◔◼┸▬◙◘◰┥◨╝╪▘█▾▎╠╪╓┇┵▷▒┅┒◂┛▗▻▿◗┈◬╏┳◷╱◙╄◩◎┊▣╌▂╧┎▊◈┍◽┪╠▤▋╉┘┃╠┷▹┫◼╌▵▀┛●┅◖╸▞◶◿┌◲┒╩◲┿△┡▵┵"
  _894a4bbf[171] = "╘▯◑▵━◈┶┵●░▾┐▚╪▰◲╛╿◳▅▬╪▁╄┙╾▉╂┶╎╎┕◆▌◘◲╜╌◿◗◔╴░▆▸┙▷┹▦┒┎┮█◴▰┇◕◹┸●┠▼╶╸╸╠▸▖◂◍┺◪◘◘◠┏┳▻▪┽◹┍╅◦◑◿▽◩╀┮┼╱△╉┾█▬╘┨╸◚◍□┐╎◘▯▮┏┠┚▭▸◝╣▽◨┄■☀◬┃╜◵◙┠╔▚◶┝╵╷▯╽◧▀□╍●◥◨╥┷□▜◙▭┈►▵▶▮▼╤◶╧╧╔▻╧◌╻┨▹╳█┃┭╍╈╧▩┦▔▱▩┮▲▩◛┅━◒╳╭╮▹▭╿╶╫◥▼╯┫┊▋╕▗▪┍┖┥┨▥╽◝▿╊◡▔◙◟┎┖◩◭▎╺╲┪▒┵┗┫╃╼◝◷▛┢╛╠◅┙┧▣▁╮▏□◼◻┟◈┯▦◡◠▩┄└╤╙▒▲┃▚┱■┲┥┽◸◉┷╪◃╽╨◤▰╅◣╨┅◬▘┈◸╖▷╡▧◱┮╧◙◀▸╻┯▮╈╞◂◂╘╔┛┯┯◍▗◾◱┲╾╷┋▰▂┬╄▼◯▗╗╼┥▻◊╆┘◂╁▒▊└╣┩◻▮┍◦▀◚◪╃◱▷◲┖┛╂▴◆╾┞┡▐┼◛┊"
  _894a4bbf[172] = "╮┬▗┎╻╜┕╖◲╯┚╬╇▗▶┈◽╼┄▔╻▢▥◆▅┟┃╰▩◣│╦◸┮◔◍◔├◎╗▍◪║▦◧╉▝╶╞▱◸▵╂╻◔○▰┍╹┌◴▞┰┪┍◶◹┮┆━║◟├┄■┚╧━◮▚▭╺╬▖▝╪◓◈◚◵│▿▊▆┡┦◯◼┃▒┴╼◔▯┨▄◸▟◒┑█┮▫□┊┹▕╇│┫▪▪┇╯┇┩╷╄╱▆╽┬◶◻┻◅┽╖┓▣◃◞┩┇▫┺╂▴┣┕┢╃▆╬◠◙◁┸▯╩▚▍┺┸╬╌╄▰┮┣◑╏◓╻▗╵╖╛▣◣╯┈╩▟▭▬┮╄┬▚╜╟╢◸╏◱┭╦┹◝║◳┹└╜╶◾┊▢◱◬▐▂┆◱◜╗┈╦╬╩┙┚┮╦┙╚┺┷▏┩▃◌┭▨◑◠◸▍◙◄◤╰┒┱╠◅┋◻◩┞◹◃▭◻▶▙┇▊▍╥◯▷╾┓▣╀◧◨►╓┼╘╫■▼╃◃┃╅▻▫▴▌◹◫┦▋◁◰▗┌└■▿╤╬▣◕◌┐▋▉╿╊╼◻╥┓┛▚┡▵╺◩▏╓☀┽◹╸┚╇┹┷◿▞╧┻▎▔╔○▥◙┑┋☀█╕◸╒◙┷◴○◠╼┱┧◘◚╞▵"
  _894a4bbf[173] = "╿◝┐☀╉◦┻┛◇┯▲▔┼◬◩◅┧►▞▵╚╊▲┞◫◿▢┣◄▶◮╠╙┶▪╡▪◄╽▛◩┋╂╯╮┼◁▌░┱┻▴┇┳◺╶▌┰╻┵╾◘▾▥┄━┒◄▟◗▄▴╀╈┿◤╍▌◚▋◀▗╄╎◪▨┽▯▷╘▃◒◉╪╫╳◪┘▽▷▼▤△╴┕█┖╨◊◊☀▃┞▛┆┄╤╢┡┗◘◫╜▙◮┓◭┝◙▆┐╣┃║◣━☀╒╢▹┴╽◻▓▟▥┧◢┃▣◵◭┰▒▨╈◡╍◁┕┸┒◫┮├▥▖◗◭▬┿╳◨◊╻┱◂▸╭┮◷◥▔◎┋┸◝╂┮◘━┅┹╶◁┠┼◮┌┼┭║╓▘▶◜◻▩┣▓║◱╛┗║◕▍▿╈▬◁┞▵┊┴▎╊▸◼▎╆╳◺▀▍║┮╷┃╤◛╉▱┧▔▛▌┌▉╼◵┃┡┰░▊▾┍┾○╛▪◍└◊┎║◼◊▐╹▝░┬┉┄▫▁◟▬┙┿╞▷╿┕▿▆◲▐■◥☀┉┞█╫▙█░◇▆┊╥▋▱┺╼◿╶▢◠▷╇◤◈▸▧╡╱╇▵▂▪◵◪░┴╥►▛◵┡╺▍╻◱╇┏┸◎◅╃╶┸╥╟▖┪◁╙┤┺▓"
  _894a4bbf[174] = "┃▲◬▲◬║☀◤╬│╬▅╵┉▧┲▇╼┑▧□╇╙▥▅◨╛▃┓◎╠▤╪▅◙▹╸┪◲├◑╽╩◑▓◠╗╅◵▓┒╯◃◽◬◅▶┳┿╄┶╴┭┌▩╢◀┉▿◽◥◷│┱▏┅◰╌│▇▟╋┲╷▞┆┲╽►╔╷◲┪═╀┩╠▇╊└┛▉●╽┾╰◴▍▛◧╫╲╗◿◺╵◔╾▤┳◮▼╳╿▜┄◟╦╾┨┹┏◴┭▔▚▄╏╲◡╘┹◥╛◐◝◊┽┹◦○○┓▇┻┞╂╟◩▗◂┩◾┝◯▣◄┤◕◔◰◛┍◇▍▃◯╦╀◂▇◻╴▰╾┣┷◼┯╌┷◖◑╰▊╳┠▁╅◼▉▤┤╖╚┵▕┪╈◸◿▣╤▟▛┪◦◯╚◺┆▚◮┗╡◷╿╊╉▓┢▮┊╭◄◡▋┱╙▅║◜░┗╎╨○╚▀╔▣┳┲│☀┿┴▔╡╡┴◉◗╎╾◄┸╨═╄┃┨┹╼◒╥▧┵◽▲►╘◎▕┼◛◲◕▆╝╯▛╃◮◛▁◩▀▢┑▷│◯┶▞◤┚┇┶╕┥┱╳▲◫▜►╼▋┯┭▁◤┗◶▯╹┌▸◲▾◹╶╘◫┸▝▹╏▁▘╻◳│▹┃◅▇◂╲┄◥╜╳"
  _894a4bbf[175] = "╕◲◕◡┘◅◠┨┭◀┽▜◞▓◡◒◇◛▏◨╪┈┪◓╺┄◣▌┝┏╠►◫╊┱▿▧╣╯╁▬☀└╛▙╍┈┆╽╩◁▇╮▐▿◲◎◧▥┴◜▉◈┪┡◵▾┚╛┠┊└▁╃◭╷▜◕▹╷╎◫▨╹◈◥╧◃◍┪◙▚╔╘◵◭▐━▝▯◡╴▟┧┛◇┃┱┒▆◰┫┤►◽┓┌▽╎▫▸╍┺◢●◐╔┵╅┌┲╌▼◮▥┥┒▷▸╥■╄┽▢╆╀╅┑┣◕╒▽┼◀╝▐◫◔╯╅┑┥◧╺◝┉◺◘◅┱┑◫╪◙╻○╠╮◨┲▫╽╗┵┢◴╃▉▉╓◎╴▧╋┒►▗╵┓◘◶╭▛◒╢╋╚┄┊▋▓◡◪┯▥▥╶▵▤╳◑╓◱▓▇◥┼┗╦╤◷█▣╣╥☀◗┾◛╾◗┕◖╮╆╧◹◩▩┍┡►◓▇╶┎▦◞╅▭▄◛▗◒◻╯┰◌╾◻╵┄┏◐╩┙╜△□╸╽☀▸◯╎╾◊▊├┽━╕◶┯╞▝┉▛▣▙▃╖╁╭╖╲╩┥╎▟◕◑╄╗◨┿◜╫▻◊┿◤◾┪╹▼╀◰▙╘┾▻╄▖◽└◱◇▝┮┵◱◆┚╃┺┮┡▿╷◡║┸◵"
  _894a4bbf[176] = "◈╊▆▬◕●┩┅◄◀◿◅┽◤╟◙◹┙◒╷╻║┳┘◩┉┩╂┗◚┩┊╩┗◒▂┶◣╞━▝◵╬◰▒╚╙╞╹◵╻╂╮▊╓◂╰▤╃┚●◧┢┉┡▇▪┍╀▂┈◵◜╟╽┽╎┵┍╝◬▰╃◜╩▜╥╛┠┆▟┾┮┒◡◥◒┸◫┼┡╓▹◵━┞│┍◧┠╖▼▷◙╔◬■▍◩┧┷╰◬┮┕┅▽┱○◗☀┦▉◅┺╛◠▭◫◊◾┞║╲┭╵◀▦▙▾▦┺┠┤◲┑▔╢▎◃┰╗◩◠▏▅┽┸╅┿┣╶┴╴┈◷┽▽◮╌┎◔┑┢┕▆◓▋╥▐╬┣◯╛┌◤┯┬┱╖╗╝◭╝╫◚▞┼◰┵◫╍╃┦◑╩╊◜▻╆▥╉◘╽┥◭▶╸◢╵◝┨▢▅╛▗╦◪▲◫┯◓◍┋┮◻◉━◅╤┓╡╷┋○◦◷┶╩┑╦┠▩┇▝╪◾▓▹┭░○▐┄╝▚▇◒┚◳▷┯┵▊◱┠◾┬◒◢┓▿┦╜┪▓┦╥▎◲┌◆◂╀▀◶◯╥▙┪╛▃◻◞╺▘▇☀┲┿┩╆▃▷◭▃┑╂┳▭◲━╝┰◯▋╔╍▒▮░○◦◮╟▆┡■┊◥▆┾▲╗"
  _894a4bbf[177] = "╓◛█╂┌◅┮┿◗╟╧▭╞▲▿◑┫╫╢┦╈╋◬▂▌╤◎◼┓┄╞◩◄◥╙◞┿◬○┹▉╤◬╢╬┐┗╀▿░┪┴╧╚┯▏┲◎╿╚╅▚┪╳◟◯╔▛▍╷┻┸▲◧▂◳◌▽┵┕┦▇┵┰▒┭▸▇▿◂◜╣├◩█┲▾┺╍┭╾┙◳╔◘╌┒╸╂╁◯╠┇◉╵╣▍☀▜┉▶║╙◌▢╧◦▙╘◛◗┹◻◮┘◓┣▄╜╪└◍┅┥╗┭▱▜╸▏╈▍▜┽▪▪▱┱╚╝▊╦▮╯┤╰█◄◘▋░┡☀╂┇╹◌◅▝▾▶▽◮◃╠┶╉◚▇▞▾┺╕▖┤◵▢▋┣▒┼┹▔◶▖┞▭▷▫▀◧┞◤╟╬▐◢┟▏╲┨◚┅◖╭◧┋╻┧▥╢╆△╟◷┆╚╅▘┷╥┍◕◿◥◱╄◇╚◈◅▶╟╉△╦┸╕┵○╀◉╨◮╃▦┺◒◣┲┑╌╯◀╎┳┖▦╁╪▴╩┲┑╇▁╍╕┪╞┦╄◹╢▄◅◍◬┩▯◂┕◕◪━▒┴╺◠◒▸╢▘◩◓╰◢▏╕║◅╛◱╘◙◃▉◉╾▸☀╁◜▼▊┡◚◲╷◍▫│○◜╮▤◔┮◝┾╯◎▸◸"
  _894a4bbf[178] = "▞┤◪┖◍▫◺┐▾◕▩╙▓△▀▰▵◇◦☀◬▫╱╇┇◷╄▱╟▹╘┾◚┨▥◔◽╆╝┆┷▔◼►│╻╧◠┾╷┉┼▤┯┟╴◴┌┖┼┣╯◺╖◨△▥◶◬╶▻◯╹╩◈◃┾◌◕▹◢╇◳◄┖◴┪◰┱┝╿▓◣◶◃┩◠┷◬▘☀╄╵╻◝◞◚└◡▀╩┷▸▮▞◕▌◩►▌▐◱╧▕┄┽╶╳╲▂▶╽╀▾┮╚◊▵☀╉◦┄┾┇┸◼◡┋◻┸┎▪╍━◽╋►╺◩╨◮▱▃┉▶┘┪◂▁▣┴┐╭▀◢┃┛┚◗◭▛┚▜◬◺▥┌▿╋◶◀┡▕╉◜┪◖■◨▚◽▤◧╌◈◭▲╣┧╜◹◲◸◉╶╘░▤◔◓◲╷═☀╚▥╃┭▘▬▟◽╌║╀╏┭░┚▮┇┛◻▼▹╣◞┟▗▴┧╸│▮◀▧◎◊▿◇┬◳▧◜◦┵│▰╏┆▒◧◚▙◒┾◲╵◿╘┉╌╕╷◺◲┢▻╺◗▂╗▙▞▖╆◒◩█╙▵▲◢░╲╇◎╷┗╡◷▿◠▃╢▼▋◂▵┭╁╺╖╲▤▍▌◛╣▉◒◂■║╙◶┈▷┼╓┮┒◨▅┷▭╱▏╅▃◥═╁╱"
  _894a4bbf[179] = "◎┞╊╪▃▋╛▮┄┉┧▸▉◿╷╭┏┩▆◈◭┨┌▣┄╸◈◳◭┽▽◣╩◞║┡┪◷╣▥▚╥▶▪◑╣▶▉┲╥╎▴▜┑╉▴╱┢◻┸┊◘▨▱▢╙┞▋╕▱◂◓╾╩┊┓◙╧━┮◱┵┲╖╛▤▶□▆┰╬╠▗▏┏┓◿▰┈▣┟╟┛╢┡▨╂╪▝┇╧▀╥◴◷╌┎┞▚◞┡┒◺┥◀◩▂▆▻╿┨▋▭╄┐□◉◄┱┑◪▊█◖▫╫▨┟◖┿◱║▰╿╠◐┥┊▧╛▵◽▊▷╢╪◼╙╿◥╩△╪╸┬┴╌◰╱◒╷▫▱┢▽╕▮▏╳▕┬◗╜╺▟╝┫╚◂╀◂┚╴║└╜╄◖▍▿┱◣┗┰╶◮▇◐▹┝▶▗┹▽┪▽┕◄╞▂╮▄◛╗┼┍╃▮┸┍│╍╇┃▆┉╌┆╤▋▶┓━╎◴┋╜◣▊▇╢╼┪╈□║◣┤╈▦╾┲┼┓▧╂◸□┖▆░▃┫╁╜▷┣║◟◐┮┠◠╊┍┃┨▆┯┞◗┮◅▗╮┿◙┼▙▴┰▴▥┶◛╋╜┳╉◤▭┼◟▯┦◃◅┓◢▧◿▘┹╎►┺╩┲╏◭╻┦┅╆╱╫◎▼□▧▶◊▾◁"
  _894a4bbf[180] = "┙┊┵╀┄◙╊┓╴▏▟┱╱▅┱╲◖◧┵▤╋◬╚┣╏□┽◨▇╼▌╶┸┉┒▋┰╯▫▌┣╁╏◷◾╪◍▭▢┞◧■┖╃╀╀◸┼▾◮╜╈▬╒◓╹╽◀┧╹╂╳◌◍◝┎◷◔▆◑╭▃▙◮┇┉◃┇╄◂▷◤╁╖▉└╳■◵┮▱▄┡▴▬◘◹◠▲┛◵▬◉┉▜☀◜╤◰╈┥╻█◤◌┍┌┗◩┎▃╕◐▘┕◤▣▝╫╤▲▾▰▰▥◕▱╲┞╖▚◿╢╜╆┸┠▲◱◈┐◷◕▇▻▉▊◁╗╺▆►├╱┊━╇◸┶◯◣╢┄┨▭╵╌┉◅◸┄◉┄►┛┲▛╱◠▐╆╩◫▝▁▴╰◫◽┈◬═┃╜╨▂▫╦◚┚┣├◸░◇╬┋╢╓▰◹▋┷◜╷▾╽╫◌┬╔▤╲◴┌▀╰╋┧◕◭┫▮◥┦▿▌◗╈┚┣┊╗◈┳╻▅╩▆▇◮▶┆┲╹◟◱└╠▱◌┯┙╪┖╆┧◝┡▟┩◊▹▅▚╿◲◧┿◡┓┿◀┨┺╟◘▂┙┥╪╅▇╴└▧▦▭▙●▋◱▹░┧├┑▨◱╣╢┷═┹◑◨▁◩◡╡┛◙▧╂□╚▅◍╱▧┷╛░┑"
  _894a4bbf[181] = "▫╢◑▀◡┆┄▽◶▚╟╢◙┱╤◰◉▦┵◒◐╶▁△╼┒╭△◆┠┴■━╇┸┬┙┹▬╦▏╘┓▕┥◈◄╙▘╷┮▫┷◪│┒▽◿└┬┵┝◇┢╲▏○◣┸┄▊╗◁▎┆┦┯◣▷◰╰┴░◟▽╅┇╫▎┒◑▹┹▷┎╊░╷┳║╤╸◕┻▟▮┈◫◌╛◁╙╆╈╜◚╓▀▁▟╓■◅├◧▨☀◚╓╳┫╫┐┖◊◣╕◁╄▹╳◿┴┪◪◆◹▤╿╞╽▭◣◂◔◍╍╇▚◤╄◱┝┾◄┶▉╇▼╝╞◈┼╿◰▭▿▤╍◅▔╝▊╃┌╸┠▵╓▊▪╞╒╺╁┈▶◴◭▉╷◳┎◙┄┆╣╼▋▊▀▋◛╁╽◆╷▰▸◳◟┎╓▣╡▕╍◖◜◚┐┨▉┕╙╚╞╧┉╔╉┹▰▉▊▖▏▾◖◢┴╛▟┷◇╔╜┏◁▇◂╡┱▆▶╔▨▞◦╶┭◉▵┥▀╗◺▁◦▼▏╰╪▝┹╘╃╶▱╏◒┢╋╶┕◇╞╍◖╷█┆▋◱╽◚━▃◮╹▱╄┈◠┧╙▇╾▃▄┑╕┅┃▖╞◨■▿┓┬╡╭┷▻■◩╸╾┏╱□╊┫▸┐┛┢▐░╯┊┗◒"
  _894a4bbf[182] = "│╔◽◵╞┓╂┣╧◜╹║▫┋┮▮▊◉╭▰╏║┣┡◭◖╙╇┭▚◢┷╋╀╿┕◷◶◅╖◾◨◐╬┍┩◰▅╄▾▏●◘╱◥┠└◴░┐┯┤▋╀◚╾┍┄│▢┌┋◿╥◥▨╧╋▗┚◓◟◄□◦░▒┓▤┌┑╃╆◾┢▪━┵▣◊◢▖▵◇▌▧◯╿╵◖◒◹►▢◓◇┪╏◞◥◢▗□◀╊┚▁┎┛◬▷▄┬╌╤▩░▦┗╀╢┳▒┖▀▻╿╬╚▿╸▝╥◸◐╏◯╹◇△◀╚┇◫▃╗▹┷◄■┠┭▅╪┈╵◚┓▴▮╵◡╾╉┗▄◼┑◇◫┈╳◇╧◥▪◃▀╙◬▋╭╙╉▻╔▉◍◢╕▲◧═┬┵╲╡◝└◃☀▰◣◐╧┇┒╨╺▒▢△┦┃▬┽╆┕▪◈┚▨╣▏╣┏◝▓┃◨◇◢┚◥▅▯◾◸┲┢┫▬╶◇╯◬▮┣◴◗╸┼▧▛╂╯▹╌╇┬◻◘▩▓◌╮╬▂▹╻┵▓◾┷╀┟◒╭◀╊◪●┷╳◗┬☀┆┋◔◂╔△▫┆☀╾┅┼╨▭◂┅◰▢▱▽◺┘╖╋┦◓▻┛▥▵╶◛┊▴◀┇╊╿┐▻◪◑►◬▶┻◬"
  _894a4bbf[183] = "┍┒╶◚▄▀┸◌▢◝◴╙░◽╚▜▔┱╫◻◨╊◧┑┘┰▽▵╫╨◆╟▥╮◷▰▣╁┞┦╣▤░┅━┘╜◔◗▪▫▶◂▵▋▀┏◃┐╈◛▮┻┵┑◧┲▼◜░►◣┿╻▽◊╍▖▟╖▸┺▪◾░▲┡┖◨◖▪╗╸◢├▌╕┹◁╾╱◤▏◪▣◣▴▦◂◷╣╝╤║┷┶┮●╄▮┃┮◩◖▘▪╙╘◇◣┙▉◄┚╁▘┺┄┕╧◴▅╶╹◊▤◶┄◕▓┪▧╃┨▚╨▆▤◯▲▴┈◊▮╃▖▱◕┊╱╸▃▪◎◈◹◊╀▯┿┡┬╟┫┃▃▭┄◛║┯◪▭▣╆◄╏╾▚▫╸┶█╫▽░┞╵▂┪┝▪┊◺◴╮╶╰╟◝◮╫┽▻▂╢╀┓┗◬◦▞╞┝◓▖▋┃◍◺░┣╲╟◱▘◙┐◖◳┋▩▸▋▢◧◫◭▖◶▵┰◁◑▉╜▆▿┴╺┾◉◬◔▯┌◓▊┛▜▇┓◀╉╉◪◲┫▚□▉◧┭◳◝═╔◇◇◟╴┉│●◃┞╳▍◽▅◐┡╻╄◪■│╧┠┨┤◮█┼▹▚┧┺◻▃┒◇◒╅╭◸╆▩▢▹╗┶◙◥◳┚╳┞◐▢┞◣░╁"
  _894a4bbf[184] = "◿╢┓◍◕┍╰╅◛╫┰▬╯║╔┭╜┿╹▊┞╎▄┇▫╛▏◒▉▇▐▦┝╠┽▚╞╳┣◑╵┡║┶╆╏◀◈◱╃◕╆▩┸▻▜▊◀▄▆◼◯◀╪◛╿╟◬╡╖╟├┹╺◊◫◟▷┈╪┗┒▌╉◵▌◃╻╉◰┓◓┗┘◎◘┱▊┘▦◂▝╚►╈┠╙┯◹▇◜▮◵┫▣╽┑▶◐┄▷◨◪◼▩╵▁┙╱▓◞◣┣◽┠▕◲▂┯┴◵▖╵╙◷◃╜▴╩┦◣╊◺◛▲▗┡◶◲╙▍┋◱┧▇┍┬╝┮▍►◑▕┲╺▉░╋╕▱╵╆┮┧▨┅╰▒▜╧◣┨╠▩╠╰▎═◀☀▍◄▍╻░▍▧┦▣╝▍┺╮▦▕┉┵◩☀▊╃┎◟┣▓╌△╁┵►◇╠▃╨▪◛▩□╻◔╽◀▁┘◇┙┕╹▉◣▒┿┋┒▩╮╳◈┙▉╣▋◧┃◀╏┤◱▽╀▤╤╋╷▟▾┩┼╊◠◡▐◓┨║▛┋┄┍▓╞┿┭▍┣┞◐▫▰┹┚┣╿░◡◴╜▛◢■◭╬◉┕▪▁┦▾┼┊▂■╅╮◱╏┊╜┈╒◈░╜╶◭├◚◉╟╂▝╷╵┦◧█▲▩┇╙╰┄┙▷"
  _894a4bbf[185] = "▗▱▷◾┛◗╙▆╡╊◲┇▘▁◺▬○◃◃┍╰╇╤▓┚▊◬◂▮▔╶△└▻▧╦┝╴╹┦┯▲▂┵┊○◚┤◤┐▾◌╎━═◉└┉╹╤◛▋╲╃┧◦■┽►▿◯╉┝▾╄◚┙▁◕┒┍◦╙◝┑┭▁■╴┣╁╨┺╣◘▽▣◊║▐╛◻┚▣◦◅◐╺◝╝▅◖┋▊▭◻▭╺◙◽▜┤◐◘┫░◥▚◛┨│╡╟═◘├┹▬◕╪◯╱▣◜┳◩┃▽┾┘◗║▯╣▛█┑╴▘▏╵■╎▚╪◩▴╬┗◾▖▌╷╹▍╉┃◚┝╜╳◍▸╋┆◷▛┗○◐▸╄┏└╴╜◿┴╬╧╊┻◓┞▰▰▴▋┛◶┳┄◃▤╲┗►┚┥▰◕◐╯◠◞▧┧◤┮▄┏╎◷╩◭╯╏┻▟▯┧◿◃►▻╟╳◘◴◈╈┌◮╣◑░┵╮▧╱◡◄┷╔▀┄◕►◀╁╹╙▾┌┽╝▱╝▁╚┗╔╻┆╫├◲▝╟┏╼◛◟╉◠▹▧╪▒╯▾▼▅┹┡▕╜╘╂╬┈▰╱▙◀◬▪╞━╴☀▩▌┚╌▹╧┺◁┊◬▩╇▸╮╯┦┭▴▐╛╮╤▅┽◯┼▟┠╞◌┞◖╯"
  _894a4bbf[186] = "┱╳◂╶┝▁┒╞▅┋└┲▒╈┊╣▷╈┋┍╓▗┗┐┼┅┶▭╱◭┘▬┠╌◄╎╣┘╈┭▍▬╽▝┐●╅╃┕┅◃◼┮◺╾○▒◥▂┋◿╥◶▾◍◮┴▍┻▨╰▼◼╀┖╜╊◦┑◇▞◘◞┆△╻▱┴◕▅┦╞┈◨▥◎└┌▧┹▅┣◫╤╺▷▎▩╄■▊▉▫▝▓▄╴╭▨◅╥◅╧┟└┴■◇●■◳╟╼┘▪◪┕◲╔┚◒╄◿◦╤▕◈┼┣╪◪▓╶▬┤▾▻▮┠╩◨▵╫┳▲┑╽▲◄┇┑┒▣╯┚╊│◚◄╷╤┋▷◗╪╷┯▏▟╿┧▩┏▥▒◗┧┫┧◑┐▣┕┫◔☀◱▕┲▎▍┤┐┵┴◼▤▩◈◌◆╈▔◙┛╈☀░▻▴◧┒▇▀▤▹┽╞▂┭┤▊◨╷▵╆╼╈▇◮◃╤┱┵╊╁◸▮╝◂╫◫◹╣┻▝◱▢┫├╷◈◇╰◧└◥┰◤┥◡╶◇▹┋╋▧░▄◤╄▾┡╸◤┊▥▶◃╋◍▦╝▭◙╋┥▜╏╛╘◧▌┭╬╊◷◒◐◒■●▒┎▜╄◃╋◔▞▦▅▱╞├▜◹┐┩▟╤◮◸├◈◗┘┦┩▛◃▷▧◡"
  _894a4bbf[187] = "┎▎▜╳┇┈╳◒◷▹┍╷◧╇▍▘┳┮╳◔▇▹╀┟◗╛╴╙╖┼●▍▂◛┋┚┃◇╿△╰╁▎╳▣╙╼╬◵◕┩▦◟◁◬┻◜┙◵▵▬▗●┇▢▢◛╖┟▄▔▥▇◧▿▤╍┉◆╶┧◑◭△╷┬◎◈╱◃╖◑▢╕┨◭◹◔◡▴┓╁┗▹◇◦┝▋╮▉┐╶╍┲┴◀╏╇╡▛◔┋▐◡◫◾◸▹▫◷┖╢┾◤┙╵┇◃╋╵▻▇◴◡┃┒╃◔╀┉┋▁◿┐◑╳┤┤◦┘◃◮┈▱╝╹└▓◔┴◠▁╟▄▭▬▬┈▾◊▆┆◐┤┈◼╙◣◄◚▭▟┄┏◑┄◻◃▟┤╠╍◤◫◱▍╞◫╨◶◚┹◩▚◠◛◟◑╳◌▒┎╇◦┙◯╥▉◤◯╽╟┊◞╞▟◡▚┾┊┝▲┿┃▍╚┯◻◗┳╩┽▄┗┠▸╸◝◍▥┚╞╄▁┾┠◣◢┖▧╎┢◆┙▜◰┣┰◩╝╇╦╸◑┐╏▚◈┐┎╽▀○▘═┮┳┿◩◰◛┠╴▪┄▦╃░☀◥▭◊▞╾◟▻◜▊▆▫┏╺▽◩╣┪╾┎◔┙╪╅▗◞█▣◃╇▜▧┼◤▁┡◥▍╹◳╖╳◂┋◱╃"
  _894a4bbf[188] = "▭◞┗◀╤╕╀╾▽►◽◆◘◽┤◩┣▧╧╱╝◊┫┭▰╋╢┩└╔╯◷☀╪╿╜╉╣┉◨◙┱┖►╈◤◵╧◇◪◚▚╭┇▙□┉►╥┆◢╂▘┽▓◬╘┮╀┈■▭┃░┠╁◫◗╄▀▀╌░╣╬╉▶│╫▙╷┋▖▱╝▛○▹▅◘╿▗◸┖│┌┎┝┾┪◎▂╮╩◾◕╋┕▩◙▲┯┻╛┉▊▉▰╉╶◙█┘╤▽◫┖▍▪▖═┮┋◮►△┃┃┯╽┟╢┓╮■┗▫┊◮┫╕◙◢╎┐╘┌╎▿╲◲◂╘◤▜┯▆┘◌▅◈▧▘┪▌┋◾╟■╦▻◬◫◸►║◺▴┘◾▤│◎╰╢▗┷◟▇╃╹▇▷▵▮┭╀◢┿╍◃◛▤┉▊╴◓┼┕▝╻╚▫◀┌┧◓┑▄╦▜┝╶▯◇◀╅▍┦▓▯┋┤▼◧▿◽◮┃◶◚┇△◿■┦┕▭╝╁━▦│┡║▶╃▔▛◌▂╥◇┦╩◻┓◾╄╓◥╷╁┩├▰▱◇▂╤◈┵▄◬╶◂┨┚╙╁╋▤┊▎╲╈╲┋◭┦▏╣╟╟╜╧▮┡╤┕╌◖╍╢◊╲◼◙┉◴▞┇┐☀◍╱┣◎▊┼◶╍◝◡"
  _894a4bbf[189] = "◦▀╀◸┹░╋◤┝◡■┩▓▦╻╚◂┪╛╼┍◄▊┰▐╸┛┉┴┣┬═╋◬╜▩▨▇┮◒▓╣┶╻┞┗▋◿╻▚◈●╷▥╔┇◹┋╫╙◰■◜▲┺►┡╒▲◵◔╰▜╮▃╤▋╼┘◝╣├┺│╡◯◸┧◟╠╤╤▖▟◳┰┉╻▯╝║▉╸╙◌◥╍△◺▀╅╳◍▓◣╰╣◮◜◸◇┶▖╍╘╌┶◿◓◣╢▖▓╡◇┲╇┗╡╻┼╙┭╰┟╠╁◁▨○╃□▍║●┤▟┻╏╥╞╦▽║╅▜┢▭╛╉◙▖▽▐◇▏╠◤▷┽◑┼╊◰╌◤▕◩◫╄▍╧╭╓▗╕▦╆╖╁◞●┦┰◾▚╅╽┫╩╪┫╊◀◶┠┸┞◺◤┱┻┢◵▊╵◔◍╩◻┹╦┕╫◜▴╴╙◶┽╚┵┿☀┌◮◀▮◣┩◓▭┄◔╯┽◻◦▪◒◼◹━◦╨╎◉◓▚┐◼□╻◫◑▍╅☀◐◄╃╠┩╏┲┲┊◳▏▿▣▹◨┞╳╝◡■╺▿▂▐△╅╟◜╬◂╝▴◲▦◥▻◗│╀║╇▉┛┒┅┒◌►█┭▍━▀◑┯┐╉◤▐▍╆◩╚┰┄◷╜┮╧▦▶◍◓╨►▙"
  _894a4bbf[190] = "◫◦╦╾┈▪◜△▭╎┩╀╂━╀▁└◢▷┤▆◙╏╸┿■┡☀◝╗◅┷◽┰╈▏╬▉▴┒◭▓▌╩▷▙┋◎►▦▟┬◍░◃╬┩▕┰▆▫◇╘▒┥□┵┋▰▁╬┦┍◼╟┶◄◕╯┨╛╯┟╀┯◳◅▃┅┴▐╉└└╂┌◨▷◯╹◼◄◂╬□┺│┵▊◆┺┳▝╓▽▶┥├▻╇□◙┈◲▋┮╌▿╍█┞◑┇╤◩░┟◼▻╇▤╴┘┘╡┚◱╥▛◻◰▂█╦▾◍▜┯◃▐╾▉▚▅▇▗▼╫┮╮▊▋┡▧┉◑╇◶▿◒▮╲◲◜▟▱◤▯◒┦╘┙┑╺▖╕☀┧╿┑▅▼╫◞┐╌┖◢◈▅◖◃◰┠▚◭◪▍╯◷━╽┪┉╅╘▛△┭╀╫◎▐◫╷┆┇▇╿╴┩┄▹═▾■◊╸◇▽┃◭┅△╩▭▊◙◊╝╽◺▞╢┐┛◞▙▰▦╔┩◒╢╖╬╈◻╌◡┢┙▛┙┹◯╋┱┉◳◎▜┎╪◪▪◾◙┱▨△▞╀◽◄┃▭└◣▛▛▤◎▲▤┾╝╨┊╬╼╰▗╟┬▓◢◗▲▍▛◌┧╏◬╞▯◦▯┞►◹│▢┩▉◴┗┏╵┩│▊╬"
  _894a4bbf[191] = "◢╙◕┷◐▟┳▙◚╖◰┙╞┞╰▙◽■◪┷▼◌◘►┲▎◞▞┏╋◷▊◿▍◉◾┖▻▅▹◫┐░┍╩╥┍╨▚┭▎╣□▿┓┏▂╵▻│╍╰╕┤▟═■╌▣▆◙╴◛╏╀┼┚┧╥╚║┗┉┼╜◖▩◘╌╬┺◸◒◑▷◱▂┛┆┫◫▭▧╯▓▟▲◖◷┰╀▚□╭◈▛┶┨▛╯═░■▱▾◵◓┕◬╨◔┽◛◀◉◫▐▮◥◺╗▫╶◭╇┄◥┘◮╀╦┱╼┬╢◴▒┫┄┓◥▧╀◖○◠▋◊▀╿◭┄◦▻╖◺▣▔◮┞┸◃◷▋▮┨┹╷◻╟┄◂▢╼▚┗◌╜▜╇◈╕▽◩◔┽●▿▸━◦┝╌┄◔►╯▥┧╎◁╣▛▩╣╦◉═╈▵┊┱╫▃◯╼╌◂▷▲▀━╖▴◑┍┫╧┳◷╳┪╁▉┍┟░▃╎╉╌▲┑▪▬╍▶▿┗▿◲▏◮╣◴◕╦◆▁╏╱▩╪◂╿╶◶╞▪▲╱┃▙╟┪◻◑▇◗◗┨◥▣┳╞╎▜┘▩┃╀╷╊┏┓◗╹▫┠◬┮┣╾┊◾╹◇▂╯◷╼▴┸╫◽▞▔▩╬╲◚▗▜◷╔┵▓╾◒▷┐▖◌◚"
  _894a4bbf[192] = "┚┪╟┎┡╷▜▄▐┩▝▉┢▿▒╘◯╗◰╜┰┫╍┴┠╞▒╤◡◛╆◪◚╄┛◅▦◭◗┰╪┞┋╄◌╶▭╬◬◇╽┭◨◡┮┻┎┹▵▩◮◵◹◾▾◑╫╌┐▣╹▃◔◿╵╩▖▘▎◍◽▯╈□┨╇◠╧◾▻╳▩╈◣┆╘╌▹◞▱╫┼▊▒◵╣┠┉┌╹▧▙◿▏◞▭╬┫╧┤┣┅└╦╃╛├◼╵╆▹▕◜▟┩┦▪╝╆┺┦╛╺◐◝▿╨▗┑╊╦▟◦▶┡◤▹▔■◍●◾◖┋◺┄┯┵┻▹◦▲░▉►┤◺┛╰┐▦╱╕◎◖┭┛◝●┙┧◵▟▖▊◱╂┠╲▌▄╮◐■►◦┰╝╌◎▤┦╌◚┆◂◑◗◹▰╤◡┦┣━▾╱┓◔△╙◔╃┋▔▀◗▞┺┯◣┚◪◍■▆┻▏▉━╇☀▕▲◫╰▁▕║┕┛◾▗╩┏▴┨▕┍┡▞▟╻╟◃▽┉▤◍┸┮┠◯◐▱◸▞╶▫◥┊┬╋▽▏┥◫╯╇◢◊◌◺◘◞◘◞◄╟▧╷◲╷▊╀╬▗┲╝╤▞┌┰◆▀╙┐╒╴▐┶▼◿◩◡▓┝◢┰╭▦◢┕╳◭╦◅▝░◃◲▓╸┴"
  _894a4bbf[193] = "┄┠╬◲◌├┲└▁┌┌◔▆┓╾╥┅┭╄┘◣◟◧▚┲◶╰▯◻▢╭▲━║◅▪╒▋┝┑▍┃◔╶╜▻╘┯▼◎╱◄┣╦╻◘┹▪┳◎╷╷━╊╡▋╤┰╾╱╤▷▗◃┒▴▖▉╏▬▘╺◘△▄▍╉┨▍▗╶┖╵◸┒▹╯◍╪╀▔┛▥╕┙╪┈◊▬╒▮◂◣◷╜▢┮╮│◶▛┩▊▘▦◌◇├►▷┶▞▧╭▩┨╮╝◻◽▙╙▏╜◴◈║┼▒▣╴▥┐╡▜░┇◇╊☀┓◴◎☀▝◞╙╞▶╣◂▻◽◔┓┏■▄◛▘◗┒╼╛╤▒▚╳╭◕╖▍◃◾┉◻╊◵┸╂┱╛◆◀●╺▜╒┉◲╏┡▿◰▶╲◟▁┴◱▩┰▍╮◺▤┃┇◷█╫┅╪▂◽◟┐┖╞┑◔◢╅◇▨▯▄◫┳═╌◠◸┟╖┥┢◟◛┄▐┡╿┛◘┓▋│╪╏╿◍▦┌◨┸┼╸◩╘╢◰◻◥╭◱◑◯╚╨╹├◛╃◞╨╗◢╜▄╄◎╴▩╖┯┐╤┨▫┆▯◵◘▢┉┶◮╯▛◒┿◴╲╞◡◫║◽◱▖◍╫▞┾▱○┣▪┢┘▦┛╺╎▰◷╸◖╮╌◗◛╞"
  _894a4bbf[194] = "╶┕▜▍┕▋▇╀╽▷◱┪┛╧▰▘╟▏╱╱◭▖┕▨┭┰┫┫◟╖▃◹┑╪►▹◬◫╙█▙╂╦▴╄◍◤◗┨▌▎◳└├╺╙┭╴▨▙◓╎▗┭◿▐◐╇▧◒▚┺┙◔╍┛◐┲◶◪┟◚┯▾◮╯╭►╌┉◺▞▇◓┝╟◭╞┓╩┈◭◽╒◢▋◙╗╹▉┚┅┱╥◼╗╠╝╦◟▕▅◈┆▽┘┞┧◭▬▐■◶╮━◿━╞┹◙╵╒┝◢╤◅╤╤┝▕╁◷┞╱◈┬┘◫╀◊▤┇╥╱┩└◈┘▇┚▦┋┉▨◥╠☀▯┯▱╙╾◦●▘▱■╋╡┈▍◜▞▵┏╖◂▛╊┇◆┹▙▽◈▯◉◗◒┄◠┢◖┲╣◴╉▿╣╹┶┈▌╺◲┱┺◦▯▣┷╩┎╛┉╹◭╠┉◑┲▓◾►▙┐┋┊◭▍◕┙┝◛◾╎◤┞▸╈▣╆●◩▗▦▴▥◢◪◢╚┪┚┰▱◮╽◭◦┗╅▪◎◮◮▛┫▊▤╁╈┫╝◙▂▛╎◦▆┣━▜╘○┨╎╄╏┓═◺▤◮◌▻◇┹┱┐╭┛◸┢◤▰╄╤┹▶┶┗┷╩╪▹◠◐╻▒┘╗▪▜☀▜◫╃△┱◱▿╡┕"
  _894a4bbf[195] = "◘╙▿┫╌┓▄┡◩╙╬╳┟▀▉┷┮╔◍◛◺╠╷◼◩╟◊╜╯╆┘▊╸┇┻◆┌▓┣◓╶▂◺╢╣▸◐◍◜▄╈╶╚◦◫╵╬┾┄▹◑◇╱▫◳◧▽▲◭▚►╟╙▤▌▦▄◶◻▥◰├╭╴▩◓╭╻└◒◩╆◛◃◎┥┽┉▷┒╬□▦◗▹░┝╣┌◺┇◝▙┃╸┰▥╉●╸◭▻┛┖┩▲▆╒╎◌◫╙╨▅░╭◬┳▣╿▝╻◰◫┻╵▮┕◙╮◝◊╔▌╦▦▚◶▴◓◷◁┢●┣◞■┣╰┉◸▗◔┆◓◞▛╪┨▲◑◥◈╮┊╄◿╄◦╆◿┆╫╛╹◩◁┷╔◲▻╷┆▃▕╧◈▕┟╷┓┲┎▄╹▐▾◑╣╏╩◌▋┝▏▱┋◟■▢◓╬╭◼▂░╝▸┛╨╪┽▲◃╌□┊▒╰▕◡┦○◪▘◿▭╏◬◲▎◮◔╽◓◄◌╮▶◉┩╂▌◑╶┃╢▷┝┧▽◉▄╕╗◉╽┩▀╹╱▵┧╢╜╈▪┐┭━╉▨▬◹┏◩╮╦▂▝◟╀┞▌┛┕┻╃┄■◇▙┧◾╈┼▫╺┆╨◑╠◌▮◸▎◵◶╲◲╟┩╞▦╭◊◩╱╆◝╜╔╊╠"
  _894a4bbf[196] = "╺┅▰╽◙▥┟╄╵┦┥▕┼◠╧╟╸╝▖╇┛█┟▚◖○▻╧┈┱◠╮■▯╽╝◶◮◈┨▿┘◹▃▹┲▽◴┬▿┦▎┊▮╣╓◄◉┘┮╹▞┶◁▪▝╟◳◰▩╤┇▵◔△┣┞◑╪▗┬▋◩▐▕▪╮┻◠┲◰╈╽▁├▯▏├┑┾◷┖▶╋▲▥◃▧┍▥◞┱▱┳▞╯╧◮▉╎▩◢┶┨╇┏◶◿▟◠┨┰▧▀▼▦◼◠╶┓◴▱╙┓▊╿┞◾┅◨╎▓▕╷◻◛◩╆◩▢▴◓╽╖╒┐◲◗╉║├╶◍┬◝┃◕◺◦◗▹┬▥◀▕╗╈╱╈►▟╢▱▫╜▛┸╏┙◑╎◟┟┌◅┃╓◧╂◦▮╊▆┃┧╼◗◃┈▀◺◽╈╦┅╦┪┫╵╝┿▭┭┷╈▧●▼▉╉☀╙◙▔╇┧▢◯┝◃╕▣▥╇┐┥╢▃▋┯◨╁◚▟┏╇┇◚◬╆┃▤╨◿◲╦○╎╴╔╩┞┠╛▟▨┞╙◹▊┝╌▞╎╎◨╖┩┹╆┍╗◣◈■▿╜┶◯╋◧╁╨╤◭╲◁█▻┻┢┿╭┩╠◕╧╣▏▸▢◰◙▙►╇◼◑╶┼▔╔╆┱╀◩◨▤╀┳◊╠◴▖"
  _894a4bbf[197] = "◷◂◢▸■┌▄╒◘▘▗╪╊┶╟◳┊▶◀▝▰╜▓┋▸━╆╸┠◝━┡▔┳▖▀◯█▮◾┘◡┇◮▷├┼╀┅┚▼╆┣◍□║┿╂◢┼◈█◭┙◞◒◰┖▱┥▐┑┣┣╸►◵╅◿╹┝◰╓╫▎◁╆▾┕╶▙┟◡├◀◨┊◉╵▙╷╴◕▐╧╋┤╰╠▛┞▗◉╷◄╓◚┍▶▒▚╟▴▢▌◳┼◊┢◍┳▤◉╎┾◱╰╽╺◊◝┏┒╾▶◻◚╢╰┒┯▵╪┮╫◸┢┙╣■◔┉▥▇▽◣◠◇└◰○┷┯┎╇╰▯▞┯◓╢╻▥◠╾◸╴┧◩●▀▝◅┅╉├╣╷▶┫┧╸▸┘◟◓▓┳│◯░╠▣◂▔╵▝╱┈╁▓╶▚◳●╌┹╧╯◛╞╁◼▶▓▃◄▫▹┋◘┹╤┆╲◣╀△◪╜╥┑╺▊◣◿╨┶╍▥▞▽┟┈═╴┷▪▛◣┾╎■◒▐◐╲◂┠◳╫▋┋┰┯═┟░▍▅┉▁╪┡▻◮╻┲╙╏━╋┤┟◪┵▁╏╩◎◹╜╢◠┥◽╆┤▊▁┠┃╚┮▍▂◘╷◝│█◸◽╂┿◭╰◺╸━┛┖▵╅┳◣┸█▃╘◳╉◱▍"
  _894a4bbf[198] = "╤▻▼▂┹◭◡◎▜╁┍◸◲┠┺╸◯╅╩╊▂┾┄▩▜◡◂╡▃▅┮▦◿◥╪┻◢◱┣◍╬╛◓▚╟╮┶◽◶◤├▛◳╺◫◝┣▜▀▏┯◶◈╯▯╟▘▻◤╚╔▁╪◤◔◳▚▤◝▐╹▼━┌┳┕▰┋┏╭╧┆└╍◛◣┪┯◍┠╯╿▿┘◺╎▁◦┯┾◂┆╈┬◂▜▷▻┋┰▉╯►◐◘┭┵▒◦╹┥▭╔┇╍◉┬◦┹╧┴┑╽▒◡┳┚▛┫▏◐┆┭◀▓▊╓╬▢◕◚▭◇▮◚╀┎┿◞┙▜┥┏┊◿┛├╞▵╻╙┱╏◜◯◎╆◍▜┌█╅◘◷┊▌◾▰▤◼◶╭◩╽┎▬╽╘╹┑╗╽▢▭◇╘╇┩▪◅▶▶◵▷┌◽◄╿▂╹☀╳▅◁╨▁╗┴╋╄┆◔╊╪╊◌╒┈╳▥▛╌┚◰╋◼◑◦┃╜◩□╯◖┡╢╣╥├╆╶◈┝◉◌┡▣▁◧╢▀╌▥┦║╭▃◩╚◳◢╳▟◼╫┪║◮╈▏┷◳┿╭▾┐┢╤╾▘┪╔▍▞◢┆▓╅○△●█┖┋╂▜┷◅┥◡▇┊▋◱━▒▋╄◛┾◖▒▶▵╼□╲◧▙◅┏◍┧┙"
  _894a4bbf[199] = "┦┭▥╫▤┴╽┱║▝╫┩╞◺▽▌┚╢║▐◄◸▔╔╒◇◮╁◴╔╫◛◎◁╉◶◱┘◨■┍┑▥▝╴┻◔◂╚┏▛╾╶┾▥◖╒◎▒╠▚╄▋☀╟┟◝▇╍▮█◄◥┣┊▢◻◠◲┞└▪▿▍▧◢◶┤┙╠┐┽┱○┬◱┾◫◨▋◻╮◣╎┦◿╳▓◖╎╫┍╍●░◹◕█┞┮▖▜◗◗┿◯▍◮╢┢▌╝╽╙◄▔◕◈╭╊◍▻╽┨╏┑▫◶╛└▔█┘┅△◔▾╇┝╰▢○◷│╝◹◬◤┫◐╤┾┘▋┩┓╲┩═╗▟╢┉┸▧●▂◒╞▮┦▿▝┍◬◺┚◢◆╸▜◭◲▦◎╭┡┱►┊╳█╭▩◭▰┄┡┦◫╬┱╼╁┍◄◍╋▀◃◿▭┹◠┛┪◧╱◜▙▼╱◂▐┴╽◔▀◆╀▕◶◔◈◄╳┖▥▨╗▖╯┅┤◾░┑┇┎┯┉◷╣▩◭┾╃╶┓◞◳╘╜╅◠▭◛◔◓◙▩◩▍┠◎◮╆╸┻◨◒│┚╡▵▭┺◨┼┰╯▤◲╇╽┉◎◧┕◁▸▻▪┶▊◱◚┽╱╻◘╭▎▴◍╜┩◳└┒▵╂◗┥╓▓═╻┖╈◪▃┆┟"
  _894a4bbf[200] = "▪╲╍◣▅┵▁◾▽▕╍◼◪┻┉╱╝┆▲╗▙┻◷▤╤╈╎◿▕┞◡▀╌◓╩┧╘┬▕◇▐▃┽╛◱╮┞╷┳█◙◞╛◳◼╠▷┛△▟▷╟◄┵┒╒◥◴▖◂╹└◴┎┷◒╺┲┚╥╆◤╻╀▪▩┬◜▾▍╹◿╖╰╡┥┦┄▁▯╍┝╸┝┹▋▊▌◙┉▃◿◰●▯┱▊▭▟╔╋◬┾┺╌╒╉◠◶◛┦◠╶▻╜◭╙▢┈◱┦◃▰▸╏┫◉▟╗▓◱┧┛┳╓╶◵▙▧┗◆◕◘▬◻╤▝┞▊◒╜╻▥╷╯╉▎╓▘┠▮╵▼╣◵◳▧◍┶╇┆◊◲╉┹┉╌◖◒┗╊◻▥●◲┘◹◃◾□◛▸◅┌◫┟◞◅▂▄▪┍▙▧┇╅▲╏╘▨┠╽▬▃◞┸◤╽▴▕┃╶┌┓▍┬┣┶╙╉╷▻╷┽▕┸┌◔╍┰◾◻◖▉◵◠┇◅╏◝▨◜◝▤◩◗◉┕▴◻╻┨◠◝┌■▪╟◽▫◿┼◷▇◛◆◤┖◟▾◉╚▣▝┌╒┏◐◑▬═╗◠◊╹◮▖◁▫┢▄┇▔◆╴┪▗┷▗╡▕◦└▘▍◾┊╓▝┠◖╣┰╓◗◃▐┦◀╽▎┈┱╬"
  _894a4bbf[201] = "╗◢╀►▸┑╪▏▕▜╽┺┼▣◷╨▩└┏☀◝◚▴┹╁◬◰╗▢┷◈╪◭▏█▋╊┑◗◐▻▬█▭▞╾◰╜┟▪┦┇╧╳┪□┙╺▴╖▸▇┿┩◌▷┥╩┮◴┥╀╨◙▌╰╠▢▊□┧▌╞╹╎┩◛☀◌╽┗┛▃▰▒╋┸◰◮▒◅◚╻◰╟◓╜╽╣▋╅╧╿△╓┥▛┚╪╞▋╋◖╶▴▼◘▱▰┢┫▥╮┸◁┵◛┊╘┊▵┯▽╔▁◼▾◂◝╄┓╭┅▞◀▷┫▒┃┹▱◆◠┥▚▆◿┨◀◔╰┲┈┯░▕▹╛┳○┭◱╸╛┒╇╷╹▖▿▦▢┥╂◶┘▘┵▖┴╓╬╺☀◞◡▎▩◛┺◹◹┥┥╚▴╧┷╓╪◿┋╙◔┉╿┘┸┨╁╡◼▪╞▍╏◳◁═▻◣╉▂┹□┈▼┹╯◒┣└◕╥╒◟╎╌┮┰▉╃╿▛▂◈║▐◯┥◾▝┠┶╇▝╡◣╍☀◂╰▸▚┪╣╺◘╆▪▤┻╌▙◣╟╌┃╈▷┅┡◢▊▁◄◨┭◻◖▯╙◟◬┧┥┺╨▫▨█╄□◇╃◈▖▤▧┭┒┨┕▷▦┡◎┣┱╿╬▅╟┏┾◳◷├▨◍◥▨╽┨"
  _894a4bbf[202] = "◼▓╅━◖┈┍◆▓│◬╱◻◮▘┲┛☀◳▞┽▧╮▴┖▙┶◒╖◹┤▋╃▨╧▭◫▽└╃▣╓╓▽◅◝◢▛╃▞█┐└◞◵┞│◷▣┶▴▫╜╈╨◞◩┢◬╫┱╒▩◛◞▩╱└┣╏╪┥┐◁╪◕╫▎▯╒├▿◟┇┫◄▵╹◸◙◶┊┛━┟◹╮▼▇◆╶▆▴┪▣┮▔╭╠◟┟▧╋▩╮┓╍◪╦◄┱╵△▞━◐┑┯┈╧┻└■┒▫◎○◓┲╊◌┲▼◉◨┓╻┈▻┩╎▥╄◆╇╍▛▯◔━╮▣╔◁◲┉►▛◽◪╶▴▭┇╃┦┳┣╪╳◑▮▚╀╫╀◕╵▌▆▱╯▔┹╙◖┉▼▓◩╮◦┚┛▩┣◶◖▍▿◤┒◇╫╝┫┅▅╀╴◗╫┢▌◛▾┎┓┙┶☀▛▶┭┥◑╊┨╈▗━╚┑▧┧▯◨◊▪▙╌●╮╄╚◦╙◞┦▨▏░╛╤┗╲▱╩┮╦▬╜□└┝┇◡▗┒◹◩◽╕▏◣◾╥╮◆╝◆┬◓╂┦╁◡▇│▇△╂▮◴┼◞▭┦╔▂◤┋◃◆┡╖┣┨▒╗┼┑▞◄▪◤┎◧◃╈◥▱▁┣┢◷▛┗╏▧╭▀▕◛"
  _894a4bbf[203] = "▵╀╪▜┃┰▗◒▼┺◽◳╔═╾▝┡╩╶┧╛├╦◹◖◞▧┞╝┙┐┗◭╺┐┈◾△╝▿■═▘╃◥┩▻╒┝╘│△●▖┢┾◦┏╿■┾╇╩▹▌▗╾╦◒╴┍┅┞╎▱▖◐◺◎╰◭╇╭▹═◕╿╙┻◧┲┯╙▅┽◯▌▚╝◆◖╹╽╔▔▲▞╔▟┙◂◦◨┋┶◎┱▖◥▛│┿┷┾╞╊╣▻┠▻╇╇╊╉▙╋◢╽◜┇╡▼┊╸▄◝┺┒╳◞▪┢┪◺◫┸▼┥◕┚╷▻◾┌╅◎┫┒▹△▕┤◌█▣┳╧┼╘△╛╈▞▣▞╓╥┓╄◼╖◘└╰◞╡▚┉╶┨▋┹◙┍▅╼┯△◆┢┢┫┭╰┣╻█┅▊▎╱▨▱╛╃◄┖╂┵╙▬┎▂┅╴◼╈◓▹╅┬◑◻┽╱◗◨►◦╡◈◐╾◁┦┣◯◡☀◖┏▔╝┒╠╚┮▓┌◞╵▦□░▪┗▁┍┸┐┈▜▄█┒═◉◩┳□╌▟╥◅╰┣┡▢◧┓┖╈▆╻┶┊▼◒┗◃┉┱╜◄┻║┫╊◨◬▾▬◉┅▎┗▲┗┺║◱▙◰◛╳◮░┈╶■┕▫╻┕◃┳╌╃╄▎◖╸╲╴"
  _894a4bbf[204] = "╅▘△◒╡△▗▵◠◕┙╽◽┭├▥▸┓▗▨▬╾◎▃┊▘▌╱╧╂╛╄╊┭◇┝▓╄◗╋╕◕╿◐▒╎╌▵▖╱▖█╨□╬╄║◣╰▍╢▴◤◲┛◬◶▰▉╜┕╌▿◴╄▝◷┵╻◰◮▽▞╓═◜▔▋◥◑┒┎╠╦◹◆┪◦┄┝◇│◚╝▒◣┰╙◰╇▙◅◎╌╢▰▌├┢╽◑╰╄◤┽╓◳┚╦▣┈┪◀╮┛┻╝╿┌┥╨┞▯▍◹╮◰┃▱┍╢▍◞┙◵┙├╳╧▲╱▛▛╦╡▴┟▐═◃┫╖┤◙╗◊═╯╊┽┄╞◢┱┬◱┆┋╫╩▶◌╩◜▇▥▶╇╿╟┞◔▻┫╣△╨▮◔▊◂╊┽┍▤◿┲▒◝┣┄◊▕▟┟╓╘●╧╚◛┉┺┚┙◹◱▶┑▁┳╷╾▗┗╎▻○◴◵┫▄┺◾╷╽┽◬▪┹◜◝┫◒╇◔╠◣╏╹▀▕┶▼▅┵●◬╖╞┈▆╔◢╤┈┠▢◪◚┟┻╡┖◶╗╱╲◦┨▗◽▂▾☀╈╱◑◣┬╦┪╪░┞┊◩┟▨━▃▬╜╌▩▁▟■▢┋◑╜┤▿┒◰▼╄◲┞◰╳◁╷╦◲◼▷◦╍┛▞┯◣"
  _894a4bbf[205] = "▶┦╯▱◧┱◼▷◯┲╭◽╃□◜╙◧╾╤◜╣◱╋▶◌┹◴▞╔◒┩◥◕┰┐▯┗╾◝┫◗┿▧▥┚┶▙◩◌◠◨╋▪▻┆┩▖┵╁┺┅╒┉◂▲╢◯▖◒╏▃╝═╛┐┋◲☀▟╩╣◗┶╦┌▽╊▉╱┚┬╃◭┒╎▶◂◜◸╫╾◝◨╃┍┎┾◞╿▬╍◑║▛╊┡┻╴◴▽╒┇◺◣▛╵▬┰┉╂◕╊┤▊▛▼◠╒┄┥▒┈○▣◨▱┫┋┨◅▘▨┒■▓▮╊◟◴╛▿▿┎┶╢╯╽│╎╀╏▴▻┆╄╶╼┈╻▧┳▢◾▍▋╜┨┧◶┄▫◰┍◯◢╘▌┝╃╧╸▵┐◹┊┆╆╼◾◆│◁╰╓◫▭◿╮┼╮▚┆╂▜◧┪┡╌╤◌◴━┣╢╞╅▾▨●╼┪▨┘┽◱┴◩┰▚◎┅◾▛▎▶▫▚◺╘◀▴┧◃◀◇╅┴┚◶┍┭●▱◭┇▇┮┗├┩┊┴▅◰╲┆╚╉╞┢◝┘┇┶╋▌┴◡▝▝╅╛╲┠▲▐▍▮▛◔▐○▖△╊╼╳┊◕◠▵╢◮╒▪┒◼└◛▂▫◑▅╭╋┭╹◴△◧▏╓▖◘◄╕╼◂╁◄╷┨▣╒"
  _894a4bbf[206] = "▀▜◗┰╩▛▎▪▔▟◄╎╜△▆▎┽╅█┧▀○▏┇○┢┓▤╘◞◘◉▎▷◧║◫┛◇▘▦╦╄┏╸╓┧▫◃▚╋▞┵╜▫┗▢║╀◁▼△◟◩┲╴┆┵┼┵╼◅◤╤◩◃╝▴┽┊┈◼╃◓┈╤◃◨┚▀◢◩◱┴╂◟╘▦▶▜▶☀┰◈┕▚╟┳◀╀◓╲╮┯▶┸◎╽▯▄┄╮◨▯◈◚┣┲▹┲╫◾▀▪╆▖╍■○◲╮╒▃┋◯┠╈┭╩△◟●╃╀╳╞◝│◲┄▧◹◞┘▽◥▊▮◄╧┵┑╻▋╌▯◺◃┙►╺╌◖╨┉┍┫◨▜▍╬◽┰┫▾╇╫▵┠┨◰▆◔◎▶┒▿◠◁◳▕◶◪▿┆╗▉◒┦┹◹▷◎┖◠▶▉┝▣┪▔║▨╶┹◊╭◲┚◵◭╽▔◊◖╲┿╃▰◒▛┅┓┷┋◳┶┧╚▱┸┱▸◲╡◛┓◇◾▘▢◈▧▋☀▴┗┪▴▗▇▗╫╅◽┉▁◠◥╴╻▙▢╬╦▉◧╰▪▐╻▼▘▷┅▯◓◃◿◖◪├▜╠┖┺╺╽┖▵▒◆┡╣╲◟╷┬▐╫▫┨╰◖◌◊◴╮┖┬╣▗▞┨◭◡▀┘◱┬▼┓├┃"
  _894a4bbf[207] = "▣▃◛╟┃┅▾╎╨▱◙▌◱┱◒◾╡◀┊▬┸┑┤◰▰▼┱┘▜┵◰▟╕╸▞┆◖▎╔◁━▮┒╋◴▸▼◓▏▭┷╎┐◺╮╆◍◻◥┱▬═╷◫▶◪◔◐┏◿╌■╎◓▍▜▧◫◆▄┝▫░━┣◇╁╣◭┶╳▶┄▭▶▚◾┩▂◛╯○╗▾┝▢┾┊┅╗╸◲◁▷◯┤◑┮┚◐◔╰╲◣◎□◭╶▯◴◻◑╨┃◮┱▀┹◾┞◂╅╛◡┒╉╌╄┒╌◵╠▂◬╙▜▯▭┸◻┹╤╆┹◬╌◜╉┏┏┪◌◧◮┰▞╊┆┏▸▕▋◲├┢▊╕┶☀▷▰┼┻►╕◅┮┓◗┸╶┲▄╳┎╵▆░▿◘▕╟◱╛╣╎┟┤┋▖▅┠▱▝◽◁◵╔┠┰▸┍◓◣▽┏╄┑┫┖▊╠┯◹▞┣◡┇╙╀▢▼╟▹◕╅◳●◝◴╥◘▼◅◳╿▕◩▝┎◜△┨┆╂◾◅┥▜██▅◧╏▁┝╁┿◚◮▗░●┴◵◮╘┞▚╠◓━┪╼╠◧▍◬◗┆▆╦◶▔┲◮◸╒◊╜▘╆╆╥┥▊▃┵■┆┭╭┚□◓▋┎▕╒╽╴╃╭┙┗◲▕▔┫◆▽▯▶╖"
  _894a4bbf[208] = "╧┚╇▪┆◍▟╬┖┖◊▢◁┤◯▔◼╊▇╾◛▹╿◡▱╈┡╙▅┒◕┊►┤◛╔▔◕▜┑▵╦╡╔◔▖┿◱▃━┥╓◉╂└┲╔╻┪╝┐◝▸╕┴┫►┘╛◊◻┺┸┅╺┭╫╞╭◗┒▖◅◯◭◘╷◹╲◂▹▁▵╓◕┳◅┅◺╗┿◫╢◃▥◰┰│━◯╍◠┹╲╗▌╪┮┆►╫┊▧▓┠▜▦▖▝◡▓▂◕◌╇▤▾┼╾╄╆┕┸┹▨◴┷☀╞◔┦╿▓◛◪▓◲┘◌▌╤▘▿◽┊◞╂╲╱▆┃◙╀╸▫▘╊╽◁▉▇◃╖◪╾╮◢◆┞▨▉▀◩▗┈◯┞◲╤╕┸◎┝◦◩╵╺┇╬╅◽▗┝▦┸╏■▹╌▗▝╇◙┣╜╇▍╍◯┉◓◺▕◴▚▐◡▨┑▏▷┅┲◾┏┡◁△▞╏◍╎▴╌┞┄┛▮╘▮┏╾▽┈▊▦╇►┎□╪○▄┳▪╺┤◀▇╫▵◤◮▃◄╈╶╭▀╢◾┫│◅╅╯┆▇▷▰□┐▪╋▇▕┮▫╸║▩◇┶▅▜◜▩┭◈◴┊┭◦┲╚╨█◓╚◂▵┥┨◸╍╾▮┧▅┻▢▔◯┢▂┼╓╟◅╄◗▔┯◢"
  _894a4bbf[209] = "▵◹┭▚┕╨□◲▏◹╫╡╯┡┬▷■┥◊◙┕╴◓┢╤┽◭┲▌◬▿┱┣◇▋╰▼▀╭◎╭◓╍◔►╕┮◶┆╶▒▜╁┝◶□▬▯▪┚◈◠│╤◝┅▿▫╹┑▲▿▧╋◛►╌▥◇◓┇◗▃┳╡◘┌╪▱┡▻║┕┾└◫┨┉▜╝▸▻╰├▱┳├║◌▹●▭◎◀━━□▍┱└◷◯▐◿◥◨☀╆██◇╽┍│╅╉▁╖│┸┞╮┍▟╉╀┌◃┟◃┚▕╬┌╊◐┹▉▮╢┉▷▆╏▂╷╖┐╇┞◑╀◗◡╃┰╎┺╟┝◻╂╞▁╃╙▌▸╷━▁╵▹┓▜┻┸╀┒▻║╿◌◧▻▦◍┩╳▝╱▍◶╰┣▗╼◂┭┪┚┪◅╸◐━╔◖◚╭▍╂◳◱◤◄└◮◯╝┃┟▚╘◒◧╾◗┌┭◡╌┰▇╗◆◖╛╿╞╸╽╶╏◙┾┑╙◐┨▰║┊◺┲┮┵◚◶╆◱▣▃▅◻◪╂◞┐╷▏╇◑┝◎◒◔▰▜◊◴◘┤┪▾═╹┾▘╓░▍╭╠◣▰┋┓◳◒△▍◞▾╂◖╇▢◢▓┹◝━◘╟◷▶╄▹╙◴╇◷▞┘┕▥◡█◜▥▥┡╤"
  _894a4bbf[210] = "▖╮◖╢◁◥◡╇┈╞▥╶╵╁┮┯┚╍┋╹◎╕▵╪╏╟╷╒║▘◒┅▁┺◑╩▔◙┃▋◘╚◄┨╂▒◳◘╜╷┍▄┏▋◸╱◊◒◥╴█┇┷┏▇▭┮▷◹┰◢▭┍╶╙┡╎┟◃╊◵╥▮╟▉╃╰▾▎▦┣◿┃◫◥◵╉▻▣▪┅◷╟▝╝┿◐╶╎▷╪╭◴◫▩║▌◯■┦╌◅▉▒◷▕┶╵╤┨◎■┨┨▸┲╋╂▀┸╤◠╒╖▥┰◄▄▍┄╵◅▒▧╣┊◕╈┑◃━◕╳▟╟◞◂◧◶╳┆┖▫╔┬▣▔▢║◝┏◍│○◐◧┓◄▕▆▄┎╧▨◆◢▂╍◢◀◬┄╔╅◤┗╟╙▆◂◾┬│═◰▿╱▫╀┊□┖▥◤◾╞┝◕┍◒╟╈▭╂┆╧╕▄┾◴╘┛╥╧●╤▏▬▿┥▏◽━╜▨╠╁┖▎◱◥▪◠╈┐╇▨◵◽▐╚▃╗▆╦▒═└◥┬▃◤▇▲┹◅◇◔═╍╈◫◰╤▦╙╵╰▒◞▛┧╅╶◷┋◯▣▚▉┏╫△┆▨╾┨╲╆╳◷☀◙◖┶◸▞┯▸◪╉┹☀▸┈◣▶┒▎╖▨▓▣▵┺╙▨◝╱╡╓┾╅▒"
  _894a4bbf[211] = "▪░◚╎░◊▵┛▹╿▥▍◺┻◡▹◍◨▟▋◥◐┑▊■┨┑◤►▊┟▓┦┖◗╺╛╒▱┻◙▷▋▪◔╱┦▸▣░┎▹╶■╞┾▜▣◹▫╱╢▶◾╣▛┑╌◍▸┚┭◭╉▋┤▿┿┹▾◔◇┑┎┝┳◎▎▂◝◫○╇▭╗▙╴┏░╆╮▭◾▼▥┄▔╂▘└◍┸┊╚╩◃┞╯▷╁◣╙▗┼┲┛╪┷┵◝╿┄╵◦▩▎◪╬╣┹╉╊╢◿╄╨╷◌╷┱╫►━◧◷╲╈┠╨┄┚╪▌╪◢◈┲┺┚▷╍◛╉▔╠◗┹◇┓▜╹┏◈╷◗◳▞▛╬▕▘┥▲◶◞╻┌▎┒○◉┙◒▛┹┡├╈▎▣▦▴┲▗╿╰┃┷╵┡┩▤║┢◥╽╓╲╮◠▮◦▻◞▏▹╉╡║╟╊▔╉◔◣□▴┸━┟◞▽┛╜┞┴┬╢┴╂◣━▆▫◻╀◀▾◰◄┣╻▱▕◘┿┖◛◃╷┳▲◷┛▜╚▼◉┬◊╿▙╼╝◴◗◉◀┎┡▶╿┽▓┦◘◴╅╋▓▧◔◰◞╅◎╔╪┻◤┢┯◼◬┱◌╸┭▣◆╕◇┌▝◸▄┣◓╖▬▽□╗▉▃▪╆◧▢◳┯◵▧◧"
  _894a4bbf[212] = "╟│□▬╗╻╩▟◫╨┏◇┞◆◣┵╥╋◁╃╞◅▍┍▒┢━◉▼◌╮▸╍◄▼◰╥◕▋▻◱◷◷▦┞◨╊▝◿◲◲◯▚╥▨┉╹╚◀▓╠│╣╈◂▉◨┟╱▪┴▨╓▟┱╨╂╚▯┦┑▱◓▇▮▴▓┪╚┢◬┅◿╄╴◘┃┆▥╄┖▾◚◅┈┌┖◜┍╣├╪╄░▸△◟▣○▉◘▎┫┃╰┨┡◺◠┈▞╭┆╺┶┢┉◙╙◻┡┿◈◲╬▀╪◾╇▘▥▤┕╕╩╆◑┍▍┩┦━┎◛▀◕◅╶►┓▐►╺▰▹●○╿◃╩╼■╷┥╷╺◞▞▜▍◫◌┎◽┲◓▇┓◍◁╏╂◽▿◬╰◒┚╬◐▓▄▇◫◴◣┴▵╩┡┑┯╙▿◟▜▷▎┫╰┹╶▾│▪┤═◶▄▖┋╢━▇◕▨◯┑◍┢┐◥▾┲┾▣╀┊▁▧╎◠▐▌▮┈◢▅◬╦▖┓▓╌╸▯◆║▓▕╸╡◡┲┳╚╶◜◷◴◑┒╙▌╂╁◴┐┝╨○◎◸╠◕╴◟◵╝║◺┳◖┻▽◫▶▟◙▟┙◚╈▬┋╻◉╾◯┘╤╺◙╋╪╌╆║▽▏◎╩┘◗▃╪▔◴┄◈┖┤╰╮"
  _894a4bbf[213] = "◌┝◍▻◀╦◴╃▖◘◳◨▗▞◝△◞┳╈┠◸▘◒▁▎▵▭▗◕▘╃◩▍╭▕┙╩┿┠┬▵┪▱◧╨◎◉╻◍┊┦┘┝┿▍╍┝▇◇┌┰▂◒╥◒◚▅▴◜◃◶┞◵╘═┆╇┪╉☀┟◫╩║┓▷┛◉◡┞▗┿◂◾◌╈├▪▞◃╿╻╍╹╫▩▟╔▎━◳┿├◡▽▌┶▜╾┫▅┓│▔╿┳┐┱╾◔╀◧╀│▗▐╻○▭◭╀╭┫▝╷═▥▔▉◸┶◦☀▵╿◖◣◪▵▬╱◃╟╕◴╞◠┍◠┣▣▽┦┉╭╋┅▟┥╃╡╆◦╊┧◶╸▤◜▉▭▍┾┝└▋▜▜┛▇◒╀▱▗█└◱╡╎┴┫▕▻┊◈┸┷╿◃◈▽╘╲╃▇╝▩┘╁□△◮╦◘▦◚◪╡╸╞┉╔◎┯◽◑╟╡┋░┏◃▶╩╍▱╭▗▥◔╚┴▾■╺┸╰▃╩◳◠▀│╈▙◔□├╵◭▋◈▙▼│┕┽┳▨╀┾◔◃▫▦╴▢╅┩◩┯◊▀▯◾▛╗╢╅▄▥◄▱▏◟■╘┵╳╨◴▚╮▓═◨╆▰╋◓╉╝╝◷┕▣╽◁▘╣◩┲╩┶◕▟┵╜▌┑◾┤╭╠"
  _894a4bbf[214] = "┆╫▐┇═╉▚▃◌╄☀▝┳○▦◠╱┗┘╝△┢┐╰◵■◡▧╬▟▿━△╘├╝┿╩▧┝◯◧┎╊◒┓▊▏▼◢▆┚◱◢▃▁▣◡╥◽▖╙▖▔◷▥║▿◾▄╎◙◒►┈◹▾╂╁▇╅┢┞┨┥┙┡┫◳╴▗◦▭◿┰╀┞◯═◒▱◙┼◠┠◺╻╖╾╕╎╀◱◺▸┼◧◬▌◪╺┳▪╄┹╉◰▕┅╴╏┭▐◽┤●▎▩┤┯█▊◧┄╼▶▱◟╣╓╬▲┚▔╠╼┃◡▨╰▢◢╌┠▦▿▾▲┒◪▾◛╽□┶▦▯┓☀▦┲╏◇┧◇▣▧┈◤◽╏◇◚◸┬▏╾╩◗▅┩┘┑╀◺│◍┨┞╎◫▸◾┮◿▮┦▮┕┇▝■╕▀┗┆▖╤┮╳╍▌◩┊┢╕▵■╽◚┊◽╤▒▿◒━╕◮▤▯┬▣◌▦┹▹╚═┮╲╏╸◫◮┚░┑▞△◮╀╾┸╀▣◃┼▘◬┥◡☀▨┦╿╭○╷┊╉┅◎☀◥▋┡◫▛▢◜╶◇┣◓╁◭◳◵┼▒▨┲◞◵╋▮╦┘╅┟◤◅╞▙◆◒┷◉◔◂╺◎┚▣├┨▰◸●┺┄◮▣◎│╒▏◰▭◫┎┯▄"
  _894a4bbf[215] = "┮╶◬◦▓◜▵▃╌┏◾╺◿┵◧┠┟▔▧┽┌┶┙┱◰┝◶◦☀│▀┣╓╟╜┵▯┶╭▎┭■◴▴╗▏◫◞┰◄◈◲◖◱╌▝▿▮━╸◪╀╾╗▖▣╟◖△┆◥╭╉┤╺◲▇►◲◠▘┦◿╕╛╠┸╺▏┩╘▓┕┵╀▓╠┃╞┚╵◈┷║▬◖◾═┏┒╂▁┲▻╪▟┑▬┬▗▁┠☀┳┣▨├╓◐▻┶◙◮┡┾┗┣◓◊◥☀◧╓▆╼╕┌◖╭╆▩╬◨▦┃◮┗╩◑◼╶═▤◤◮▮╋┹┸╡▥┌┗▖╼◲▚▛┷▛◿╠█▼◙╗▍◚┶┙┏◷┚┳◵╹└▊┠╡╘╖◄╟◂╀◑◌▊╖▶▭◓◫╀▘▜╼□◊╔╤╏┬┪┿╩▿╿◀▌◌◬╒▱╁╄▧►▢━▤╆▢┒◷◛▹▎╇◕╎┓┉◟╛┩◫◙▆▁□╋╃▽╤▰┷┶╎█◛╵╭┓┋╿☀╾◞╳◔╨┎▔◌◔╢▧◦◆╪◮╣▰┲▻◽┋░◎◑┕◜▧◥■┆╦○◩◈▊╢┓╋━◛╋◳╘▝◙◿╼▀▽◹█┰┵◯┧◖╨╲◉╏◗○╮◌▿◑╛▅┹◫◊◍▙┹╶▁"
  _894a4bbf[216] = "▘▕◑▲◓◍◝▩▁▞▕▚╱┑▹◻▪├◊◄┨◕●┏╣▀┨◠◨╿┦┓┽╇╔▴╁▎◲╍◘▷▭╩▆◎▤◫┘╎╛▴▲▸╎■▝◂◛╧┒▬◹╬◈═▫╋╿●☀╷┋┎▰╮┧╞╕◟◁┠●◾◼☀▲╮◢◢┗▮◃◃╉╝▒▞▫┈┋╦║▗▮◝╫╼◉◄◟╚█╆◷▹╼╳▟┏╒═◞◚◡╩▇╿▩▅┤┥◢◘┶▚▿◂▄▫┱▴╺◭╲┞◟┡╽╔┈┕▙◉╓┓◉╢┋╁┊▤◣◷╷╥▎╔╆╉╖◧┅╌◠◙◳◿▂◩┫┃◢■▐◓◜◫╝┬│▉┗◶◢▗╗╳╿┒▎▥◑▨┹┢╖▼┇┢┦┌◔╔╞◞◖╎┝◰┊┬◱┷╖▷╳╢║┆┇║▘╸▯▇╁╨┛┎▝◙▼╲◴╹◐◕╙╴┌╦╱◎◈┯┼╂▯┐╚╴▿▅┒▴╝▂▹◞┫►▟┷◶◬◑╭┳╉╱┓╣▿▼┺┚┮◳╊▭━◈▅▻┎▱◝╺▶┴◻◰┾╠◡┛╼╔▍╜┡╁╀▛┤┮╅▒┵◁╇◨▊█╥▱▌▰○◅╡╬◣▞╔▨┴◲◊◷╓═◓╰◦┎┤◼╏╔┊┿◥"
  _894a4bbf[217] = "╤▙╷┖┓◯╹◸┞┝╕◶◽├▝▖┟╉┼▹▄┤◻╌▃═◇┷╳●▔◹▗╞╮╴◳◥┸▂░◅◔┻╏◌╿╓◓┛●◫▌┏┦╖┥▐◂╃┥┐▊┼◨╨╺╉▞◛◣┌▭┤┎╜├╏╸◶╦◳▷╿▰╕▪┧┨╰◀╏■◛▷╣┗▒▓◕┛┺▮╏┓◠┢┑┗┍▛◵▀◝◁╧◣╗╢◰┒▞◎░▐┯╗┛◕┱◻◜▭╒╱┱╀▊┪╊╂╓▽▮◮▒┰▣◻┻▃▷┵◩╀╠╱┬╦□╆▪╊╫◼◊▍◨◖◁▼┡◪▶◺◰╷╫┚┇▻╃┝├╉▂╤╤┪▯▬┘▬░┗▘┷╂◷╯▫┛◜╵◲╳◚◆┌◩▤▅┇╈━◷┯┎╠▓▆╀╶╚◷┨◟◠╊╎▄▻▩◛┞◺┺▎┓▬◸◪◗┥┰╢╿┗◩┠▁◚└┩◙○▁▇╩☀▹░◁▌┡▎╌╂┉◄═◓▖╤▨┪◊╾◙╢◮╽◶☀▰╥┞□▔◝┌╬┐◾▶╷╯▏╗▩▁┄┾┌▕╶▝╽╗┧╱╟┒▾╍┏┄╸┤▗◐◪└◊┾╩┮◎╭▴╵╚╹▆▌▚━┌┒◕▆◜◭╀◛▗◜┑▋◱◞▣▬┈"
  _894a4bbf[218] = "◜╥╄●╧╎╢┇▕╈╛△☀╎╀▨┎▤◨┨╪┱╽┲◽◌◽◹╭┩┠┼┖◰╳◡╣┹■┇├╆▰╇┉◨╬▄┄◠╞┷┰┬◝▩╍◸┍▹╠▙◕█┄┫╎▧╫┼▶▪┗◃╀╫■╄╾◜▯┊▕┵╀┳▧◳▍◳╀┶◮╴╧╰╇┄◂┻◅◩◩◇▼┖▊┿┴○▚◮┕┬◒┆┉┈┷▰┱▆▁┞┦╗┘◟◀▧◡▽╗╜╿┯◍◵┫┺╦▴╤╓╧▽▐╦▎▜┾┾╷▎╞┾◐◫┿◞◗▎◼┏◺╽╯┫◱┲╛◁╰┠◡▓┼►╫┒▔┙┴╔╦▹▦◒◟┞╩▣◅╒▮╂╰┮◶║█┡▎┿╙▧┒▘╠◃▐╔╫╗◢◻┲╊▎▥▻┊◒┊╠╅▏◼┪◪◞◛►┾◶◠◐┠◎┳▎┈┥◬┊┗▼┬┢◥━┍└┄◵║╵▍▝◜◒█┊┏◽▞▹┋◿▸▒◤◠┽┺╈◩◌▋┕▾▢└┎╟╳▯┲◅▄◱△▒◷▼▍▢◅┓┿◷◶◺◿┾▇◘▤◌╫▖╩╅╽◴╖┓◰◍╹╵▩╄╠┎▉◕▋◌▗▝╆◊◪╔┗┌◵▹▟┭╭┏╰◺◚╧╊▦◬▌┄▂┳"
  _894a4bbf[219] = "┅◿┑◍◌┬╉▁▻┪▂▘◯┎▰╙△╏▋╈┞◯◥┍┛◶▬▍╪▾╡╸┣▤●▹◲►╳◨◼┮╜▙▮╛◣┢○┩╘┤◥┈┃◦◠┇◼▪╟▉╚◶◑◗▏┩┣▔╳┠◾◆▵┘╪▯┠▕╹◛╀▌┻▯╜╿╎▶◅◅▱╳╣◄├◔┢▇◦╷◄╃╠◖▶▒┉┖◃┊◬▘╴█┞▸◩▭╚┗▮┴╎┺◖┵◖╮▾┚┠┊☀◲◑╜┯▋╭▍▸◰◰╢┴╱┆╚━▟╚║◛┸┵◢╺╽┊◣◵┉╼╗▃╄◜┅▕┋■╒◳◪▝◆◇╅▁◽┅╿◎╥◢╝┍▪◆◙╖╧╫▎▸▞╤▸┞┙┊◣━╇╜╆┯◬┎▥╲╙┑╊╜◭▏▢╶┌╎┹╤├▸◦╀◦◳╮◗╡◄▄╀║▬┰┬┑▰▭◛┎▱▫╤◥▁◗╌▧◰▶●▉▗┚◴╀◃╉▧▻◵◬╠┳◢▁╒┣◼┓╥▌▴╒╰◛►◐▮┯┢▎╪▬▗◓◆◾╋◂◠◭┮└◉▓┌◂◰┫╙◭▢►╺┣▵╟▄◀▂┺◈◖┒▇▮▏┎◔┟◭◥╯╤◹┇◗╌┍╹●◦╘◟◮▛╌┵◺▛┾▘╮├┃╹◼"
  _894a4bbf[220] = "◱╋▩◠◬╕╬╩◃◽▝◢◔┞┣╹╞◬▷◖◅◅◒━▂┅╄▭▂┦╏╯╘┢◎▹▋╊▗┷╸◫▭◡◃▂◰▕▣▆◲╀┸◻▰▹╤╡▩╮►╎▽◨◙▂▩━◌◴┫◓◠╠►╦▞◣▴╏◲╓▹╻╷╃▲▿▬┞╽┸▻╤╦▢┾╀╴◂◍◥▇━◻◒◔╡┭╬▉╊╽◙┕▝▃╧▦╁┇▁║▍▬┕┟╷█╊◅◸┟▞╿◢◱┝▭╰□◄◭◂╶▄◓╲◔╔◐▶╢▷╏▀▸╛◞▴▭▢╟◭╈╉▟◷▨▀╙◮┽┌╹║┬┰◐▰▬◙━╹━┗◖╬▩╞▢┉┛╽◸◜╚┌◍╉▋◼◥◚◳╽┖╬▲◕◷▿◟╽┋┃◛◡◥●┷▒▍▴▗│┸▪╼▃▏◰┰◆┎┇▲▸▁╂╻┢▻▻◰◪◶╍◝◜◰╏┐◄╡┽╋┨┷◔◶┞╦▖△▁╙┧▮◔◼╕▓╥└▌┎▘◯┿◵▟◟┡╤▿┏╭◯╹╦◢◺◹▚▍◎╇┰◠│▰┙▌┮◎◱┬┃░▭◣◺╵◱╆▲╸◞◛┧╷◊╥▽▤▷╉╘╭●◥╟┲╌◁┵◅█┛◢┳▗▌◟█▄◙╧▛┦┋╗═"
  _894a4bbf[221] = "╙◪◎◯▖╙╝◁█▁┦◚▢╛◲╘┲┸◼┺┌┡▍┮░■▞┰┑▻╫▁╄╉┢╟◞◀┞╥┠╆▲┻◧▫╙╹▉┏╭▚◑▀┈┐╊╬◓╯△┘┶┵▰▖┸┋╿╠◀▍╮▋◝╯═╼┃┼◠◨╏◷▱◭▣╯▞▻▚◠▶╒◒▍┬┛◾▴┸╕█▀█▅◨╴┥◿╟◞┴▴┍┧▪▲┲▪╍▃◉┭┏◊┊┖┘◉▝┤╹┫◕◚◹▊■╓◦◮◇┲◠┫◓◣▉◸◔╀╧┧◆┻┾╬◍▗╃╪╛▝├◟◹▌╚╋◥◲┒┲◖◌╇◨◠▐┱┮▶◍◣│╬╗◜◨┆╚◡╱╡╇╌◝◰┥▣━▁╗▮╳╥◻▭┥┨┘┡◯╉╫╵├╊┌└░┏▵┄◩╙▣┃▲┮◿┙┙◆╰▰◝◌▄└◷■◖╡▴►┝▒◿╓┧▟┥┇━┖▉◦┘▀┊◈◲☀◖┚▆◺◃┽╄▽╧┑◔▤┽╌◯╁▄┅╱┣╇◍┇◉▵▊╖┥╿╁▵╨╭╌╶┃▣┌▰┐▚┞╆┎╤┠▁▱▃╱▿┍◮◧┈┎╸┍┆█┡◖◀◓┘▇◎◾╻◦▖╘□╬▚▂◱▮┰┥┾▀┭┣◣╔○╄◀"
  _894a4bbf[222] = "╛┹◷◛╧◷┯▝▔▇┍◑┄◄┲◭◪╼┦◃◠┕╌▞▆╡╴◃╧▔▄◑╇▀▍╩╛■◓◜╬╏╇◈◇╫╋▀╻◹┎┸╘◎┞┇◒▗◻◝▾╡◔▀▱□█╱┠◧┠◔◈┋╶▧▁◾▵╖▸▿╦◲◄◇╤╧▯◼┽╆◸┋┞▂╻◜▩◮┐◕▖╍╭◥▨╅╞▞◦╕▢▷╙◚╈◷▟◩├╔╜▷▔╆◺◚┕◤◇┩┧◎┰╝▸╭◗◐◰╛╵◨┘□╡◸◍┶╌╺┕░◶┨▘╱◮╶┒◙┹▞◼╦╲◃◓╷═◰▢┶╤┩◁╽◢◤┸┘◈┣▂┓●╢▲┽╒├╾▣◼▲◗▄╎▔▮▂╺╠╸▊◗▬╖▃╄╡┯┴┚▔◧┴▗◸◎◵▗┺╅░┛╯┯●▗╄▌▅╲▅◻╧╮◖╟☀▵▅┲╯┟┑╏◙▉┚▃╸█◗◕╳▦□┴◷┲┕□▝┺◴┍▟╧◣┅╰╿▌┇┰╴┙╦▓◆▉▹╂■◩◀▅◂▚█┆╊☀◬┲╞▙╤◤◳┅┴◘╟├▉┵╊◕╿▆◳═┩╶╮║┚▞◂▢┑◄▒┓┠▨├◰▶◍□┶◫╵◢▟◓◐▶╊▐◥◓◱▨╴╀◉▿┦"
  _894a4bbf[223] = "▅◿╔╢◭╙▦◸◊◌▖◣█▰╷┙▲▌╌◤▌◄☀◘┭┇═┏╴◽▐►▼▗┿╀▸┒▽╒▮┾╟╳┡╁▙◢◴┙◲┱┅◺┖┶◸┴◩▇▄▀┺▧◦╾▃●◠□┤▷┶╗┻┸┛▱╻◎╸◎┳╣◃╝▁╦┡┧╙╯└╅╻╻▛╨┲╎┸◵▔▞┞▒◞┝╾▢╟┣▮▩◅┐╊▷┳▗┈┧╕╙░┇◍▍◶╳╹▙◇┽◤┚▿╺▷┇▉┟▚■◣◟┑◵┼◑◕┣╍╶╷┘◕┄╃┏▒┝◜▛◂╪▒◝▬▮╼═◣╫╂◈▜┯◍▹▱┰▶┒▂○╏┋▼┴◦▱▥◾◼▵┣◤╉╠▮┖☀╓┖△╠┦◻◪▥┤▦▴╫▃▁┆△▯┪┘▭┓╙◺┼◐▘╤╮▵┠╦▆╩▤┏▎╬╲╽▨╾┾╆═■├╔◱╠◐┳▝┱▸▖╖◩╦◺◈▰╎╗▶▓◕╪▵╏┗╍┗◰◎◁╾┟║╱┰┿╖◼►╬◭◖╨╷░┰│╊╻▵◹┍┌╚◾╞◷┋▅┲▉┬◘┝╪╷◣┞▫┭◘┋▆┄╠◤▫▗▜◌◒┗◺╯○◸▄┬▢◐╝▟◺╖●◃╽╥╆╴▏╔┱▊┶╧"
  _894a4bbf[224] = "▢▾◃╱┩◦┱┶▾┽┩▴△◑◠◉▇◚╫╘▇◸╟┆╴◓╔◑◺▫┱┌▴▙▲▱◛┍╊┼┌◛╰◴◄▴┍◐◾▖┧◔◃◥▿┦┎█▁◢▔◘┪┾▻▽╼◍▨▪█◎╓┴╺▥┵╏◨╙◊┋━┚◥┋△▾☀▷◜◵╪◣┳◟┕┞▴◻◢▹╳◭◱◑┩┬┉╘▆╪◧◪╏╏║▆│◡┑◤╱◡▚╫┱◗┊┄┤╔▰┝◈▥┟◍▣┈╦┅◓◻◻◬╭▵╭▅┃◜◁╊┝▔▄┪╇╎▔◹┧◂┈╰▴▰▿┗◓┚╁▟╪┼◰▼▵┮╷╜◃━▁◯▉▧╎┏▶▖╳┯◓╟┛◇◰◶◿┤▏╽▜◆◃╰┝╛▗┱□◯□╿◫╊◅┺◨▰┯╜▯┑◙╦▪◈┺╹◞▂▪▨┉◽▆◕┳▃╦┷◩┙╕▣◸◹▐╁┻╦━▸▌┮◿┅╭┳◨┮▚┿◽▁▽▇┻╧┹┮┃┷┉◽▖┴┚◱▤◗┕◀◗╫┭◭░◔┠◍○◠╠▓◌┖┅▇╸►┎╻╔▭◇╤┫╾▨◬◶┛┋╟▐╠▝┘◣═╮╢┅▀▂╍┅▂▅┵╥◾╓╧▝◧◟┄●▖╇▦▨┸╣■◯◵╽╊"
  _894a4bbf[225] = "╬▽◕╀║◚◕◵◊┊╳▉◅◀◎╹◇◮◡◴◍┡┠▉▽╾╬┟┄▅╞◺◪▢◡◁╅╒◇◱╚▯┲◛▫┯┗┮═▫◱╒┱▎┉┌▞┹▛┥◪▔┳▲▓◂▶┯╄▴▄░╙╁◣▉┼┠◬◨┙▬╀╌▏▶◉■▿◝◕┦◍╅◯◠╴◾▤◖◄▄▚┹◸╲◮◗┌╷▐◽┘┽▞▖●▚╚◟▖╆╟△┼┗┝┉┅╭╘╇◠◛┴┲▭╳╱◧╴◐▓▬┷◣┊◌◩┞▋▄╖╥▧◸┼┺◝╹◢○◘◛┨◴▱▝╳▐◬▱▚┼▔╓╴◮◂◇╝┿┧◀◿┦▆▋│▴┯╿┄▒╪┖┃▾┍┨◔◞╙◒▎◶▞┷╺┏╳☀╴◵◗◸┳◶◁╢▾╈◱┙└◥┶▊╘╽┹▲╞┬┳┯└┺◭┼┴◣╠◠◻╴╡◾▤▬◜▃╭══▕┑┶╻◈◑▆◈┫╲◑◶┇┃╎╰┣◔○╜┓╟▖▣▕┉◒╎◌◎├╺╽┠●◆╉╕╭◆┑┼┉┭▟▍◂▧▩┾╸●◥╶┥▩┒╶┦╄┕▱┅┹┎┎■╍◷╞◲╱◛╏╯┹▀■╰▋┩▩◳╽►◘╊╺╉┻◜◱╖┳╦╁◃◫◵"
  _894a4bbf[226] = "▧╠╔◽●┏┲┒▒▄◕╻▌╤▽╿┳┷▗◅╠◒◹╶╴┌┆╩△╕┠□●┹┑╰◩▐╁▰┪┉◩┋╒╬◢╼╘◢◺◨┯└◟╾╤┬┘▴◪◿◱▯►┣◻╄╣◎▟╩▗╋◶▌┷◮▌◞┤▢┞►●▰┸┆┧┊┋◃╆◓▭▾◮▇◧╦╈╜╛◨▣▯╓╜○┺◛└▁▣╼▓╋╼◲◅┴╶◠┃◒◑┿┏▂╧│▁▁◲◓╴┻◊╗┶╥┾▖▟┃┝▧┪╻╏▢╹◡◘◉▸◤╳╈╻▙█┊◓┟╻┘┲▂╚╌┄┋◫◣◧╰◍█┋▙▸┏┠◶◝▵◗▃┾┠┗░◣▎◍┾◎◔┩◭┚░╌▩▁┡▽◝◱╤┌◺▭◹◦☀◠◉┹╠║╩◭┝┣╖┷◥╷▇┢▖▿◚◘▢◲╰┣◍┞┸┯╂◅╇┻▗┌▮▾┸╪◿◺▊▚╗◄╳╋◶△◤▀◶◟◥┥┄┼╆◛▷▞╣┬◘◵┟◚◗╉╹◀╕╁◲▼◱◴╮╍◒◚┚╄◑●╷╬╔▛┽◣┽◢┎◟╤◕┛┑►┈━┪╢▸┉▔┲┘┓┩◝◯┄╶┐┄╷◳█┩╮═◷◚◳▋◿┤╬◽╹▆▄┻▜▼▨▛"
  _894a4bbf[227] = "◒┩┑▼◇║┷◷◵◹╓◗┥◸┊▋┫◅▜╤◐╹◣◭▦┪◕◳▟┫◽┽◄▩╨┧▲┸▌▓╥○╵◼◎▞╰╾╾╫▛▇╕┪◁◫╇╲◡◦○╌◍╨┶◩╋┶╗◀╔┰▊┮●◙┡╟▱┉┮◰▬╻◳▞▽▖◟┰▸◕▾┃╖◞◰┏╫▘╚╋╧▼○┒◧▧┳┦◛┚╼╝◶╅╚┏◸╆▷◗┨□└◞◍╗▤┋╙┉█┦◟◣┘╀▋╷▩◍┳▪◷┱▇▭╈▜┭◺◼┠┉┴┷╅┥◲╡△╥┫┑▸◘◹╊╥▽┺╚◧╖┘╈►▂◇┭◁▤╈◀◉◚◱▀┊▫▧◧╔┃╮╆▸├╗╵◵╍▸╼◌▭╡╾╫◓◰◼▉┄╹┇┘╤┲┭◊■┶◬▆◨◎╒◢╂▉┶┟┰╮▉┈◷┼◍◫▾◟┬╉╃▁▷╁╶┖◼◨┉◦┘▿┅┺◞└▔┪◪╽║┬╫◯╮╇◐╮╊╪┟◬┪◜◞◩┻◦┩◟▿▿◃◧┄╩▜┊┲┝▏▶┓◻┅◙╔╥▤▚▚┓┰▶▖◝○┸╶╘╮◀◽▊┈╨◒╓╂▦▹▤┕╯┅▁┫◢◖□◫△┻┻▏▩╭┆╳╒◕┓▬┦╕▱╻╚"
  _894a4bbf[228] = "╻┌┡┥▻▚○┭▲┙┎◶┫┵◡▾▽▏■◡╮◱◙━╴▐╜◎◢╂╩▽┒┫┊◼╁┇◧╅▭△▿▆║╺▶▻◧◝◲◊╽╬◔┭◑▥●▱╿▇╰▻╈☀◊╳◮┪┰┈◛└┃╣┥┠┸◓◇╗◞╇╈▣▝□◍╽╗▀╁▎╴◢┨◅╎╧▛╜┕◍╖┐◦╌◒▗◶┒□◧║▗┸◵╭╞▃◜◲╒◚╓▍┶◱╃◡┩╗▿▋┐└╹╹▍┶╷▣┇┛┤◿┇▼▴◜◗◴╤┦┞┈▾◬┑╘┑◜◦░╇◲△┠╇╚▒◭┃┫┘│╎┰┃▪┍◴┭╋╈╈╙◦┙┬━╈║▐░╲┚━◎◵┊╹◫┞┰┺╾◐▴╫◇╅┵┥└╈○╼╧□▬▁◿▹◐◦▼◡◔┙▗◩┉▼▞┼▟╽╚┄▮╬▏╱╖┨╽▜┼◸╏▜▁◛◿╖☀◇◆┑█▆╧▣◤▔▸◳◃╉▮◓◗◂◛▩╬┍▨☀┅◮▞┎▛▲▓◭┙╓◺╗┉┵╈◺╫◮▗╦▝◀┭╈┩│╌▿◚◉━▱┲◎▮◉◩◛┚◕◠┊╈▖┘┟▣┊┊┄━▕▓┐┤┄◀◚▘▁╇▤▚◼┓▽╭╲☀╘┏┤╩"
  _894a4bbf[229] = "┺▂◇┎▊◇◥╰┇◲◨┳┓╒┢◤┃┧◦┗◼▞╸┅┐▶┦▒╿●◤┵╎┻▚╷▻▴◀◎└┄△▍▩▾◛◵┏╩╤▣▲▃║┲━▔╆╕┭▭▂◍┈▢▮▇▓╸╕▛▾▗▾╯◳┽┅┐┞╖▒▟╊┰╲▮┉▆▄▽╜┨△┣┏▀║▩▙┼╫◅◤◮┆╟┃▫▵◹◚◧┃◾▉◱┈▵◼◔◻▕┳╊┊▘▄┺◨└◩◳◝▔╼╡▷╓╬╝╌╇┶╴▜┓┷╘◩◜╒╘▭▪╶◓┎┞╈┬▾◟┩┏▙◩╒═╄▦▹▒◹▬┩▊╵┑╸▀┏━◡┡╊┒◭◅◰┠◺▩┮╁◶◻◪◔◧╳▝╘◧╣╪▦╀◨╖▧╼█◚╞╿▹┭┮━╵┕┩▭☀╪╛╅╇▯◀┡╚┪┡╋◈▹┶◛╒╜╭◠▉◓□◁◿╥▙▛◢▤◕┟▙╞◱┘◊▰▌╓┸▚╥┃◣▴◄┭◦╥╔╰►◦◝┌╺◢╌◽◓╘┶┢═╆╙▀▼▊◣┳╜◧◮╡▗◽┦┼╷◝╼◀▻►╂╙▟┖▩◥┛▵┲╳┞▊▢◜╎▆▐◪┃╾┩╈▁╯◒◡◽┰┮▯┬╵◖◮╩╮■╞◲▯■╃◞"
  _894a4bbf[230] = "◱┟△┒╶┰╋●▌◌┌╵╿┻╬╇╿╢◘◫△▍◫╮╢▚┌☀┒┾▻╜┠╫▻◜╖▖╀╠┘◟◇◞═▊╪╋╞┭▽◤╪▿◐◪╠▋◝◛┻◅╮┼▇┻◄╦┿◍╖▐╊◙┘┒╻▁┽╖╳◭┣┖◌◍▨╪╸╖┡═╔▸┴┷╰▀◘◴╄◠╌┄━┗◰◚╕◬◊┭▚├┲┩▉░╆◀╀└▒┊◨┦╳◀╫▝►╠┅▰╬╣╙◢▮◤╗┯▤◔┪▧╰◕◆╵┘┱▢╃╿◓┎◹┍◥◬◊┤╙▫◌▱╩┩┺╔╚┤▒┊◢╁▰▮┖╌┯◝◸╓◃▮┝▝┍◩╉◲◠└◡┏◴◱╍┾▴┓╤╕┞╦▷├█▴▵┄◓◆▱╿┎▁┅◻┶┩╊╠▎▓╧▃▴╈╍┪◈┙▖▥└┣╕┧◷└▲△╬╢◤▯╆◨▖▚┤╥◒╭┤╔╂╺◴╣◬▥●┑◥▨╺▸◐◠╕▣▮▇◙╵┫▿╚▲◽╙╇▁▭╓┤◇◇╅◶┃▫▯◶┊┛╼◒▆▾╁◆◉◸●○◡◯▹◓┡║◴◵▃┩◟┺◶╧▙┅▤┉╳╰◐▩▣╋◂╵╅╋△┎╈▕╪╚▅○▸┖┠▜○┑╛┑"
  _894a4bbf[231] = "┍▶╪▵▏╼▟╱◳╥┆◥▔┼┛▏┘╆▤◌▦┛╩▀▇◞◃╙╪┌╦╜╝▖▌┩◪▐◯▶┠◖╉═◃┌╯╸►╻╾▵│▟━╾┭▞┞◰╭┰┋╚◆┎◯╝◼◁▿┱▂╍▹▀┸▴╒┇■╍◴╚┙▔◕┄┌■┐╟━┢╧╇┲▙┍◥◌╙▸▬┒▖╎┿┿▣◿▕◚◓◲━▯▅◗◾┧┩╦◬◢┪▕╤╳◔◞◜◠┘╱▩╏╉◳▆▤▥┋╗┩◂◠┞║◷╼┥╏═╜◩▙╭┢◺╂┛┥╭┙◫▿◒┢╦▀└╨║◀◭◰◅┹◚◱┤╆◠╶┢╙╎┌╸╈▢◊┳╺◭┈▒◭☀▩╈◖◭▾▧█┲╈┤╽╶◚┒┹┿╾┻┤▍▾╍╉╪▷╢┼┃◎╲▋■┄┍┙╽━╴┚▥╚▃╋╖◠█┯▦■┚┳◒◝◲╞▊◴╠▙►▄│┊╊▅◝╮└╁╴┷┫╨┻▦┥╾◯▌╟┋◘◦┏◣▧┕╃▧◈▝▦▚◻◎╠╍┄╪╾◿╬▰╃╝◨┼▌╷╯▜╟◙▫▝╾◷▀┠◼╒╤┈━▲▮◝▦◲┺┠┙▀☀▆◑▔▣╸▖╸▉▅▱┘╻╉◡◹┉┘▧┻┷"
  _894a4bbf[232] = "╲▊◻╟▅┕▅▐◔╘◐▷┏▟□┪┽◱╠╚┵╳▱╟◉▂╛┫╔◫◤◚◑┲╌◁▁◒◙▻┿╵▞╁◩╲┳╎╫◈═╘╚◼▚○┠▝▨┾╆◝▥◻╻┅╕┚▱◰◔◫◁╋◐▄▝▍╕◙╿╵┞┏╹╌▙▌╉┠┇▔┋◶┢╶┾◮├▟╈◀▃◎┿┰┨▒◑┧◀┍◀▵▞▉◰◠◡┴◠╿┈╝○▵┆▿▀┝◰▛┃╸▽┶◱┴┉┋◂◥◜╀┃▨▚╞╶◡╔▩╥┳┩┑╘▌◈╡◩╸▎◮◘┿▒◓▇╶◇◟◽┉╖▷▌│◾◧▭◥◽┱▦░┠╰▣┱╏◔╇╒┯┋┰╃◽■▼┶▓◴╄◜┾▶╗┫╫◼▵║▘╌┻☀▗═▌▥▔├▉╡▮╵◅◜●╵┫┱▰┤▅╋╻◟▬◀╋┥◍▻╂┞▎┑╸█▮╲┷┭┷╉╌◢▮◧┬◵◱┳┴◦▚▊▷┧◶┠┴╥▅╜┳◯╜◙╭╰┳▊┢└┸╸╭┇┼╒▝┠╜╳◳┶┓◾▢┼▰◗◒╟┗┶┱▵╿▒▼┗◚▋▶◀╠╬▬┴┫◛►▛◄◍▧▮◼◐▥◁╧┘▰┝╷◊╵┼◶◱◤┟┕╚╻╟◨◪"
  _894a4bbf[233] = "┏◢▧●◷▐╽▸◚╻◗▆╳▒◤┅┢◘┖◍▭╘▛┰▃┒▲┯║┄┗◼▫┤╆▧╬┰▉┺◹┬▭◔╡╈┒╟╉▭╼◓┥▏▮◈┤║╝┟╡▱▧◞▦┶▜┌┇◣▷┱▯━┥◬╣◥◳┛╼◃◅◶┢┾◀◃╈◩◾┟▂│┊┰┷◂┲╂▬┣◕┒▵▪┞◢╎┠┌━┑▶┼╼▲┍◃◭◔┄◉◆▿╍┶▙◩◃◭┸╆△◡◸▎├■┥┤╡◷┤╊◆╀┟◾◧┤╯◔╎┯▐┅╿┞▶▸◞◷◈┈├┘▎┼◫┚▪◖┰╁◶┅╶╭◪┞╖┓╎╎△┻╶╟┌┋▭◩▻╂▦┯▓◵╕┈▧▸◨▗╃▗▦▔┗█╾╏┽╘┫◤╖◶╈▾┇┲◭┉╴╊╃├◶▹┘┹◛┇┝◸┌◜◻▯╧│┞┩╡╂▾▼◯▊◃◳◗◐▖╋◙╶▱▋█◞╂◱◼◰╙╨◴░┦┤◚╒┫◊┗▖╴◅╠◳┦╫┋┺◟◵◪┏╘◄╡▷┓▼◝╂┹◱╿╓▨◘▩╫▁◗╚▙╮▏◝┋╣┥┈┯◁│▃◯▇╱▍╆┾◾◴┗▀▕▎┪◱┖┼┝╂▙○┢▎┙▝▸▘┠◥▏╞╨╬"
  _894a4bbf[234] = "☀┋◫▖╘┿◭╼▍╗▇╬◖┌┹┘┾═▦▿┄▏►┇▐┦┾┳▆╩◙╧▁▜▻▚►╷╋╍▰┰◤▛◣▗┴┕┙▔☀╶╞▤▘◂▭◡▻▜◽◡╟┠┱┐◠▻▜╤╓◊►┰▕╢▦┭◔◤━┮◡▵◚▐▵▕╨◕◱◨▸┛╄▪◎╧◟◹┭◉◻◖╨╻◢◳┢○◩╩┍╒┺▓╂┏▱│╸◬▞┟◯◇◃◞┊┯▣▄▟▵█◽█◨╻┄▋┴┳┰◗╼╜┼┮└┰▇┷┡▔◊╲╪▏├┨◈╘╾┡┑╆▨╶╊◢►┧◁╛╆◮▯◾◁◓┘╙╞╌╓◩▚◖▷◱▆╲╷▏◸││╚╡╕┊╻◨┳○■◠┴┭╬◷╂◖▰┝╟◄╘╷╚╁◊╡╊▤◯┤╦◱░▃▓┍▓▷┪▲╓╮▋┈▓▊▞├░◽╗┧◘●▿▱▏│◮╃┅┥┍◫┲┣┩═◗▲◭◦◁▁▱┒┻┆◉◶▓│┢◓╆▿╥╪▹╤┐◤◢▎╼▂┼┍┨┃◧◳╯▧◼┟▂▬▗┡┕▃◆◔╤┻▩╀╺◠▄▅┨►◣┸▴╤▢┓╊▩◥┱╉▗▲◽╎╻◨◜┵▕◖◘┤┉┐◍◑▾╘┊◰┽"
  _894a4bbf[235] = "┞◆◽┄◴◓╯◥┨▸◃┘◳▍▯◍╷▔┵╖▛◘▉┍▊◻▶╬┉╄◻▃╁▞┡╨╒▗▱▄┉▶╞▹▅┬▉┗┹▣┕┧╸☀┅△╈○▍◌◁╝╒▦╋┐┢┒┻╽╉╨╓┬╺╷▾▵╲▩▸▻┅┭┪┃┘▔╵◇▌◒◅◢╡▸┙◶◥◖╖▻▱◊◴╧━◳┷╝▆┆▞▟◄┻╨╯▃◊□└╴◹╛▚▢▣╇═┑╢╓╹◎▍▢║┓◂▉◀◉┠┇▩□▦╙┈╮╡◉◾◽▗◕▦╋╍┽┾◎◹┘◈╬▆╽╾◹╅╵◂▢╟╷╺◲┢▽╿┓┮◿┚▩╌◤╾▗◪▣▫◌▙▥☀┥│╍┓╋┰◑└╲▱◧║▌╞▗╩╝╫◟╭╒╸▦▢◘▫▘◗╂┰▇▛┭◊┥╰╒╽◟┯◎╸▚▒├▌◲┰╠╿◥┑╄┍▓┲◺┵▒◡▌┳▆▮╎┦┻▋▤▧▤◶△╆╦╰┌►▊┇╴▉╋▙▜▶╟▮║◇▣◙┋▰◤░╷┡▵╎╯◩╢◔╯▒▵║╹┤◊╠▟┌╜╆┅▔▧╼◡▽▪◻╕◷◁▉▩▿┐┮▜┛▄┭╟▐╆╯◢╒╫╅◳◨┉┓◉┝◂┐╢◝◬◃"
  _894a4bbf[236] = "╈┸╄●┆┆╃▘┎┫╄┏◃╡◑╏┲◐◽◃◴◩╥┋▢◉┿╼◠╨▞◝◟┣☀◅◪┞╦┴╜◼◦◐╓┮╍▖╚╙◂┚▜╦◘╽├▨▅┕◜▛╰▁┐┋▵◽▧┆▴╲◟┼▲╧┢▝┩╸┰┲◼▝◖╛╱◌┑╋┝┃◁◬┩╤┼▧▃▢▘▯◞◼┍┹△▭▭▴╳┯▒┝◌╘▙━◒┃╷◴◻╸◦▝▘╢◾◇┛┎┩╎◨┪◰◎◻▮▥━◝┹○┕◖◼┥╇◹◿╷◲╀┨◧╴▁◨▏△▼╰┎╜◭┺┏╘╪┷◮■┊◟━◅▙┇▽▋╒◜◙┕┾┣┆┓╜▪◉╖▬╍┢▴▀▱╓◌◔┊┯◗╧┶╋╘┢┆╍┳◷◉◆▻┘╢╩┫◢┐╄╦╚◌◲▻◳▊╭┦▴●◡◝◥◲┋┯◾╭◬╓┸◎┊┬╌◳▉┌▘┰╚▂◧└┊┭◗╣╁┭╭╾┼◙╂╫◪└╏┻╨◫◦◹◵┄◻□◤╷▱┫┇▦┎╎┚◣◣◓▿○┺╩╦▖▤╛┎◇▶┑╝▚▷▼◠╹┄╭◝╾╷◪▸╙╟┪╈╀┐◯╥┺▏◬▴◞┎┊▟╴◕┖▏╒┿╺◡╬╤▬╽╠┠▛┪●"
  _894a4bbf[237] = "▤▘▣▕▷║▇◀┠▒▇▃╀█╄│╍▐┆╳╈▁▾▶┇◭┎╯○◪◇▿┴●╯╵┾◿▼┲▔┸┫▁┋╛▰╶╈┡┊▆▀┽▧┠▢━┥└◝╻▃▣┑◽◦╸┯◳╹▪►╿◉▊╶▥◍█▽┇╎┠▷▽▿◂▿╘╓┉◘▤◆╙┮▱◞━▀◴┺╭◞◳◎╲╺┞▀┠╡╒◺▮▦┒╛▲▢┳◛▩╁┅┲◿┍┛◥▆╿◉╃╫╌◱◙╉◁▂▂◠◦▶▫┿╖┿┇┗◁┽◘║▎◫◝╖▀╂▛┧┉╧◫◽╕╎▝┃◔┺┟┪▒┮◈┲▔▼┤◤│╹▿▞└┲┿┄╞▃◂┰┢◫╇►╎▂╪╲◓◜◠▻╸▁▧┫▚╳╪┰▒◅◲▋▾┪◛▕◂╶┩╓┅╆▲╼◼╥◻╄┊▜▧◌┙◚▲▹◶┻┦►▬┢┣◹═▘┇▥◑►╖▰►┧╉╱▙╅┆▭╘◩┰╭▇┿╆▲╽◘▎▜◘┫▍▹╹▏╪▓╼┥┚┗◺◻┭┬┟◔┎╾┭┑◆▪▝▤▟◲┮╆◝▿╲▼◜═┦┆┩▖░┌┴▹▲◊◍┫◲┍┞◟◭▜◊◜◤╚╠╩┌▁◫╈┇◸▘◶◯▪▶╫◃╳"
  _894a4bbf[238] = "╜┇▔◾┒╈┶◟◘╮◅◊▩▗┯╜◮╄╥●┹┙┟┖┢◒╢▃►╲◇╠☀┷▥◜◦◃▶◾┙╢╾◱▹◹◢╧▌◂◻◌▙┆└┙▙┒◁╍☀┸╮╥◮┅╡◣║▅◷◯◎◤◄╔◸┲▻△▘╀├╳╈┣╅◧▋▨◫▥△◽┯◶╖◈╕◑╝▊◥▶┾┩┅╤▀┛◽◮╹╳◾◕┷◇▘┛▲┦◞╿┯◱▌◄╿◓◓▀▙▏╉◔━◬┥▻◽▆▰◅┱▄┓├├╾╄▓◦━◸▝╶▊◦┽╥☀╪◍△●┣╧▱╽◡►▔╊├╌◄╿▼◎╀▝╬▥◣◖┆┩╉╗◚╕┰╂△╸◹◸◮╻╒■▹◸╞▙☀┴╈▜◞╘◞┵╹┨╆◹◄◊┠◿┆▱▃▶▭◍◉┦┶◶╬◳◽╿╕┨◣┇▣◳╻╘┠▬◑┭└┏◝▰┊▶◆╆◜╺◾▵╓└╙▆┛┃▣▜◮▯┒▮▀┚▒╉◔╰◑░▕╤◼│▨▅╯╌▨●╽▄▕╩▒┬░◗╼▟▽◭╗┊┭▒◨╱◸◜▸╋┐◜┎┋┈┍╵╔═◗◚┘◾┉┯◓╙◤▃▐┑▬╉┩┨▣▏◀▭▤▒◜╲┬╈◐▨◓╕╬╉┡"
  _894a4bbf[239] = "╊╝▍▙▯◕│◠◧┠▜◿▊┉◼◳▐┯◞◍┲▐▤┗▴╩╶◲╿┸▹┾┅┋◾┩◽◣▿▷┹╟╬◌▶╨▯◮▭▰┥┱┼▉▏┟╄╽▾╭╮┎║◛├║▸┵┰┵╛▐▛◶▒▟╮◨△┪┊┦┥┆┡◽│╔╛╣░▲◳●◶▽▵◞┱◭╅◆┨▽◬┓▟▢▫◗▙◎┮┶▹◩┑▦╚┡▭◟◼☀━▄┚╩┈◓◵┠▅▫◎┤▮◉┬□╲╨╥▱╓┦◙┪▯├┡╟░▹╱┬╹┙▆◜◵┅►├◣◣┑◉◫◇▔┙◟▻▖┦┐╸╯▘┋┊━▔▄◞┬◸┄▄╭┈◜☀╙▍►◕▟╕╢◠┺▙▱◳▨╰▝☀△┰┝▴┱╆▂┓╷┰▔◚╢◞◛◣╲┌┶◅▷▞╸━◳◰▎┠▉▃┯▿╴╯┗▰◮◡┅┴┗╝◉△┛╝◃┿◊▓╗◂┞▲▢╾┅┶◣◭▪┦◍◶┫▅╕├┧▂▰◃▯◙┷┡┩◚▎▆◪■▏▦┰◲▇◕▒▉╔◦◆▔┻╌╉┞◼▜◈▆▰┖▣╆◹●┹◕┻◦▉╆◛▌┓▛┳┟▯┲▘▻╾┓┟▘▿◥╬◆▂╸┡┻┇┨╰◐╱☀╲┴"
  _894a4bbf[240] = "╞▝▃┟▶◆◐╴┹◒┆╮┺◤┠┢┨╍▂╒▂╞◇◳▩◡▰╳┃◦◟┏▕╕┱╚╵╺◞◦┙◄╫◔┿┦┷◟◾◆╎╕╊▽◷◤▱┾╨●◊◿╍║◆╉▂╮┸▟╢◳┺╄▜▦┻┗╇▗╦╨╗▻┌║▱╕╊▷▰◣▹◹┸╞▒▂◍╺▏◓╓▨◡┉╙└╱◞◣╴◾┞┑▘┃┇□◾╱╅▜┼▏▎◿◐╜▯═◽▂╱◢◹┟◘╥◯╘┻▉┉◗╥◻┩╚╜▧▧▬◒┻◿▘▀┮█◦┒┞▿◜╏▏╄┐□▓◻┒●┦◻╱┄┽◲▬▙┯┳╌┇▂▶█┺┩╩║◗▰▞◳◠◵╃╔◗┃▏┿▫▀┓◙▚┧▟┫┒╞▎╛┇▇╶◲┿┲╋┺╬┭╾◾╁═◥┝┾╞┏◍┸┨╾▵┪╃┴▣▯▯◟┳┄┰◱╘▭┅■▤╤▷◇┬▻▥╈◺╶▃▰┿◖╊╤▫◞▐◆╺╠╅╠▁◮┉◪┭▴┾◔▯┮▴▻◜▤┩◥█╫╝┠╸╞▜□◷◨◵┹╗◤◠╒╳◷☀╕┣▋▛▹┸◇┄┕┬╬╚╂╗┑╢▙◔┋◤▗╳▭┬▃░╄┬┬◓▍■╤┥□▒╺╦◔"
  _894a4bbf[241] = "▭╧╊◑◿▊◁┤╜◼┺▎╈◛▭◭┺◄┓◭◳◠◶╆◭▂▶╙◘╛◼▐╈◩◼┠◶▜╧▸◩╽╲┌▼╞◙╻◚┸▩◗▽╅▏▽▗┴►◃▻┊╘┢╹◹━┎╼◨▥◵◐◧╥◊┳╱┈╥◺╚╁┙╮┰▥◟◯┞◓┣┯┸■┈▖▨◂◕┩╎┽◥╰╙◂┦◵◵┻╣◝◮▦◮┩■╲╛▽▩◄◞╰▔◭◬◦◱╛◺▓╻╄┚◃○◞┖╁▆◎◡◍▟●◕▥▦◙╵◕▏▞▂┐◠◀▨◿╞◐┤◠◩╛▜╴▶▼╭◌▚┤◇╾╱◠┼◿┲▃▹┑▮┹▢╇║╶▀┩╳◶▤╈╾╍┟╕╳◡▤╹┄╣◨◾╖╋╃▲╖╊┶┰◡┚┱┥▽◉┢▤┻◠╺╡◼╥◆◪◢◘╿╭◧╿▛◿╝╧▼▦├╜◷┗╪◙▙┫┴◱□╜╛▆╈┵╈▮◅╴▿┃╺╈◟▷◳┾▾▚╸◹╨◎▥┡▒┝◝◤▸◸●┘▙╣╖▨▏▨◂╒▾╚┹◫┘◹╮┄╜◇▋╚┴▆╇╻▁◵◿▪▢╽╾▄┱┢▛◜┺╙◣╛╫╓┑◮┦╔▰▕╼◻┧┯▼╌◪◣◹┞┿◆◛╢◔╣╫"
  _894a4bbf[242] = "╸╗▷◸▵┢◲┶◉▲┰╅┮╋╼◩◃◻▯◵▇◹▂╿◨▙▦▛╹◝█◐◳◸┚▗◵╥◄╟╆▭▫┻◕◈◅▘├╘◅▋☀╞▃╌┟╫╚□◆╉┬┲┘╡┓▧▂┋▫◉┓▱┬◐▒╉╦◘┎●◡╮┰┓◃▩◗┦◯╅╶◹▆▻┃┿▗┥◶╏╖╛▇◰╵╄▵◜├▣◻◫◇◟╧╞┘◂☀┞╼┳◷╾◪┗◟┃┿▨▸╯◒╿╄◰◓▟◆▎▛╭▘┕◃▲┩┞╼▔▒◺╂┮○▁┎┰◶▉▴╤┑◃╢┴◛◷█╏╋▂┧└┍◡┕╪◱▰╿╲╱▯◫┿▹◨╣╡▸╍◾◑╔◧▘▨▩▱▼┮☀◡◲█╊┫◱▫◇┵╖▜▾█▵◾▶▴┭▹▚┷◳╆▓◎╴◵╅╽━◄┉┣╙▯◄┗╧▸┠▾■┪◕◹╬◸◁║┞╈╢╲▬▰╚◅▕┭◒┙╧╴◭◉╜◲┅▴┴┯╦┫◀╲┱┣◘╂◭▝┋►┶◽▛╴╖┷╁◊▥╎▧▜▹◠╨▻╃┪┚◶╁◂┡┐┐◤◔╿◩╈▀◄◜▶│▔▂╎╣┖╠▻╵┼┊◀┧▋┓◉▵┏▟┫╋◫◁◹╙╦◎┞═╚╗▲"
  _894a4bbf[243] = "┍◑▍▯◾◂┇┤┡◒╀◚◾◭▏▽◂┃▍●┐◧┗◌┽■○╮◯▅▕╀◮┕◉▅▶▖◮╚╞╚◃▗═╛└▜◶◷◽◱┣┐◠▌◨◘╬▰◪◚▌◐┲╧▼┷┸▾┘◃◫◱◟▆╁○█┃◾◨◴┅╝◦╀┲◂◑┌┪╙◔┴▹▚◔┧█◑◡┑╖◱▄╨◀◦▷▇◃▤◵╻┴┽┭◄◊▢┟╅►◊║◙━◲╿┷▞▀◦◟▙▧┝╃◴▎┧▽╿║╗╚┱▛▕┓▅┍▕┦╞▆▟┭┣▭╷▩╩╢┴◈◾◔▿┄╁╎▦▖╂░┪▚╜▼▷╢┮┴▙╳◑►◷━☀╨▁▤╭▗┼╣┹╭▗▫▒┞▬╋◐●╃◮◱●◖╳△┹┇╿╡◝▾╝◇◸◬▆╦┄▍┈◡┹╺┚┕◚◍┋╡▽╂╤┱▂╧┴╂╕█╤┠▨╧◞○◖▢◙╷◫╗◱▋╡╉▱┈▖┞△╺╭▗◡▼╗╔┯╹◃┄◗┽╴╊◌╯▨┹◓╾╖╽▄△┤▉╚╘╜╦█╨◅═◻◽╹╦◻◢╧╮█╀╵◿■▶┾◐◍█┖▎┵┺▬╈◃┰╳┈◂┸▇▼△◵╜╷┕╓╯◳┼◖◓╿┶╪╂◮"
  _894a4bbf[244] = "◵┵┆▉╩▬┟▼┖┒◈┕◊◳╃╪◪▞┧◄╿▿┿┞╴╇◔╨┒◈◂▖┿▵◀◾┢◃┺▽◹▦┥▙▼┛╽▻╒┥▣╉┕┈△▜┋◭┊◯◝▕◴◽┌◁╷╔▸╍╧▩┵☀╉▍◖╩╀◢╚◃┩┿▊▹┴▦▃◾┆▭┎▽▴▖◤╳◈▂░╭◛┕▓▍▤╎┴┴└◽┎▏◵╽◲╯╘└▽┶┰☀╍┮┃◡╎╒╄◟╖▮╃╈▫╴┊╓◁▿┓┦◝█╓▥╭◼┺◊◤◥▴╌▵┥╱╚╺╈◕┲┅▰◙╴┺╶┞►┄◶┨◢◐▥◘◐╉┞▰▐┰▻◘┭▓╼┝╠◖║▌◍▸╕█▚╇╂┿□◴╘╹◧◖◘▌◑█◛╣◷◅▨┗▵◦╌▯▦▜●╔▽║┹╻◘┢◎├╠┌▧►◶◺┥╦┐▘▭┈╖┆◍▁◫▓┼╰▸▖╎┘┦▐╒╃┖╣╊◺◛◌┯▣┌◜╿═┾┊┴│▯┖┌▫╺●◴◎┃┙┕◇┰┳╘◚╜├◍▂┇┄▢┾▱┛▞▱▙▏╹╾◒◡◺◅╽┝◻◊╃█╴◯▣╸○▚╺◊▐┮╨┫◸╇╴┨◊◇◄▶░▃◤╨▞┱▊▤◐▆◶◡╋"
  _894a4bbf[245] = "◴╅◺┊▇┶▔◶┷╢┱╂▝╭║░☀▁╶┄╕╘╛╻▾┖▲▼◦◭╟◃┴▗◒▎◑╀┴╱▷┻◿╡┒╿╁╴◊╖┍┾╀▅▭├╳═┆▧◈◗◶╳┡╗◬◨╊╧▒◳□┑▗╠◎▕╧▅▊╰◎▀┴◴◇╤╔┵▇┊▷▚◚┺╉╜╳╬┦▍◵▽▚╮◤╭╰◧◬┨╭┡┳▎◨╧┉╼├▎░◱◠▍◉◩┍╌▤◥┴┿◗╣├╎╮╓◸◥▸╞╤┯▼▸◝┷◻◎┻◀▷╻◢┿▾◿┄◖▚◟╥┯▵◰◊╆◼│◈◰◩╾▟┑◎╥◂╓◞▐╋╜◺▂▅●╽┾╶▩┙╤╞╙▓╯░◧┕╉╵☀▫╉◫◢├◅┊┒┭┺┗┄╃▽┾╏├┓◗┓┼◄◄◳┄┰◷◛◎╎◄╌▨▓◧╁└╁◎╚▞╴╾◞┙╅╪┯╠╃╆◽◁╗┙╋▄☀◥┦▁╷╽╶◉┅◂┞┓┒▪◎◞◩□┟◣╫╳◧╝▍╜┍╧┈┅╌◩►╲▊┑○╋┉╄◅◯◘╚▣▊┓●▨▞▊┈▩◄▆╰╋□╂┶┠╛╭◖◼▏◮┑┸◸◌▱▣◠▵┒┖◖◭◻◩┋╓╡▨┸┡▅░◜▇"
  _894a4bbf[246] = "◀◗▼◆◶▼╛▅┚╶┃╜◡◵■╼◦┱◅━◨┯◑▒┨╽◼▪◳▂◑┎◈┡△▛▷▵◮┤╤╍▐╕◿╣╦▚▯┽┠▍┟◨┆▉◚▀▪▯◆═┨┸╳◱▅┬◬╱╾╽┄┬┩▛▽◸▾┏╒╿▭▢╸┬╌◄◊▧┸◜╇▕◴▙▐┈▁┇╦◉┺┼┈▙┿┓▤│▋┚┰┙▌┿▹╢▨▔◍▹◳┨◱┠☀◘▯╡┪┲▦░◛┖╪╶◓◮◠▔◒▿◼╘▶○▕◻┽╵╻▚┤◤▄◑┻◂◟┏┤◛▯◧┨╶◲┩◄╄▌╲┰◊┵═◥╻╹◷▜┫◨┅▨┸┭◺┼╴▸┍┢┖╁◠┡┠╥◠◁┗║┚┍◷◭◱╩▎┷▮▄◖┵╱╤◓┵◺╻◫╈┽▤╞╮┊▻░◩▝┙▘╓◗▓┾┏◇╦╝┽┘▥◮╥╵◮▁┴◴┾▉╮▵┺┪◑▢┷▘▝═◖▰┅◖┉▚┸┙▍◈▶┠┰┤▴◉┾╇▨╡◾╢┍▛└█◅▶╁◗◕╪◎╎┬▼▻┣◾╔╂▥━┇▭┌┕╇╄△▉◜┃◬╨◣╒▭▫▋╚├╩◴◇◲╡┥▐┓▩┆▰▥╗◛┚╭□│┊◁╶┩▝╊▞◖"
  _894a4bbf[247] = "◉┋◰╩┙◱►▹╲▼╓╡▲◐◟▍╵▨▔╨╪▵◟▾◣◖╩╱▄┙├◍▮▯►◠┞╦◑┭▛◥▃┙╻◽▕◸┸┗▧◌╘▪►┻╃▪▥╘┸╕◁╺◍╞◾◬┹◟┤╯╀▪◰◪◔┎□┸△┥┘◜▥╵╢┹◧┃╴▁╓▨┖◓◭╼╓◌◿┽▲┧┭◞╮◪╃┬◬┈┿◰╒╞●╆╱◐►◯▰◔▣◑▤▂╻┗▙┽╥◼◦◩┝╔╖╏◳◺╥╿╟┚◦▆▹┰▄╞┱◖◻▤▷▌◟▰◠╜╟╿▹┧▵▰╵◠◳┙◭╘╢◛╔╞◓╲┭▛▎╢╌◂╡◰┞╕╷◁▿▩◎▌◛╥□▲╰┺◳╔◶╀━╻╌◧◿◯┶▲╄◕┋╇◒┚▘╂◁━▬◁◘┗◄▿╠◶╄╘◗╭╎┃┌▨◿╧◮┘▬╺╦▲◧┨╡┹▗┼▦┭╉┨═◆▬┄┝╣▆◉╉▬◝╥╛▐┳┗◤╡┡║◰▲┋┟┖▩┟┹◬◃┑◇◒╪◁┵┰┪▜┑▼▀□◶┪▌┡▋◮◑┸╉▗▦┯▍▓╅╓◣▣╋◪╥◇▮┒╡╟│┉▖╥◩◑▫☀◫▕◹▼╖┍◇▻┚╺┳◓┺┛┓▏▌╦╅"
  _894a4bbf[248] = "┎◱═╿┮┥╥▷▓╺╆╫┤╜☀╺╇▨◿◹◂▐┿┗◼◙▁┧◤╍┓◂╱╜◢▹▴┙╶┛┠╜┑▵◫▗▦◰◁◡◈▟┨╰◧┨┣┵┐╉◙◞┪▗◶▦▩►▻◃╻▜┗╦┧▘╏╿├▱╮┐╜◥┗╬◽╨╘▢═╶◹▶◫┝╊▹◵╳╩▣╢┮◶▯▞◀┮▨◙◸┃┪◹▏┳┲╬┌╢◭┋┬╸▨╍◶╢◧▃┗╃┱◯◘╀▼□┿┤◶▚┞►◺▕┸┆┢┪◅◴▞◞╰╫▌◠▅╿┣▩◻◄┄┯┬┿◲╏┚╭┡┇▸┑┎╭▆◁▼╾╍▖╲▵◰◆┳◓╞◕└◼◿╼◊╤◐╴┋▔▙◂┝◨╮╤┯┆◧◲┄◙◫◅◁┎▎▆┒▪▇┭◢╷▔▇┤┐╨╙┊▯▗╯╀╏▙▱┖┺◀╿┝▐╡▰◜▘┡▶╾┓╆◎◮◼▧▾╓╬◜◜┡▍◖╃◑═◉┏╃▶◂◿◨▾╶╮◓╓◞◞◴┞◊╟▪╍▃▇┳▧▜┫◔◴▣┿◖▟╚┃║┞▣┾◆▎◵▿┸▴▫╹┨┠◺┎▁┒▖◮┻▾┆◀┯◹◑◾╯▒┖◌▛┟●┬╴┕╓┙◺┈◯□┡╨◰▲◸"
  _894a4bbf[249] = "┋▦▉┙◲▹◢▏▿┄╄□▫▯┎▻└◉▝◊◊▦▦▃◨├╓▽╄▞┯╬▛▐├▻╋◢◐◮▸▒◚◰◤┈┓◥◨┐└▝╄╲◆┓║┆▬▢◐◯◸◸▛╒╕╈▎┵┕▌◽▬◡╰◅┱▇◴╯◼╼▲╵╎┈╪┦╊▴┠▗┦◬◌◈╌█┛◚◫◁┋┃┈╘◉◃┻◊◀╺▪▌┸█╃▹◅╉┅╆┩◴╞▞◁╙▣╚█◸┞┪▹◧▅▷◑╞╈┃▗╴┯┋◢╇◧╙◷┋◚▉┨◂◀▴┙┽┧◼▊◩►┕▟▻╠◧◼┉◦╡▝╖◚╮◓◙╵▮┚▽▩◔┽╍◣▄┼├┏◾◨◽▔╲┴▃╉┑▸╎╁◓◸╨▯╼◿╥●┋╣◤▔╀▅◸◰▽┳▕◁◼▰◔┸◠◭┨▣□┐┄┷◥┻►┫▯▏▄┼▦▇▝◜┼▘═╏╱╠▀◮╵┩▁▧◓▢╱▴◁┰◊◶╥▍┎╷┞┑┗╿╤╺┕┇┫◡▧┨◦├◧□●▿◸┛■◈┯╯◧┹╦┖▫┘╝┟╘▅┾◿╏▷▛╒┖◣◁▦▾│╓┍◙┇◌◲┲┱╟▽╩◻▿▟╜╨┨◘◆╌┽┶▦▚◓▀╞┹┑▽▴┻┠╡"
  _894a4bbf[250] = "▊┊▽◺┓●◽╎▁◄╏╢┋▵◠◺╬▜╙▴◔◳◶╱▐┊◅┉▽╮▸▎◂┲╴╠┌╨◷◥◍◌▒┋◩┳╇◍◟▇▼◀┻╇┼▐◃▶▵◅┉▙◝┬▩◭◽╔◉╣╂╢◐▴▞╋▿╱▎┚◠►┲▵╼╨╘▄┊○╻△┃╀▱┄┱▚◁◰╧├◒▬▿╦╠◖┊◺◑▰◫║◑▻┅▄┡▼╣▵◷▾╓▻┘╣◇╶◔▹┵▆┹═┄╆◠◗┴▍◜┕├◂╠┸┮╭┧▐┿╌┾▹▣▷◕╵▦◡▅◛◂◗◦┏▎┟┶▇╅▗▧┬▒┶┖░╾┞╿╱▀▉▐▻◰╺▁╶╲┈◗▵▰┚☀◺◄◊▸◁╁◻◛◭╶◲▓◧▚┃▒│├╻╘◉◤◘╲◶☀╭╫╱▛◀▰◫╳╶╦╹◴▙◇◡▲╹▒╟╆┮┊╨┫◲◅╸◎◶◐╄◡◥◽┍▸╓◒▄╈▽◓◞▀╹▔┧◨╸◼┖╹┪┭╂◶║◝╾│◼▓┨▝▟╮▌▽╯◗┢◼┢◘┦╌┮▄◅║◛◍┚▐╢┯◔◝┄┊◭╪▭╜┸▿╤◽◊◥╺▙▊▘╵┫┋▞◥╟╮◝┽┲◈┙╉╡▶▝●▩▖┻┄╜◣▅◛"
  _894a4bbf[251] = "┹◊┷▏┠┶▩╞░◠◎◞┗▶│╆╲◚◐╛┝▆╴▨┚◂◩○╿╎▊┛◽┥╤┃▊┄╵▐╟╤▄┫◭◝▾┼►▅┰╬╵◥┢█┨▊▟▥┍◦╅▿╡▿┐╚┳▤◪╘◲┣╬┽╋▖□╞▸┑◖►╪▱╇┌╆╼◍┢╈▜◬┅◝╴▘┓◽▒┐◂◴▞◢╪╧┨◈▶╎◷━▥◈┋┽◎▬┨┆╍◍┆◜▧┩╆◓◂◍┷┹┦▝▌▍╱┢╃▏┲┚◱◬◶┦╭▢┠◉►◚┛▽╊┼▢┃◊◨╣╅╋▌▬◹┰◮▵◃◼╃┷┆└◤┷▓╋▧│◵◣╨█┒△▗◓◶┦▃┺▌◟╫╖╅┝╨▮▚▗╾◔▹╁▲┼╞◘▃╶┘◴▉◈◀▱╳╫╶◼╠┗┖◈▘▙▹◟▦╸▘╀▨┹▇◊╣╧╧▪◵┦╆◧◗◎◅◯╍▴◯┳═▉╢╴◗▾▗◔◊◒╬▇╟╨▇╊▘╙╤┖◼╖▩╞╋╏┡╺┷╿╼◆▀╿▢┊╩╢╹╱◊▦║◳◓▃◱╃┩◸╷◝╉╳┉▮╷◉┸┛◁╭█◄◗╒▜◚┒╤◉┸╛┿┄▵○◊▾┸▃◱▱◑┥◀◠═┩┓┬◌┨╼▵╵"
  _894a4bbf[252] = "◚◠▍◗◍╫◘▷◜╕◓▹╀╥◁┦▻╟│╴▲╰┸┍▇╲╼◰▢╠┥╖┪┰╾►◢╶╽▄┻◮◱▪▃┚┌▞▍╇╊┄◊╇╪╎└╼╢╞▓┞◤▉┲▫╹╯╾▷├╻▐▜▁◯╻◃◥╱◁╹◯◶┘╢▖▃▞△┸┷◐▍┪△▇┛▁┇┻◶◀◉◵┰◌▝┒▗◈╴▟┣╉┏▏◮┳┙▨╘╍▀▶◿╤┅☀▸╠┥▕▒◠└▪╙╊┿┪┢┓◻▣◊◶╕┪┓▒▐┵►╃╭┊►◸┓▐┵◼┪╣◦┢▄╅◎│▂◲╙▮┿▤┾◘△▁◼◜┏▇┆┉◯▜█┹◠├╯▶┗┦║┗▝◶╉╿◇▷╾▬┛◯◼●╽╚╟◷╡┡┧┙┼┱▄◩╭╣╲◣▰┝╒▼┴▂▒▬◧◛┠╲┏◯◬╊▝◷▞╎═╦◄┆╄╝┖▍▸┛▬○╔◥┎┴╵┐◡╠╄◙╷┥╇▉◃▂▁◫┧╺┃╟▝┧◊╔╆╂┙■┆◡┣▝┒▀◿━┓┌┼◕◵╽┩╛┬╪╠◰◞┊◆◗▨└╽╭◭◜╼╭┵╡►┻╮◁╵◃│┃┐╀╳◇┮◭▀◘╊▞◟┘▷▗▞▅◙╍▬►▻╴◗"
  _894a4bbf[253] = "╾◪╶▎╕╕▾┕◞►┎╴▆║◞╅▭┭╿◈┝┪┣╳▎▋╱◅◀▭▅▨╬┰◲▏◺■┑╕◝╉▍━╪┡◧┦◒╊◗╣┦┦┬□◁▯┑▷┨▋┼▔┳□┭◵◕◠◖►▵▦╀┴◗▏╗▞□╓▦┋▟▲╱╰▮╌╤╳◉▎┏┊◭►┕●◉◒╫┯◕┧┖▶▙◇┒╙◴┴╼●◜╪┥┗╍╛▧▱▏╊┆◴╣◎▘┃▰╜◸◱╔╗╛▧┚◌╇┳◟□┳╔◙┟┬◓╄╭▃◥▩┩╔┊▔●┕◂┾╩┍◇▂▫╳┪☀▲◞◚┵┊◧◌▸┴◪▨╯◣░┽▊┬╇┖◣▦┬◩╹╭┥╬◙┇◡┿╚◻▵▰╊◭╭┻┗┢▱○▴◃┭▼╺◩┭◓▏◶╴◀╎▀▂┙◺┴◂▪╝╘◥▂◕┥│▓╫┧╨▚▱└┦▏▷╞┐▵┚╀◠┷▽┴▽▲╘┣◘└╃◀└┰━☀☀┿▦╍◌┒◒╙▌╱┱┙═╜╵╬▏╜▸┤▰◫▀┮▞◒◰╹◿┗▢╲◼┇┎┬▴╔┎╝═▴╲◴◇╒▿┋▞◣■╷┑◸╫◺┡┙┕◽◕◐◢┰╚▰═┣◮▕▖╠╞△◤┲╠╈◩◴"
  _894a4bbf[254] = "▞╳▲◢◃◑◸╒┤◐◾┄┯╞┫╞▔┏◾╖╏┣╇╻╗▗◳█┽┯▯╉┷╄┭┇╎◉╵╿╤◤╯◮▘┃◬▀┱┅▏╔▪▮▗▆◻▊┲◡┼◯▾╎▭┊╒╢╌┮┹◮◞╜▤┬▋╺▦■║◃▼┶┉┌▝╏╻═░◚┑╦◚◄╷┵╄◱┟□╤╞╷▄◎◆╶◖▆◲▾▐▪╿┗╋◳┳┗┴┉◀◝◜▞╮╼▸◥╿◟╉○◙◢▸┻┕▆┒◾◄◦◴▹▁▏◫╛┩▐◵◵▭◐┻╜▔▋▾┦┍▗▒◈▌┄┛┻╷◂▞╘◀▞╇◧╶╻◼▃●╦▹◓╳┥╰▝┞◫▮╯▏◸╢┅◮▥▜╕▾╎┊┡◹◜◗▥▩╢▨╅◅╘╠┅┢╷▀◟◯◡╭┪▸▿◠◘▉▭┓╴┆█▌┲▂╕╛╗╏◬▞◨┙┠◩╥┶┴╿◣╪▊◠┅╗╴◑◶╆╅▷▲◴╕╦▁◊◦◊◶╚◃◬┅◌▁◆▍┰◰◂▨┻┤▚╈┲◁┌▹╰┆╳┙◮▹┨┓╞╭╋┻▋▟▻╀╵▌┴═┹◜◸▚╭╎╷╤┺┍━◗▴▹┺▇▋╼┏▟◗┠▆◽◺◒▧◳◙◹┷◗◧▿╅▾║◜┍"
  _894a4bbf[255] = "◛╩▟◕┯▹◀┊▄╬┺╝┘◔◠◒┷▼┴┥┃┦▶◾┉◞▓╡╢▓◂╆┋◆▗▍▱╘┶┶▨╴▅◑┍◟◍▂☀╪┸◓╾◍◪┞◠╔╣◕╞╙┬┷┊╡◔╘▏┴▧╇●◔╷□╂┱┥▵╊┼◛━▇╾◳▊╡┦┅▛┥◮╰▞◅▏╦╥╩▄╁◠╵║◷┈◆╞◝╞▐┶▨┊▖┹━▬╎◯►◍▹┾◵╻╦╧╝┆▻┷▿┵┼┺▧┠┳▤╽┿▎◻┪▂▅◣◐◡▏◛◦◶╿┸╢┻▖▰▥┊┃◯┡▫◾╕◁╋╋╟┳╵┋┍▻╡┃◈╓◂╒╠┨═▚▅○╮◠╩▀◰┥╽╁╷┣╵▨┘▙┛◦╔┙┥▃╶┝◐┿╱◨◹╿╺┚╮┉┼┰○◌▴╙▓┺◴┪┾▜╟◙┝▓╣▙╇┒━●▩▉┸┃▗▀▶▪┭└╀▾┳┧╨◃▻■┣▭╍▪◩◈◪┾╱▶▲┣╰▄▂┩■◠┊◌▦╄┥◻┧┙┭╖◗▞┥┰▥◸◧┗┽╈╊▻▱◒◜◡◌┣◚┢▏◗◭▎╤╉◍┻◲┥◤┞╮◦◞☀▐▢╦▷▣◛▌═▾▏▜╹╮□┰║╓═╈┏◤◎┗┴╊▌◼"
  _894a4bbf[256] = "╸▔│▦┤┺┥▗◿◱◳╥▏┱◨┍▘◺┋┈◰◤■▯▃▽▶╋╻■▱┇┽╳╪┪╒┝╀◾╘◇┡◐☀╩┩╰▀┇▗▲╃◍╙▪▨╚╉●▉┍▊╎◽◸◓▞╛█▖◬┢╟╛▒┓◷◐┧╠◗╮┙╈╞╨╙╍┳▩┕◚╓▧●◝▂▼◞╍┦╱┿▛▞◇▀◠┞▾╚◈┊◣┣◐┑┮┢┫╍╌▱◝▒▘╡◫╮▥◣┋◶╵┏┢▦╤╚◀▘◊╚◥◤╕▓╏▦┾◖╲▹▓▾┚╆╏═△┒◿◠◤●╼┓◙▊▌╥◮╊┵▬◇◞▂╫◧◙▫◹╨◇◗┺◱◗▿│┕┰┚▰◥╒▙◥▋◙┗◝╕╍▱◱┋▞╝┣┊┌┓╓▀▆╣◑╄◙◘◴╢▔◘┼◐╩◕┇◭┷╒▎◺◌◒▣┑▅┊▔◳╍◑▏┻┮┾┤┓▁┹▇╦◭┽┮┬◶┐╚╆╈╁┫▛▙◡☀◁┌┭╞┲▤╏╆╞◟╋╳▣▛┕╟╬◮◼╬╎▸╆■▜┟┗◵╢░◞▓┑┌◃◲▓▲◃┍◶◉▀▸▦◡▘╣△◦┮╦▵◌◡╂╙◂◡◇◬╫▛╅┦┩▷▵▮▇▴◟◫╢▴├╿╚◇╓┽▃"
  _894a4bbf[257] = "┾┓┟┗▞╉╊◒╮╈▭▙▣┫◗▲▢◡▻║┏╦┗▕┑▷◄┸┦▋┥╚◀┩▎◚▢┫┩╍▎◂┆╵┐▭┘▕▽▉◐◈┚╶◸╩◦╄╋▜◈┸◵◶▤╚▓▉╞◹╪◀▾▋╇▁║╁┹◩▕○┲╍◹◩▐╇┴▲◒◣┪▣◂◛╀┛▇▉▔╻▏◛╞▯▃╥◈╰▊▊┺▻┴╷○║▎╚◍◟╛╝╍╷┏┓▷┈╚◑▉╀◣▥◴┐┓◒◯├◮╈◁┹╟◯◓┋┏╩╂▥▵▍╟◹▎◜┿┴▽▒▍◜├◭▲◼◉▦┇┶☀┞▤┯◥▍╊╽╎▥▸╙█╬▯▢◔▩▢┅◻◻┉┡┡▜┇┩╮┸▔◞◱◨╡╘╢╯▶◉◛█▵◺■◰▼╣┞▆╞▛┺═║▃▲╥▲╸▹◌┺◖◷┱▊◾┧◞╘◎╏◓╷╺┲├┸◠┘┎┥◺╹╴▮◝△◫╨╼┴╹╡◒▿┬┚◥┌┕▛◒╰╶◈│┯═┓◵┟┇┴▥│╝╻▊╻╚╷▁╕╦◾◐◨╪▽▞◸▁◯╲╖╿▔△▣▴□╖◮╣╽╎╀┯◤┲▩╉╴▌╱┇▧▿┛▽┤◮◀╂◓◛▵╿╨┥▅┲◬▸◚╢╚▀"
  _894a4bbf[258] = "◤┃▄╗▌╿┫▢└┍◵╣╾╰◢╳▤╥▬▻▨○┌▹┆┼◽╭▒╚▏║◰╞║┘╄◡╊┬╝●┼┉◗━╺◮╋▷╋┖┠◣◱▗▽◀◬┕┆■◔◁┞◈╉╋△▽◂╮┩◢╀▓▥╝◒┍╅┼◛╉╘▇╇┷╔┈╷▫▇╴▘╥▲║◀┪╢┒▞▤┹■◂┆▮◓╩▋╺◗╩┚╴◒┊┴╪╞╆◸╯█▥◴◽┳┞╯◁◥┚╁▄┰▒┰┿╉┑◓╯▢▐╤▔▿▤◟┴┴╛▝╯┋▆▦◗►┉┺▧╜▣▽▹◩╽╧◲┥▒▻▔▋▱◁╍▂╷►▾◱◒┄▀△┈◥◂▪╯▿◭▞◁◰◒╪◠○◓◼┦◻┋▛┑▘◷▆╸░▹╈┾▍◮╖┵┍▜╴●▔◪▃▊┟◄╫◘▆◬┑◊◰◖┰╃▶┕□┽┑◮▂┅╧▣☀▁▻╢▅◛◑▨┵◜┺◿▿◔◳┘◬▻┖▩▞▟╠▓╒╫╠┖◌▝░╻┉○┚┒▜╀╉╓▻┞▪╳╮┫◱▚┡║◧╕┵═┽▮╇◫▯▂╖◡╪◿◓◷╽┌╃◝┤◂╘◎▥◰┹┮┝┪▅▝◊▉▴┧▕▪◳▋┷▩│┱▹╿╢╇▼▘┴"
  _894a4bbf[259] = "◖▿◿━▝▜═▀┨┱▶╪◨▲▖┢┅◉┧◽┉▕◆╁╌┞◵┠┟╺▾╏►╮┬◆░╯◨▗◾┤▏◳▃┅┆◲◮◊┦┗╸┨╤┺◬▨╿◟╛▮╢║┓▚╊▁┍▏┡┊┙▔╚◊┫╇╤◾╔◩▟╌◁╜△╨╢▄╥┖▧┯◘╚┡◺►▀◂╸╨▩◴◢▿▦◊▰▐▛◗◃┻◑◨┦▌╝▱╴┃╧◼╥╜╻┵◮┫╥╰╧■╚◪╧╏╬▙└◙◬◯◬◐◺◗┆┧▗◾▦┌╬└▛┅╓┱◙╇╠◥▻▤┙┑▓┒╮┻┘┦◚┉╿▖◅▤◸░◵╄◽┼▿▒▸▍▹╗╍╝◾╵▐╝╣▹◿╺╹╆╯╈╚▄▍▸◀┒╊▄╗┌╪◁╛╁┷┷▴◺┈◐├┟▬▢┪┤◽▚◗╢▧╯┲┗◧┄▯╘┈┠▂┯▹▂◴◻◶┡╠┋┞▄◍┰◛┲┼┉◊◺╖◗▚╕●┵┛▧◢■╽┾┪┕┉┚◩╸▝╋┯╵◜◳╤◞◚◳▦┅◟▇╸┉◉◺◌┹◖┯▂┳▕▤╲▤△┶┋▢╌┑◹▟◱╳◣┏▟┐▢┷┟◳◥▬▪┷┃╙◲◺◒▉░□╎▥║◗▗◖┐▴╵▘┻"
  _894a4bbf[260] = "╍╧▒►►┺╱╁╥╥▶┖┐▱┫▻┯╏╺┉◛┮┟╟┹┙▆┪◷┠╟◦┋◘╶▼◅┌┭▻▜╸▢▄╂╌▩╕┳┮▎┏▼╳┑◥◂◂▒┵▣┣╈◾▲◟◠┪│├┯┚◩┍╚╴┣☀┤━▰▽│┌◟┖┢╷┳┲▅◘╈▀╼╦┾█▒◍┷◕▼▘┨◞╞◻╗▝┹◘┦╘╡╌╞┮◰◲◆╴▰┄◱▃╓▦■◁┟└╊▕▾╼◶╃▷╵┭▽▊╝┇◯╶┯╽◶◞◉◻┲◜◒◭▴╿■┽◊╖▯╮╯░▂◁◭▂┊╡█┊▀▬╜╤╾◾╴╋◙━╴╁◆╨◄◂╎◸◜◌◮▎├╋▜▒┙▧╧▷┞◘╍╗╜╧│┆╞╰▵◿◬┉◞◝◕╰◘╿▵▼▾▐◶╴┎◲╰╉▫◎┆◁╈◭┟◴┗▶□◛◻╳◥◰╤▭◷◼┘┈▞╓╪╣╢▿▣╰◼┠╒╔▀┷╰▗┎◽┯◖┑▒▌◮▼◫╽┒◦▼▋│▚┼○◼╋┦┃╛◡┚┚╟╾┒◑☀▜╨╮▇┄╼◁◬▨◣╌▃┺▉╱◖◲▫▢╮╷┳═▃◟◁┇◖┸◛╧●▱▀◚▹▌┬╚▻╱□◅◨┧┱╏▖╞"
  _894a4bbf[261] = "◙▘╬◭◎▗▛╦╍╂┢▔╿┭┣◛┣▚┤╅╨╥◩═█╅┝▞◾◩◫╌┷◴╙◼▯╰┛▃◹◾╗◴╳╪▔╤◥┯╻┬◇╵┝◗┇◪░◈╰●╪╤◎◚┙┱◑◢┥╄▖▿╀╩◦╧◱▀◫╡╼▮╏┳◤╥┟┛┛╂◸╙╨┕╬▒╞▀┋▙╥╀╶◭┪┾►╳╾╋╸◅┅◗◧◾▪◲◧╜╦▫◉◮◐┚▒┷┊▜┆◺╓┗╽╖┬◼╿◆◥╣◢╒◧◹▛▷◠╲▓╋┰◜╧╰▮┴┲▬╪▱▫┆◎▯▻╾▇╘╭┊▕▻╉╔╟☀◖┎○┞◟╚┢┠┎◧▟▬◃┑▃◴╴╶╳╗▁▣◆◌◍┾△◬◒◠┣▷▇╲☀▾┣┣◇┉◁◓◐┭┨╙╂►▦▋╋┳╖◎◈◸◦▿▶╈▎╖┪◯▻╉╾□▽┧┖◑△◾╪△▻╈△◣┫┚┌◒◛└║╊╃┊┱┋╉◵╸▷╙◅◵┣┅┤╔▧┨┏┐┄▝▧▚┵◊╼┠◊╎▁╰◚□▉┾◒╚▖┡■◯╛◈╋┆┦◣┿◂▀░╛▝▆┗▦▏╒◚◷╭◲┲◗╕▣┴□▴◎▇◇┟▽┰▗◟▆◥┰◿╋┕◈╊╚"
  _894a4bbf[262] = "┨◢┄◼▘▸◵╆▙◕╼▩┱┷◖┎▯◼◖◵▥┶◊▌╕┺◙◴▹┻▪◑◵┾▋╒╴╝┃╟◖◬┻┠╓╺╣▞▋▲▜┥▫┇▕◜╧╰┵▷┣▝┢┺▚┉▨▦╚▞◉◘╚╴▻┐┾◇╾◽◽┇╟┽◮▕╏╎╡▟◲◄▙▞┝╇◿▚◿┘┭┢▪◙■▾◸▄┷═╢┧╕┻▊▯╵▇╉◷╬◨┸╮◇┴┧◺◅┿╂━╟╧╙◓▁◫┊◅├╆◑▼┯┻╕▐▫◚◲┸◖◥╞╶┳╃▉◛╝┭╁▯╮▻▸╧◚◖▎◅▃▩▎▕╲┛┣╅╡■┅┙▬┌▙◥░▲△╤◫◳◼┵┯◭◜▷╖◚╏▩╝◹◒┙┛╾◕┉┼▤◿┥◴╃◅►◠┆◥┩◪┓◽◮╥╹▿┪▤▨┉●◰╾╨▍┦◼►┥▱╶▥◦╒╞◚┗◊╄◲┸╾△┨━◳╽◃╬│╒╶╁▃╊┶▂┢▜▼▇▶◶◸◼◔▫═┬◀╵◆╣◭╅║▏╛◶▵◥╹└◧╰▯▂◁◑◉◽╢┅▉◺╬╜┮◥■▤□┝┉┌▐◇┉▷┻▀▼◲╁◐┙◑╌╹▻▽◐╙┙╾◊┧╟█╎▁┘▎╏▙▎╲╏■"
  _894a4bbf[263] = "╁◭▊┅▣┑◜│╬╪╆●┃╿▱┟┧◝▘┃╖┸◧◉☀╣▭╹┙◨╕▫◓△┊┝▐◖▗┮┏┧┡◼▣┓╹╡◩◤▶╱◿▏┺╅◦┫┞░┍◛◎┳┳┊┢◌▀▴┪▣▛◯◉┆┃╸╊╺╽╳▆┧╵▀┌╬│┚▔█▰◚┫▔◄◴╜┸╓┶▫◒┢┑◄◔├╲◟▱◷◉▍╎◯╛┖▼▾┱┚▴◨┄╸◯╸◠▙┾┝◧┖┊◑▉┛╦◛╯▙▁┗┹┤┟┪◒▿╖╯╌◧╿○■┤╠▰┸┮▱┊◪┚┞◼▏▅┑◝▕◆▿┦■◶◎◚┴┇▝╗◊◰▣╯┐╡┮┓◐▽┣▲◘◍◃┾◿◴◳┐▘◶▞◸◪└◂┉◃◈▻◆┩╧▣▿╺▴╝◴┯△╝◓◱╪╝◊▌◭╎╄┆▏┰╢▟╁◑╷╒◁╍╞◮╱◠◪◔╍┑┛▗╏▽▮█┷►▼◓◀╎▧┇▆◤▃◎█▤▿▕┾▾█╫◜◁◳◲◟◈▀█┩◃◙░┯◔┌┼◢▹○┰┍▯▘┏◉▮▸╔╤┙■◢◰◲╁║╍┼◝└╯╊◦▌▾◻┷┡▼▷╠◮◭◪╜▻┢█┽◓▇▫╹◈◟┲╷├┷▤┛▐"
  _894a4bbf[264] = "◴▀◽┱▪◺┼◢◛◎◗╻┰▜┠╴►╪╧◧┴◥▹╆◒┓╵▴═▌◼╰▝▛┗╩┙▰╩▆▓◑╜┤▹╱◪◁┋◒◛▂▰┎┗▚╭═◠◖╼▗┗┎◿▖▥┸┃╧╦╉╭┰┇┩▍▓◨▧╣╄╁┉◌┑╗╎▅┿╘╞◶┓◮◑▢┐■▔◬▊▞╊╘▉┫◴▿◧▲╔┽╭●◚▷▮┶▶◷◴┹▌┆┢╫□╾┾◔┱┛┽▅◗◖╬◞◍◇┪◒╵▻○◃┛┨◇┉◭┖▾▃╀▉┙◡╏●┇■╊◠▋┻◷▲╠▄╚◂◶┼┦╶┮┺╔┗◬┫■▨▶┛▤▚▛┸╃┬◟▞╛╅╋◧╷└▿▣▙▭▍┕┎┶╸╈┾◀┏┴┦◭╖▬┾▏╵▃◹▒╪◪╲╅╉┅┦◾╻┕◲┖╌◪╬◟╓╘┑▃◫╆◰◤▭◓┼◠╝◚┠▟╶┾╯╀┒◭◬◅◯▜◛▵◟◭┢╁╋▂┺◭◵╊┆╶◪┓┡◄▸╴┿╂┚◤╬◩▨┚╙╘╷┘█◬╺▴╭┐◯◸▹┧╵┶◵╒◂◜◔◕◉◻┮▦┠▀┧■┡▹▧┐▮╠▽╧┚╃╈◹▍┳▮▛◥◼◄╁◧▖╂►●◨╜▝▝"
  _894a4bbf[265] = "▫╾◧╥▫▉┐▱┴◈┙▁┉▿►▤◯╣△◤╺┽╈◯┶▹◆╰◱◃┒◘▿◥┭◕▴┱╡╟▭▸╟╨╔╻╤▪╻▙┾┶┈▕▀┿┃◆◆╫┹▮┣╇┛▜╮┩◿◬┮┓▢▼▴╹▥╨▤╜┏╞╻╣┚▉▾╎●┾┆┳▟◱▨▥◾▩◒▘╭◘╫╋◜□╰╡╥╉□╧░╀▿┱┲◮▄╉┒┪┹▞◯▇╶▊╍┈┰║◝╨═▌▰╮┉┩▩◜┾┿├╌▓╢▸┙◺╨┲▴║┊▀▲╷╘▂◆┢┪▌▨┕╟▏▌◂○╞◻▀▩╫▰◬┡▘◚├┿▸▥┗┳▷┉◝▝╹◌▫◓┢◣╻▦▵◥╊◍◖╎┞▿╫▾◠►╕┣╚┷◎░┦╏◑◉▓◒╽▋┐▣╀▃┩╴┝▰╥▇╌┇◡◻◖╒◙█▼▨╖▼╦┷│┳┦╟┷┱┞◃║┐┥◌▢▣┱┗╺►┥╖░┼┡╆◩◄◢╲◙◬╨╘╅╿╱╨◑▆▷◻◥▯◑▼╊╍○◸◖╔▍▚▵◠╼▗┘▂◤╨◗◧╋◓◴◄┩└┰▟┒◲◁╂◘├▀╜◦┿◱┚╜┰▓╮┗◁▍╲▂╨╍┍◽◀◭┨▴▩╰◦◧◟"
  _894a4bbf[266] = "┕╬━▶┘┯┺┳▞◙╞◼▮◮◚┭▭△│◆▖┾╲╄╖▯◯╜┠┉┾▚◁╝┟◐╚◍╨╯┑┥┉╇◙┆┓╽┦╁▗┵┓╷╢◧◰┞┈◫╻◷▫┛╫▴╒┦╻╊┃◿┑◾▟╂━┟╋◜▙▋▅◅▏┼╾╦◙▘├▧◨╊┦┗◙┘╗┃┱╱┒┾┙◉▰┎┾╣╼╙▲╓◳┣◭▐┷╺▪◲╼╁▜┚╯║└┇╶◺╍┾◑┷◝◗█◿◧╀◤▴┕╙□◩┆◘▗┓◉◰╚╵┱▕┊▜◛▬┵▩╦┄┇▸┭╺╋▞╭┅╚◕┏┏▃╽╧▟┙○╴╩┻▍◝┳│┶◢◌█└┢▋◌◕▬╋┗╴╺◈╪┃▜◉┎▙┸◠◻▝┶▥◖◓╒┪╀╢╙║╥▾┊╶▻◼◾▝○◶◳╾◹◜◕◠▒▛○╃▁◺◳◙╬┾╪╵◬◵▩◹┳┈┍◚╿╬╆▅┖┢┥┆╏◺►◹╖┸╋◊╔▃┌▶┋╹╋▥╪┅▤╥◫┲◢╙▍╊╒▲▿◆╎│╯╮┛┓►╼╒┇▩╩◃┐┣╔▷┱┩▦┦╇└╅◃┡◄▗▉┖╒◍◐┄╻◴▎▤┇☀┟▩▯┹┗┏╭◑╸◊◨╼◶◮"
  _894a4bbf[267] = "▵│◍═▨◳┃┠◊┝┛◗▜▗▜▚◄┗┬┾┲╞┟●╰○╇▣◑◻╒▋◚▌●┥╃◰╂◒▒╜▟◞▔▾○▮┐╶◛▊▉┰◷╧◨◩◱◄┄┟╍┺●┭┇╜◻╁◪╒┯┘┡▉┮╲◻╶╚◡┅◢╲▷◮◅◻┍◉╂◉┩◝▂┬◣◰◎┏╛╮╹┥▁┩▢╧◖╩▯◖►┣╞▎▾╩◈╖╛┑▣▜◩┴▫◤▽◥◒▂◩▍┒■◤◫▐●╽╍╙╣╂┫▩▮■◷┭┄◄◤◅╞┵◰┥╹╄◵◽╭┐◭┬╈╩━╿▦◩◷╃━▝┷▔┯▆▗▌╢▲◅┌╂╈╄╊└┶╧┽┷┐┳■╾┆◹┷╡◭▶▾╰┨◖╝◁▽▷╈◑┰◧╣╈▂┽╗╉╦╪◙╞▯┓┫▄┭▍╤▟┭◑╬┄◁╮◙▹┷◘◾┇┄║▖│◜╮▫◃┝◰╧▆╫▚╳╅▄╌▿◅┏┣▿◹┅◽╬▦◎▗◢┆▥┴░▅│┳┗◝┧┸▾▗◱▿●│╾╊╧◃▇╩╠╎┅▔▧╔┛┸┇╤◜◼┸┦╬┲▧◼▾╊┌◾╧▙╍▟║└◢◻◚┵┛▫╃◟▓◍◑┾▟┞╁┬◤◩╽◢▬◽◁"
  _894a4bbf[268] = "┨┬┃▛╰┩◈╋▢╿▹◆┪╣╅◷◾◹▦╲▭▗╀◇◵◀┠╼┴┥▰╠╔╵◦┟╰▆◳◤◱┃▂┡☀┫┟▛┃▮▃┤╥┓◍▇▹┧╿◑╼┥╿◧◫◤┑╾◃◂┝◈▄┕▗▽▄┢▶╆┻╲◈◁┛▻▧╉◼╴╹┬┈▘◟┻╫┒┭▀┨▐▙△╌┢◇▋◫▲◮╇◞◮╬┦╋▦╃├▩◲◾╡└▼◢◑┃┳▁◶◓┑◥╀┬┤▱▉╡┇▎◶╇┺▉┘╗╺▁┛┛▂┼▏◚▓┍┿╘◁╔╀▹╊◗┙╵╊╦┲╇┇◷╳▌┽◾▧┶┟╈◣┓┌┇╽▛┥╹◑┿│╢╱▒╰◌╬┶◮━▉┲◬┊▛▫▃▖╲┗◷◕┫▐╲◮╄╲┦┮╿▙╶╣├┺▋╯┰◀◲╛╞┿◰┶◘╁▍┰╨▇◞◧◎╈▝◙○┝◪▓▱┤◝┃▝◲┩┪◬┯┧▩▷╈╩◹▦┚╉╾╺▆╆┃┩▧┤◓◨┕▟┣◼┰▢►┞┒┉◱▘◂█◶┴└┳◔◓◍┾┴┖╶┮▛◳├┬╢┌╾▚▸┅│┵╃►▼◦┶▁◮┎►┧◈┘├━╟◖▊◉▉╹◣╌◴╍╵┧┛┮◕┌╍◁"
  _894a4bbf[269] = "◂▇▨╢━┈◕▿┶◦◞╽▓┈╉╴╛━┑┃◻◤┚┕┇╖┙▋▮◷┷◣△╾╳▐◉╛◒▏╔┑█┱┺■└◉●◷▭╓▭◰╸╍▆◗│◘◘▶◃▫▶┍◓▬╬◺◾╡┮╉╀◽▨◭┽◼│┺┫◇╩◣┝╃◚◎◦╽◜╵┏┃┺┖┥┝▒▲◦◴◿┢▪┑┍◽■▻▂◀╜╸╳◂┾◥╕△█▢◛┲╰▊╀┏█▞╘╠○╚╝◷┈┃◛█╷◶◗◣├▸▐┋┰┙█◧┪▐┰┨◡▀◶╢▆▝└█◆┝┴╖╜▷◝◮┪┻┴┊◬▔┠▭▘▅◡▟▶▩◙◮▱╊▸╌╽┋┬┌┩╷═╟┏◯◫░▶┠╿◼╒╉◜◯▔▁┲┟▣╀▇┒╂◳▨◬┢╺◀◛▍╽┡╓◻►╜┰◒┍▮◅╇╜┱┗╡▯┼◿◹◭┅◎▤▋╸▓▯╳┥╀◤╮╾◞▜┪╔┦╁▄┟┸╈■┟┽╵◪╘◺▥╖┚┪▄╉╯╇┙▚╦┼╆┾┢╎═┵┿┾┲◑◫┹┯┰╻┃▟▮◇┗◚╆┃▂┷╄╭╽▓◃┅╮╸╎━▦▝◭▎◖╠◓▀☀◐┋▵┐▦┻▒△◱◄┆◡╯■◚╗"
  _894a4bbf[270] = "◒◈◉▢╎╝┕╱▚▰◐◁◛▼╧│◑◷◧┹┷╴◢▬▌╁┒┚╖┘╘◼┅▚╉╏◰┊◤╄╔◰┮◎╠┫╖┆╈┱╳┶▙╏▉▏╸╛┵┓┎╫◬◭┺▸◈┣▥┗┓╿◫┚╇▽╂╞╤╇◦╸◁╁◦▦◴◲═▷┓◆◗╇▵┸╯┃╟▣┤◪◪▫╝◦◽┙▁▁┑┯┸◁┺▰▯◇▌╏┦╢◩╲▓╉╤╳╩┄▮◸◘●┴◦░◰◕▧╲▞◦┌◙│▃█▣╯╤┑╍╁▝┗┌╮▷┆┸◎▎╌┡╚◭┧█▜┳▋░◸╽◛►╊┚▆┾╱╱╸│┱┤▎┟╰╶┻◔▟┷╽┹◆▲◂△┨▻◚╚◇◼╈◬┲┭◳▘┠╪╺▢◧┹╼┢┙║┬╭▾┩╟▧┬█╟┪╢╲◐◦◭◂╓╘◄┡◛◫►◽╺┨┽╿◉╗◽◒╫╂▤╉▂┳┸┲┾┨┏▓◠╚┵┴▾╮┾┡╣╈╮╾◎╱◅▙▘╨◍┹┒┧┤◻◞╶◝┍◻◫▝▪╵╜░╼▶▋┓╏◉┎▙╄╓├┺◃╔▬▂▒◖◺▂╞┬◺╈╅╗┡▵╜▌┨◘▖╞◄◄◅┌╙┥◨◉◟◗╶┰▪▻◍┤▂◆"
  _894a4bbf[271] = "◫╁╞╞╂┦◔╣▘◽┑◃┧┲◛╢╔□◒┱┦◅╣▙╧═◗◒╕╨╅╽┕╮┄╮▋▷◡╡◌╾△┗┣╗┿░└┪▇┟▨▨◭│╞◈━▩▞╥╌╰┮╬╞╁╆╄╋■◸┟▣◪┳┿▢┠◖╦◨◇◶▦╊◍╄┫╩◫╌◓┯┼┚┘║╇▄┥┕◧┦┤△▙▾◘◕┋┆▞▸╽◴◭╤◇◗◷▬┙╄┤◑◀┠▶▚◚┵◛◸╙▉╩▋┳▸╔╥┌┌┌▆◙┰┶┸◭┣┫▄┯▆▩◕┢╺╓┣┑╮◳╅▅┖◻╎◸┳■┐◵┬╯╉▒╄╨◅◣┦▁╊╯■▝◈┳◚╿◻▤╪◄◪◷┳╮◭╱╄▅╴▚◅◰▾▨▟╢╯●◐▂▲◝╩▙▣┗╶┙▽◹▊╿┎▱┸◁◎◔╫╩▅╅▄◈▂☀▔▂◜┷╲┸┋◞╨◍┨╳▵┭◴◹╻╋○╟┮┏▚╣╰◓▚▚◀╏◮╒◀▖▣┪◿▊┌┦╴┵▅╷◎┚◼┿▹◻◧╪◴▰┍◀▐╳╮◈◲▐▻◾▙◯◯┿╺◣┬▟◬◑┹▉◶┣╠▏╪╘▗◢╩└┶◳◣┸╱┬◽╏┷▜╩▨╆◾◎◿▴◂◟▥●┈◈╒"
  _894a4bbf[272] = "◘╜◺┻┪╀◁◑◙▓┻◯╧▷▀▯┽└┬▕├╙╎◡┸┃┇▎┚◯┉▼╍▦┄◠╳╀┮▮◓◬▴▾╛▥╕╀▖┠╌╛▽┬╲┡▦╀╉▞▍▏▥╲◖╱╈┦╯◕├╈╍┐▰┽╭▁◒└┋╷╼◎╺│╻▦┾◣▥╨┼┞┪╬▔▋◉┫▭╓┥◘◊◹╙┼◑▻◂╽┗▊┤└┡┨▐▒┗▤╘▉╍┻┸╎◱┓▥◛┗╧▍▖▭┓◠╘┏◽▜┢┠▃┈◑◹▏◵▂┅┩┾╊┰◘╕◼◲╫◮▛▬┢●◂▝▩◄▒◿▗╞┴╳◿┒▙┝◐┪╂◍◒╶┌╂╗╼╖┹▛╖┸◜╰◟╜◳╺┇╺╓┙◫┮┋┰╅╿╺┄▙▮╹◧╛◠┽┡▊┓│◡┃▾◾╘◁◹╽▵▇┼┺◉▪╖╭┠▒◞▜▖▪▩▣▱╟┝▊╭▭▷╾╙╽┳┯┄▓╄◽□▊◄╿╏▋▷▦┟△┫┓◺◡◆╵○╣◗╀◭╸▾╗╛▲▿┾◍┆▾┮▸┢┢◸◽╅◉◕◖╞○▬╶╆┉◡╠▧▤▨┯╽┊◝┾▲╣╜┧▀◱◜◅┕╾◬╕◢┃▗▜┽╁╆◽┇◝▾╿╨◩┼▙▏╃┦▒"
  _894a4bbf[273] = "▱╚▩◬◅▽◯▽◶◤▵▶╢┷║▚╻┷▚◳┱┬▹▩╿┧╗◚◅┿╋▼◝╻┿╧▞╍◯┯╇▨▖◷╾◈◀▞┪╁◻▕◍▐▵▼▩│╘┰░▙╉◬◩┝◟◎┦╣╊▍╲◧┕╁◒├◓▍■◓╎╊╿╱┦╿◵┲┋▊▫▒┶╝◂┯▚△╣╦┖▿┥►╡═╔╸╟▛┼┸╴◭╼═╿●╞►┙▂┣┾╩╢┚┱◤╴▽◊▄┑╋╄▐◄◉▗▕╣▁◣◙┿┱◾◆▗╙▛◉╟█┩▼┽╱╏┉┷╠◨┫▌╂▛◥╳◿◌▪▨▉┚◇┸╞▩╽◟◌╹▚◍▟◚◗□▀◌╜◶╏▦▖◦◧◞╒╂◬▣┫▲┫▭▷▼┼▸▝◪▓◴◚╨╺▶╥╳╮▅░┷◮◡╯◴│◼▶▾╕□▣█◤◎▷▹░█◕╄┥◩┈▙▕▊┕◊╭◺◒▟╈◙╄┗▞▮▴╋┗┗◂▪▙▏╇◞◩╆▣▍◆▟┖◘▂◿▦◌▫┅◓▙╳┵┄┙┠◯╠╙├◹◱┑┢╲◮▂▒◣┇▂▀║╻◇╃╦□△┅╧◹▤◫▾◜╡▯◴▸┒▧╚▼◛┕◤╺╞╗▮┎◷▛┳╳◔▾╌┅◪◁╛"
  _894a4bbf[274] = "┌▃▹┽┫◀╔▿△┚◰╡╜╚╯┢│◕▏▛▋▖◾╨┼◫┎┰┭┩┶▃┺◳▙╶◧┽▾▉▰▚▣┐▞▗●▖◻░●┐┒▼╩╙◴┱╵◧◳◙┃║╧◫▹╀◮◶╺╥┸┽╕◦╾◛┝▫◤▞◈▆◳▟▿◖╛◭▲◱▽◽▣┒╨┿┘╺◖┧╩╣●▁╫◥╣╙▷╞╆◃━◔◽◥■▉═▨╏┺▨◛┪▀◉▎┣▛╢┭╕├┚┛┈▙◕╃╭▻◫┮┾▞╁┹╦▇╁◠▟┸☀╄╗╇▨┓┥▟◟┄◡┣╪▚▦◖╌╆╞┅◬┍◥╜╂╥╥▕┙┸╎┩┩╏┶▕▴◯┫┈◻▄┗▛◧◎◔╦◀▣╁▋◘╮┗▢▟◕☀◉┻╬◆△╴╅╣●☀╃◑╓▟□▜┬┈◶▙▦╝╆╍◇◗┗┶╍◐▀╠┖◻◕╣┯◄▙▭╹■╻╂╔╞┎▘▷◮▶╯╍◽◿╆╬▕░┈╩┑╎◂┉╻╩▶╥▎◨█▄▆└▯◨╀░╈▀┋●┦◜◮▬◝┃◎◻╹▃▦╮◀▔△┝◽◾╸▏▓◘╮◛╷◉╊▻■╟◿┐◇▴▩┣◆┚◪▀◆┺◽┊┃▵▴▜┥╎╊╯╰▔┌╆"
  _894a4bbf[275] = "◇◕╊╗┩╷╈┇┛━◿◜╢◯╧▟▍╴◫╧╒▘◊◒┒◩╊▄◪◶◭▻═▵◆◰╙╴◲┚╧┎╦╯◥━┿◅▛◼┘■╻▧▋◆◴┰▬◾▦▟◩◢╴▆╕◧╫▷▗╎◮◵╕┣◊┠▅┣╗╉▨▇╳◞▀◦▀┑▃▿┫◉▅◈▘▾┟╢◡▿┬▪┒╪╆┞╇◸┡┣▙◮◇╼●╹╕╘╆◟╮┐╱◍┚▾┐◫◹┐┈╦▴┱▷┴╙▕┓▓◮┻┽╦╲┸╌╭╷◇◭▛╩╧▄▲☀▄▁▖┧┖┷┞┈┴┲╳┷╿▩▒┏╄┤▃▲◚╾╦▐◨◝▵◺◐╁┚┟◟◈▄▔┲╇▷║╘┠◾┝▢▆▓╍◾┟╕▶◡◘╊╀┃◚▎┺╵○╘╨┠╷╩◄╣◃◭╤┯▗┆┾◪▥╥┘┫┡◑◥┑┌▀▬●╈△▨┈━╢╩◔◻◴▎▃┙◵▷▓▀◕╳┻▘►┢▁▱◊╵◑●▮◛╶╌╦╎◦◡╫┭╩╂◣┮◀╺◫┉┩╔◈┘╽◨◶◰═┹☀▎◔▃├┶▰┵┱◍◨╃┵═╎▄▞◄┨╈╧◤◻△╙▄▅▻╞▬◭┴┝╄◈╟◭▭┥┣◭┻┝◘◳▘╫┦╧"
  _894a4bbf[276] = "╛▁┥▛┥▎▊┙▊┭◱┉┦╝╻╩◁◾╨▕◴┎▐▌◡▵╙╄▪◦◪◒┞▆◘┼◅▲│┡◿□▤┠┩╯◍┅╰╡░╖┷╴▿┙┡┩●▿◻┸▄▼◮▵╌◣▮┝┻◚╅▎▷◒◵┑╡┻╮╻╫╎▔╼┬╨┘◚┽╵◡┆◛╊◚■┰╿┏┉▉△┼◱╒╠├◣╴┫╡┴◕┨╖◒▸◡▷▒│◡▆◂┲┙▭▷╸▊┤╂░▙┹╣╊╇╘┠▤◯◗╌◝┼╷▗▐▄╽◽╽╢┅┼☀◂┦╄┃╘◐▄◕┉┘▌╖☀◙┌╫╚◐╤╴□┗◵◨┹▰╢◔┼▙►┆┞╗╊▶▜╫╉▀╀┋◼╃╞◔▥◫┝◮╺◙▱┒◆▒╕◶▾╤╧┥◾┫┄╃◂▟▚◦◰◭┈┗▿╹◢┖◆◲▆☀┝◔▄◩▙╒▔╺╔╥◑═┇┺◙╈▢┲┥□◛▦▌┵■┦◱▭┵╘◽◞◲┈▶◷┻┑╄╹┽╳◔╕═║◽◼┧╏╞╝╔◥▐┩■┝◛▵┷▫┴○◸┑┚├┷┢╤▐┢━╴╆┈◎◜◭╏┏▌▁╴┭┩┟╜┟╗╧┴╭▞◗╚┗▀◐╃▌┊▒▫▞┴╠◄┰╚╿◥"
  _894a4bbf[277] = "┇▲╺▱▞▄╠┪◃◼▊◄▣┨▟┗◒┚╚┝▀◮┧◠◑▯▎╣▋╉╅◠┈╔┋┭▧┛◑▢◭▁▩┅▙▫▬┞╳╊╴◔◍┪╝◱◘╟┸╰▢╫◰▪◷╳╗◗╟┏┲◙▏├┴┄╀╢┙╘◑▔◔△╚╊▥╞▂◫▿◌┚☀▬▉▌▉╣╔┌┩▁◢╿╨▷╷╯▐┿┙╃╖╧◟┼◸╠◦╆◫╵▄┟◍▶╄◦◎┨►━╯▖┳╎▥╻┊═▞◺▽╇◖╷▱╗▏▖┛◳▷▷╪╭▰◲◁┨◮▂╛◤┋╕○╻╃┒◽┓◀▵▢┥◮╰║┷◊▦┫◰▸┼▜┐┈┹╗╲║▎◖╁┠┤╻▍☀╞┒●┐▄╡═├╕▐┋┤▨┵┐┢└▯◦□╝┣╦△◝▙╥╏◳┿▧◇◁┩▌▲┽┃▬┳◳●◜◣◓◄◇╩▢┆╞╥┿┶▜╖◄┖╨◶┛┭◫◷┉┧▦◱┕╬▉◼╴├◃◐╜▇▏▱╊┭└╻◃▶▯┬╰◥╧╸◮┷╡┍╭◆◖╀┡▤┡◍░▲◓┖╒╔┠◊▇╌╲▅◽┌┄╪┳▐┐►╥▩▬◝╗◵└┆◌╭┎◲◓┕╮╄●╢▨┏═◦┳┫╼╽▒◸"
  _894a4bbf[278] = "╫╺◈◟╲◊╠╕┣◭┙◗◿▲┋┬●┤┪┳▪▵▍━╎◰╓╔┙▗▬╞◛▂◒┲▧◠▜┓▚◻┣◅▌┆┉◔☀╻◇━▱┴▇╺▉┅╜▉▸◍◉╟◷◫◌╖┽╬╇◄│◙◜╠▆━◍◷◹╦├╄╺◜┸╬▽▩▽◂╌▌┓╚┦╼◶╬╧◿◸━╓▏└▭┰╕▔┹╉◤▔┙▫╌▆▻┽╵▻╦╘█╨☀◥▿╫╔╦╌◛┃┦▗◴◷▗┍└▅╿◕╋━◬▅▵◉▼◉┰╓┘◡◶┼╶◙◉╦▘┪◓◒●╯◘┕╷◟┐△╴◳◿◙▚◡▱┐╉▕◙◢◊▇┦┳●▴◒╄▱╆┘◬╓╓╌╫┎╇┺▊┶╱┏▪┸◲▊╌◓▜╬◵┵▃◻╕┱╄▼┅╤┩◘╮◱◠▩▃◒╎╔╦┈╛┱╭┱◬◶└┚┵┴◒▆┋▿◗▼┎╴╳╨▻◻╤║╹◠◫┾╖◭┑╟╫╆│┌╊╌▣▰◜╚▦◁▧▦▯▎◓▉◾◝▻┅◊╙▌╕◑╫▞╼▔┑◴▆╴▫◝┐╳╬╩◽▓◃◡▊┋├╓▔◇╣┼◤◟►☀┩▅═◅┲◅┞▸▉╴┳◵┲◗▚┺▞□╸▶╠╴╼▮"
  _894a4bbf[279] = "▥┻▽┖▣╁◤◓╵◘╕╩▀╅▉▎┍╗╥┒▍┚╫◰┬┝▅▏◱▻◜◲◰▄┑▇╋◡▋╾┢◎╅┙▋░◔▃═◕╺╹┭┽┕◫◯▪┬╋△┏┊┑╾╖╦┳╸▎▖▆╱┲┘◳╿╀▮▲┕▟▵╵╴╮◵◌▯▴┺◱◔┕▐▙◕┶▯▓╏└▸┐┆◙▙◻┑▎◗▕┝▊╔▀│╩▱◃╹▸▚▆╞╱╄╭┌◿╧▰▃┢▆┣◘┉◗▗▘░◯►┏◟○┶╍◨◹╧┥┫┏▧┨▮┠◕║◯╇┨◬►┾▹├▾┈└╁┎╼╴┝◍╆▾◵◍◦┡┬╂▩▐┩◔◨┖◼┙┝╔╂┴◎▵◭╌◖◊┒▦═◓▧◴◦▾┻◉▔▦┝┊┶◢┉╙╫┳◠░╬▢╗┃┑╚╋┒▓◟▟┨▥◚┚◯◶╚▫◻╳╖╱┅▎▆┅◐▝◟│▉▎▗╤╆╶◦╧▴│▫┥◳╖▰┹╂◶┞◁◊┍┊◅▞┇◠╮▢▹┮▱╰├╠█┻▉▱┉╉◞▁◲▘▶◷◷◾◤┊◤┲┛▨┃╢◌◣◂◯◐╼╏┚◹╣╾╖┝┴▲▣▛▼┙▏▕┰┣▹┚◓◵╖┤◠╢◲▷┸▞◿┤╷▗╪"
  _894a4bbf[280] = "◰▋▟╍▀□◠┋╙┧┰◵◢┨┩═┡▸╺◓▎◼╬◷┅▴╩◣╢▱┋╚◿▿◁◭╳┊┰│╲◐┅╒┦═╒┛╌┊┿╤╮▸┬┗○┼┉▰┱▀▧▲◽▤◜╸▲╔╏▵┆◖━┍╔▉└▆◥▴▗▖╉▶◲┝╶◗╝◎╅▇◉◼┱┼◮╾▍═┐◂◨▪╗╗┑╹▶┈◔◃╹═╝●◼◨╞╳╺┈▱▎◼▫┩◝╃▲●┱╰╁◳┎◍▢╯▝◶◼◭┯▿◍╤◠▍▌┿╂▜◧┞┒╯╖◟╷╢▋◜░◨┽╛╩╲▞┰╙▆◒▝◳┚╫╭┎┰◩╕╯╃┹╓◈◵◈╌◬◆▼╆┵╗╁╍▏◙╰╱┼┽┓╟◞◎╬╧┌╇━▉◻▘╭◳◒◄◈┇╅╉┹╨►╓▀╲╊┲╌╃◇┽▻╪■╶▗▌█◰◯▙╁╀┗┹▎▨▯▽◩├▚◥┤┟╛◛┞┊┼◜╓┛▭╉╞◆◼▉┘┭◉▏▬━▣◕┊▆╏╥◇┏┥┱◧▒╧▁┑▯▙▆╂◼◽┆◔▸┱◦═╿◿┣◄┼△╹╦◢┺◚╘◌╻├╚▽╇┅◾◣◷▜◂║◡▒╷┏□▛╇▾╟▁▌┾◞╠┶▃◗▻◘"
  _894a4bbf[281] = "╳╞◓╇▷◚◌╙╤╨◄▒┇╹▮▸░◨╔▷╫▙▍╞◣┦▆┞╝╧█╞╮┘╍◤▮◰┘▮┻┴┻╴◿╷◭▄╤╓▱▥╍╳▥▔▨╕■╪▦╁╰○╕┏┻┠□┖▇▹┳╀┓▪┫╝╎▮◛┨╜◈┋▴┇┛◎◺╜◮╉◼╵╟┤▕▃◫══┄◂◇◢◔┒╿├◺▯◨◐┤▦▝▟▶╝╕┶◅▢└┟▀┘╏▛▯╋┱▢╅╣╺◬●┺▫╧◻┨┅▆◸┪╳◨▚◿┉╠▦╷◙┭╎◱▻◄▍╌╥╥▧▢▪╏▄◂▰▓╺┩┒╥▹┫╷╽▧┏▻◣▭▆┼▔┵◁▆◘◽▋┞▹◸▿◀◄◯◚╼╇◗▗◿╌▢╲┼▁▹◂┏◹▐╀┙▄●┝┘▝┘┄══╨┋╩┦◲▮├▦◈▤┺╇◲▞◷▗┬▍╱◆◦▣█▒╿┄╰▋╞┄┍▦╸┯┇▱◩╩◚╖◭◪┅╂╭◶╮╅┫▉└◶◂╈╖▐◢◺△◻◃□┃▹◑█┸╋┞╷▲◘┥╎▯└○●╴┶▪◖┱╉▣◾╉╪◇└├╧△═◊◆▶◄◱◝▷┚╛╪▨┦▙┫▉◮╽◽┪┪┌▙▙┈▉◊◡┬◍◉"
  _894a4bbf[282] = "┊◇◚◪◌│◭▐┼┛┌▿┅┱╓▤◂╟▧▚▯╄◰☀╰◛┚┃◗▩╷◐▚┶┻╖▆┌╿┷▗▶╨◷┏▶┛╽╌┿┢┄◨┦▇┞┹┼╜╿┽◗○╼◈╏▤┠╆◭┐┯╦╷┘╝╪▤┹◺◐┦▍◚◃┹▪◕◊┥┈╆┓▜┌▋◭╩◣╹┎╣┖◪◧╒◛╟◨◗◜╍◒╦◂╬┴▌╎┺╾◟▿◌◱▷▒╟╭▘╷┥╅┴▴╡┅╌◒┗◕▟◅▇│▎┟◔▊╓◷▧▇◸◐╳◟╎╈┛╔╨▂┥┣╭▔▔▀►╙◌┱◙◔╖╼╢█╔◨◐╮▔└┴▙╌▙╭▀┙╛░◈╽┸◔╕┑╁◇┴▂┍╕┟▷┣│◻╝╍◰╚┓┥▯▤◸┻┣◙◤▹▟├┎◹◌░▒╤◍◳◪▷┥◩┹▇▣◡◴╹┗╍┑◅▱◕┠▓▵◪┗┏╚△┬╀◧╥◬┱◐┙▀╃▇▕◈◁╂▘◀┍◜┙╈◣◒▮◦╂▘╰╦○◦┎▽▬╢╆▍▾▽╗▘╢╾╖◠▼▇┍▐◐▰▟╲◝▯▶▽▫◤╪╼╯▫┢▿◍╯◖┲┸◠┉╕●▓┦╫▽△╬┚━▁◪▩╭┓╱╌╨┱┬┯┎┱"
  _894a4bbf[283] = "▮◜▐┅◿◬◷▆┺╨▎╉╱▹▟◀□▽╪├╬▲┶◚╽▖◹▉│▃◸╊┳▦┄▱╭╶╨┣┇▰┹┋╉┙┠╖┦┷╤┻◃◉┒▥┝░╬╙▜▁◡╚┐╍╿╎◲▼┕┛●┎┩┌┷╠┐┣◅◪┘╳▾┟╈◐┝╠◠┈┴┸▫▱▸▼◒═╔╳△▛╡╾▪╽╇▜┍▾◳◴╴▖━◍┪╤┅┟╋▤╋┸╆◒▻▃┩┟┇▉╗┘▇▥╶◦◅┉╇╗╎▫▸╯╊◔◨╃◽╠┏╋┍▔╨◸╫╮┸┆◪▣╫┈☀┉●▤┗╗┇╮◾╲▆▻▰▍╀◥┤◮╌╦▝┶█▩▔◿┽╣╭╋▆╹☀╤┞▮▂┭┶◯┵▦◁◟┱┤┝╍◟╯┨╉┊┳☀◼╃▔▏◞▜╸▗┓◃╳▋◌▞◣┨┴╿╡◂╪▽╳◹╖▩╙▓◚┆╆┠◳┅╦╲▚╪╇┾┾◅┣◩◹◪◱▸┖◬▛▆◿☀◊█▸▆▌▔▕┋┯◮◝│╀▾╗▵◢╿▒◢◤╮┏▉▬◟▓┡╟◜╇└╚╎║◑◂▥◣═▎○▀◧◜┏┚┝╡┐▲┧┡╩◸┭┼╖╴┬◄☀◛▓◆▀◇▀◨╓━▵╚╨┩☀▾"
  _894a4bbf[284] = "╢┤┄┒▷◮┆╟▗◜┪◦▻┯◵○▓┭╎┬╹┆◬╥☀◺┕◹▣╒┚╍╨┊╼┇▯━╖┉▋┖┷▨▕▃╹┷◰▩◇◪◪╬▀╘┝╍▬╔┙◴◧▶┉╓┧┋△◄┊▦▷╬▱╜▢◤┌◬▛┟┭┧█▲╔┌◁▌▛╳◛╬▢◙┃▋┢◞╙▁╹▲▣◣┱▗▬◙┎▨┛┚╨┹╃├◎╱┠┉◖╸△▿╊┌◘◻◦┑╁╞╴┒▄◵┊┟╈┏▧◶║▤▌┆◢┍┼┲╭╠┦▉◞△═└◰┌◄◽┗▢◅◬◸╍╣◊━╵┇┳▧▿▖◩◠▉●◱▸▕╅┽└▙┘▆╝▆┏┯╄┠╞╝┙┣╎╵╍█◗╡▒▗┷▭▎▘┃◌╊◼◌┄▔┈╶▮┶◭┌▦◷┼▸◄▄╞╪┛◹┊╙┷═╍▌▭╝╽┯◞╇▋┞│▗▂►◨◛┺◹╔┧╳▲┺┃◛◰├╆┎┪◘▿▒▽▱▎╨◞╍▩☀◄╲┡◍▯◤▩▔◸▫◓◭▂◆▀╲▖▋△◨╜┹┸┪┉▽◧◖┼╽┋◽◛▋┐▌►▫▎▔╞▮▴○▮◳┾┯◩┉▮━╯┝△┖▆◉╍▍╌╲◇╞┦◡▟◸▔◠▍◉"
  _894a4bbf[285] = "╗◪▮╿┆■◠┪┌╂●▅╘┻╽┓╶╮╩┪▿▉◊◲▼◵┇▁╅◮◁░┼△╳▗┴▱◁◨◓◥▮━▨◾═▋▢┆◎◰◝◁┴┶╫◰┋◤▩╧┛◝▨◟▘▓╈◙◢╿╉╬╣▛◎┦▖▏◹╬▙╏╞┵▩┍┝▋◓▪┞▷▟◗◂▵▬▞╃║▰▨◹◶┭┳╢╲╅◒╆╎▼┢◳▘◻╿▨╍◣◟◷┿▪┿▶┮◸╏▾▬◙◅□▦▿┊╦▼╞▜╰┞▋◙┛╘╹╎▜┋╻▻┡╠┹◉■▌┙▐◻┦►┣▁┄╒▧╁┖┒◷□◉┙┢◀┢▙┦┷▼□┩┓◩◻◙◐┦◎▐┗┒◕◡╿▩╺╴▍▱╲┋╧◞╽┗▣▍◱┅◤╝╤◻╠◫▽▼╽╃┥▒┘╛┄◶╭╟◂┅┧◷┄▃◩╋┧▮┢╟╢▎◦┺▅┻╄▋┢┪◨◗◣╫◒◐╛▍░◠◉▃◽◯╒◕┎▘▨╚╒╔△◃╹╅╖▝◒╏┞╡┄▬◽▋┦◀▝▂▄◪▮┵▫┞╃▖▃┴┰◐┘▵╃╘◧╄╭◬╠◳┷◹╽┳○╡▫▾┋┈◺◮╓△╭╜▷┞┧╠▆▇◊◃╜┢┴◚▨▲╇┇◂┘▮▒"
  _894a4bbf[286] = "╚╉◊▂┦◷┤▩┱┺╨╮◁╭█╯│◬═╻╳◴┬▁▛◦╷╔┍┋╲╝┍◩╰◟┅╹▿◤╡╪━▞┢◐┹┈◟▝◌┝▇◸┓╹┐◟▋╊▴╂◎◸╝◐╋▾╧╜◧▮▃◌╯╨◙△╣┮┚┠◀╺▖◟☀┊◳┥●◧┓▌▘┇┭╯┼◇◱◬┣┭▛┢╀▍◤┧◵╝◰◾╂◜┋╊┳┓┌◓◧╣▴╅◇╳▃◡◁┊╝◁╯┙╼╼◺┛╺┄╳◧▷◉┫▾┵◿╫◀▮△╅▩┋▸◑▓▭╚◦◔◸┼┊◪◼▨┒◍▶▁╣▒┦◁▬◦┱┖┓┶╷╄▌┦◤╏●◍┽┢◢◥◓╆▃╸▶▅▰╸╿▻╥┛╻◳▅◾┡▶┊◪┋▰◷╤┽╅╦╉┽▁◰╘◮▊┞┹◊▔╃╏┥▗▍╇╆▐◹┵▩▙▄┏◲╴◗●╰┷▀▽◶┝▴╼●┉╋═◀◬◯▂╂◚▚╸▋▦◁┵┻┻┆◔▯▥▶┽┴┽┹╞□◅▋◢┒┾◢◷┥┪╎▏◢┠╪━▹┤╩▷╅╫◽┄◻◐▱◶◗█▶▥┆▔◓┫╨╁▩◅◌◶▨▌◔▰┑╽◛▥▚╁◈◦╠◘▥╉▣┢┶╵┭▒┙╄"
  _894a4bbf[287] = "◜▪┌╪╴╞▹╫╺◦┌◺╹┯┈┃╴▱◅▥▖◄◴▜┲▌┉╉╞┭┉┸▱┞▌╊┉┤╾╥╟┨╉▴╯◡○▵┴▘◧◄┥█▼╄▲╅◴╅◻◢┤▄┪╇▻┉◨┗┅┽▕┼┊▧╟┬╆◘◫◨╟◡╛╖◣◥╞▵◝▰┨▬┟▯╃┿╇◠▅║◃▧▋▜╃▣╅◊┇║▖▗┶▾┳◑▼╏◹┾┡┈━▛◭┹┏┡╫╛┆╾▾┪╼▞◂╣╚▙┯▬╼┝◼▥▯◚┑▨╅◩▄◤╣┫◝◢▥┴╨◰◰▃▛◳┧╦╭▁◜┙┐╛╝╃▭╽┢╍◇▝◛┮╀┭▁┰━▿◕●╆┽▇┥▵╽╴┃┆▕┕▒╚▨○■◫╀█◇╦◒┘◣▏◲╷┴╘┸╿◂┱▥▊┊└╽▒╉▏╡╁◄■╍◲◿▦■╯▶◛╽┗┺◨┚╗┳▛◞┯▫◕╀◹╎╨▚▪▲╙▔►╫┋╀╫◻◅┑▵■◐▃┛▩═┲▂◂╉◈┃┺│◎╴▘▱┄▍╯◿▥▸◇▾▣┥┅┋╠○▎▉◹╞▩╙╾┏▞╟╓◅◹◵▰╍╼◗▱▞◪╹◦┥▎╠│◸▌║◵▧▆▲┴◸▰▊┗┳▆╘╎╨┯"
  _894a4bbf[288] = "◕▸◢◕◕▛▗┚◵┶☀┃╎▦►┒╍╖◯╚└┷◉◉▉●┠┇┓◙┦▸╩┹╬╾┋◚▹┮▌┽┾◵┬◰╪▌╥┫▕▩┅▽▞◃┵┣█◯◱┥▫┑┺╰╕╀╍◈▐▜◱▹◌┡▌╃╮▨━▋┛┵═┩╖▉▟┩▕◍◀▢┉◠┕▄▕┯◡╸▤╌◚╃╡╫┲░◵╴▹╪┳╴▆╒╝┙◱◰○┑┑┵┐┤◧▁◄┌╖◤▟◂┐┡▻╵◂▯▓╥┢┱┲╞╿◃◞╒╼◤╿▣╂┕┥▥◾▱▶▎╮◑◦╃▏┳◴▭╯▌◆◎◈╖□◁┚◍╿◨◠╇◶╏◭◊╟┾□◺◊◣╷┎▅╼○┥┵◬┸▥▤├╇╳┈▓◈╾┭▽╍◊╎╹▣┿▔▇▤▜▆┡┚◉╤◘▍│┚●╇┾▹◭╍◎▅▓┅┩▧╈◚□◲┆┿╖┵○┘◖◵◯▛┷▊╛┰◧┐◠◴╚◦┡◅◖╇◖╍╴┝◁╊◍╥◊◷◒╍╮◧◔◢◒◦╽▏╡◑◛◲╓╦┶┊▊╍┝┪┗╬╂┫◷◳╲◑╂▩▜▝◶▮┑▿▌◴┢╖◛╵▌┸╿▁▁◑▞◌╱▉◼◐▰▾▯╆▍╹◾╩◦╟┙┿╲"
  _894a4bbf[289] = "┺╟┄◾◉╨◣╮◥┍┫▵▤◩┵▘╯●╪◺▕╻┡╖┛▏╘┘┇◈▢▓┇╍┑◳╋◴┝◞┫◊◠▷◟┳╂■┡◦╵◄▝◝◤┝╄▜┈┢▣╿◜┹▞┱╴╏◹╗◄└┳╬■◉▷┪△┓┑◡▇▟◱▴▱◘╃╩▒┷▮┒┉╥▎◗┣◯╵┼▄▆╦┨╤◕▋┐◇▤▒┑▃◿┝◃◼▪┧├╀▴▙┺▛╳◡▜►╼╂▯╗○▁▣╗┿╹╚▩◚┤┶┦╷▖▊◉╢╯▌▨╁◰╤╭□○▾╣╌╚╵╆┤▸◹╓☀▉◃┨▩┷▱▻☀╈◩┡┅╗◴╴╞┹┉╜◑╢┲▴◮◩▅▯┏├╨╵▋▬▙╃╗◲▅◐┷◶◤▹◜┝┽◈╋╃┛▃╴▌╰┤▧┰◖▍▎╞┅┄▶◀▯▚◞╊▯▶▏◎◩◚◸╠▔╟┾┦┆┶╃╲◰╮┎◚◶┩╄┻╁╁┽◧◃╮◞╶╯◧◆┟┛╇┗▟☀◨◟╖╴╚▆╉╞◲┣▆▶░►◐═┿◒◫◺╻▼╨┄◉╷┾▭◒╪◩◴┅◐▃▇╋╚◡◷┿┻▿═╝◲┑┣▍◭╆╜▣▒▇━╦◴▏█◍╀◠◘▾┕◔▦┲┈▀╢"
  _894a4bbf[290] = "╷▙┺▏▷┩◿▢◒╵╸◦╹◹╾█▋┰▾▟┼◠╺○┘◮╯◄►▀┮▻◇▱░╼◣◌▝◫┍╏╎╭▿╨◴▋◑┽▟╟▃╫◜╮▖▉▆╳▖▙┅┗◒▋┆╎▮░◩╘┺◧◜▮◠╾◢▎╛╄◺╜┾╟◃┥▃◎◂◘◯╴▟┓▅┵◱◎▐╟┕┤◫◔▐▾▙╹╷●◆▆▞◩◼▆▞◺▃┬┶╩▶◰╤▮◆▲┢▜◉▰◚▋●┑╻▎╍◤▯◢◒┹┽◘╨►▒◊┅├◆◯║▴◐◺▸┍▊┢◧╵╩◒○▊┑┠▪╪◪◱◹┞╼◀╧═△◵╧┍┦┘◃╢╙╲┿╋▘┓╪╚├●◙╼◎╈▸╙◓▶▅╚◃╔▕▌╫█╨╡╃◗▝▏◽┭◯▆◢◮┾▷┽└◵◵◭◝▋╄▇▊◳□╬▅◸◚▊▬╊╶▅◨◶▊◌━┓◳◖▧☀╨┮╤◙▇▅▾▤▹┪┩▒┝◫┹▬┡◑◴◆╣◿▃▟░◨┝╂▲◕┛┑▮▬╹┕◝◔╡◮▭┞╒┽◽□◬▫╎▅┺▕┪◻▶╸╸◍╇▐◼◹┕╸╢◪┴┅□▋▹▣║▸╭╊┇╃◰▽◇►◁╸┤╽┏╧╳╺╩▾▨"
  _894a4bbf[291] = "◼▫▘┒▫┉┖╏┵┺▕◈◆▝◶▁►◓◷◪╮╣▗┣╯├┊◆▆▇▄◬◵╯┧┫╸◧╆┶┈▫◧▸◁▣▽◲◇┧◽┞▛╓╈▅◴◾◔┮▧◌━┷◊╬╌╴╙◍▖▏┚╧▇▕┳◠□◣▀▖┍▍╁◪┳┶╤╤▒╟┤┇◳┳◵▵▰╰◨▨┻┝△▽┸╪◷┝╇▹▄◗╨╂╠▒◘▼▏╛▐◻┥╵◌▊┰┉┑╾╉╰╿╹┬▅▱◢◩▾┊┃◑┷▾┾┣◈◡►▥┅►╫┌◉▢╄◯◌╋◰◫▨◈◙▜┨░═┅▦◒░◚░┢╾▁▵▷┾┱◄┫▸░◸◠╰▚╓┡◕╾▛◧╬▿┞◺▥┓◰◁▃◍╊◞┷◊╜╰┳▚█▜╒◮▙◃┉▒┹┼╞╀▵▟╎╓╝╜▉●├▘┆┮◈▀◕◥╣━■▻┉┛█┮┕▨◦╖┎□▥▴◨║▸▔◩▀▖╡◲╤▵╪┱╙▸▔┬╷◉┛┽╳◌▪╱╘◍╍◔▤▾╿╾◮◯◻▱┄╎◣□╡▮┢▐┮▊┪╇▝╿┿┭┞○◚▶▤┋◥◥┪╆▬◟□▗░╆◰╃◗┣█▿┘◹▾▴▬▖│▄╛┽╺╮▦╭╫╦◟╏"
  _894a4bbf[292] = "╚┮◺◵▌▱◻┘╎╄▗╛╣┣╿╝┊◶▝◠╸┕┒▏◽╥▥▔▞╅■╔▙☀┻╓◲┿◯┯△◒┄▣◆☀┦◌▪┽╡◇●╉┨◻╌╈╍◹▾╢▂┶▞▎◶◍╚◂◉◱◦┌▏█▻◑╇▞◐◌┦┞▵└┥║☀╫◴┷▃▢┐╈╊╒┺◙▯◁◔╛◙╅║╯┧▼◩▷▣┣▟╠┮◑▕╞┦┣▲╳◰╉╆┗╱╴◩╊◻▆△▃█╫▨◮▖╻◣◻◾◂╌┺╳☀╇╬◑╳▐┆►┵◱╛◨╹●┪▵◦◣▅►○┇╋◉╛◠◲┏◢▧┚╩┅▕◍◦╩══┤┊▏◘┢╌◂◸┓┧╨╊●▤╽▱△▃╜┭◲◠◘▹┰╖◦╞▢╊◘┻┶┶◊▰╠╧╼▊▌▅╜◒▓├◚┗┏▀▾◚╈▒┻◖┯▁▎╥◔▨▷┾┼▭◡┣╩▴◔╟◔◊╎╣╅▙▛╼╬║╢┅╣■◓◧▯┑╋╫┌┚◡▽▩╖▙┾║▁╆┴╀◦○◾┦╻┯◆▘◜╦▆◈┐◆┴┻╝◯━◔┗◷◌▙▛▸╕╇╖╽┶◱▏┾▅╝◈┠╀╳┣◕╠▒◷◽═╷◍┖◾╣◀▐┯┋╫╲◁╱╵"
  _894a4bbf[293] = "╶▏◖◨▇╆▅◭┻┶┶▝╼◌╝┅▌◥◃╥◿◱◼◬▵┱┼╤┽▗┗┬□▧╴╯▭└┽▜▋┞┥◤▷◓◾░╕▆◁╭◮◚├◔◯┾◓╔■╍▙┉▻▘◎◆╚┬╰▨┈╢▘▅╞┫║▐◐┇╰╯╿▏▄▘━┌▷┠┌▹◐┑◸╙╳◦◂●├╱▒┠◚┌◫╘◢┑▤▚▿┗│═▉┷◡╨▸╁╞╩┡╭╙╬◄┒┲╽█┿╵◚╳◔╶┦┳◲◨╼╫▘┌┭▉◓╄▖┑◸◔╿▒◛◯┃╙╷▵▘▛◳▰▃◙╬◳◧◐▖╛┗┘╔╛▰◡┠▖◗◍╷╖┭╜┑▓◲┓┖░□╂◀▌▨╠╈┃◫▽▲◜╓╯▢▀◛╁▍╳┖▩╛┩►║◗┐◢╽▼╒◙┿╾┯◴◗▸◳┯╕◄╹╠└◠◓▎┓◣◕▪┗▎▚┆╵◌╫┱▞◡╞◕◧▼◑╽━▵╇╕╈◙◣◷▻▐╶◆┋◈▝◲╤◧╓╥╣┯▸◢▣◙╿╥◒◓◦◯▟╧▲┏◈▦◥◉▯┌┨╺▞△▻╚┝◄◩▂┿╼◌▵◛▝╆◰┤◺┋▬▵◄▫╄┺▣▻▾◄║╈┣◪│┅◢▢◇┆△╂╠◢▖"
  _894a4bbf[294] = "╫╼╓▆▷╕◵╬╏╴◁◜╋╵◅▮┽◠◇┸▋▟▔╸╡▩▪┖▤╵◷┢╻╛╣╇▜╕┣╥┽╺┤╱◶┆▒◪┊◾▧▰▩╙◿▩╲┷╩▣◈┣◯┱▀◈┾▇▔┐▚◐□┌┟├╃╵◁▧╊┊◘┒╌◛◎◖◘▓╫╚▢◠┋◞┩◆┟▓◱┰◱◟┞┹◔╲◡▫◰╘┝┻▤┢┭┾┓◘▉◟▚◡◃▚▤◲┯◱○◍▃┻◤◾┍◚◐◾╟┒◓╖▗┾▰◭◞◚┰▬╅╯┌╪◻╸╜╒┝╻╟┓╾▩╈╋▎╘┾╵╩╮▪╜░◫▴┋┚▇◴▌▧▌◧▧╵◍◨◅▀◪▾╨◢▩▨◔◩┖╤◑╌╯▎╍╿◖◃╵▰▬╩╭◺◎▯╆╻◟◳◽┶╞▧┖┼╳◊╫▵▇▹┳┹▒┰◹╻┡◠┡◚┷┫◞╟◴◟╝◳◣╢╎▂┲╁┧┿▵◮┉╊╀╖◐▥╬┼◛╵╧╜◸▏╈▮◕┠┯┴╲▩┗╃┵┇╼▼▻╸█╥▮╢┪◌╄◨▰╰▴┯╊◅▁■▴▁┸◭◳┰◷▒╁□┨◑◛┑╡▬┶▵◸┡▅◌╱◱░┄◜▷◐◮▲┆■◄◇╵╰▇┷▧┺▢┴█╼"
  _894a4bbf[295] = "◶◦▩◤◌┃┐▾┊●╆┪┸◥▽◺╷╧┍┐╢╼┣╵◼┿╃╂┄▝╝▋◥┲╅◀◟╰☀╆╤◨▖┇┧┐◂┞◫╅◌◃╌┹┪▉╗┏◛▴┵╅▱▒┶◴╛◂▎╯░╘◞▨╃┛┫◸┹╋┇┺╉▁│╾┘┼◰▼┹┭◌◽╆╌◙╵┴◑╟▗▹│▚◬┨┊▐╱┚┿╹╔╚▕┗╌◁▇┱▗▔◀╁┦◩┮╚╭◓┘┫▴┱▷┄╧╨╒☀┽╄◶◂┌◰├╂╡┻╖╒▬╢▝▅┑╕┧┗▝╜◭◹╒┏▨◌╙▗◖┻▝▧◖┏┋◙╌╝╽╿╠▃╊▱└◖┝╒◴╙▖═╇╹◮┫╚┷▣▕▼◗▯▸┵▕╺╺╖┈┃╶╻┈◨▯◸┎◯○╚┐┹┝◣┄■▀▹◈╳◅◯╌▆◗◇█╣▍◓┖╥╜▯┞╹▫│┕▫◐▄╍┶╃╛╿└╆▔┫▨◼┕┣▎╀╴╍□┮┅╡◺╔◖╏╸╋◳▢┱◥◔◸▚◁╋└┹╝┟◙▒╱◊┆┱◇◝▿┗△╆╭◰├◅┻◎▷◳◻▚┴╜╊┤▬◧▃┢◎╨┱▁◸□╼▽▐◰┚╷▔═▃╓◕╬▞◴▂┣◔╌▔┷▀◱"
  _894a4bbf[296] = "◿┺╪▎╉┣╙◀┅┽┠◉┯╣╛┗┳╃╸●□▲▾╉╈▒◬▰◪◕◡┏▉◖▍╍┌┢╬◊▐►╍┣▽◰◠╚◊◉╧╠◽▂◁│┣◧┚▙╎▒┯╯┢╆●◠◀┟◁◃▜┄┢┐╿▿┷╺┮▷╔▤░┋┦◮┱╲╃┭╕┰┺┒┩╂┓╕▐╪▘╒◄◚╚┟┍┖╌◚█◶◔╡╬┽◼░┒╨╾╼█┰◭┮│╛┐╲●▴┬╡▹▩◌▻┲◧┰╶◺◘┹╋┯┒◝┆┦◨◠▅◻▩◯▚╂╞◬▎◜▀▘┑◬┒◳┶┩◒▧◒╂┤▹╁◾╙┶└◹▱╂◟┵╬○┍◰╟┱△◕◦┶◽┷◲┭┋▫◆▨┧▽╇◟┳╬┑▤◨▴▘▲◆▷◍═◒╣▅╗╕▉◈╱▶┒▒◎┩◶▛├╷►╊╉▵┑▰☀◵┺┆┛▁◿◤▐▃╍╕◓┊▫┙╏◶◝┓▫┦┏╯╽▇▥◃◠◙╸◫▔┣▙═┨┃╆╠■▂◿▧▒◡┘╚◿╳╼╭△◺◒◢▙┃◞◑╚▟◶▦◐╕◑┢╤┼▆╀╈█├○┸╯┧┇▋◎╄┓►┪╯┛┹▾▙┰╨▁╩┗┭┄┴┅╲▣◠◁▮▼◿◤"
  _894a4bbf[297] = "┴◤╢◴□┛╇┊▊◉┈╍┭◙┤◢║■╎╳◶╀◕┦┕╂◡┻┬┃╩┉╟╜┷╌╟┪╳┰┌▙◪◼╣╩╴╒┠▉▀┞╴▎╀┭▱◉┻┓┬├▖◒╍◝╥◕┰┲┯┞└◟┽║┻▷├╔┓╰◟◌┐╗◈◰▨┋┹┩┠┤╜╖▀┏░┷╫┌┘◜╺▜┃╶◼◩┶╫◶╗┘┻╥╌┶►╏◀█╗▕◭◒╿◄▪■◞┞╨╿◪┹┅▚▶┘┷▗◽┴┈╵▃◓◭◫◁╬╴◞╊┸▮┶◍▍▆▜┗╎◠▰▽◩◧━╻◥◊▋┏◐█◽▘╏┈╰┴╢◤◯◵┟◊▼◅◄◡▫╎◤╅╗┞╷┟╈◨┲○╰▔▨┪◑╵▮▾╕▻◿◜╙▧▮▢▄◮◴┧◃▋◞╶┟◔▚▁▓△◄┍┪▔┷◱╼◯┭┛▏▌┅◈◽◾┟╡▗╹╺╛┑╱╳◌◍╨◐█◑◺▧◨◹┭╱┫┳╋◀▀├┪┤◔◔◞┘┲╓◨╉┘▬┈◭┿◢◰┉┊╮▩╝◲╹┬▢◯┎╔◹▨◬┽◎║▛╬●▀◑╠◮◡◔┽┚△╍┗┰┫═▝┪┖╹├┘╭◣│╞╾◟┓◿◀░╮╔╛◜▵▷◱"
  _894a4bbf[298] = "┨┺┄▏◽┿━▘┡◻◐╻◷╿▉╍╀◓▢┘▝╍▫╨◬◹╶╙◓╤◳╪▩╉▪◇▲╜▜▥□┵┘▣□┏┣▅┡◂▏┪┖◥╂┠◆╅◼╰┛▨┰╢└┤╎┠▫├▉╠╱▴┾◲■└◥▀┗╉▂┧◆◻▘▯◥◂╯◜◬◫╆╚━▽┚◫▜◔☀◺◼◧●▋◩□┦┗▵▧┮┣┑┥▬▝┼╩▯┼◛╝▔┬╒╗◭┓◄▏┕┠▌◆╺╆┎╏◐▨╆┒▣┬╩╠╴◉▢▊◍╵┉╎┲◸◃▃▻◫╱▂◨◕▀◊◊▜┱◸◳╨┶┬◹▦╟▌◆◵▰╔◼▌╪┛┈╻┴┊┺◰◕┻○▷◸┼▇◸╦▸◍╵▏▬┊◠◸▾◿◂◱┰╺┱╓◳◞◾┖●▎╉◵┇┗▛╩┰■◢▓╧┡┟▙▗◨▒╚╦┩╡◾□▜╘◎▞▮╀▓╨┑╹║╫◐◮═◓┲◈◣┘◉╅▯◁◲╵┤◌◭╮║┪▃▅▌►◹◫╭┙┕▓┌╗╧◾▍┠▜╶┮┒┯◇┵▯▗◮═▢╝┛◊▰╓╦◽╓◈░▝┎╒◊╮▙╵◃┾▶▣┌╯◤╇╽━┐◻▢┯┧◛◇┇◀◢╅┳┏◆▗▼◳"
  _894a4bbf[299] = "╆▘┋◿◽▐▝║╼◤┣╗┒▌╝◛◷╱├┠▣▨╋◕▩▹◴◁╰▨╹╌┤╡◨╬╇◠╈▚◙▫┭┪┏▕▿▣┟╸▂┥▐╟╨┢╬▨╻▅◽╿┖┐┳┻◗┮▉█╹╗▱┬◤┮▉┶╀╜◢┘╗▼◝▐△┪╞━┶┠╥▼┲◓◰▂┿┧◪┕◊╙┈└◲▋▷▖◌▷◳┩╫◃┭╨━╜▿▲╨╨╗◇┶◉┎░◸╤│▋◷┟┩▊┬◘═░┏║▄■◚□╃◾◆╤┸┏◉┠◽╩◝┞◺║┾▶╿◳╁┿▿▁┑◎╚☀▰┰▙┕┧╢◗┥└┇◸◎┪▇┙◚▕╃┦▀◉█┳└▒╴▷▐▞┘◝╣┲┑░▰◞◒╿┐▔╨╀◸┓┚╽◍┻▟◔◓◅▇┩╇◃╸┏┖▄◹╊◔◗╲◦▱▯╡▀╺╹▚◆╸╢┖╇╡▰╸┼▮┾◃╿╎╗╶╞╊▟▟▣◟╃▤▞▔┏╉▧╓▭╛▨▅╅▽◅╌▅╏◣╇┖◗◡▾╌┅╯◒◼┸█▩╄◝╉◄▃▝▖◺╅┖╤┃╺▌┃◾◮┚▫◪▉▦◩◰╘┿◳╀╶▛◨╄░▉▨▂▭╦◪◂╋╗╗╭╣┈▢●╗◪┡◐"
  _894a4bbf[300] = "╭╙◭┽◞◀╼┩╭◺╹┙█░┶┓▱╯▢╪◧▱◭◦┣╒▩╿◼╍┣◚▨○╠◥╵╹◠━◭◪■╵┮▁┦┚┯┛┢▔╽◬╘◛▞◝╁◈┗┯▲╿◻┡◙╍╕╍▢┛▒╿┪┶▥▹▦║┎╱◷▙╱┞▞╼╸╦◝┻▱╻╣◑┨▊╬◾╯│║◘░▒┛┡┦┓◖▒◻╴◓◫◍┟┩┅▼◭╷╒◡◫▢◠╸╸◨◖╕╀▀□┆◹▙◦◄▱◽┢◊┣◌╒╼▔╬▭╚▻▀◃◳◚▏□◾╂┸┐┦┯┋◽▤◗▎◜┪▔╘◶┷┍◵█◳◁╦◟┡┄┷◻▢▙▴◞╛╵╯◗┷◧▛◞╵│◪╃┃▽┶├╌◘┤╥▨┩▃╉╭╦◻◨╏│╈◕▗▮┡◡▪└▗◹╁╢╙◜┋▕▄┐┞▖▽▆◔◛▗◳◄◓◡▒┎╃╕▓▔┈═◳◆▒┘╊╿◞▄░▐►◧○▨┺▶◓│▻▦┸◞▚┊◱┝▂○╊╏┭┘▍◛▁▓◐▽▢┎▏┥■╌╳┯▎╒◧├◖▊┄◳║┒═┓╣◵◘╳◰◜▿▰○◸┝▄◡┤◨◟◐△▰◲◿◀◮┿┃◆◄╱◷◊┝▒▿▄╝◕◸"
  _894a4bbf[301] = "┎◦◭┤╳◃▁◉▷◩┫┱═╨┐╸▖◍▷╏╰╟▛◇◇┬┮◻█▮╺◺┐┕┨┌◦▙╝╙◘△▒┻▤▪◎╲╞◞╹◅╍▗◐╂┦┛◮▎╓╓━◄▰╈┰╎◮◯╌▬╗▂╅☀╆▜╍◬├◙◰╀▉▔◑┖◬◣▖◼▻◵┍▩┻◡◁╥╛▻┧▧▫△┪╜◣┌┢╻◨▨┍◳▂▉▔◘┘▵╹┯┆◊╹╄◛▧┾◄╤▅◅┞◍╉◃┒◤╪▩┛▚▜▉┢▦◴◾╱╲◌▩╖▏┭╂▲▯┒▅╓┟╯╅▰╜╴╡◀┎┸◌┿┷┷┧┫╗▓◍◀╡╁┢◷◝╉▩◧▽◜▛▣◹◼┗╠╚█▐▫╟▛▷◞╝◗╆░▐▟□╧┕◤┞╷▮┳┑▻╅║┊╖◢◵▕◬▻◄╆┿◷◍╒◩█◞▌╴╾╪▝◻╒▲┌┉━◰◠◄━┎▦▋◹╄┃▟▉◰▗╡▧◉╏▙┠┽└┥┞▹▰◶▝▜◰◳△┽▃◅╃◀╣▭╭◧╣╩┟◠┯╣╷┄╶╘┣╗◫╜◉╿▬╍┱◊▢┵△▵◼╪▄┲▋◼▫╱╋▾◤┹━╘◞╵◐┇╆┕◚◯┧╜◶╦╇║╙╗◛╝╿◞└▱"
  _894a4bbf[302] = "█┠◚╝╮╠┼╎┷▓┧╼╟░┐╺△▸▇◟╕◅◓◦┻▩◑▨╣◨▆◦┐┿▸▊◙╏╷◩▩┕◜▗◻◙◚┾┰│╤◮●●╳◒▷╞┾◴◀╗◻╩╌◻◀╞◨◅▮▆╚┱◑▔╾▽▘◙◸◧◑┃╇┦╡◜╩◎◱┧▒▮▪▦┝┚◒◨▊┉◍╃▦╕┧◩┋■┓▉├▽╹▣╹▱▞◫◚┌┷╀◤┄▃╄┽▤┋╍◖╥▣┸▛▾▕▰◎▬╬▾◢◵▮┃╼▨▢◙◅┉▍╵▟◡╏╝╾▵▛▋▉▃┉▾┤┰┉◿┦╱┯┝☀╱┛╤▮▕╗╷◻╅▛▾▙◨╍▥▼╋▃╔┡┅╞◂╘◻┭◳▐◌╗◡□◄┍█▼╾◤┈┚╚╅◆◚╤▒┅◰█╿▰╗┴◀╅━▀┼┝╾◠◤┛●╕◇┸◤◂▭╲╡┠┥├╭╈◛░◎◇◓◑◖┅╻╤╧┟╂◮╚║┗▐▮▊▢◌┎┞╨┰▞╉◝╴▤╢╢╪╲╈╀╧▾╴╡┣◧◘╖◾╒╧╮╷┥┱▞◚□◫╄┿▫┝┽▻▒┐╥◿╏◒┚▸◧┎◸┪┿◵╟╙◔▀◀■◦┡◍◳◬┶◘▖╆╷┕◎╙┯┇▌◯┅"
  _894a4bbf[303] = "▪╱▩║◺▥◒►╴╽■◍◝╝╓▥▤▛▾█┳◅┇►╿◰╥╢▬┧╢▧┸◌┦◗┸◹┧▀◴╨▷╻■╦▇○┽╴╊▉◯◈◙▊◒┺┮◁▃╭▄╕◁▷░┿▬◶▼║◘▟◴┥◌├▌◿╁╃╪╶▖┊╳╠◶╽◺┆◈◰┎◈▻╴╔▒┏╪▸◌▤┌◵◜┷◁◹╱▛▉╿╵╊◩▐┱◡╉╲┷╋◶◂┷╁◬┺▴┡▰┞╗◂▁│▷╸▘▟◘╴┆╪┑╻╓►╛◨◼◼◪╈┖╨╔┰╞╇┃╣◭└━▪◱◳┡▏◬▚▂╋╖┈◣◉╖┹▖▒┬▁╛◔╠◵╌◍▜▁◕◄░◅┅▌╚◌▾▧◛▰┨▝▂┉╀◃◫┨◥◦◁◸╗◴◒┯▚◖▲◝◄▔▐◩▆╃▁┢◖▄◹▞┒╔◨▾╱└▄┄┣◨◇◊▄┼▒◜╖╔┮┍▎┫┾┅◹◀┐┝▋▵┹▤◗╈┡◵▴╶╻┷▞▼┽┇╔▕┚┳◟▮┴┴◦◱◡▐┾◟◅┚▇┼┚◬┩╘◳◫◈┥◞┑▌╙┙╱◊┅║◯○┼▜╍□┬◄▣┋╟└◀◨┯┷╖╳╒▾╠▱◄┿▸◄◒◁│╵△◾╥▏╃◠"
  _894a4bbf[304] = "▎▛◑┅◸▒►◣╽▯└╁╋◝○▧╎┐╝╮╫◾╡▱╡╥╺╶▲╹┸▐◃┪╬╈┕▯▃┬┚└┪╼◱◃╔╽▽◮┆┊┡┖╖◣▉◙╺▍┢╦╣◶☀◉┤◹◥┹┢▧█┹╖◕◅┵◙╇┙╻◍▻◹┴╹┛▽┟╃◸◝╤▤┊◺╽▝◁┕◭┢▔╓╀╳┆▝◝╘╧┓◧▷▮▓▃◊◝▿╵◥▋╄▭◢▖▊◥▪╪◟╦┯▏►◿╄▛┞╞└┽╼○◔═╂┤▄╯◫┅┱◹▄╱┠╁◺╟┏┍◬╴▼╀╯┞┬▵◤╽◮╛◰◔╠╝╞▾┩◀┣╢◑┆◣╲◜╵▒├◲╓╔╜┷▇╼█├┋┞▲▶☀◮▍◛┡╖╿○▵◕┑◹■╭╾△▘╧╥═■╫┍◠╏◝◾◚◀▮╬╻◬▁╉▽▖╓◽◄▭◥◄◩╄┞◑◱┍◰▢◄▊◁▉╗▄▧▻╷┣◪╕▉╠┽┵◉╜┭╉┑╽▱▥╟╒╰◆◷┾◼▄╄┣▞◢┖╋╝╓┬╉◗◤┥╋◄□╧▃╭┽╽╾▘●▮◜╗◣►▟╁▍╤▞┯█▄│╼┗┦◿◵◽┼◶◖╎▶▮╂╯◙╙▐▹┓▂║▼┆┏◩◺"
  _894a4bbf[305] = "◩◇▷○▵◇┴▯▣╾╋╍▅┫▓◉◝╛▌┥╆┐┻┐┇┛└┱◤╃▎◶╿┚┗◂▸╗▄▞○┢╱▧■▿╊┛├┰╊▼◽┄◺▨▎◓┭┓▏┸▗╟□◍╪╰╬╚▾╦╾┩▓┙╢╀◴█○▶╞■█┯╪╠┍╾├╩┭╒◅◿├┄▲▎▢▴▐╎┆▮▵█╽╆╿▸┤◷◰◰╁╍◫┝◍▒╔┽◜◅▲▔╕┭╱▕█┇╓╧╵┗▿╼╸╬◤╸┏╊┗╞╃◉┻▫┅◤╔▊┝┙╌╊┎▆┌▟╤▎┎▵▙╓▤┚▌╾░┇║◠▫╼●┅╢┧◛╾▕┻◩▩▊╯◌▘◟▲◗◽▩▐╿┲◼┿├◶▁◝◠◘▸◒┿┟┐┠▢◟▇▿◻◄◳╚▇◟╷▊┛▧┌┼◘┽╦┋◫═├▟┡▲┬◿╩╫╾▫◖╩├┃┮┇┙◊▟◎◄┞▲┼╝┘▽╹┷◁╢▴◲▹┪┠◿╙▥◬▽◨▤│┥◴┊▲◃▼┝▆▌◜╣╾┺┇◊▄▶╹◱◆╫▽◊┱◱┴╝┝▇◭◰┿┴▟┸┉▝▣◐◡┝◄╔◕◠╱▉┈◙└▹◕╥╿║◪╈╒┟▻╺▋╁◭╼┐┙┝┪▫┾◁"
  _894a4bbf[306] = "▵╻▞╉╳◓◞█║▆▧▥◎╈└┾┈╁▢╰╤◬┪◝◐◕◖●┛╵▗╪┄◝┹▊◮◽▰◅◐▧▏┋◫▅╀╻◬╏◻┱▫◺╵┡▔┓╏╆◥○◤╳◒▥┤┹▥◍╺◾┎╲╀◪◻◀╉▟┻┠◞▅╂◥▏▧╜◟▦▤▥┃━▴╤┷┡◒╃◺╮╸┙╇▓◶◳╾◫◡┲◫▲╟◷◁╱╷◎╨╯┺╆┤◫┓◛▶◄◪▸╟╘╁◱◜▦◩┇▭┝◪◧◂◤├┼◣●╝▋▕┡○◪▘┃▣☀◫╋◔○▽◆▶◞◓╢┱┟┸║╼◢▄╖▋◷╶◅◡┙╟╇▭╋┇┈╡╽▯▷╟◡▧╇╆┃┖◾┴▌◭◬╷╳╊◖◌┭╪◛┽◙╞┙▘◹╅◪▛◐╗╉┳╓▛┡╤◶┒╰○▧◱▢◚│▿▂╎◾▀╖◮◠▘◡◢╇╧┣╜▨▶┭┍◌╕▭╿▥◊▙├╣╎╝┧◸╜◸│╎◻┉╨◠▛═┏┕┎╓◼╬╈╺▛┾┩╬◖┫▚▟◥◕╜◇▗▗┹▏┕▏┩◓▏┏◫◸┬╻◒┆▟└◩╼◵▥╯▭┩▇╧▿┴▨▘◉╺◶╹┽┎▦▉◅╃▱◓┺◮◒│▰╺▅┳"
  _894a4bbf[307] = "╻╻▮▜├┲◳▹╺┾┵▥┻┩┮◥☀┝╯╩═╕◝○▴┾▎▵▵◭▢┤◃▶┱╳╯◜◕◛◿╈◨╳◇◳◹◲◴▫┒╜┰┿▧┰▛▶◻◶╊┷▍▹┐▍┗┿◽◂┵◧◠▜╰◷┠┼◒╣▰◧┺▵╌◙▂┩▘◪┍╁◀■▾◙▖┆╢◐▤▱┠┖□▘╏╹┗╿■◍◐▪┭╤◗┦▖▼◻◷┃☀◥┊○▞▥◰◈▆┚╇▜▿◿╄╄▫▙┌┝▜►┍╢►┲╡┏◣▴▄▥▣◶╶╯◪▞╦╖▲◟┒▞╽█┒▭◪◢▍┮◒▏╠▘┷╠◹▔╺▏┸╁╩┹┡╸╋▓◙░╬□●◁▔◿┱╬╇▒◹◿▿☀▙┑╌┥╁▿┭┶◂╆┃○▉┢◆◠┺╠┱╞◳◦╹◨┎╏▨◌┣►◦◹◩┾▤┓▁▇╋╾╠▢┛┏◷▄╭┭▱◾▰▻╝◪╚╰◉┆◇╁┾╷▞◊▐┷◌▟┭┖▁◶◞▞▱╾╎┵┛╸╖▴▎▓◁▋◷◆╞┹▐┳▧┷▽╩┽╉▅▘◞▋▩▓◌╕▴┒▶╢╙▀┭▉◪╅◤▵┊┪◭▢◜▞┘▟┾╙┗┥◓╆◧│┠◑┠◳┒━◿◁▊▘┿"
  _894a4bbf[308] = "◒┝┏╿┻┳◗◮▞┃╕┒╵◈▶▅▫╷┦◡◳▖◦┞▎╊◢▢┗╒◜╅╀┾◥◪▉◇┫╻◢◝◚◜╸╹◔◡◀┌┨◚◾▲▓┌█●▵┌░◥◃╢▥┢╖┒╷▆◀╋▵▏▔▮▦╅┖┲▸━┸◑╗▾╒┨┲◂╮┛╂╰◔▘▕●▝╕┶┝┡▮▔╋◒◟═╚╙▜◉╿▾┙▬►◝◇┼◹◌╇┾┠╗▩┃╕□▗◹◿▣╼◺○☀┖┅▙┃◳▼╣◯▶╹○╳┳┭▀◷◲▧◨▝╢┏┅┘┇◕▽┯┝◖┻▛◆╔┆◝◠▕╿▗╆▄►╌╶▉┠◂◲╞◲┕╣┩◢▸│╭═╤┖┖◸┏╮▍▔╫┡╈◽▆┙┭◹╩▎┕◚╴╭╰▏╟┷├┘◰◡▭◁╛■◱◻◧▶┑┨▤┳┰╽╔╉┆▝●◑┣╍■◮◣▋╠╏▄┐╷╴▥◒△╎◕▴◩╵┞━┮◟▪◑╉┨◣┥◽▧▭▝▇◚┋┣▶┴┍▴◝▅▚┓▞┞╋═╝┴▦◱▭┛▮◂▕┞◆◷▬▀═◺┱╞◸◹▦▪╗┽┤┳▌▛╢╶╩╩╗▔┞┧╇┑┄┧┎┏◑┱◽┘▖◪▆┹╔◵▱◅░▻"
  _894a4bbf[309] = "╹▆◰▔┇◁►╫◩◹◵┈╻◬▃◖▍▭╿▝┒▰◧▣╹▗◼╔▥◃◟┵◆▿┎╁◦◇╷▇╳▏┺╦╠◡╰□╫▞└◊╯┾▘╃╀▦░◂┊╏■╸┶▾▄▲◰╄╂╺┱▎╦▆┋┝◥┫╃▄╩╜╰◙▱◵▧┝╍╫◈┸╬◥▗╋┞╭◹╡▐┎▻▦◘◂○▯◳◛╞◣◀▰▒◄◶◗▣╻╆▒◐┶╔▴╲◣▚▐╭┅├◅◃▨┪╔╣◇◐┍┊◸╟│╥▟◍◣┈◢╀┃┇┉╵┈▊▢▝╕┊┷┴╰◕▃▍▮►╣╨◃╆╱◩╊╲┗◦│◼╱◓╟┬◁◞┿▶◻┲▎╅┊▿┠◃◷►○◗▖┥│▝╴▷▙▝╃╻◄╍┏◇▨◄┴◿▲┙╹╃╹║◓╋◲┫┫◞◿┥▓┯┳░◺▵█╻▔╡▨▧╝◱▖╺▫◹┉▨▖◛◤╙◪▖╢◁┈▏┩◨▦┫▖◻╓╙□╴╢┋╌▉╷◬┖▸◸━┨▆◬┑◊▏▗┦┉▢┬╭◚▀┃╇┦╰◬╨┺┽◝┡◼┩╡╹▲┇▘◩◃◡╇▕▥◸┸╽◢▎┋┹┐┼◽┅┰┝╢┤┮╖╲▝╺▘┠╔▎╉╼║┌┽◒"
  _894a4bbf[310] = "├○╂┶▻╌◀╒▞╬●┛┖╰◷◔┄┙╵◗╇▩◯━╘▁▸▮┟◟◞▎▪▍┟▯◦░│╀▝▐▯▊◱▍◤◨┝▶┯◆┇┻▗╌╪╣▋○◊┑╺◁╚╞╟├◺┟╌┆┌╷◾┼◘╖◰╨╣▱▴▢☀▋┴┪▜╜┟▹▅◜┧◜◟╎╋◊╁┾╳◖╝╱◟╖┍◛◩╜╨◄╣◻┹┒▲▞┲▱◟◮┤╝╴┍◶▉┌╴◅◢╍╤┕╻▀┋┣╱◖▪▤◅◽◩┇╶◇◠╰▌►◺▝◰▫◗◀▱┸╦┹┷┽═┷╃◷╰◓◴┕┝◰◵◎◿◯▍◴▄◾◰◾░◸▚◮▎◘╥▣◭╬▦▥▮▙╦╪╹╋◤┹┚╲◁▞◒╀◍◴╛▕◁╙▦◨▀╠▟╛◁╨╺╳▬┺║▍┩┃┓◾▞┢▵╫◾◭◛┖┹◧☀┯┉┑▘╋╩╱▬◆☀◷┐┧◰◚▢╈◺◿▁▏☀╺◰◉◳●◡◌╠▜◢◭┗▶╜◧╘┅▤╁╯╘▖┊╗┚┽▨┿▇╏▤╟┗┆╝▫▷╬┘▕▀◵┨┳╷┲┹◝╂◒╄╺◴╋╿◓║◷▘┬┟◬◅◌╹╾┚┓◧◘╲◞┋▜╶▿│▏◞╁═◟╋┞"
  _894a4bbf[311] = "┕┋◿┘╜☀╲╥╇◫►◁◀◹╹▽◣◮┕▲▅┌◱┘◶▘◈┯┱▛▎▗◡▥┋┹━├▊◯▭┩▘╢┗╍▍┃┇╸╃◬◇◢┓◴▶╡╧┮┓☀╽▲╬╎◶┞┢◥┠╅┸┬┄┍●▍╚┳┦╵◴█╾◈┦▃┬╍▇▭╛┣┤◫▦◍▱▪◺▃▹◑╖╙◐◓╾◵╶▋◯╵┪▛╒▶◶▃◉╟◭◨▉▫┪▂▞╣┧◗╹◪▭╩◩▷◅◀╦◒╲╪▰╆◱▋▪□◑▄◱┷┍╎◑╉┄▵┙╍┶┒┼█╾◩╗◽■▀┺◳▗◫▃▏◰┿╦△▆╧◲┇┡┓◙└┸◦▘╟▽┛▅╄═◳┾┸▓┶◽╅◆◜╲▩◽╁┦▾▟┸▽▏┶▾┩☀┢╾┸▀◢▂╕▢╏▶△▭┰┴┹┕▓╳┪═◪╵╄╝◑▇▶┉▌╃▧▨◡◙╏╍╘▾▓┮┍┍▗╆◾┡▼◁◲▽◯▬┫▵╜▽◿◃╕╩▲△╲┮▊▲╂┓▷╿╹◪◊◤◊╷┃◣╸◩┛◐┲┾╻▞╖▙▽▩┷▣◫╶┖△◀╞◹◒┟╕◣╱◒╭▩┑◸╌▹▝▽◩▼┛┠▋▣╻┫╈╃◕┞◘╉◥┭◯╂┅"
  _894a4bbf[312] = "▧┭╞╡━□◇╳▰◮┇░◝◟▉╾│◑◓░┅▔╎○▛╾◑▒┎▩╕◰▘╡▫▬╋◤◮◜▏╓┌┷╻◤▀◲┰╦╉▹╺╆◽┪┓▅◰◃▬╫▞╝┊╌┡▔◭┿▥◨╿◡╮┞┉┓◸━╻┐▀┊◵▕┋▄┪┭┱◇╔┡◾◂╘▉╎▌◄◰▄◁╼╨╭◨═╞╉▉┾◀◁━▼┴▙╔┦╾◚◙┦☀╃■╽◲◡╲┣◁▀△▣╖▟▍┴┌┰◃╷┧╳░╣╓┙├┋┇◒▭◑╺◲╕◻▏▶☀╇▍┥▷▙╦╶╀╶┶◙┰┭┏▀┮☀▰┆◨▸╥◿▤◮║◆╁╏┉▫■◊▿▮┒╰▌●▕┞▃▮┗▋▉┨▛╺┍┿◢▼┬▯╇▧▀╦▯▚╩▊◕└┙╊▒╷┓╃◑▙▃╝▆◦╱┗┎╸╤▴┗◣╏┠┢╴╩▌◬╻╹╸║┿◃┍▙╆▃┵┥▿┯△◻◍┘▞■┡◡◱┃╀╘┱◣┋╴▮▐╚┮╓◻┼┿►┍╭◩▶◤◎◑╳╹◤╜┭▗■┊◬◣▁◊◬╔◬◼▜▵◵◍╞═◊╯▫◓◳▀╖▂◭▖╇◱◿◌◭╼┺┞▎╨▗◖◎▶▽◈└└╼▣"
  _894a4bbf[313] = "◫┻◣┩│▧◮◦◱◸┈┣▬◈◿╠◞▞◘▌┦┊╉◵╋╒□▀╁▴▞┣╆◫┤□┹┨╦╹╒┵┃◻▦╙▴◢╖╋╾△◊┓▱◠┆▦╳┶△◢┖┹┸◨╇╫┦┑┰┓┥▜╦◀◞▰┾╲╥▃◃┣┑◒□┳▚◀▷┺╀▯▼╿╽┓┉╎▙▧┰▭┴┖╯◰┆▏╞┺◵◸◓╏┡╃◂┐┳┲╽┕▸◠▲╫□◶▉╿◣◧┍╿◓◄╣◺◱╔┗┊◎└▌◦╝┣◢╾▭┞╚╁╒▾┰▒◴┈▾◾◃┫◥┆╶╹◴┕┟◔◯╗┌◸■╬╣╇▥┑╽┏▱┼┦╰╠◧┣╉┻┭▔░▭▪╌◔┃╱◣┗▯▉▁◘◑┑╕▃▨┊☀╉◄╏╫╚◆┄◠◱╶╆▧╍◰┖◢┩═▔┃╜▾◢░▍◀╋◥╢╫◑╽╗╧◼◷▙▖◁◡○▒┗◜◤┑◰╚▖◴┖◆╢▬◢┈┚┰◨├╴┏◂◅╹╞◆┗╶▀▯◟╊┳▨╬▍┟╱┋◪┷╳▸┮▼┣◯╨║╘▆╇▉◻▉▍┿━☀▄╏▊▏┤╟◥┙╝▙╝◣┚┺◌┄◩┣┢◎┰╄╷◆╖┽▮▕◮╞╹◟◨╷┹╷▟"
  _894a4bbf[314] = "╆╿╟┛╴▿◹▢◲┒◮◀━┮┵╇▧◦▅┮◲╵╜╦┄╧▓◠◎◢┸┥▁╿▪▲╀┡▷▋┑┴▷┝◡▿┫╷┄◽▙┫╵╢░┵┷▂║▾┠▱└╗▫┋╤┄◵◐◀╌▢╯┦◴┓◓╈┍▧╚╯█╣◜◳■▘▬▄◹▗▱▣╸╽╴▩▊┈◁┓◼►▆◅┧░╦■◅┫╬◎╘╏║▤○▜━▐◦┕┖┰╢╭▵╚◷┄╘◑▎┮┕┸□┠▲▙▬▖┗┫◭╭◵╡┇▢◮┡▔╛▱┑╧◥◺╚◨┱▖▕◅▻╱┴█═┭┥▥┕╋┙╧╵◂▦╡◵◉▦▆█╆◪▼╢◣╛╵◉▖╄╅┠◑◯►▲◧╟◭◟╒▧◤◠╄○▩╬◠┄┵◮┏▝╍◇╱╯┸▒▲╼╿║◗▚◧▧▟▦▃▿┼▯◮◴☀┤╃┢┋▵◼◝◄┭▇┵┖▤▐◼╄╥╫╭▉╬▃◪┵◤▎◀┰━◳◌▫◍▵╭┼┓┕◪╀▔▱╱◆╊╛┾╖▟◚▛▴┒┕━┽┬◥◲┄┮█◞┑◉╹◮▎◽┽▧╥╒◝╂▣┋▐└◑┒╈▙╱◡┢▮▝▃╧┯◴◞▷◧◨△▋╈╢╉◭◵╉━▼◌◵"
  _894a4bbf[315] = "◁◻└╌▱╮◼╇┃▜╃◃◸◊▓◦▹◉╔▪◎◨╅╖◲◫╋▙▜▟▙┢┭◛◀▝┘╄▐▖╶╧┝┓┙◨◆╬╡◭╁◣▔┅╲◽◦◦◫▋◎╃┺◪┃○◡╴┆┦┾┹◰◬╉▾┶┣◿┇╧△┄╞▶▣┞┙◴●◸┪▮┴◑┛▬┅▛╜╫╦╏╉▚╔▙▆╨◯▿┒╠┚▂◣┮╟▆▕◄┬╛▄△┐▶┞◳▟▲┎◫╒╘◫◸╻└▾┅◅┲╟▫▓●┑▍█▩◬╄┸┒▮┕╤┵╺▌◐◳┻╜●┽╔○└│◥┺┏●■╬▣╂◓▵╒╽╷┭└┘┬◫╙┎▌┄◫┵┌◝◅▾◲╱╹╶◞▀┕◤▚◑◅▔▁▗▷┖▘┤◷╢◌█◐┖◑█┢┉╀☀╕╙╔┍╀┥┼╢▉▋╩◱▼━╴╱▯┇┉◥╈▫▨╊╃╥▄◒◹◎◙┷█╶◯┋▂╷▅▧▰▴┑▙◳╟▙╵┏╛╤┓╩┤┌◛┱╅▵▅▐◇┸▦◷┪▣╡◈◁┢◧◫╪╚◣╓☀┝◰◍╿◭┤┇▮┩╷▕┞┠┚►┹╰◤┶┦◶▯▸▗◦◃╴◝╄◕◧╵╂┏◳◘╿╎├╛◭┳◠▏╄▯╇"
  _894a4bbf[316] = "┯◽▒┼□◪┴◈╹╌◽╤◬╋◐┊┗╘╈●◠▍╧◌▟╵◗◷▨┿◅┐◴┣◤━◄◬╅■▊◰◑◩┚▟╆╃┖▕◰┉□┃┽◠◩┥╍▕╔╵┌▋▬▨▊┶◜┷◢┲╄╰┹╀╠◌╾╌▘╼◩╸╹▼┆▀├▣╫┺◧╿▿◮┻│┠◱◎┚◥◖▬█▢▦▜╭▴◯▝┇▧┗▶◃▁╁◁┖╂◔╃┐┫◩┎◖▼◛┵▁┞◾╶╘▤╺▅╡□◈▚╏▩┘□▯◞◬┶┞◾┎╁┺▣┹▸▀┢◂┎▜●┍┾▐▫╜▫╥▝┕◗┫┞╹▹╯┑╳▵╭▍◢┡▄▼┲╄◯▿┗╱┵╭┻□╃┩╉▕╓▗╦◓┩▅┐◊╊┫├◺┡▶╛┗╱╰┓╃┱╓▽┹◹┓▙☀┺┰●╻┝┮┆┓┛┪╛┝└▂┹┪▭┢┯┹▎►╞╟◹◇└│◩◯▰▃◬╁╒▯╲╋┐╫▁╌╄┘▊▞◉┉╓┷╨┰◘┙△◆╀│┚▎┹▨╲☀▜◎┴┡░○▮◯╲┵▩╈┓┬┙╾◣▱╴┵◂┹▉▞╚◆▌◮▜◐┄◄▍◠╙▤▟┵◶┡◽◪▁╠◁◡╖▶◖◅◘◻▯╅╺╿◉"
  _894a4bbf[317] = "▲◡╍▃▖┽▚◍┝├┦◌▪┐▶╨┛┖╛▹◳▭△┕┏═▽┎▬▀┏╊┵┥▘╿◱╷╤◘▖◀◣◓◘◁◎◰▄▣┯┇◂◁◅┫▇◱◳▷◾◽┽╆◞┭┙┪◼┺▽┕┑◠◰●▛▋┉╤◒╄►┞▐◅┬◾┋◳◃┳╋╛▜╷┍┻┚▄◱┊░▜◇│┕╵╔╷└◳╾╍└◶╏╩╶▟╞┖┋▲┈▄▜┵▆▓┉╺◾◎◱◕▗▌┯◗┶◸▃◵▿╃▖◿╾◔┼═▞╭┞╚╋▾╖▰╣╪◻◡◾┇◫◌◞▂■▓▝◚◁◁◧┩◔╯▐◀╔┻▟┴╧◫◭▖◚▷▛━▿▴◳╀╡╭◑▻◽┞╀◛◞╫┠╲╔▧□╤╮►○▦◎━╴━▋◱╾◦◈▗│☀░▒║╌◊╛▚╖╟◌┾▗◂╟╉▷├▜╾╋┉╄╬╀▭△◙╿╊◯┧█┒▘╮╗◌◒◛◺◿●╖╥╌┛└┢▍╉┆◷╓┽╊╯┖▖▾▷◒▸◚┱◬◼▧▹▅╿╗╡╢┎▓╽╸┼╣▸┵◳┣▔◚◘╛▻┘◚╋◒╙▐╂╵╬┽┿▝◳┃◢╛△┞┑▆◁◘▔◺▁◸╥◧▛━◓║◎◱╂▷"
  _894a4bbf[318] = "▞┤╙◪◚╛╶▿┙◈◭┊╙╡╽▷╅▛▰▀┇┍◲╇▫┃╔┡┒◸☀◨┗◩┈╽┙◫┛◓▙┥╓┄◡┭┆╠▚╜◜╜┃▛┾◩◃╌└▪╉┻┮◖▓╚├╮◔╫▓◐┳▽╬╪╕◒◼┮◄◡☀◶╰◉╯╉■┆▛╶│◗╤▎▛▥◕╂◃╒▭╋┱╼┗╫┶▤┙▘◮◵▍┫╉▾▜◨╙╃◘▜◐◂╓◱╆╮╅▇╰┎╓║◼◻╨╬╁◢▆╇╅▎╃╀┎╲┮◹◒╭▞╌┍◦◜◈╵╼◆◯╣◦┡┡┶╅▯▒┲◎□╷┊◸◲◝◅◚═╌┼┮╱╼▕▹╲▏◎◩┛▝◥┉╿◓┒◞╻╌╱▪◨╎┢┅▄╊▮┧△○◈▸┎▌┫┢╼█┺╗╞╚╺┊◯△┖◞┤╁▰◟┨╵╽╈◓┓┵◧▯◃╝▊╖╱▛╔▩╝│┙╇╣┘▼◔╻┮◝▣▋┈◛┧▃▢◸╲┮▨◫◙◽╣╟┛╺╩┶◵╊┤╜╞○┄┓┢╕▆╜┰╅▧╘┈│▞▆┘▰╷┬▹△◥╡╠◅◊◭◓▍┞◨┫╈┺╺┫┯┚◂▦╦╀◆▫□┝┴▯◟◩┦◎╪◆◮▜╉◁┷╀◖╏●"
  _894a4bbf[319] = "╪▭◭┦╕┦━▆┧▷◤╋▂┟┗╠▴╁◆◃╮╟╭┶╕╅┿┧▩┐▚╥└┒┎┶┸◂◠┚┋◟┈▲☀▁▟▬▚╃╺┭┅┇╕◮▦╬║◞◹┋╏╍└╅▆▝╛▗╛◌╁┰◛╜┾▚╹▤▌▀═◧┽▲◣▻╩◀╍╰▛◥▾╠╫◸┊╗▗╏│┳╼╔◺▤▩╫░┮◬╞▴═◷◁▞◱◙┒╫┈┥▐◟└▹▸┴┸┻┋◝┋┙◨╕▪┼◶╹▔╕┢╥╝◲◟┟◌◽└┦◁▤┒◃┨┶▿┶◚┊╔◔▔║┈┟╍╸┫┌╻╛┭▰◈╴┫◌╱◥╛◓╮╤◀┴▣▙◃┥◨►┬┖╇╖╪│╈◌◲◬▊╽┑╽◶┏┭┋┆╌╯◢▸╝┢╪┰╪▪═┧╼┵╖◖▂┮┸▦╱▩╾╋▘┄◾▄╉█╂╥╁╥□▮▩╍▞▯▎┅▢╡┿◊▖╜▗▇┷┭▞╭┸▼◿▴▝◎█▟┹◑◐▖╲◜△┭╎┿╚△◂╷▼╃╰┲▥▨╉◄◸┣◗◖▢▦┒▌╭┚▶◕◞╛▫◲╰◢◰╌▖◬■◆┑□┏◈╾╫◁◽╃▨◷┓╮◦┊║╘◴┒╿╗◡┭┽╟┴┙▻▍┝"
  _894a4bbf[320] = "╡◬◠◳╙┎┹▏▚┵◃▏◴◹◷╖◊◟△┯▘┻╉┄┚╩┛△┶◶╾╈┃◦┮☀┪►╿╆┐◅╼┅◟┤╲◞┣┐▰┴╎┧▖◍╝▾◠├▫╼┃▛└◽◄╚▶◺▎◡▃◗▤┓◄◭┮▿◧▉┖░▟╈╴╭┕▬╺▼◬╛▽▉◮┿◂║◂╏◰◲┹┥┳┗┛▢┛◍╳╷┼◃◙╅□╿▹┠◨◲▊┑▪╵╣◘◫┘┖◘▂▚◣└▴┊▓╏▎◊◾┙▻▓╣┙◄◌▽◎╻◮▁◻┢◫┱▌╸╜▦┊◌▆╲┙┘╲▴┣┠◫┙▱┭◀┦◣▽▎▬▛┪┠┋▁╺▉╠◟╢┫◫┕└┄▨╧◞┮┾╴◑◀▮▏◣┈▖◅◛◜▗▢◨╮╋◂▅╅△┗╭▃◞┕┳╎║╃△◹┊┰◩┩┎┌◖◷┝╒┢┝╈╈┒╱▝▄┟▕◙▭╼▗▿╶╺╾◷◙╷╔┆▣┵▵╛▢◷╪▒┠┤◄◮┲◞┈◵▮▶┖╒└▝┸◹╛╧◎░▋┐┴▻◹╔╳╅╀▇▃╭▁┑┢┓△┅┐◚◌╻╝╹╦◚▖┾▏■◦◙◒▧╺┡╞┑▸▅◈◻►◺▁▎╌◸╻╖◙╶┼┮┢◤▂"
  _894a4bbf[321] = "▟▢╳◪┉◉╟▚┹╾╛╜◚▵┝┯▥┷┐╡◘╳◔▘◴╸╫┈▤┘┦◺╿◀╯┒┩┥╊▛◤╳┷╯◷▎◹▕╶◃╕╞◮◀╽╋▗╔◤◕█▷╔┩◉▿┻▢▘◍█◖╯┷┖╏▥▒╢╽╬◫╈┊╪╮┢▵╻╟◖╄┝◐┴◯◥┊┏▅╌◸┽▉◃◎╌┅▒╈┲╀▹◫▦◪◙◰▧▹┼┱◆╛◩╣╘┙□╷╳┎▭┻┲▣◷╝┅▻◂◳├◘○╴┶╁╯╵╔◎┪╿▾◇▚▭╂┒╜╬◰┋╦╕┲╶◝▁◯◜◤╜╿■◖┣◯▉╇▐┆◲╬╰◢╲□▗▘┤◭▍◀▎┗╟▊║┡▞┯╤▞◉▆◫╽◝╼┕▰◾▯╂╖▯╺┐▙┄▵◆┧◝╠╾┙○◖◲◶▛┃▁╸┏▆◪▆▴╖◦┓▵═╒▔╰┗┭◰◈◮◌◠◺▃▦╦◇╱◟╅▕◰◷◥┩▷▶╍◢┦┈╚╣╝◓▢╽╒▧╾┵◃╦┌┙┡◧╪╂▕┥┶┏△▨┧◓╥╞┅◗◵◄◲►◢┺┆┾▇╧┕┼╧╯◓▉┨◭▵▨┄╕╲░┇╇▹◔□◚┅╶▷▄◜╄╼╼┾┭▤▍░╊╯◛┎▵"
  _894a4bbf[322] = "┭◈╶▀╘╭◽┬▏▶▁◷▦╘━▙┣▣◢◉╫▾▹◟▛┙╭▾○╅╙┓╕┎█◨▤╸▷║▎●╺☀┪◾╅◉◦╥△▟▻◺◞┿┒╊▪┐◠▅▭▀◀◰◉▖┦╴◧╴╗┵◓▤▼▿▃◸┥▥☀┦◟▔◜╕╖╏┈▂╪◪▀◟╳◠◼┿▧◸╋╉▷▧▞╡╽◬▟◢▆▣▁┐┴◄▘◖◌┍┓╃┞▄╚╈◐╴◪┑╃▵┳◉▜◓╇◾◹◩┶▕┵▔▁┃╘▬┢◉▮◝◮┨╷╨◫╀╞▰┅╽┛▰╉◷═◺┨┦┩┸▃╾╾╹◪╛▒▀▵◥▕◷┡▞▼╫╅╸╉╿╂◯┇▥┞◂╾◶◘╶┤◬╻◸═┃╿▴┲◒░◽◹┚╮◑◊┑╬◧▌◸┣╶┹╴▎◹▩◎▔┣▜◢╔┦▄╴┺◹┓◫┏◱┘◇▬○◍◖◱┷┅┵┠▋░╦▬◧▇┘◼◒◧╷━╺┩╌▾◖◗┮┫◛┑╡╽╞┞╩╀┛┐▏◢◈╖┗┾◑╈▷◖◅║╽┗◺◟◟┞╊█┋◄▚┐◛┉◹└▤◅▫▼┱┕╀┇╒▔┼◫▊▲◂╧◪┙╖◨◌┪◄┿◊◩┋►╆◜┌▶▐◍▮▢┍"
  _894a4bbf[323] = "◐◷●╩◄◡┉▮▩◆◼╉◇┳▛╻┩┠┾◴▋╡╂╯◳◌▻╠▏┩┿◮▮╍◯▢▭◸┢┓╟▥╈▄◆╺◢▸╛┤◦┟▁▕■╜┟┨╇╸▻▗◝▙◩╧△┢╺░╁◴╻◳╚◔┫┃▝┈◸╛┸┮╌□▛▀◠├▌┴┖▞▞▂╶╿┼┎◝◱◖◬═┸▐▂◸▖╎╂┱◟▔╾◛▍┕╎▗▼┥◭┎▼▁◦▥╎╹┈◬▪╎◅▇◔◸╦◷▁┽┦◣┵▰◁╣◓◺╤◸◤□◥◤█■▗╵▱┡▲╵▀┺╎◌┩◾╃◮○╸▔╃╓╵◧╘◺┾╯╁╌┘┯┾╨┘▿╊╠╖╀┱◤╿╦◙◬▖◒╉╘┡╺◀▩┺┵╶┑├◡◂┼┭╖╓◢▛╀╷╎┰◕◙◣▍┓◘┡▯◹┸╎╮╙▿╯┩╫╠┚◲◯╱┽╦╀△┬╊┅▋┭▃◣◿▒◁┠┞║┼▪┎▌◵◁◱╀┿◄┞┚◥┡▾╭◛┾◹◓┉◯┏◦┸╶▟◻◾◛║┄┩◟╌▸◄◜┏┞╃╶◓▎◴╿╄╺▐┕░◓◜▃╝◄╲◅▷┥┐▦◯◳◪┻┣◅╓╆┓┬├◊◉┠╳╳┨◨◑╗┒◡╍╽┶┌"
  _894a4bbf[324] = "◉┴╪╊┞▊┽▂◱┺▴◡╿▩▗┸┴░▬╟┥◦╵▦◈◪┖▞╰╂▿╸△▵┕◦▧┓◄▯╈┰╀◳◹◺┉╡▹◴▸╾┆┽▥┦◰┚▣╘◡▸▻┕╌╞╤▱╿┺┹◖┥◵▩╣╒╠┛╂├◛┾▝▬┯╻┃▣▶┓▏▽▂┣▙┼│┊═┴▛◠◻╉┘◡◽╳◯●◙▿┚▝╱◞◞╖▔╒▽◄□◳╪╳┝╼▦╒┣◣┿◟▸╫◣▭◌╥╜┘╍┭▶▥◁▚▊┆┧┒╙▏◟●╃╼├◤▚└╨│◷┲◮┌╳▅┐▜▃◶◪┺◣◅◪◓┳┳╞▔▹◃▪◧◾┴◉◛╩◱▓╳▨▢▞◁┳╃╴◳▻╭╡╶▓◿╥┺╼╺┓╸╋▉◸▬╒◸◊◚◂▇┇◬┰▿▒╤▇▪╳▁╞▞▉━┍┶▀┄◿◈◘┈╻╁┸◴◦└┓▅▭◞┷╚┋▀┫┺═▬┠┧┕▪╞╣┫╼▾═◡┋◑├◃╋▍▛◣▖◰╂▉╖╚━▫╋┹╮▝▽◿┽┇▻◃▝│┊┉▵┲╩◢┪◲┺┃◑╄╧┚▨╴╒◜◯╙◙◣◵◛╮╛╯▏╲╹┼┓▞╠┤▷┬▨┇◱◅┽◛┍┌┠┲┣"
  _894a4bbf[325] = "◾┬╠┵┥▻◾◀┞╝┓╻┎┟╘┋╭◧┗┚◔┟▧▥╸▹▯▮═◼╵╞┊┱┣▖╽┑▽╭┗◩┿╱┊╸▐◦┢┚◦▎┮╾╄╀◞┡╲▆◻◆◚☀◼┶╲╼◪◚╁◪◀▖◆▎▤▥◷◩╻┈◄○○◆┗▸╘◴▗◈◶◃╰┚◹┫◽◴├╝◔▪┗┎╘▃▒╸▫◟╦┩◧╝┴┹▂▾╨╾▝◟▞◅▦┞▛▾◺◊▩▹╹┬┽╵▞▄╨▭◍┱◐┃▓▐◤╦◺▸▮▚▘╨▢◴╒╬╤◂╨◲╥┣◦▞╿┃╟┠◞☀┢▅┅◢◓▯╫┍┫▿▏▦◈┦╍◰◄◖┮┨┴◡◙▭┚◨┴╩◒░┵┲▂▕◬┃▦╿╊╥◚╻◐▥◺┈╏▉╨╈╳╥╀▌┎╽◌◎╟◇▯╹◂╭◦╽┵◊╿▣◲╋▍╰━◺╤▎▲┨◾△◺▋▉┶▟☀╋□◩▩◘╛▋╠╢╙▟▐╈┰╘◓╫▝◯╅┛◉◕╶▟╰┒┭▸◂┋╭▋╵◞╧╗┖▾▌◹╖◢╎╍╮▖┝╾╼┣┍┫╥╝╼▭┈▧┭▂┉┡◍┯◕┅┆▲╣◊▴◺▅▞╉╷▼▵╓╓◦○┊╜┆┵▻▩╕┇┉"
  _894a4bbf[326] = "◕┩╼┘╌┉►╛◎╯╰╱╜┑▝◪╄▕◯▤╞│╧▴▱▵◊◠▪┍╉◨┻◑╲▞◤╋◞▢▣═┞◈╬╀╟╩┻▣▃◁▿│╹┺╺╯┘◾◣▏╸╀╦▴╧▫◘╹◁┡┰◒▖╅╨╘┹┷╉┒┦┴╍╤┾│┐┮▍◪╘▋◡◩◠┻╯◢◻◮▱┾┳┬┷╸◬▞┱◂┻║▾┖┌╛▱◈╗▮┻◽┮◥╊╅▩▊▞▴┙╒◆┝▰╱┬┮╞┨╆┫◆╰╫◷◤┡▜◓┌╀┙●┴◝█▢◿▹◃◂☀┼◭▢◝▏▀│◖╴╦┱▘▸┐╩╬▱═╕╕▍◬╇┕╃┙▬╯┸◁◫╬◰▁◲▾╵┈◺▎┦▇◼◘╂╿┲○◹▒╘┿◖┧┃▁┈▫╈╜◖╍▘▪╂▓▁◴▏◞╱┛◡┱╥▒┺█■◫╠◜▹▷◮╴▦┄▍┈▲◎▸╩┶◖┃┒┿▓▸┢╦▇◅▐◛┪╌╒▮◾╸╊▋◙◟◾╗▦◱◫◇╇▍┪┏●┞╹╂◄●╚╟▛◸▸▘◿◓▎◃╽◯┒◪┰┓▞┲◼╬◤┙◥╽╥▱▪╞╨├┤◹●☀┅┢┫▨◁╠╼◒╈┅┴☀◆┆┨▪╒◍▰▪╣┯"
  _894a4bbf[327] = "┵╔◬╕╖╢╿┿▋╿█╢▀▁◒□╳◩╏◶►◟╻◅▘◐◄◄╡╻╀◗▉╖╿▾▲╄◎◡▲┝┡▵◈┦╶┶◷╇┽╶╺╄┑╰╇╥◾▹◀┛▰╒╳┽┿◂┴╧◗┠╮◴▅▚┑◃◢╪┮╥◦◲☀┶╪╧┘┗▲┯◘╔┆╴═┇▍▚◻╗╬╨▼◆┽┩├╇┹▎┸▏▏◅┛┶┽╹┡╖╇━╈◟└╩┦╜┡┚▻┷▬╆▉▓┣╼╉◔◜▵┿▏■◼◷╝▹╭┳◃▒╦┃▨◟┱╊◨╫┽◧◍╯╩┈╬◙◹┤◗┙◟◷◣▘▆◺╃◆▲▾▫◩╂▵┒◘▄┷╸╪▹▰□▭▻▶▍╖◝┩◫▖┇╽►┱◝┻┣╪╪◎╗█╬░┗■◢╅╺╘┽╲▝┞◓╛┩▴┥◟○▟▝►╭╲╾╊◍╯┕◻╁┥▅┮◇┦◡◟░◙┺╆◃┧◈◳╷▼╋◇╲▌╫◧╞┘╳┾╵┹┻◓╯◊◄╨▆▟▮▥│◈▫┟●╚▿▯▢◬┆▫◨◜╞├▘━┛┕◙┡╾◔╤╪▷◝□╬═▭◊┖├╤▭◛╨◗╏◠╝╭▍╯┺╪◃◡●╸▤▶◌┊▔◛│◆◒▅┚┝┼"
  _894a4bbf[328] = "╊┚◎┎▥▐▸◜╦╫┕◪◜▫╠▐╫╕╨▢◬◨◤╱╲┬▐▨◖╨┸┕▙▔┲┿▨┧◂◩┕╶◤◵╇▨▹╰◑╈╝┧┶╙┈◹┠◵╪▾╽╝▖╛╹╼◺┓═┫╯◌╀▂┧◵▰◘▱╉┍╣╹◮◐┻┪╶▛╷◓◞╟◭╯■◡┎◠◞▤┶╜└░◡◺╾◨◇┳┫┠▟╳╟┫╱╻▌┞┚◕┉╘╃╹■┱▆┠▰╓┈▗┯┞╩┡╒▮▨╽╾◿┨▃┉▊═◚┤▩▝◲◢◌┆┪┽│╟━┃╠◽▥◰╓┠┕■▥╉▹┴╔╈▵┷▆▍▻╳┆▲┏◗◤╞╕◐╇▃╷▐┸┳◧◵╨┓◟╘▿┸►▣╰▣▃╳▷▩◦►◽╯▲╿◈╨▆┃╟┮╿◕╥▰┞╦╄╺┪░▾╣☀╵┢◳◧═┳◕╗◤┎◚▣◀◽●╆╧◼╸▇┳╇┎═┰▻╲▆┾║▎◨▯╋◤○◻┝▁╈◦▯◒╎╩◽│◛▂┻□┪▮◁▯▴◴◺◯▬┫◛▽▵▅◨△┝◶╥◺┬╸┞╺┘▎┹╿┅▚┿◳◈╜◉┩▊┨●┥╼┝▜┓╁◲╞◮╃╘╬▒╔◒┶▄◃┋┇┸◆╚▦▉"
  _894a4bbf[329] = "┳▝◶┨╣▇◌┙▘◟◢┤◺╨┾◼▾┥┵▷▝◀╍▬▨▾●◸◨╫◑╊○╜╀◳◡┕◄▝◃◎▤▣┯┪◒◆┦╇◐◩◐╩◆◂┭┿┤╥▔║╎┪╰◫╫┾▲◲◷╽◙╧▂◭┿├┃▾◶◣◰◧┳┅╓◕╹│▍◃┺◧▢┟◣╩┠◛▢◙┧╤┌▄◐╛╊┺├▢◅▅┫▣█▫╖▔◠╱┸┣╨┉╿╨◶▬◟▇╾◅┨╠┍╡╸┯△╠►◃◌┽┺█╷◩▩┐╰┫┾▻◌▿┘┿◺┸┌╦◀◁╳□╤▃╂▄╗┅▁╎▯┲┰┰┆┒▏┆╗╎▎◰◲▊▭◛╧◘┼▲╽╝▻┋┡╗◭▲╚┧▍▊╡▶╙■╛◤┺┍╱┕╡◛◲◉┅▝╹◁◐◽┩▎╆┓╀╖◑▧□◭┙◥╵◅┰╇◲▔┶○┯□╃▯╛▗┦□◚▄▐▻◿◥◸►┫╾┒◯╻◥▶┾┼▣┥○◆▱┤◡▏┷┃┕┲┓◘┯▘┌┗◽┻▔◰◑▴╧□┬╀╼╔▞▧╢┕╦╈╓┻╕▇◊┅◍◣┣┈▌▇╒┝┤◢┄┓┐▕┹┥▕╃◕╎┢◚├◩█◮░▰╂┒╷◝┱┠▃▝◐▖▉"
  _894a4bbf[330] = "◘╈▼▵◶┗▛◇╓┩▵◒═┚┞◬┳▇┊▴◌▀╦┌└┛╱╾◷◨╌□◎▃╻╒▦╦╏┽◿┕◐╫╾◟▾◱┼◩╩┰━◒╷┍▍◲╳┾◯▒◜╸═◖▎▥◅█╚▾■◽┡▲╬◕▴◑╔◣║┉┳◼◍◟┑■╩◹┑◻□◐╪┖▧▝▤○┒┶▶▘◽┕▱▏╔╯◺╏╕┕┞┓◱▼▰┏╹◩◣┣◝┑▋║◹▔◭◛◮▥┦┠┡┽◳▛◫╏◮┻░◥┳╊▙╩▎◃▫╹◛◗◭▒┶└╬╷▘◪╘▿╰◮▃┰┪╸◜▁└┕◀┲▴┶◉▵╡▝▦◐╦▬┍◿◥╈◲┩▓╡┲┙┟▶┷▼◒■▓╏┫╬┆┼┎◟◴┏╯◦┵▃▭▹╢┳╰┐┉┅┸◚┲┖▸□▣▋▿┫▗▂┸◂▄╃╣◊┞◬╻╟▔◔┈┸◎╢▸╵╀┑◲▷▚▭◔╱┆┪╖┋┍◅╦╙┧▙◷◛┢◯┑▵◵▐┄◺◁┪◇◙▨╂◸◍┡▝┴┼◺■▶◐░┨▸╄◛◯◕┏┆▁╥▂▖▉╂╵┭◆┪◭╔▷▾╩├┋▴◤╟◓▟◻╶╾◤◄◸◙▪┧╧▄╉╓┚┠◝┈╳◦▂▌"
  _894a4bbf[331] = "┤┎▥║◕◟▵▄╨┟╚╬◴╇◇▚╥╬╙▄┠▒▧┟╰╀◙╳┑╨◸┱▐▵━╪┗▉◾▩◟▪▿┉◲◮╿▓╊▷╵╷◛▪┚┭┙┪▼┣◉╣┓▷┽█▻╿┊╘╄┕┏▎╆╧◀╘◥▗│╈▊◠◬┾◠▍▙▣╒▾▾━╝┩╴┸◷╧╇◛▣▊┕╧◃┤▀╜╣▐◶┪▞│┿▊▨▹◢▪╛┡▿▁┝╹┾╻◞╏◥┇▂╎║◛┻╪▥▶▐▬┕╶▋┳▎┮╿═▮╬╻╷┒▁▤╩┤└▞◹┭└▍◘▼◐┣╎◙╢◜▐◥┡◬┟╆▯◾▾◎╛┉┘▟▊◙◑▬◳╛┺┰◦▩┧◓┌◂□╸┊╯╰◧╡┠┏┬▒╃▓┶┓◲┹▄◑▆▗▜╃◪▔◍▃╤╵◛┨◄◓╌╚┫╽◡▸▷▒╁◾╁▋◽▻◸┱◳┋━◻┚▇┡◷┘╬█◙◑╬║◠╴└┪◐┿▱┎┛▿╷▫▚▓▴◸▃▽╆┸▱▵┑▝╓█◀╠▵╕▸◌╎╵┆╽▀┕┼▤╏╿▶▥▙▟●▒╘▲▅■▶╔╷▢╝▤╓┊╕◱┷◪╹▃╤┓┚▖►◄┃▪┧┼▚▊┯▋▉╡◫╚◰◟▸"
  _894a4bbf[332] = "┚▧╸●╜◅╙╅╔●◉┣╍▗◛┗╚╷╷━▁┰▒▫┃┲◰◴┟◰┯◳◘▌╲┑├┇◈▕╣◬┦┵┓▍◰┏╇┖┾┠◃╮◛╃╌╥▏☀☀►└◝▴■▦╟╲║╫◐◯▣▀☀┦┚╍╛▟╯▩◅▲◠▴┯╆▾╡┈◟┫╚▧▚▨○┥◰◒┿◶▹╤╗┾◥┧╄┄◚┞◴▕╊◝╃▃◚╤┴┰╎┸╙╻╊╫▸└▻◝╦┰╨◥▞◊▽◧╥◗◅◌◶◌┠█▒╱☀┹┃▯╋▴┻◅┺◭╣◍▱╊▪╖◸◁┷▅◴▋▩╖╧◡◛◒┘┦◊▩┼┼╽┻┚◊├╪▝╿╽╈◠╲◤┩┛╁▫┠▬━◍╹╡◴╇▒◟▒▿◶╾◣┶▙◡▭╛┾▋╇▁▍▼▾◓┠◿▜▃┙╻┖╇◉▞▱┏━▿┍▩┠◔▅┏┤╳▫━╺▏╱▪▣▩▣┪╺╩┌▝┫◜▮┠╪▭▐◐▞▪╍╜╓▦└╹◚┖▚╯◝┮▒╡╎◲▻╈╡╃┿╋┉▔▍▤▫┭╯╩┣◚╓╓┄╈◉╻╼┕└▶┱◴◓▷╥╡╶◥▄├┺◩┅▂▏╳▙◹▁┑╛╼┅┭╺▕◆▦╸◾┵┉◫╏▌"
  _894a4bbf[333] = "┙┟◁◫◭▩┎◅┬▷┦▤┮◕◼╨┣▍╓◹╈◦◸╲╆◶▰╟▰╎◟┽▱▖◲╡█►◚┿◤┼▜┉┮┾◢╲╢▿◈◗◷═◔┫▰╤╮▚▩▕╀◯▩▦╿◚◮╷┓▁▢▉▬◦▜┍╇┫▟▷▴◨━┮╝┺┐╲◈╿╔┧◥┛◧◡╂◰◽╇┘◌┐◾┊▒●▵┃┮╽◬█◅╨◄┸▭╯┩╴╫▩╠▜╪▆◑◨▚┊▧▁◼╏░┕╭┛◪┵╧┄◻◺◄╇▮╅┻▾┊◽◗◯║╸◻╳╂▇╳◠┢▓▰▞╶╒╨◼◨╟━▐◺┣▀◎┍▓◑◿◁◼┥◘●◖▋◀░╴╴▫▞╺┮◖◛▆╸▙▖┖╁◡╙╳▔●◩◄◀▱◫┊┹◛╎◕◫◗┹┘╈▹▎◹◛┒┢║◪◉◪◔┶┦╣╓╕┇▒▏┢┤┨┎┿╥◇▔╘◘▵▵◞▬┵◭╵▵▪┺◱╯╧◾└╜▲╆▤▶◛┇◳▋╞◔╧◊└┓◛┋╴◚╸◘╦▧◃▤┎┹╡▅┦╼╢◪◪┹◡┋◄◘┆◀┲▮┃┧◮◗▥▶┉◴▋┭▨╷└╾▪┞╾◲◜┣╯╛▻▟▞╬┫┸◶┶◸◶▂◫╵┩▇┖┙"
  _894a4bbf[334] = "◸◲╩╼◝◽▕┋┻┥┭╻╊╼┼▓◇◶┟◢◉▮┼┍┑╒▾◈█╤▵╼◭▛╫┄╀▄╭╯▢┲▼◰◙▯◟┝▧╴╋◿┱▔◭╿◮╕╹◙◠╶◽╞▚◎═╏┱┲◗◑◲╺◳◭◧▖╔│┨┘┻▙▦┷╤╡┐□┨▟┻◫◖┾┷┢╨◛◬┆┭┈┝▣◾╒┑┎◣╝┻┌╛◛╗┴▸┙╃▤╲├▇┻╽░┒◡╭◗╅◥▫┘◮┯┒◤▛╂▽▟○▤▍▇╃┎╶▗┝▊╻╝┄▩◆┌◶▛▙╲┐╠◄╛◠▩┬◪▫▢┻▸◨◼◙◇◀▌▭▿◨◄◘┘▧╅┮┕┙┑○╢╲▌▓▕┩╓◓├▁╭╹░▍┐▋▊╊▝◠┗◮◸╗▱▚┇╔╲▃◨╦◛▬◪┾◲△▴║┆┠╼▇▘◝▣▿▙╩╡╚▐╄┓╥▃╨╛◧▨╄┲◝╠┆▝║◼◊┃╝◘╁◞■◵┱╣╖◣▚┒┻╔┖◒◝┞┈┋╍└┅◤■◙◞◢▇┘┪╊┾◮▶▨┙◻◒┛┆▨◚╍┡┆◥▄▊┓╠┅╂╟╏╆▰╰▬▥┹▱▒┫◘║▖◹▰▜╣┴◎◖▗◊▫▕◉◇┽▘┨┝╺◐◗◖"
  _894a4bbf[335] = "◾╋┖╁┺▍┯╁■╹╱╬┇▲◘┃▪┣┒◷▲│╖▜▊◒◓┅◬╒▣◢╏╺┟◐╩▔┹◰╳╚▹▵◔◿╩▵◁▩┖▖◘╆■◇▆╕▷◖▒╪○▄◘┺╴▆◙◢├━◆┫╵◫◗╍▪┦◞◞╬┚▔╧┨◜╀┹╾◍┝◞╵◟┎◓╅◽▌╽┓┙┗▐┏╰┗╭╤╌╍┉▄╓▥◉╤▷▦▦▇●┗┶■◤┭╦┾┉◀▷◚▾▅◝╣┩╳◒▝▏┦▜◑┳┑┢▵◙├◅▁◈┙╈╀┒┙◢▐◓◘◝◅◺▒┼╂┒◫▁╴▃┝◘┢┛┚▎▊░▇┲◫┢╣▙╘┦┡▧◖▇╸▱◕◢◠╣╤┭▷▯◛◁┻╫◑▜□╈◵┚○┚┹╸╯╨▄◕◦╠▎╊◘▎◤□▵◎┗╷▉◖╴┍┱┽▀┒┼╣╴┖┙◹┝▯◇┊╋╙━╁╌◃╎◥╞▦╈◩▟▮┄╥◦◶╅◺└│╧▮◺╄▬┭┎◞◼┅┢┢╕▯◅◀╉▟╻╿▿┊┏◻┽┃▃▦╰╿◵╼╋╬▇◫▟╊◿▅┋┥◃╾┫╡◺╜◞◊┋┪┲▫◷┠╰╃┃╯◄┶□▁┕◄▤◞□▤┱◾◞┱▸◁▭╷"
  _894a4bbf[336] = "█╗┮◈╒╽┎▫┠┬╏☀◥╕◾╵◨▼╁▵┾▉◊▘┯╢◷╺▶▣┵◃┿▷▓▷┱▴◳┑╗╀●◤▏◕┑▪╮▩▇█▼╚│╕▯┥◲╕▛▴▝△┹┒◙△●▀╼█▬▣┾╃╅┮◼▿◿▦◼┲┘┬◿◢╗┰╦◬┺╠┋┿╜▋┤◪╁┦◛╱▦╶┈╈╆╴◾╹▏▁╆▛◻╻┠▐▫▨▣◔▒┻▲◥┅□╡◥▚┾┞╷┫╷╘╫◠┄◥◎◩┚◩▎╜▁╭▬▖╪◦╁▱┯┎╺▍◀▽◤┦△◞╗▙▆◞┐◞╝▰┉▄▂◩◀◢┻◲╅◸╘◥╫◰┆◃┸◼╫◴╏┧▕╃▨◟◤▢┦◑▃╰╜▤◸╨┰━└◡╵◢╙└╊◑╄▩▲▾◱┒┭└▃▴┘┻┿┊▫▛▋◿◥┥┣┺◦◽╞◓▏◪┣╧◙▷◩┲┫▧┉▥▤├╅◱┭▕▿▍╴┅◌▄┨◂▣▆╎│▔◦◖━╔┍┬◆╠◯▞╒◫━╫◮◆╛╵◃╌▒┩◩╵┒◷┷╙┭▻◚▻╩╾▢┇┨┓┏┳╃╾┠▽◻▾▴╏╀┎◼▗◉▆◛┊▐▛║▨┶▦◳◠╠◻╁┉◚┵▐◤▢◝▞╳"
  _894a4bbf[337] = "╽◂◾◬╼┢╯▝╓┳┮┿◣╣▩◴◩►▴▩▀◒▏◳▅▐╄▨╅╙╬┇┯╴╎╒╌▝┥▤▇╟☀◹◔╜╏◙◂┹◫┎▷╼◨╨┓┳┏◲┩○╭▏┌┵╵▂╦╝◝═◾▝◐┠░┰●▻┮┹◔┡◍┖┉╤◌╕┛■▍◭◆▟▙◔▐╖┅◚╿┩╩▞◢◴◆┛╞◧┏▿╍◭┞╏▔◣╏▐┑═┄◕╦╮╳◓◸▴▦┒┅╏◺▅◕┴▛╉▛▐◢╢▏▚╜◝┯▽╁▴┻▩◍┥╌▙╫◔△╘║┧━◻▙┅▐╟▄◒◢█╴◮▙╩╫┨┠◠▣◦◚╓◽◰┮┲◡▪◚╘▶▧□◊┠▴╀▩┕◡◇╛▿┛◮└╲╸┝▎◖┧▿╻╃◪►┄◉▢▓╽╄◑┑◗╌◺╃▤╪◘▲▱◺◗╎◍◍┸◾◉╖╮┉╛▰╍▕◩┧╘╡▍┾┷┴━┽▕═◧◇┳╾◂╱╪▰◧◳═╖╴┫▧◗╒│┤▀▷╦┮▨╄▿◧▘◁◜◳▅┧┲◂┇╦╵▫◶╈●▵▓┒▁╁◦◯╨◾┏╼┱┝╵┸╉◼┅▊◂╪▥┓╊▋▥╸┼◄▰◣┹┯│║┖◛◷╸◰◺▖▩┉┤"
  _894a4bbf[338] = "┶┾▖┆╋╟◬╊╶┡◊┈╋◔▒═╾◄╒▟◱╼┱┐◸╮▆▟╍■█┭┫◬▉┒◚┳◥◂▃╲▓┃▆▬▝▷◠╔◇┅▔▕┬◃▟╗▸◫╁┄█╏╛◪╄╺╔╯◝▂◁░╯┿◐◹◌┾▩▅┒◌◵▨▤╜◷▚╥╢═╺┮╎┕╊▸▷▲┙═▍┙◟▁◰┋▧┾╙◒▹◇╚╡└┹▪╟╨┮┌┎┙┺△◼◵╊◧◖╷┨▒◖▭┎┣┢◑◮▃◘┑╱╘▨╠░◻┕╇╰◟▆◒◼▃┖▶◤┸◪┧╠▃◝▦┭┃◩▕▍┾┷◛╝◪◮╛▩▒◥▌▧┟●◖▖☀◐◲╩▘╆▪▧▉┈▙◢╰◁┇◞▅◩☀△▚┚╹◾┯◂△◍┃╲╱►┳╓▖╌▆▨╚▪◮┚╆╶┫►╲╨◘◤●▬┃┞◦◤┉◤╣▬◿◒◎╒◯◸▶┢┘╟╠◚▚┡◛▂┍╚◎▐▃◢◈◊▾▋┩▊╢◿┬▽◁╰▙┟╆╪◰┾◿┇◦◡┃◺◭◃◒◃╩▧◙▞◙╀□└◠╧▂╼╯┚◭◕◐◽◮╄╭▾▞┽◆┯╙┐►╱╁┐◳■┥▂┨▫┼■╳◫╘▪┨◜■┑▤☀▶▍▋"
  _894a4bbf[339] = "┿┯◲●┾┒┗╦┾▾▧┴┼◣╧┣╚┹▵╫┗▸┅●▖▆╎╡▆▕▅╒◼┕◅┑┄◂◤╛◍▗▼┆▹╇╃▮▸◂◔┄▝┌┴◒◜◢◻┎╮┞☀┢◅┢╣╿┠◱◣◨┟▗╦◨┰╺▢╫└◲▼┫╩◱╫╒▴○▒▔▴╎◂╶▙┬◈┏▃◙◽╴◤◎┟═■║╜◢╎╱┻●╬╙▘╥┘╗┋░▷┋┈◍▟◯┡┆╺┮╒▉┽▓▲◂▜╋┾◌┇┥▐┬┉╛┨◔▘╻╈◠╞┨░┽△▤┽┐◜┕┞╅╗┲█▵┆◃▷┦▭►╉▗╡◟╄╩╕▮▯◕◻┪┲◂◑┢╒▉◑○╄┡○◫┨┵●┽▒◽┯┌◥◴▔╚╚╗╪▘▾╫╳☀◉◗┎┆◣▅├╹╭┡┭╼┛┝╇▱╀┧╈▨▯┊╕╹▼┐┑╷◭▊►▧◴◝╢▻▴◕◫╲◩╧◤┆◠┭├┖╱╙╕┬┟█╴▉▘▎╇╜┨▚◹┷┑▷╴◨◱━┿╣▩┉◗╄▕◸┉┲◔◹◓╊◣╦┓▊╙╊▊▗┾◠╏◶┲◨▹╺┌┽▁╡▖▾┤▌╶►├╶►╲╧╟╩┾◐╓╉┫◭╁◃┝┪◵▲░╳┞"
  _894a4bbf[340] = "┽┉╈◬◡▄╆╘◂┚▐┲╕┞▃◜◆▹┄▜◺╙╓╸╣┘╹▷◳╍◇◭╾┲┇┃▴▧┴╅◜╟▉▖╡╮╯▓┱╂▔▦┵▫╓│◘◑┊▝╠╃╆◡╪╨╩╹┭◘╼▆◞□▏╃┄┳┆◹◢╊◟▉■└╡▷┐◮◢◭└◒▷▧┾╔┏┸╄┣╷┘▪╂┛▿▒◇▴╘▖▉╖◚┋▏┮┨◖▸◡┻┃■▬◇┃┇▤┌┿▐┤▨│▎╩┠╌◧┼│╨▾┤▅►╹◶◠╦╤┓╏┤╥┇╔▄┍◛▙╿┮╠▛▂╲└◙◧┨╆┨▾╄┍┦┻╧▢◗◦◴◪▝◹╇┍┨┳╚┧╍▫◍▎▄▬╝◍▫◻▎◸╴┲╽▣▀╽▞╭╨┙◧╲┱◨▝╇◊◧╫▝┖┙▱┙╉╀┘┍┮┾▉╴┢┘╌┯╭╕╣◇┨▘╪▸╵◛╲◾◹▸╹▋╣▊┞▝█╝█╙╶╿█┍△◸■▞┕▏├┓◵┛◪┌┦◑◡┬◕╙╇╖◪╺▤◤╵▋◨▪╨▷◆┍┾┛┌◘▾╧▮╩▁┾▟┟◬▯◭▱◣◞┟┇◰┙◤▯◿╯▨┟▤◯╘◷╝▉┟┓┱╅╇╼◳◅◎┐◜▋▐└┭☀☀"
  _894a4bbf[341] = "▕◲╥╍╫▖▢╕╶◵◔▝◞┚◱◶╔╠┓▼┝▢▇┠◦┎╣▿◿┘╂╼╬╅△│┓◙┻□▃▢┏╡╿◲◕▋╙◶◿┖┇╹┺╛◃◵▮◀▿┕▒◑╗◝◣◫┅╸╸◧▬▾┃╍▤└◬▂┅╃╞▇▿▂╅◭▜┴╪╤▻▝╳▗◤▽╨▓◚▎╷║◡◧◼┬╠▄┑●█┷▯┉╷┼┬┓▋╵▱║╼◟┳◬┶◧◷┛◁◊◊┌╏◚┡◩▗┍◷▱╺┪▇◦┕◉┶▘├╄▶┴┯┘┼╯◆▏◕◕▤▽┉◳◱◎╪▦║╗▔┅┝┇╌▃╉╃┱╎╉╮╀╋┴◌◚▽╿▎◚◢┛╺╳░┲▽╎▿┫╈●┷▼┳╃▓◄┨▸╇┪║╓▦┒◬◩┄┙╗▴╰┿┲╄┧▹◩☀◛╯╽◿◐╜╮▙▐╱░━▚▯┅╔└╻┘╝◔┶┋◧╲╣◵╽╨◣◧╾◎┰┋▵╽┓◫◺┓┱┽◴┌╈◢◯├▐◟╟╳◶╥┘┴╫╟╌▾┼▗◍╗┐▿╸╇◴◍╲◊╷▍●△◟▻◜┯┷▆┼◁◇▒╪╆▯╳╉┟░╍◴▫┢◳╯┖┤▤▷┆╂┑┌┊╃╓╣▔◽┠┎┠▻╃"
  _894a4bbf[342] = "◉╠╜╬◷▖◆╀◩┟▣┓┈▣╮◀╉║▚┏╅◕┽◻┥┑◯┆◴◘╱▓┻◹▚▜┎◜┓▫╤▎╔◌╞◴◉┐┒▲▝╜┼▊╢◩┾▰╄◽╝┪◴▶◽╂╡●◑▻┙┏◓┗▶╘┟╥┋▁◧┠◣┡╰┏▶▻┣◎╗▕◀◰┘◘▻╙◅▁◚╔┣╀○▔◾┟▴▉┥╗◛╏┰▤╧╊█■◡╂◾┖◸▉▼▖◤┵▹┃◮◾◾┴◑┥▇►╷╈◎◦╺◰▦▊╗┽┵┃◬▇◺╄╵╋╇░┈╋◆╉▢╯┾╒◲═╞◕◄◈╏┆▛┠◖◅◁▱┧◚╞┨◎┰▶┄◻╹╎╸○▻┉┈│▴◗╛▰▫┰┾┺█╚┮╣╃╯▎╚▝▄┃▦╚◕▨┯╧╃▻☀◊▲╘▣┸┷◹┡┒╎┎◹┠◚◢▅╰◖▐┄╫━░◅═◷◿╎▔☀▯╷╱╸┮▫╵◭╽▆◞▉◙┢╩╇▿╉▥◵┘◞▾◯◰╈▶┱◃┺◼◚┦╖╴┈▂◎╍┳△┝╆╻▮┇◌╉◶▹╧◒░╠◕▏►┋╫▥░▩◮╾╍◣►▆┫◮◠┌◪▌◺┩╓┛☀┒╤┙┾▉╥◉▾▅╫╋◔╓┇┧◢┰┴"
  _894a4bbf[343] = "┶▽┉◴┊┓┕◔╏◺▫░┊┹▖▅╄╨◪▝┕▶╁╙▶▫╧┷◝┎╺▎╈▖◄◳╃┾┱◂◽┽┖┗▎╘▊┮╅▍╁╤◌┘◯◫╃◸┕▝╒▟▬╼╶◉▉╔▐╊╀◖╗◒┶│◆◈╼┦┷▧╸▥┒▬◵╿●┊╟╆◩▏▪▙╟▽▙◰◗◟┐▿┋◱▖◳■╬┏┩◅▸▭╩╿◟◽▅△▨╢■┌◾╌┊◎◠╗╮╒▜╦┺►━┋▩□┘▵▒╦▘▧▵┈╰▩═┽▿╓◷╹▥◪◔╆◒○╎◸▙┐◈╝╮┅▨▆◾┷╀┃◗┗╼┶◴╴╀▁▇▯╺◎◾┈◴┾▋▫┧◄◂┈┸▨◾╳▋▹╩▶┄┿╤◙▘▹◽┧◸╝╯▚◘╘║◙│╃▖▫┽╍╺▸╞╍╉╦┳◛◢┳┛╮╭═◯▋◹╯╳┵┄┡▯◚▖◰┗▅├╗▾◶╗◧┺▣┻☀▣╤◮┬▵╅▴┏▞┲├╃╔▅║◁◬┭◊▼◾◽╾◹◮╨╛◌◺╀┒◍┅╖┿◰■▶╌╴╸◬◔╀╚╍◤▭┙▊╱◪╕▀◖▢▏╘▓╘◗┒╳◢◗▿┾▹◸╮╓╞◴◟◨┈▄┹╀◬◍┛┱◠┚┛▱"
  _894a4bbf[344] = "┞▮◩▽╁┗▒◶┿╸┍▮╅▓◀┶┨╈◷▎╭☀◓╴◎╅╛◰╿╹╀╚▇┮╄◨┳▛◄╴▽◇▽◆▅╇╉╜┟▰▖╘◒╵┶▣┶┌▅┅▐▓┃◰◔◒◛◒◑╹╶▚◂▮▌◭╈┅▚▵┹┚◢▪◹◅▋┋╾▎◶┧┡┹■╋╻◫╳◫┶┪☀┞╮◕╉◄┠◀╫◺╯◾┨◯┑╧┟┥▕╔◓◕■┃┖┙├░▸┳┪┕┷┖▒╔┓◂╟▹◈◫◂▮╿▢╹┤◥☀▜┠◲◭┛┘┩┭▬◥◕┘╃◂╏▜│┹╪┻╦◸◬┣╭▵┮╢╾┻◬◜┮╪◚╘▤┺○◑◟├┌▰◾◉◸╢▟◸╆◨╿●▂◚◃▬┄╘■╘◿┃▁╋╞▋╅┖◰☀╍┻┈┯└◜▢◶◾╂┐█▲◖╁◊▌▭▧║╧┕◘╟◈▅▭┐◥╞┆╍┒┦┡▘◞╷┢┷▋▾◁┪┧▦┌╜┨╧▀┧◘◺┤╻▵┦┙┉┽╓╯▶┏╡▔├╇▾╠╓╛◥║◨▆◴┶◢▻▉┴┧◯◮╤┝╼◦╹◴┘┊△◕◧▄▚╤┙┃╍╻╫╢╦◖▒◆┅●╡◖╚╫◯◧▋╒◹╆◖┵▊○╬▤┷╴"
  _894a4bbf[345] = "┰┽╰◂▩▎╇╈┄╲▌╁┲◳▤╁┄╜═▦▭┬▓┹╭◣╥╍◨┹┝╉╂╽╃▙◡┱▩◹╊◡┅╳▛╀╧▖┴┓╌▨╭╔┽◟◡╼┮▐◅▀◂╓┷╏▶△▱◑╦◪▅▰◥▹◟◆╙▴╫▅┝◢┒╫┌╤▲◧┋○◫►┥┫◲╂◪║┯│╔╅╆◹▧┖╜▞▊◌▅▅╄╞▅╄▣□◥┖┬░◝▯╽◉┡╔◰◦╣▵▁▿◘◄║◅│╥┮◳◖▘╿╖╃░▾┴┠◤▇▲┧◈◴╊╠█▂┽┮▜╼▝┇▃┼┛┇╤▿▾╦◵╇◙├╘┱◬◛▭▾┑╝▪◕╰┘┟┾╩┾◩◓◩┈▙╁╾▁╔┰◰◔╵▁▕▚►▫┟╾┓┥◧┇◫╨╠╉▓◚┗►▯▓◄┷╳▜╚▷◹▪▗▎◓╟▯╱◛▜╺╽╦╈┭╤┆╏●▯┎◤◔▖╏╼┟▂╼┿┨╨┍│╷┅▎▕▾☀▽╕┴◱╿┬◎▿▅◿▛▔◷┇┼┪├┉╲◥┻┲▴║▃╸◗◁╪┭◩◿╝╫◳╄◶◘┥┿━┒▿▰┰▄╼┖◙╠┨◎◌◮◃╣└◂◭◉┄╙▛┟┴▙╶┉┠◈┽◱┎╕┍┰┐"
  _894a4bbf[346] = "▵╍◈◌╒▆□╌╸┊┵◷▆╠╦◢┋◯╌▕┊╨▐┮╋╊◤▬╆╤◠▄┫◬┵╏╯┞┟▎□┾◛┿▆╛◩┠╼╨◔►┭◮◌┠▿▞┓┏◬┌┌╛╒▲╄▤▾╇╗╅╕◲▵◫╖◔┌╾╎◑╭◞╆◈◆◘┧◧△╭▮▘┼╕┑╩┞┝○◷╲╋▦╃▂┣▿╥▱▎╔▵┿◅┏◠┦◂┆╖┯╼┨╈╇╖┗╌┌╲▾╹╣╤▏┐┝◮╸┗┛▨▾┡▍▩╄◻┆▹◌▵◢▄▨▷┣┷◷╿◨┭╁├╫╣▋▰▘□╳◻┫▔▫╡┷╵╬┃╉◅◳╺▮●┳┣┶◈╣╇╊◨┽◐◻▀╴╨▔◹╹┄▁▧◽◝╇╺▞▮◡┳▄▯┕▓▾◨◒◖◒▤╽◑▛┍▷╇┊◟▿◎┯▃▝┤╸╆▉◌╰◧╗▩▚▪▒▵┮▥◷┤▏╳▿◥╜╍◌▱┕◵╷◢╫◘▱╋▁┇╂☀▞▻╲╖▷◕▪◽╤▉╧╉╴▯▐┚┷▦▋┘╋▅╇╈▀◠╕╫◍◢◀◼▄◢╴╬◌▦►╠◭╧┕┏╎▤┯┕╧▅▍╆▫◁╚◛◈┿▌▟┹◚┒╢┤◱╈▰◟▗▪▅▛◴╖▀◵┪"
  _894a4bbf[347] = "▓◷┍┙┞┧□▞╋┨►◒┳▉┸▖◹◒╗└▝◪╡┤◞┃┲▩┡◞▱▣▞◪▢╛□╳┛☀╈◳◾┵╛◗◥┹┨╺┎◌╻▢▱╚╚▆◼╪►┊╗╕╇◜┴◍┒┽◫┘◼◄┄▄◣┻◈╃◊╗┒□╇◦╫┉┿▴◙╈◣▒╲╡╫►┦▽◲┓△◖╳▰║▝▟┭▂◵▰┑◟◷┢▱╃◢▬╀╶▗◺╘◓╫╙▻╱┾┛╏╾┥┢╂┑◠┭╤╸┳┅▿▶┻▫╫┱◗┣┖◞◵◴╈╍▚┡▪┧◑▯▍╰◭▋║╽▄■◟◒▍╢◶╓╕▖┙┬◧▻△╸◅┤◥▖◱◜◧▷╹▍╲▍╠▥┹┉◪◺▙╯═┭═┱◀▾╃▌▲┆╵┝▽╎▶■╢╰╼╩┡▪◽◢◐┍├╪╂◒┋╎┝▵▇◦▢┟┯╈▤┈╧╃│┮▦┟╘╲╶◉░▧▙╁◓▤┚▮◟╧┒┌◒▞╉◨┟◝◯□┹┋┉►◮□◵▝►╴╟◹◪▎◉┏╉◩▀╍┕━╛╭┃▏┑┌◑╨▗┅╯▫┽◉▘┓╂▘▪╷▹☀╼┑╹┲┑▿╦┉┎◾┻┆▏┘┤╮▖┗┣◉▘▥╰╮╜╘╃╗◢◴▧"
  _894a4bbf[348] = "▮╵▼◽┩◉◩╢┋◠┵■│╺◤▂╜╜╆┆╗╒╖▛◶◃┞┏◨◢┗◉┖┭┡╔◟◜╛◽┄▙◔◓▨┘┄◳┵▃▸╻◽┛┎╪▩╵◒┶◻┦╶┶╪┾┋▴┖▿╌╤◅╛▶╳▘┸╫╆▔╦╿▣▬▴▉┟◲┰▀▏═╷▽◧◕▿┼┄┩┶┫■△╘╒╴┚┌◢◊▥╄▨┉┝╲◠┄┑│╗╀▉▌╻┧┘◢◿┆▩▬□◷◯▆▃◮▅▂◓┙╵╡▁◵▬┍●◠┧┠▟┸◅▭▔╀▸╹◸◉◆◝╈┭◎◄▻◜▩╶▂◺┋◂╯►╃◾●◕◂◂▋▼╁◸╬▄╁▼▯┯◣╘◫▌◽┄┸▋╿╰▇┼▯▵╅▮┠┎◿☀┐╽◼┵┖┕◍┸━┨╋▁◄╀┬╌┅▭◿╌►◜▭◹▆┊▊┿◳┶╁◞▲┆▯◌◤╰◘▴┟╇╦╒▾○┈╟┨◞▹╈│◯█┖▥┪╥▒◝◨◜┘◦□◫▹▙▁◙└◲╖┢◅└▗┇┤◀◵╳╧┩╩║□▊▃◇○▘▏┥╘▍╾┋║◍┑▋▭▮┊◹┦╗▜┅▸╾╭◂▗▂┅┉█╨◡╢◥◛◇◉◻▊◩◫▐◬┗◌╉╺█"
  _894a4bbf[349] = "╫○◌┣┳▾┓▮▶┕┰◧┌╺┫◛▛║▀□◈┕╲▪╦╇╤◢▐◸┏┞┺┭╝◟▓╇◾┴▊╉╋┝◞╶╋┆╿┬▨◁│╊┥╩▢◰┡▅┼┣╕╏◮┛┅▧◼╙◞▯┮╝└┎╮▨└△┸◠┊┵◒◮▮╩▥◼◤▣┬▣▅╣┦━╢◯◝╫┓◩▮╬╠◝┏┞┽◔╨┖┐┗┓╖╏╦▙◝┥▝◎┳└╵╨╫▗▟◽▎┲╬◬╼○┈▎┯╥╬╂┇╞╾╿◅┱╦◙╱┩◗┪┪┨┓◮▮◷◩▱┥◖┌▓╹┯┫╘┍┷▮►◒┡▿╗╜╼╕▨▧┨┃╸▰╒◍◵╱◙├◧▿┚▆▮◖┱╎┥▃▆◺▻◗╎◟►╅◓▵┠◷╢╫┛◿╇╠┘╹◩╔▻╎║╃┐▷┕╭▯┴◴▔◝╋◵▊┗┰╀◵▌╝▣╧▐┍┺◱╗┿◆◘◂┞┆╉▇┯╂▇▴▋◜┯┺▇◘│◞╕║◢╮◝◥░▧╆▤╎◱◺◼┾┟╂▆┮▯┻◍╏▸◎╅╧━◎┸┥◦▥├▜▏◧╲┸▿◃▞▌╶┛▤┙┷◨◽╇╷┒╃┟╹╅◑▊▰┦├┿╷╁◆▭┶◹▛▾┮╧░╖╂┄"
  _894a4bbf[350] = "▃▆╮▉┩◨╮┒◉╚╊╄▘▤◠◃◭●◹▊┉◝◑╚▧◴┿▚┤┿◙◧┿△╘◩◡┶►╣◚◮◣╈┓◭┋▛┽┙◩╫◲◹┴╗◓╛┍◈╿▮╱▦╚◍▭┞▁◪▘┲▊△◴◼◶▣┍╗╼┩▿▻╥┼┗╃╉╬◪▹▏┏◮▏▜╜▋╕╊═◂┃╨┓◣┶┺╴┭╵╒◉┦◘╫├▽◲╙▶◁◅◉┏╮▆▐◐▯┉┵◧▋◴◈◙┰╏╳▷◱▧◌▽╓┬╘┃◉▪╫╸┕┑◹◡╲╢▉┒▟◳┽▰▟╊╀┈╹┢◝▓○▾▀▆◓┥╥◉◸┪┽┊┾▆╜●◭┶╭▛▚│◻◕▆╌█┠╄◥○┽┒▥╬┦┛◷◒◞┳┠╮┊▸┹▏◈◉╧╜│△▪▩◡╺┩▏╌╶☀▻┡▶△╢◹┥◛└╩╡┧╴◼╄▟┕╃▒▹◑◬◻┽╨╌┅╖▗┊┱◺◵▥▶◜◒┛◆◄◽╡◻◒▧◭◖▭▓│╸╧▌╠┨┴┵◅▟◽▭◶◍▴▦╽┻◓╘▉▜╒▊╁▵╓╤╪╊╦▥╻╼═┤▷▿▓╛┅◉▬◈◙▥╏╪┘╍◙△◩┞┃│◲▱▝◚═▫▘▣╾┸▗├┻"
  _894a4bbf[351] = "╲├▭╘◞┕━╿▦╲┠╟◹◎╚◳╖◩◖╎◧▟◓┫▰▶▏┵┬▫┗▖╈┄╯┮┨╅┝┲◒╖┞┟╂┗●◉▞◐◫┤▅◃╄◐◘◦┭╗╈╩│╀╵◴╻◔╰╥╀╸┠◺◔◨░╷◺╽▉╷▇┃╟┅┣◼◖▍╮◺╈╵┄┚┽◺╥┵△◺┈◽▹◸╪╦□╞◫◇╩╣╌▸◀◮▻▱▷┾╕┪▱▎╊▜╴╤┽◍┠◷◻▕◨┄╲◕┤╹◿◛◆╒▿┥┬▰╽◓▂╯┛┯╸▬┅╀▻╅◛◖█╩┟◗△▟╎┌◇╇┄┏▋▎┮◍◬╩▱┮◸◕┙┓▦▛▵▣◿╪╬▖┫┏┴▄╾┉◃◡╾◕▱◯◓◍┭┧▕◥◖╞┲◰┞┨▒╚◁◎▪◉▂◗◞▨▔┷◃┶▏╳║╿◻◕▅╘┊◵┰╏╄╳╁╄┒◊▶╏╶┛┷╧┞▝╉◚╏┫╳◺╋┐╯▜╠◝╘╳┌▹▪▼▢║◝╿◼╍▪▰◆┍▙┰◽┎╲┚▟▿╟╉╒◮◩░▾┗╗║◒◙◈┰┲┗╩◦╗◃╶╲╿╥╳╾▃◊╷╊┝┅◑▃┈◟◞┦╆◇▦○◺▼╽╙┤┟▬┭┄║◪┙◑┣┑┾"
  _894a4bbf[352] = "║╔╹◤╗┯╇◭▂◆┌╏◴◟╼◙▉┠▵◀◊┺╨◩┽┦╒┩╾◈┭▕╹┄╗┚╞╤╹┪◽▮╞┰▉╳━┳┲┉┽◻╀▾╠◞◹┃▇┼▉└◹┸▊▻╆◘▙╶▸◸◚◪╾╦◛◔┅╴◾╝◀╁┍┱◕┮▵▊╁◌◾▧◞▱◡▔╻╀◧◾◆◲╙◢╢▀╱◚╓◠╲┴◩◵╻╛┅◐╱▩╻◯▫▹┪◫┨╏┾▗╋▴┊◄░┬○╤◗┱◂▦╃◁╡▒└▬◤▝◡◛▆▔╇◓│┎╁▱╠╆◌▌☀╚╣◸◟╓╽╸╺░▘┴◷╫┸◹╨╗▚▽◺╔▁┶┫▪◨┡▢▷╞☀░▎┼╧╢▨┹◌◟╔◨◓▹◾◆┽▁╥╵△┥◑▀╒╰◂◍◪▏▦╰◢◎╙╕◠▌◢┃◘┢┽▪┠◇▅◾◾╎◢┚▪▐╰◃○╥▊┲◦╻╔◈╟◸▄╰┭◝◒┶┐╕┴▂┷◉◨╵▓▁┹╕╮┊▓╔╋┊◅╵┡▨◖┣┖◙◇◵▤┴╢┛╺╄◟┚╙┞╔◌╳▴◵┰◒◂▧╋┇╂┸◓▕╆◥▮┴╢╴▛╬╟▃◜◐┞◩╶╾┡■╈◊◬◬☀┳╹╷▸╍◳▐┺╂"
  _894a4bbf[353] = "╫●╝╤◐═╤╁┅◭┵▤◪◾◡□╟╄▜▁╢◊▥┺●╠☀┗▾▸◔╴▴╚◌╭▍╚╌║│▉╛╆┬◮◞┎┽▹◧┡▥┯╇┛╛▭╛┪╮┒┈◰┯▶┥┷◚▎┎▀◃╔▲◽╃━╕◬◵▆▭╖▹╘╷▱┭╋╾┡◭◔┗◿┬▌◛┸▮◥╌▂▆╰┸┬╜○╙┗╱◂╁┄◿◝◳◆┗┬╙╂╟┱▷▐┼┡═┮◽┶◨├╏▫◿┨◜╮┻┐╱◮▩╜┳▽┡┝┍▯◄┿┒╧╤╤◠◢╬┞▪▋▋╛◣┲╗┅╜▸━◫◞╻◅┊┰┳█┅╚╮◸▔◲◴╬┙╄╒┟◖┩▁╞◙●╾◬▭┳◚╦◟▭╾┶◺◼◉╷▾┥◫◃╕◉│█▸┤╥▙╥║╩◶╕╦┮●┘═╒╒◹◳▂╝◲◤╔▧◕┬┰◍╘◥◳▜╶┊╩┈┾▰░▋▽▨▚┑╤◐┩╒┚╘╕╛┃◕┶┹◨◟◁◑╋▮┖◶◕◼║┕╋┢◵▘╈┨╿▞╗┦▢╁◥┧├░◘╺◄┐◽▥╈◆▰◱◄●◘┤▉◰╌■►▧▬◶╉●▗▘╽◖▙▃▧┷╻▼╍▉┌▊◮▓╣╺╦◸┳▝◻"
  _894a4bbf[354] = "╧╔▙┯◾○◲◊▧▚▒►◁╷◁┥╫╝▎┆▦╎┧┵◧┨◼█◉┡╡▽╛▌╯┴▕◯╹│╼┒╯◨◗╇╘╨◬◿▉╾▷┻┪┴▞┅◅┗╋▉┊├╪╧◲┚═◊╊▗╗▶┡┉▅┰┦╨╖◢▚╼╖┪◦◕▃▆◰╬┘▦◹▰◱◴╸●╧┃╮▍▢◌┿▀▪┕┭┑╼◍┶╬◑◹◾◺◜◑╅┝◳▾┰┩╗┓┛│┶▘╖╪╪◕╫▁╣╣◢▍◪▰┷▃╨╽┙◱▰╎┳┹▂╱◡┭╚◙╨◮▀◒┮◟╯╃◿◕◝◊╭╒▲▉▫┾▓▕┪▧┏▪▙┘╶╯▀┏━▏▻▂╥┳┫╒═▅┵┨▄◯□►◪╽░◠┰┳▱◈▕○▫╧╺◊╋▤┓◦┭◉╖╰┊◨◖┗◐╅▖◐◝▚╀╫╋▥╲┛▀▬◯◜▤▍┓╨☀┭▾●◺┦▧▾┓▮┛┅┪◆◶╔┥◊◒╻╖▦┓◔◸╍▉╏◄┹╃╱┛▻┣├█◦├┖┹┈◧╤█△╱◨┰◮╖▼■┮▆┱▅╟┦┩╯┹╲┄◯│┰┄┆╝┫▘╊┨◙┗╌╎▮○◲▾◘┶▍┕▼▹▎▔▹╊┍◛┶╇◳╧╦┏"
  _894a4bbf[355] = "▲┛◽┣┋◉┿▵┦╪▄╟╯┿┇╨╋╥╇┲┟▸╠┳╘◸╇◶▙▕◾◬░◶┚▀◄╿▍▜▫◵┭◸△┬╜▾╨┃○└┭┸▔◆┴╅╆╬◬┪▣▂◛┛◁┋┫╖┲╂║◱┊◴┞◒▿◼╌▵┾╃▕┐╬┙▽┠━□╄╿╚◪╵◍▢┒┦┗╹╀◞┨┑═▿┥△├◧┕┥┖▿┻▰◙╩◆◂▝◡▼□▦┢┐┲◼┮▩●╂◸◶▒┧┷▟┡▽◕┨◇▰┩▲▾▂┫═▗┖┨▎┖╘◇█╪▢┙│◔▿╰┍△╸┆◗┛◒┱◔╬▒◴┛┸░▓╞▪╾╇◨◴╲▙◗╋▝┸╦▭▅╡┝╮◽╙◉┥╏╜╔╣◵┒◬▧◮◿└╗╼◹┑◌▫◄▤◍┦◬◡▹◝┿╳┎╟▋▗◞╆◼╓╉▫╎◱┯╼┌▯╟╓╒▞◉▮▋╾┶▃╒▰◂┤▦◯◊▏◠▞▙├╕┓◯▋◖╔◺╀┌◐┡╩├╦●╲┸┽┺◦▚╔◬▸┌▮┳◤┭▴☀◉┦▬▬◗┛▇╁◓►▙▕☀◇◯▪╨┋│▘▭╬◂▔◑┌◛▬◙░╗◦╶╓◘▕┼◳▩◠◤╎◐│◍┏►●▴▹╄"
  _894a4bbf[356] = "▿◅◢▨╪◵╰◱▨▖▓╲┐┊◐┴╍╒▃┰╻╻◛┄▕┷┢╩╂▧┣╁◠◹┱▬◌┟┏▓▎▶◺◸┯┚╘╓┺▆┡┕▤╉┊▫▄◴┺◔▅◢▢◯╁◭┑◌╧┽┏╥◲◱▣◫◫▧▋┞▖◚░▇◕◘┛◴▚╢▏┐╫┾▦╮┃╏▝╞◷▪┟◲╄▵▦┡▫◴◠▹●└┢╺●┸━╚┸◭┶◘╵▫╙┎◱◽┠◨┹┎◷▸▃┗╹╯┙╧▢╛▽◘▩┲┠▗╺◿◲◅◯┝▼▉◅▕◇◷┿╳━◆◜▉│▢▧╮◳▛┥╶▹▊┖▛◹┮┐◠▤┤▗▵▩▉◺╿┱┘◸▌╊┆◆◳┴◷┟╦┸▆│╛◬◺▫┝╽┶╜◦╣┏▧╔╼◤┰╜▊┾┉◔◌◎┛▨╇▩▄◞╋┕▩▵╚╈▻▏▲╢△╳■╮▍╕╉╎├◯◓▌▥╃╁◾◢▘╙┴┖▝╵┞╖◭┩◈◵◗○◻◨╋◛░┲○▂◪◢◮┿▦◗┗┉╢◇╉▮╁◆◣┍◓╮╯┖◤╧┸◓◼╡╬╟◹▱▓▕╸◬┱┒╭△╙┸▻◧◉╁▎▇╝▉◹┡┾┤┪┐▯┨╗▪╿┝╾┹△╟◃┢┞▔◻"
  _894a4bbf[357] = "▒╃◇╤╻║▻◯◟╍▽┬◌◸▅┊┰┨◶▩╼╋╹┰╞┻┓◽▰▮▢▮◬◕◩╓◧╨┤◛┢▲□▬▵◸┍╹▃├┩╲╎☀┏┴◡╊◬◩┲◇▔◯▖╁┇◅┮╵╜╡◎◮┧╹▬╆┐▥◛▭▇┧◸▵┏◝╴◳▚╱┬┕┛╱┄◒▧▄┈┃◝◐║┛╶◎╓╆║◔▟◠┆┛◼╳┃┨▍▤┽═▥▴┖◅┫▭◼◢┭╹◂═◂╂┅╁╁┣◃┲▦◗╜▝◲▔╝▦━◬◤◫▎█┽╼╒◵╖◅┣◔◣▏◠▾╪▘▭▔╝┇┑┩■┼▰■╨╰┠▧╘▐└◯│◓▻▔┙▄╙┥╌◑◤◈╄◯▉◙┵╔┼╹▧▞╲┕╸╮◢◥◦▿╬╝┩╬┏╓┷▘▤━▲▲◔┾◒▆╲╛◡◂╰◈╪╭╖╖╰▃▉▹╈◃━▶▘╚╀◩╩◥╇╹┎▦╇▆┐╄┦◾╨◝▏╯┑▏┃┅▼▢◝┡╌▋◇◢◣╌┫┸▖╆┦╙◿◨┎▷╿┹▊◂┧▼◶◲◯╔◑▼◑┊▙▨▀╻╇╡┃┊◊▜▨▨╳▱◪┑◥┳┞╞▙╤◊┿┠►◿◻┅┛┙▦╷│▘▱◄◺┿┃┉◗"
  _894a4bbf[358] = "█┣╅▷┤◥◛┿◜◪└☀┲◳╙┎▮━┏┵┼┫┭╊●◁┻◒╿╟┬┮◦▉┮▒╽┯▟╖╁▉└╪◆┟┗┳▾▋◂◂▵▹▓│◢▨▃╣┪▜╆┨◪╞╮┈┇▜┤○┅╠┈►▕┅▌▲┮╞┸◬╙┆┭■│◃└◆╎▿├╮╍┤▙▉┄◵◞▊╫◱╜◦▽╝┽╤▽▮┈╓╛┆┑▚▄╳┡═├╊▓╷▰◽◃┢┎◞┺┓◐▢╻◱◷▪╋┨┮▒▒┅╿═╦▓▿▖┩┟┩▿┕┍▻◾▘◇◑═┭▣╈◧━╦║◟◢╛◑╊╒┛▙╕▣┉▫╆◝│┩═┉┲┈╅◛◾▭╊◑☀▝▛┍◍◥┱▜╮╻◖┢▙▚╎▫▤◢┎┪◒╆╲◑◢╆◤☀╭▥◩┑▱▉┫┷▃◟▸◯▌▢┊╅▚╶◨╨▇▲┏▻▀◼◿▊◀┎◸┹◊┒╶╕┨╞◕╱▟■┑◳╤┠╎▝▸◙┘╙╙┻┣█◘◤◑┖╹┾╴┆┈◝◫◸◼╃╈▋┕╲╧┅╦◗╟╕┒▙┐╡▓╂╊◶╻▙╠▒▒│▤╀◇◚╂┸╛▁┑╟▄╀▖┩▦║╓▖◁╙┙┡╷┟┘┅◭▼▋┴┖╒◝"
  _894a4bbf[359] = "▘╟┟┴◻┢▮╭▀┣┪●◨╥╡◔▟┱┣▸▕▢▒▽◕╉◡┆╼╎┋◡╢┛◕◙◡╊╋┢▋◆╗▽▿╭┅╄║◶┎┍▘╊■▿◹╞╮╖┬┏◣◔△┮◽╯┼┖┨◆┫▪╊◨╹╹┈╗│◟▪▄╸◦▻◓┪╤▟▢┳├◫│◁▅◖┯▱┙○┾▱┤╗╡┶◹┇▩◼┊►┿┭▪◸◡╈◘╒╜┕▏┽╒▯▀▦◛╆┰◥◳▾◣╣▪▸▲║▾▼╢┇◺◈▷◗◽◠◰◺╩◽┌◦◭▤╘▴▀┷┕╖┶┫□▄◄┯╀◈╍┞◣╭◕╔◡╊◎┈▭┋╗╂┤▧╺╠░◯◃▿▸╫◞◙◻▊┲◊┍▁◭┕╂▖▕▾▘┦☀┙┞│╇┌╹╍┚┋▾▗╹◗┛╉▆▆╫■◃┵╣◊╢▗◃▥┘╠◲▷┷▬╤◓◆╍◝┙╌▶╼◽◐▤╈╛┻▙┪╖▰┬╡╈╋▁▁◢◕◯▨◠╜▮◂▓■╀◞◷◢┏╤┲►│╒▄┽◄┏▖┌◿╮╬◒◂◺╷▎▉▖╈╧◒┫▜╈┴┹╼◻┍▀╿▹▄◤◣◕┙┰◟◡◼◥▓┑╭□▭◤▣┾╟┥▌┈┕┎▕┉◭┌╲╘"
  _894a4bbf[360] = "◈▷◎▕┊┳□▘◲╆┵▆◂◇║╘◥▀╇◥▱◇╤╩╂╘┎▂┾▫◉◊╀■┺◃◚╧◝◐▆◼╍●┒◮┇━┍◛╁▨▘◅▯▙┾┴◆╿◿╭◙╂╇┛◅╟◹▃┏╳┄▷▔▧┅┤╩┉◡◄┄◆╖▇╏┱┃╭▁┣◮◰▝╖╿┯╫┋▜┑┒▣◵┙▻◬┇┮◆◻■┞┷◹◴◇▁▴▉┼┑║░◧▮◬▮▹┆╻╦▓╶╂╖▴◕┘╄┯╜╟╍┌╫┘┊▿▾┿╂◗◿┍◍╞┰┋╓▶╺┘╢◲◱◥┋┡┨◿┽▄╄◸▕┬╊╫▄◯┐◟┬╿▸├□╵╲▘┡║╇╷┲┨◭┅◸┢╆╢◮┃┩┑▄┸╛╋◖◓○▐╏╂┾◤▄◵╳╙◖┍◉◾◔◺▝▼▆▇▲◩▚◄┻◦▧╆◵╯┒┹►▀┈◐┞◵◾▸╁┿┲╸┪╩╒┾◔┹▋▙█┇◩╓╜╧◻▎╭▘┪◥◐┠►▖▞▹┻┙▘◖┒╊┞▛╫╡│░▿╯│╹◷┗◍▏▏╪╻◝◫▫◄╁◹▃☀║╀╷▩╳┹▆╗▆●▱┰▥╂○╀╂▧◅├╈┙╡╬┱┊┸┩┄╷╰◴╍◓▒┦╴◯◸"
  _894a4bbf[361] = "◌◯▾▦◝╾▮◃┝▄╡▦╂◁▢┸▪┓╦╊┽━■┙┗◽▣☀╪◃╀┵╮┷┅◝▶╱►╵▭▂┯▞▻╋╮▟╼◺┱▿╵┐╵╣▕┬◜╀▂▧◩◜┄☀╌╟▪▏▿◤◨◣╅◻┣◚▮▩┒◢▶┥┆╊◳▫▢┰┋┕╄╼▕╢╽╷▊▼┻▾╦◴╻╅▨╽├╿▲░╆┃▝╘▋◌◽◅▃◮█┣╉◙╅╘╅◎▷◃◈┾┷▚┺◓╘○◕╘╹◯◐║◧┠┹◀▘╦╆╣▁▍▶▫╓┩┣╯◠◚▵╨┤▆◒╶▨▥│┗┦╚║┙┱╜╉◖╹◠├◨╕╎◻◱▔◧┌╉◽◲┗◕┬▥▍┗◟◒┮◃╶┵┑┫◒┸◨◍╼╴╃◹╸◳┓◐◉◺┻╅┑┳┥╻┕▽╫╛╞┡┻◠┼└╻◸╌▒┓║◙▝▦▮◡▄╫◸┥┴┇┯┏◵◅╷▁┆◇▻╊╈╸┬◪▙▲┴┳╟┚┸┿╃╼◣╢◵╿╯╡┗┨◳▜╀╊◦╇┻◴╢◙╶▭▾┿┠╚┞┠◣◿╿░┻◩◵╫◎▜◒╒◡╹┕║◞▇▉╿◛▻▇┲◀◙╬▋◣╥▵◨◾▴◞┛╙┣╱╻┵┭║┗┾┅╱"
  _894a4bbf[362] = "▀═◳╞╕┩┠┫◍◅╢╔◝┊░▾╰◭┹╢▽╃◃┰▍╂▘┩◵■┻◮╵▦┉┿┰▭▤◜▒◳╊◩▪◟╉╺┠┯▭┑╳╉▞┼╤▼◙▗┏◵◘◷▫┎╄▆◂┘◂╸┦◄◚▭┑◻▚┿◌▄▜◪▓╨◈▕▟▧▢╉╢▷▭╍╫╃◑◣◹◧◘╨┙◀╛╸◍◉╇╥┱►├▤║◻●╫◇◶◣┥▬╵◭╫┕▦◧┽╎┫◶▙◾╋╂┚╧┲▢●╕╝┠▄╼▭▛╩◴╔╩◴▽◭┆╥┸╮┲▃▶◧┷▘▸◫┈╹◽┞▋╫┙╠┞◥┤╈┳▭☀┒◘╖═┳┗┶╥◎╻┃╟►▝▼┐◜╍▧▵◾▕◹╦╋◯╫○┶▸╜▞◜▔┠╖◟┥◮┌◑┋◺═◺▛◼╝┭╧◫┶▌◩◷━▮┏┓◳◀┿┕┐▍╰╧┿╟┛◣┙▫▨╅◹▼╚╺┤▵◀╼▛┺◊┈┈●▧█◮▍▨╋╜┵┋┮◪▖┥◞╀┤╌▫◰┬▅╔┊▕═◰╍▘◯▾▪◸╆◞▕╵▁╚◒▄▭╃┮▁╇◽▥╬◒▴┏◣┵╹◧╗◐╦▔◞╼┨▣◌◮┓┃▎▖╈╷╽▀◭◧╌▥┷┴╃"
  _894a4bbf[363] = "┻┳┑►╞▕╻▢◶▀◖╈┣┸╀╣▁►◡┚▘◄╡▉▮╶◙◘╊╢┘◤▌╼◳┝▶◉◌▥◓┨╠┹╊╭◈◔▷┠╫┨▗◵╡△▤╇◘◡◞▄┅▹┠▜╕╳┆┠▜◊╁╞┪╼▤◧╅╡▧▧■►◸▃◽╓┤╇▱╔▸╕╨▉┩╷┡╞└┑┓╳╇◾╢◤┅◭◦▭◲◅╆▁◮┲│◪┇◑┞▱◜╎┱┄◽◴◜◬◾┾◠◬┌╅┓┦◱╗═▀┋▥╽┾╜◂▬═┈┸▭▚▻█▵┲▍┟▱▣▎┎╋╛╲▌┪◟◧┊▙▁▮┍◿╩◲╍╯┞┋╈╸┅◬◘┚╎┢╛◠╘◗═■◻┙┍╮╫◺▃▌◂▟┯◮▩╰◠▙┹◆◯╹╾▯○◒╿╏┢▸◙┣┘┕◁◧┵╳◖◍◁◤▚▍┹┦▄╝┸╶▮◆▀◊▸▀┈┛╰╈◑◟╏╯◞┋┒▨▧┐◎┈╽╙◻┵▗▋┷◅▙▰┺▘╒╳┺◶◚┮▗╪╔▓■┠╛┭◣┝■┎╪◝▷◶━┷╍▯▮▋╇▒╕╻○┙╔┟╁┈╜▘▮└▓◟▼┒▛╧┖┐╢┉╭▸┢┉╦╁┛◠┎┵┽┸◃▓▱╋▱◓▇▭┰"
  _894a4bbf[364] = "▞▰┚▨┌╘▕▒►▖◔◊▢┮◡◙╫┥┟◲┏◆┻┌▍├╠╃┢◁┕┛┎◓▼◩┡╙▥┥┺▨┧◜┾╰◖◁╿╗┷▇▼┲▱▧┆▱◠┻┫▐◉▌▪┡◠◡☀┃▏▨╛╄╒╴◾▢◟▀◽▃┙┃◞╦▱▎┈╽╖◮┃◨▆┕◊┧▾┑◝░■◈▛◙◃◎┌┺◗╚◝▏◝▣▵╥▬◌╞◀◓╥◿◥╩╲╭◧╻◱┬▼╼╀┎┽▯▧◚◪╈┅┮╽┑▲╃┷╚╃◯◦◷┧┅◉┚○┽┑┥▱╎▾╫☀◷◆▴┱╿▓┟◉◭▼╃┟▍╩▔┗◟▵◞│▌┷┎┃╦┽╮▖▹┷▛▍┌◰╯┟╁▣┈▰╙║▜┠╦┧╹┠┢╏▊┃▢◨┓▘▮▟▒◂▫┩╷┆┵╕┷◫┏╅╂╄▅┍◚┻╸◼◠◙╡◷╗▲▬◰┨▜┡▾▦└◙▾▟╜╢┰╸┛◰◹◪◼◧▭■▼┵▜╦▲┈┖◄░◳┶▪┗▯╎╡╪╅┎┸◲┕☀◵▞┡◅▃╆╃▓◇◫◞╗◩◿◂┪◿┴┵◾◟╬┖▊◇►◳◛▰╋□█╤▵┺▸◀▦┮╬▭┴◦▧◴┚▁╭○◱▘╖┻◂◆▃"
  _894a4bbf[365] = "│◫└╉◯▙□╛┑╌┮◵╍┾╘╳◜┺┆◼┶◾◁◇◚▿╍►╪◤┑◡◞░▷◨◼╕◴╳▀▔◉║┅┟┥╺╇╒┊▝◬▿▽├╜┥▎▊░▮╜┽┖▪◁◥◭┯▢▒┺┮╍◍╰┭╀█╜┱▇┨◤╷◭▏┦└│▘▗▁◞╃◚◓╍┌◃╣┴▥╨╤│◨┉┩◥▯┝◕┍◢┥╫╀◅▗╉◀╲╻◰╩▤┥▀▊┊┤◮┻◕╭╃┊┺▫█◻◓┧▣└◷╫╨┗╃◒╺▬╺□◫╪╅▚◭◹╎╔◨▜╞╱▵╵┉┑◧┉◘╏╊┭▇╮▦╜◫◊┽▛╢◝━▘◽┆░╕┲◼╎◉┪╯╳◐▬┨◟▀└◤╕┩▰╱┑▃┢┘□┴┭┛◴┣┛◆◄▖◎▃┿▶◒◵▉╳▃╼▛◖◕▋▵╪▷╹┕│▤◾┦◝┴╞▁◜┗╒╀╙▃▅▂└◠║▲▏╮▷┥◹◃┝◍┒╋△▿╫◂┪▋◖☀┻╈◙┍║┶►┛◜╨◡┇◘┑╗┩▨╧├◬┰╔╱◚△╛┱▨■╷░☀╧◑◿╰╛╡╗▇◌◒╋┆╋├█◒╙▾╗◫▯┑○▥╛┟◗◅━▓┥┽╂░┣◱◛┗"
  _894a4bbf[366] = "┤╎┇╋┾│◂└┨░┭╵◐▎╒◽╞▭▲┲┛╿┾◺►┤┾╎╉█╏◓┫▞╞▱▌┫▖◅┈╢▙◅▙╀▶▽▵◉┇◣▃□╻╧▗▤╓◇┯┼○╜▖◲▀▋┃╼┡▙┨┌▟╭╍╨╪▅╖◄┩╉┆╠╓◓▵╽◙▉▬╝╩┹▌┍╒┑◛═▔╄┝┢┨▱╭┼▆▨◍□┿┅┭▸▵┹┮◔◸░╛╱▔■╸┟╠╧◻╴▤┘┿╓▂╖▄┪▅╷◢◐▤╆▪╭┣▞▫┴◸▕◴┥┣╿╘◠┈╙┳┩▐└╉╁◪▥▷┕◽┾╉╟╭╯◚╠▖▔╔▰━╔◸◺╎▵▔╇╦◚╷┷┏◿▔◨┼◖╻▪┝┯☀◇▣▊◬◵║●╙☀◨▬╼┗┬┚▒╣▁┟╟┲╒┿◜◫┆▪┣▴╳▜▃◊◯┷┡┄▐▀┟╿◘□▍┺◴╻╆◡┣▱◧┅▔▕◞┃┬▅│╋┟▧┟◤╶◉◨◲╘▽╦◚◂╖▞▁▍┛┱►├╀┯◭╇┲◪◗▐┥┫╡╈╗▤╌╏╓┙▹▸▩╬▟◓▝▭▱●╌┶╣╊◁◥▗┺╛◥▉▁▟◌╉▍◞◥╨┼▷▗╇▌◚╍◺║▂┺┪◬▕┰■"
  _894a4bbf[367] = "◖╄▀┲▦▗◾╈△◵▇╭│▞◝┓╶▍●◠┹◰┩▋╮┱◴◅◪╀◍┙◢┴◠╍▅┋▗▗╽┙┘◶╮┛▸┘▎╧┾◫▂▭◕▝◍◷┈═┼◄◾╿◨╡◿▍╻┙╼◵▲▗▞◟╄◬◇┥╒▾◽┘□╃┱╼│╒▟▸╽▯╡╵◨◾├╈│┣╩╏◐┕╃┸◻╅▜╤◌┴┄▯▤◷╭◣◿┻║◶┡◴◥◰▎▤◱┻▂╚○╤◛◿☀◠▶▿╴▰┎◃●▔◟◹╀╺◗╰╜┴╯◉◖■◟▞╥►◎◞╈▕┕┛┴◒╘┑╚╄╖┐◲▉◂█◯◒◘╳╪┐╝┼◟╊▷┏╓┄╺▵◒▗◞▇◑╜▟●╏▪┳╁▀◶╛◤▇┃◗▚◶▗◳┎◠┨┶╣▯┺▙╴╮▣┧▓▥▍►┯◬◞╌╯┕▅┱◭▘◧◢█◅█◸┠▇╰▃┳◁▟═┠●╷╾▼╦╙◆┑╄┟┅▢╧◀◢▰╃┼◐┵│╩▯┸╦☀╣◫┇▛▼◻┓┾◥▾╹▧▩╃◇◌◁◡▶┍┅┅╺△╪▌╩▇┩┱▰□┥┼┋╺○┿◺▬○▨╨╫◩◽▢┾╯◛◊┻╗▽◡█┳◱┙◟◫◒◰▼◷╕"
  _894a4bbf[368] = "╫◌◘╼┅▋╾┧╞┛△╰◎◔╕┫◷▤▵╲╷┮╞◎┊◎═╀◔▹◨╹╧▬●◨◞╤◮◙╻◸╘▐○┗◴◷◿▱╱▅┪┄▻┒◒◐┼╯╒├◨▶▣◂═◎▱▧╟╙►╛▉╵┷◾┙▢┧┊╱╒◵╣┓▨▱◵╭◝┬╊◐◍▌◑╮▴╅◈╽┟●┰╔┐║◢╽╮╸▕▃┎▘▋╠┆╉◤▽┊┴═▓◴┼◇▲┯━╱◷◬▒╝▕◃┪◲┞╶◰┞▆◑◕◐╻◛╼▃◊◾┌┎◽╔┧▼▆◛◎▆▐╘▻┟▦▓◝╈▱░┦▞▶◗▃◧╋╢◢▛│┭╦◴╪◎▹┏▇┸►┟╶☀▀▛▁▙┐┬▆▯◗▗▦╖┶┦◂┊◽╰╷┙◻╔▕◩◈◔▦◛╱╍▅┫╿▚◥╰╽◈╤►◊┅╺═╙╱◑├╒╥┨╃━◅□╹◡┃╜▛┘▇┰╯┕◾╓◺▓◥┥◞┞╨▸└┛╅◴┨╾▰■╏▧◄│╉└▻┹▵◓○▅│┐┧●☀╠┈╹╅╹┘◓╖◜▜◃┡╮╗┖╧▥┾┰◭▟◩◍║╴◥▹◪◣◘├╢╹▋◎◜│◎◹┺╭┕┏◸╤◞╋╩▅▫╻◰┬△"
  _894a4bbf[369] = "╾┉╛╺▯◢╛┥◮■┒┌├○▩◗◩◘▬━┴▇┏┖╭╻▅╮▵╕┧◡┊┾▿◌◻┫◢┫╕┤┞╵▱◻╰┧┽◯┩┤┲◗┙◑▢┙╧┛┪█╌┺►◱╠╃┵▉△▎╌╾◧╇┒╶◽◐╕┩┷╏╺◤┋╲◔╿┼╃═╘▦┪╖┖╒◍┅◸╹▇◂╷╱▶╾╎◘▕▓▄◞╟╀◧░▒╏□►┧◸╏┅┟▢▵▁▏┐┱═△▎▗┋◟╭┗┸◙▻◧╇▲▃┖┹█╂▚△└▦◆▉◣◮╘╅┵╁▰┿└└□▢△▾◂╤┯╉┧┧┏◌┒┲◌▫┏┊┳┗▎╯◇▦╮◭┏◞╘▣╻╝◵◵◢◧◚◇╝╹▚┧▏▚▵▄◨╄▃╪◒┬┶┤▛▐▹◚►╻╀╬┃╙◚▾▿┻◾▴◅▃▹◉▔◀╣┒▁╀◮◤┦╋◩▷◊┊┵◟▐╢╷╘┿◻▜╕◢▃╥▩╱╏▻▘◳╒▇╠┊◅┑╣╶◙╝┕┳┕╹╒▚◛▂◛▊╅┈◐◴▶▬╄▆┉▕◿◅◵┕╒╄╜┟┵◤◍▙┹╈╛┳╪◎═▩┠┻▘▱▞╿▪╰▒┶╣◆◔▰◩▛◅┚▮╀╘▍▿┙▌╮┪◠"
  _894a4bbf[370] = "◛┇▘◍╾▋═◝◥┩┦═╥╝═▞▤┄╁▥┺◲┑▮░▿┨┵▋╱◚◥◟▍▞▲▹╂╨┽╿◬┣◆╥┨◬◞■◀▔□◕◷╞▛┩┩◣▭┩▹╶▦◱┩┰●◆╜☀▅▁◺╫◽◢│╱┤▼◃┤◗┷┎◅║◁▯◇╌┰▪◫╏┯▫▆◶╗◙█▫◜◤◺┴▰│╧◰┏▝┽┺╊┡◺╿╵▸◖▚╉▓└╂╨└╸◬┦┇◱┈◚┮▞▦▜▞●◅┝┰╯◸▭▽◁┨╨╎╤▯▹◆▂┣▋╺◜◱╭◑┫╛▄▶┩┩◇╹◄▀┫▌◈▄▀╂◽╸┡┹╍╍╵┄▮◼╜◒┰◯┛◑▎◛▒┵╎┺▻◪┽┯◒◦╮▷▧▻◨┰►╥┃▬▭▔╵┞┝◙╱╴┙┻┺◫◆▓╦╲◧╉╁╱▻▆╤┉╮◕▃▁◠┟▔▎▄▱▮╹▎╦┱◌╴▮╾▘┧▫▗▫▀◱◝╫═╤►┐┭◦├█╉▍┪╟◁┏▟╉▗┟╺◅▋►▎▊◳┸◍┩◝╟╥▆◳╕┶▣◦╗◔┲┵┢▏◅▿┞╔◨┌┍▔╕┚╬▦╽╛▴╉╻◚◰┙╇╭╏◑┮▏━┛┶┴╷◈┎╭▘◆◠╱▶"
  _894a4bbf[371] = "▮╉┚◡╼◂▋╁┎╋◣╎◹◟╎◓┓◉◩┇┚├▷╂■▴┾▕◭╣┿┆┖◞◦┸╉╲▞▩▿▹╈◞◞┰▼╳▂◵◸╥╻◅▓◅▘╆◩╈▻┃▟☀│◬╚▄◻╖▱╆╽╂┶└▧▊◆▆▓╳┰◥╞┑║▉┿└◡◈┥┺◻◫┼◅◕┊▀╽▀▸┍◉◬█┺╳◟╗▀▁◚┯█●▣◸┉▤◲◤▄╽╇▛┻╥◧◞◳▊◺▍▹╖◅┝╔╲◂╋┙╊╩┞◯╴▓╻┠◰╘╇╮╅┿▹╶▴▘╵◜┏◯▕┆└╌◂■═▖┱▔▂╮○◀╻┍┱▄┞▟◩▜╩▨╁┵▐╾▵◸▣╫◎┿◍▥━╴┩▫◟┄╞┗◁┎▗┬┘╸╌▂╛╪╰▜╒╣◜┗║▦◞┆╡▀◛◅┩┡◟◦┸┥╙▒◗┟╢┐┒▧╚▙▧▴☀◩◯◒█┋╗┡╢╧◘┤▃╂┈▭╢◌◉┨◊◞╠▱╨┣◰◿┝┳◞╥┐┣▮╘▵┉┣▗▛┿┠◴◮▍◺┣╲┩●▾┓◹┯◘┭▘╞╛■◥◓┯◈▹│╭◷▍┓◕┙╖▼╳▪◬┠┒◉◯╈┳◗╮◶▲╌◵△▯┪┈╤▐╇║◧◚┣"
  _894a4bbf[372] = "◈▲▨▰▜▘◛╖╭╶◢◅◢◽▄▓△┸├╵◖╊╬╼▋◾◐╠▬┋▫┈◞◇▼╹◤╸╳△◧◗╛▢◭┰┖╨┮╗◅┪┤◿┬▬□◐▤╵┭▝▩╇◒◼◧◁┕┽▶◯◢◘▯▣╱┓◟◚◊◹▀┃◺┧║┶▽▸┻╾┩▖▙▴┌┈▱┯▎▾◔▯●╁◖╻▊║╨┵╦▩├╒◆┋◻▝◭▤┊╃╋◵├┍▾╇▛╼┍▸┽┍╬▣┞◒┿◇┗▆◣◱◡┸┷┰╶▓◯┖╘▮┒▝╽▻╏▾◳▞┋◇╾┱◈◺┠◱┏╛◜◖▗╦┢◮║╃▼◼┇◚◅◯►▗▢┢╩◱╆┳╳╩┘◒┕┶◵▪☀◀╀┚▧◑◇◩▞◦┄┝◢╱▰◝▬╯╵╹◥╹▦◾▧┕▎▹┑▰┶▆╶◩◥◯▂╬╛◲◪╣▨▷╚◰▲╧◰┋╄◡┚◈┴╱┨╧╱▅█╒◬◊△█▊┡╹▯┿▔◝◉╒┾▵╙╽╎┐◱┾○◣▴┆╰◙╂╉╙▽◲╷╘╢└┓╆▚◚┥◌┾╲◽┰▆◧◦╄▛▏◱╀▫▍┾◍╤△▲╡◡┕▇◸┉░▕▤╩▞☀◛╬┒◣┷▬┮╳┉▏◉╄┉┊◠"
  _894a4bbf[373] = "▝▍◝┨▀╓◊╡◽◾◙└╽┩┶▹▄○╜▣▅◩┵╳╏◣▇◓╇╈▋▾▇◺╟┠◍▼▲◓◱┲┄╌□┰┝▣▞╠◜╆╀┴┪◤┌►├┧□◝▂▕▛◓╰╽┹▃╺├◗◊╔▌◭┐┩╍◊▛▝┉┶╏╸▊◎◳◘╢╉▄▉┴◥╛╹◅┯┏┅╷╽┖╧┙◻▅┼▅◆◍◨▊╿╮┽◖╼◕▞◱▶◽▀▙◟►┚╘◣▷╽▴▐┙▆┍┻│◸◢╔▹▵╆◿┎╸▪▕╹▔▼◟╇┘║▉╰┌◾┊◣╠◥╣▊║│█╙┦◪╯◾┶█◗◽┶◆▾◔▱╬◛┉┻◣╆▅○▜┝▭▟┈▇║┥◪◗▷╌┙◟◺◪═▌◹╨┶◷┙╼┑▅◝╮╍◵┒▗┽╶▃▲╎┼▞▤◉◤╮▨╾◝╗▨┉╣┐◗□┻◡◪◿┃╏┐╹┑╱╚╮○╸┊└▩◈┨┦▹◥╽╺▿◎╜◃▸╷▰┖╿┟╌┾▰◬┸◯╞▟╂◣╵▂┈━┳◜╞◸┉╸╿◴▷▕▊◢►╸▴┝╏┦☀▚━┿╙◴▱◽┷╃┖○▥┮▎▖◒◯╂▂◉╶◁▝┡└▃┥▫┲╬╤├┆◚╩┺┼┇◌"
  _894a4bbf[374] = "┳▼▵╹◖◪┊╫◕┉│┶◹╴┰┝◓◆╲┕╚▊┶◻┮╃┉┩┠▁╂┖◭┥┪◊╹◃┫╏┩╰┭◒◖▐●▓┓╖╷┨╚▉●┕◓╖┨┳┉◞╉━┑▘◮◷◼┊╴╌▎┸◃▦▚◧▭┒┡╻┷┦┧◆┳◖┰┶╝◎▧◀◙┡▃├◵■╿◩╤┨┵┐◎▖┞┦┡┵◁◕◬▵◙╵╺▷◊◇┃▔◪╒╍╘▆◫┍┨▭┙▗╆▦╆▕▗╛┟┞┓┳▃╢◷▸◡┭┊╽◜◂▓┌┟▦╍▻▂◈╞◶╈◙╵┑▉║◖■╚▌╡▷◀┮▶▩▷╻┏█◠□◪▄╨▁◉◬◑▔◒┈◂╅╠┞╎◣╊┞◾◵◕╇▂▽▜▐▐▄═┖╕◺┠┤┨◺╻├◝◹◽╍◒◥□◙▋▣┙■▾▮●╂▧┊○╱╀◝║▼┍╉▛◾┝╨◒┦▕█◦┒╯▪■■╶◞┻╠┯▛┼╡▦╼╬┗▚╗◀╀░╏╘┺╉┏▔◜╗◪┣╌┾╿▮▒▌◬╸┶▵◅▿╯◘┵┇└╢╟◚◭◹▲┇◡┲┴┯╾┼◼┐╰◃╨◢▞╱╩╷┬╿┬╪│╘┛◡◸┢▏◢┸┎┕▏╯◽╆┲▮◹"
  _894a4bbf[375] = "╘▊◈●▍◣╩┧▸╙┮┱╠┕◊┯◚╪┛▐▙◛┻┬▞┗◶╴▶◗◄╶┐┖◮◍┗◧▌▹◌╛◙┹┇▿◥┛╨◧▒◻▍├▛◄▒╒◗◊╠▼║╬▤◓┃■╰▌◹┲◊┓◓┏◁┯━┿◅┱▫┘◸▛┴▏┅▵◹╏┳▨▧▱┮◇●┤┃┒│╽┘╱┒◐◖┍┸◵◆◮□▩┝◞◗╄┿▟◿◯┎┲◒◝╬╓╞┓◦◳▉◇╉╙┳▱▇◈▃◛┏╻◴◖┋╕◃╤◚╱╪■◥◵┬╿▉┎╴╽╭◧◽◺╠┖┮◩▿╶┝▐┚┅◰╌▻┘╕╋◥╨◎▻▘║▏┏▣◯▵▅┛◨╌▇◑▃┤◷◞┋◺╽╕┃▍╙╘╶▔┿╚◀◼▝┷╛╂┊╆╳▁╏□┴╮◓◀◛╟╝▘╸●┭◟╩▓◟┳◗┍┺┎▕◳┿▼▔◑■◒▭┯▊╹┧▟┣┫▓◢▰▊◉▵╳◮◸┟▔╭◪╗┑┇╣┯▬▽▴┊╳◢◄┑╃◷◂▽┎┕┹◡◿◟╬╾◩╷◞◑▖◕▟▍╍●▖┑╻◩┑┵╰▛┻◜◛▍▅┞┼▕◉╚◺┣╡╊┋■▧╕◠╓◭┓▧◅◈◾┃◔┬╅╲┑╭"
  _894a4bbf[376] = "┸┻╯▍╯╕△┻╚╚┑┆┫▥◝┸◨┋◮◑╾◩╡╬━┹╈╶╗◜╴╾┢╣◃◿┮◮▙◱╖╓□▋┢◎╟╤▒◺◿◬◽▾▉◅╙◣▲╤╊╚╋▗┲▀█▨▞┧╘◠◾◐┋║◯╶┚▶╹╗╈┦╔┝┵◞◱┸┬╫├◤◛○◭◎┼└├┃▕◔┏◛◼▼┲◂◍▇▴▐╅▒▋◶◰▽┭▧◒╙┗◩╌╁╞◰┌╟◽╺┫◥◸┢■╤╄┹┽┩▾┹◚◉┼◵┻◴╧▐╤▁╠╱╉╥◒╹╆◍◸╰╲╄▜◂▰┰╯┨◿▖▿◌◓░▹┇▅▫◑╞┥┉■▖▤┐▐╬┚┶║▾┓╞◺▾▀◉◮┨▕╼○═◻┑├┨▸╖┴▀▤╬┪◻╯╗━╣┥╮╉┡◆◃╄╙┏╿▀╓┻╚▉╪▢▕◸▆┢┉┄◁◦╲╠╋▆▲▷◶▝▸▌◂▗╣╝▏■▲├┲┓┌◤╬╒▙▸◯◵◜▥╅▨►╍◫╠▓┞▭┩▄┕▓╬◔╺╦╕◜╬┘◢┤╼◍◠┝╦╕◵◼◺▀╦▱┽┴┯◊╩├▀╓┫▨┲◦▖╠▐▔▂◙△╋║▏◄┶╫┧┋▌█◛┽┕┌┟▥║▁▊"
  _894a4bbf[377] = "▮◯◈╅┴╢╡▉▪▬░╹☀┖╂▫╏║╲├◓◜╬▩▅▂▨◊╸▹╶╨◫◃├╽╄◧▪◅▘◢┇╘◩╻◙◤┋┐┘┼┌╿◊►│┒┹◲╇╬╷╮┍│▭◌▞▢◀┥▏◽◉╿┻▱▯▾◰■╇◳◄▖┘▁━┳◳◅╗◯╺▀┕╬◘◔◩◲▊▅┖┻◊▙╝╆▷▚▼┎◃┬╽╇╲╭┍┉▖▜◤◔╊□┢◙╠◤╱┺◬▎╟╬◙╊╩▴▪▓◯┕▤◗▃◘┴┨┽▂╹▹╜◅═╙╪╃◄╞╚┎◸▷╡▉╠╌◭◒◲╅▷╏◨◯░╒◔┙┚┚◜╚▒╔▮◤◥◆▪◚╷◄╫┇◀├┪┘▇┠▿┯◇◿┗◻╚┋◭╞◧◉╫╜┲╊▱┞╏◆╾▬╮┴◅┌┅╮┦╉┼◁▫▱▙┃◽┪┙▛◻╺┛╱▢┨━╏╺┵▐▱█●◫╒▏▥◺┬╷▫▿╂┿╯▙┹┯▋◼╕┧╝╝╨▰◖╛┳▿□┧◐◫┥╝┸┼┤▽┙┃┣▥◹▮┢┸◝┈◑╁╻┄◝┹▂▜▌╲┝○╅◛┑┱┕╮╴┨░┪▿┕┽╛╶◈┼◦▯╺▋◆▴░▞╧▧╍◺┣◟┰┐┬╗"
  _894a4bbf[378] = "╍┭┴◘◿▀├◫┒▹◑┪┗╩◒┶╄◸◽┎┊◊◼▥◧▞◱┌═◿╛┘╲┘◱┿◀▖▊◣▬╊╴╚▱┦┧◨▯┳◓▭◮╥┲╽┶╬▚◼◻┶▁┅◐╊╧┬▾▋┯╇◐╴■▻◂┗►▂▱▭╁╢■┉▵┖▨╙◶▷┵┈┯◾┫║▊┧▲┊╲▛◪╉▍┾┭╳▃╉└◞◷╏┑◇▀┉┯┹╙◑◥╴▼╹◠╩┐◲◖◜┉◨╏┏╈◱╴▖┢◠◛┘▚▼◼◄┺╜┱▯◧╕┩╙▾┋┤╈■┦◈╳┉┙┨╣▅╸◚▽◉▤┲▄◴◒◧◼◠◶┄▓╪┧┲┠▉▞╿╢╰┟▉◱◬┲◄◘┯╽╯◄◠☀▩╷┄━┗◱╂░◕▮▒╡◥╏╱╢◬▀┉▣◅╛┯╷╿┷▿┢┐└◯◮▿◰╚▰◧├┩╾╲◨▗▹▻╇╂▞▕◯╬╜▗◇┞┻╿◑╟╌┈┶┷╕╥╝╨▀╗◦◰┺┭▍╼▢╖╱◢╣▴▀╹│┝▻╱▫┝▴╉╅┼╋▕╸◽╿╎▪╁▱╺▟╰◟▾┈┎╝╯╎◉╈┟├◙▘▸▐◹┬╬▗┲├▆▲├▯┥╇◥╮◍┳▭╩▎◧◪╃▀◬┛▦"
  _894a4bbf[379] = "▹┫┽┟◙▲╰▻►◱╕▽╭▄╋╇╼▤◐┨◾◡◓═◣╬╱╗▞●◉▿▵◘┩◦┉┓◇┈╢╏┈╠╥┈◯╘┥┝▭▗▗◜╧┮╽▞▹╀▴╝◚┋◪▋◮◜┱┼▖╏▿╄◒◹◉╀▲◮┼◬┑┮▣╟╛╀┝▾╨◑┩╱◿◜╮▶◳◻◘║╳◆◖╍┼╔▚╾╊┈╻┅┗┐┊═▀▙╪┶┾┩┋◨◕▽◯╾╳┅▄┰╙┋▉▬┣▰▵╖☀◓┇▁◊◟◅┷╯▅┅└╵◹◠┡▄◓║◎◥├╥◆╷╎┬▧◧◆┑╯┨╜┧▍◎┕▒╌◯▯▸◘▎▵┎╶◾◹┞║║▮┧┬┎┠◚◁┉▫▷╤╺◟┌◖▲╴╱▘╰◉╯╁◬┠┅┋┲▝△╌◯╤▒▀╶┤▯┸╷╚┦╃╻▂├░┣▙◞◜▎╓╲▨●┍◈◼┎┯┮╎◑╾◀┍╸╩╡┓▃╽┨┆▵╘◄○◐┱▞╜◀┭╓◲▩┓╡╲◁▼▙┽╠▎◊■◆┣◊╬◎▾█▯┏○◠┴◾╎▽◼┞┌■╧║┦▜╼◌◞╅┠░▫╉▵▉◎╔┖▲◨╳◊┦◈◰▿╅╱┸┎╛╨▸┣◒◐◧╬☀┳◆▔"
  _894a4bbf[380] = "┴◉┓◑◭┢◲╪┴▝╗╫▪╧▵◿┻╭◢▉╷▨▚┞◎□▝▘┙╉▊◆▜◎◛◔┋╪◽╇╉◹▧┹▮▷◯◨╽┼◝◎◮▶░┈◽▨◢┶▝┪┳◦◖▋╬▛┭╷▪◛┇◅┑◍◃▀┘▦◨◮┰┯╖◃◺◢▁┫◹╵▽▙│╥▶◑◶┆◯◭╊╖◉◰╁╿╤╵◧╶◽╆┲◥▄┹╒◂◪╘◆╖╓◠◓╌┭◐◥╃╽━╄░▙◺┽█▞▖┵▖◎╟┡▭┤╽▆╷◐┹◔◛▣┐┽◁◯╖┻┴┟╓◿▀▢╛◇○◡┭▣▙┨╨╚╾◟▂╥◛┡▫┳▖╃╬▋◃◇◮╍┳◠╜▱╁┮▽┯▗░▆╧╇▢▚◷┳●╾╧◪┡┷◝◫┮▸╳━▲◶┎╼◲☀╢╞╰◸▟┲┒╡┳▃▸╕┄╀╘◣►◼┬▃┖◉╵┃┕╂▊▁▗▔▲│▉◗┟╖╇╦◭╰╚┵┛◿╱▷◟▸╙▕╍◱▫╖╓┍╍┬┇┚◱╏◗▁└┩◇◻╦▗◍┾┘┼┘◤▲◭▨╙▮△┐▾◲▍┕┪◿◤◇▢◁◶◞╙┿╹◷◔┆◊◟┷┐◊▖╗◓▼◖┱◟◠┥▾┨☀╪╮┒┾┡●"
  _894a4bbf[381] = "◾╴▉╌╮▒┤▇▂◆╵◭┖◂▉◷◶◼▫╚▖◱▙◧┪║┼▾▏□╴▩▞┊┫◙┊╓▜▩┹┻┝╪◡┘╏▬╮╞┹╴▖┒◊╷▇▉╸╸◽◳┵◃▞▞◊╡◗╺╫╦◵◊◖◡▰▭◎◌╨▔▏╤╒◌╇◸█▲├◃▔▶┽▅╯◴◹◘╢◲◿╶┈▔▢▚▽▐▐╏◼▄╮▸◘◢┘╿┬╸▊▅▛◄▪╨▻╻╲╬▓►☀╦╰╌═◇┴◞▾◌▦◱┖▽▙◃╴▛╡╃◖◭╔◄▔▬╟◻▨◈╻◈┣◙╎◐╹◬◝►┼╛◨╃◘▙◜╳┯┨▂◃┣◬└╠◞╖◎┃▿┻╨└◤╠╀◆╂▫▨┈┩▥◺╮┿◨┣▃┹┨╲╽◛▣▨╺╆◛▻▹┆╺┫▭▲◞▫╰◡═┟┊◽◨▂▢◶┘╎┢○┦┺◮◊◛┬◨╩◚╿┄▕╡▯◻╓╖╲└╂┰◣╘▹◟╗▣◃┽━▁┕▆▎▲●▸◅◇┅◠┃╥┚╙▴○◭┏╦╚◆╩▪◟╼┅╁◁▬◙▱┸◧╋╒╸◡╪◍┕├┱▔╆╺┧▷▐╏◀├╺╜┌╤╚◪◒◈┏╖▞━┹▓◪┚╩╤┲╛▎┨┯╤┟"
  _894a4bbf[382] = "◵┩▲╙┽┄╎◹╈▲╛┍┗▸║▧┎◫●╟◺┎╬╗◊◸┿▸╳▶╈▊┓╴┕█╘╗╪╔┛└╚╉◇┚┙┛▸▲┢▗▥╩▪◿▃┬◮▊└╽╉◽▰╞┪▙▦╄╧╤◥◟▆░◢╝├◳▣◹◄▸▆◀◲◂└┬┠┡╈┸▋╴▮┴▨┲◁░◅◞◺☀╅╖╲◑╇┯┘└┓▕╀◥└◌◵◝◘╲╹▰◎◟┖└▲╰╻▎◱◾◐◲┿┉▫◸┦◪◩═█▚▅◿╔▋╞┵▿┆╟╟■►┛╿◒╔◳▵┍█╿▰┴╥┷◵◫◦╯╋▷┗▮▏╚◚▿◳◭□◄└▨▎▪▬┡◾▙┬▗◅▅◪◠▭╼╺╉╕╌╮▧║▾▔▶▭┛■║┑▕▙◠◽┉◰┮▦╟▚◫▁◕╷╟▎►┊◘◺╱◌═▹╗╅◡◮◿◷┱▷◓┛▽╋╺◦◑◐┲▊◛△╾▨┑┠◾▅╇▴┸▫╴◆▂▌▰╸┩◾╢┱╅╜◤◴┅◧▀◉┫◥╊━◀╚▾◕╖┇▂┫▉╠◉╥┍╋◭╝┄▅▯┑▃┙┿■┑◹◭▎╟◞◣▽┱◙┖╭╙╆◕┄┶◬┯◓▆▭╘◳┚┻┍▧┄╙━▥┷┓"
  _894a4bbf[383] = "◯◞▕╔▽┷┐◈◡▏┧╈▯┪◞◑▤┉┦┿◖△▘╪╞▧┡╦╘┝◟░◛◒◍┹▷┲╨┅╇╩◫┳┡▫┟▛├┗╗□◊▹╠━◐◺╰►╟◺┟│◧☀▖◕▍╦┧▜◧▜▩╹╚▊◤╵╡┽▵◹┋╜▗╋▂┧┩◳╶┨▍┹╶┤◥╖╌┤◷▄╯▌◇┺┞◺▕▘◙◞◦◨┯█◊┳┾▹╜┻╚▖┣┡┡╵╥╙▃╲◬▴╍┄┰█▘◶╗╝◾◹┲◂◥◧╈◞┥┟◑◮╂╨▐▗╯▦┖┓┮╦╷◜╤▊◿┗◹◚▮▚△◂◤▔◡┒◯▰▧┅◡▎┲◯◔┨█┟░◮╫╱╤▁█╸╠┖▧╋◫╄◅┘◈┟┈╟┽╻◒┊▦▏▛◟┘◵┈╭╥░╈╲▛┸┕◼╭┪╮┚┨┕╧◯╥┈╳╄╒╢◉┿▰┮▾▎▯┚┳▩◬◊┈◟◗╬▷◆┴◦◡◮▚╹╫┡░◎▫╸◈┻◉╃◌┼╿▝╮▤┼╏▗╻▅╗▪◮┢▒▵▜╷○═┤╧◙◍◡╡╾▭◶▄╓┑┝◫╓╶▇◘◷◚┍◐▪▀◀◾◳┓◦◢◗╁▸◢▪╃▶▉┝◀═▼◗◕╓╹╟◚▦▇▀"
  _894a4bbf[384] = "╍╿▒┖▄┦╉▃▗▟◍▮◻◟┄┱┺▒◖◩┯◮┣└◱╓◡╻◸┍▋┼┍┢╥○╣╓╲╫▽╌◙┨╈►┐◗◿◨╴╡◷┱▆◛┮▵│○◽◟▯◪◱┗◼▨┣▕╛◷▆╅▢╟┒▆▾┐◺└╃┷╋◼▬▋╢╋▓►◐◼◤╇○▘╘▤◝┎╓◝▀◟◙◹◉┨┨◓╜▁▧◴┴▐╰┕▄┳╶▖┿▕╦╬╜▚┄╘╏┩┩◪╉▅╖▫▕▪┻◍┄▸◯◆┄╛●▬▂▫◈╁╟╢┒◭▯◺◅◆◍▹▛╻┨◾◧△◿◢▀╞┯┍╢╭┥╔╡═◚◕╍◞▎◿▊┏◥◺▲╰◸┝╁╿▏▒┉◊┿▼┏▟◀┪◉┥◍☀▨▩▓╈├▣┆┄▭┾◍▘◻╱┕╷┙┏┃┶└╀▝╡╱◒╷▁┙┪╮◗△▴◤◙◽▂▩◧◔▤▆╷◷◢┨▰◹▣╵▩╌◮◌┨◧╆╳◬┓◃◼╏●◶╣◻╪▭◔▮▬╚╔▱◷▓┨◫╳◒╕◡◜▬◙╓╂●▾┺┵┃◵╂▊┬┣╩▆┴┮┏▆◞┷╲═╓◈╪█▥╽╀━╹◸▬┃▋▊┇╘◌▢╉╇╡┧▲▃┙◗▋▋┃╮╊"
  _894a4bbf[385] = "╗┬┩╔┺◑▜▛┢◅▕●◉╲◸▴◨▄◹╯◦┞║╨▤◞╨┅◶├┨◄◛┺◞╾╆┿▔◝▮▆▭▹┧╠□◛◉◁╤┑┭◧◖═◲╈╀┭◝☀▍╚▨╝▅◂╣■┻◒┇┭└◍╃▷┖◆┈▸█║◠╔◍◹▟▬╒┷┼▎▧▓◒◆╨▎◒◞◓┡╄╪▶╡▊┄╠▖◵╤╓┱╯▫╏▟☀◶┯◇◵╝╀▍┖╈┵┾▔┠┶╺▓◶◔▖▧◈▲┤┿╾◼┅▛╊┩╬┎▭╸▴◁┴►◪┕▋◅┓◾╰▿╦╳◱◖╡▵╨◢┎╨┈┵▘▛┳▫◳┳┬▱◫╷╧╝┴◻◾▌▰▀▛┮┺┪┘◧┡╃╩┖◣┡╛┐┬┞╙▮╅▔┏◇╙▱◁◻┡╡┒◩╏▯◤┦◧┃┫┭╉╺◿┕▟┾▛▍╭▛◉◞┼◴╈▢◫╲╌▜┇◙▀▏┻╆┧╧▽╥◜┰╒▝┸╙╩▨╒◖▄╾┝◐┵┤┶▌◻╋╍◷╜▪█┻◻◽◚╋┒◎◇╺●►╖┛░◲◟┿╆┝▨╮◊◾▻▨╓◘┱◯╢◠►◰╯┘╬▟▉┄┨◖◫╽△▥┅╸┍┍▮╿┶▙━┩▚◓┈○▶◕▾╯┗"
  _894a4bbf[386] = "┤┿▣┟▎◈╬◯╕▵◧┾▁╲▩╜▱▒▖▪▸┦━┫▊◸▢╇╄╪▯◘╾╪╵┌▤╷╏╹▽┡◜╨◮╲╛╋╯◵▼◓┽◈┴┑┵╂◚┚◖▁┾◻◪┟▯◨┣╸╝╖┙┵◜▢▋◀▶╏╁▀╃╥┸◐┕▧┾╢┆╗╠╈┨▵┈┄□╫┳◠▿╹┼┌▔┄▢╙▜┓▁◨■▎◙▛┭┑╤▴┢▀◹◥╕╾▊◫╸▣┨╺┤┛┖╪│◴┿◜╬╩┻◷◖┈┼◀╿▢┺┰◖◚◇△▶╦◥◉╙╓◈▒▗▕▍┯▣┻◣╺╰┕╤╸╿░◬◲▅▄┼◕░╂┮┆╧◃◾┋┢╮◥╔◆┹◨▂◦◷◜◶╤╱▴◦◵┾┭╉◵┌├▁┋┩█◷▁┎┉◉◸╝◅◉◑▶╵◞┢╛▌▱◈║╽╔┽◰╅■╿▦╗◈◊╎═┟◜╆◴┗┰▸▏◦┼▆╆╌△┏▂▎▐╷◰◘◾◥◓◲╌◷◾▾┝┨┧◖▩╄◣▁▆┖┰┨◭╌◈┯◱┯═╭┚┘═┝┣╹▣▎◃┟┹▻╙┷╰╍◸◹◥╂┒▚◦▃◊◴┻◱┅╅┊┴┱┾┍╽▄▊▖┌╳╖╟┇┅╴▲╶┾□╰┖"
  _894a4bbf[387] = "┋╋╌╪╇╍◎▋◈╝◕┻╹▟▓▍◞┌┛┿╥▭▂╊┍▟╡▛╔◤╶◳◽◁╸▣╸╬┸┻╳◊╭╈┬┿┴┋┱◪◉┍▽╌◱╀┺█┘▧◾╟▶◚┍◠◱●╋◨┟╬◞◜▪┣║╍◕◹■┮╭┏◪┣╢┯◦┟◟▾◄△╗┇◵◯◩▰◐◒┽◠▆┰┩▀◠▄┇┓▢┕┞┻╥╏▭◲║╙▴┈▗▘╶◬◿◑▾▊▁┠╓╲╻◇◣◻◥▴◃├◖╨□╣◃◔╒◻▋◴├▾◅▟╽◶▧┢╛┲╲┉┙▊◸▕◸◈╳┦┬├▜╮◃◽┬╘┓╂►▓▭┮╉╣╜△┒┧╏╳╷┩╓◱╁┵┼╺┸┒┝╶┋╪╽╬▋▾▤━╩▅╊┚╢▒┶╿△◿╁◯▚◚╨╁◁┥╿◼▹╖▖►╈┯◹┒▌▣┓┥┥═━╻▙◒┴╞▢▃╘╞╂┧╻╌└┌☀◙╛▚┒▛◷╩▼┅▪╬║▗▭▜┕╙╶◃▨╎╢▼╦╇╙▫╠╶╳◶◯▴◧╇┆└┑▪┈◄△◌◣▢▔◚╓◗╶╝▏◴▧▽╋▝╇┸◅◇▄◹╞┽░│◚╃▯╹┥▚╛◡▵╤◲╖╍╹┎┭◻┹┴┬"
  _894a4bbf[388] = "┡═▃◔▿▧╎◛┇◃┒◃╣▮▨▛▔▛▧┏▲◳▚▒◙╬◰╉┣◤◠◨◴▒┵┋◹◛◣▒╜▱╈▋└┶┏▧◙┨╟▟┸▤╸┑◛◫◒▊◝▌▂◼▎◈▣▦◽╺╓▩╌▵┽┞├╫▮▿◌▧╝◼╳╀╡╶╭╧╝╀╊▥╹▨┌┻╪┢┳╻▉◚╼◟◞◯├▨╇┺▝◜▮┤◬▔╍▩□┑◹┸▇╘┘▵▼◩▀┕◣╖◍╯┃┲▏◔╶◯▥╷◁╭╏┎╜┇┸╭◃◶┞◧▛░◙═◶┢◴╊△╚◜┼▒▤└┾▬◉◴■◌◍┢◂▦╬◈┫┪◿┶◿▞▨╤═▙▩╉◩◮╏┃┯┮◽▃◬┷◣╪╢┦▉│▚┈◺╿◼┅◥◐╥◸◅┩╋╆▮△┤╒┢◷◬╺┅━◆▿╢┃▴╆┿▛◌╱◤▶┌□╼▪█╫◥╼◞◑╁┶▖◂╃◇┎▚◉◦┆◺▸╗▧▎□╍◣◤╶▉◂┈◠◸┥◩┼┭┬┚■╷┘╜◇◝◉┆▬◑◟▖┓┟◀◗◣┮╄┒┚│╔▂◙╰┄▯◻▁◒▬╻┘╒▆╥◓▫▖○▽╝◰◾┮▟┨╧┓┞▾┖┯◵╶┆◑◃┌┄╗└▻┙"
  _894a4bbf[389] = "╔◝╛┩┗◹┓┡◊◌┤╓┳◮╩╵▞▐◇▂╈┧◸╰▣╌▐▏┫◖╙╳◙┦◔╸╤└┕▇◰◎▢▃▙┵┨◰◽◟┪◝▏▗╓┡┨▏┑█◯┒┇╳╲◶▵▮▀◓┡┼┢┵╨◟╞◢╆◣╜◈━▩▾╳┄◮◆╪╮┕◑╈┘▔▢╹▿◿◵▞◗◼▟▓┌◢◀▿╩┥┗▍┬╕▤┖▱┙╂╗◤┪◡┓┍□►╪╿▩┡▅◂▪╾┢◌╵╇◰▴◮◅┏◚╘◥╣╀◽▝◒╮◢╆▰━▹╶△▖◖╂┅▆┾╥◴╮◜░◟▿◪┟╰◁╒▏┢▞◔◳╶└▯▊◓╗◢◧╻▁┋▥▙▹▆┌╃◲┎▊◦◈╠╾◴┒╭┬╎▻┌▒┎◪┑╄╠┏▸┄╋◫┒┩◩◾╌▉▯┨┃┖┆◾◁┨▙◒▯▊╡◠◩╻◀◼╹▧╾╩▶┩╴╊╀╍┃┃╕┳┥▴┐┕╒╽╗◺┱▌▨◿◎▲◼▜╛└╆│▣╖╻╩◸╳▧╟╕◲╧┢◢╢▴◳┐▨▒┡┝╨◠╅▻╀║░◕╞▰╈◘┠╦╳╛▰╳┽╜◟◀━▒┕┡◾◳◥┛▪◻◖◂╅╭┩▞┌◍╫┫◃◚◷◕▻■"
  _894a4bbf[390] = "╡┡╟┤▒▣◰◷╣◀┼▬▄◆◰▍┐◭╼◸◼┿┫▹┼┪╎▂▨◤◅┗═▶▲╺╵┉╉◌╓◛╍◜▾◇╠╵┈┪╄◙┨╗╏╺◗╍▵▀○┎◪◗┢◔▋┩▋◛▯┆╙◾◪┰◿▃┊┫╁┥◸┯┴┦╉▄▐▮╱▨├▵┩┹┝╕◗┪┼◰▧▉╧▘┧◊◼┽▃◽◗◫┌┼╤╛▃►║◦◭▉┘┣╿◺◧▿╏☀◺╎▥▎╜╏╪┪╪►◂╵╞╒◾┵▧◂╚▣◸◯┵◞▎▃◥◹╊└╷╟╲┖▼◯◷●╁◌║┿┳┢▾◦┼◝╊┋┻┐▼┓◃╮╭▐╛┋╗█◳◃╤▀╘┻╒╙◘╗╂▼┎┠●╠╿┡▵▵╢┡╋┉◯╚┩╈╛┟╍◡╰◾▤├▖┊┦▣┈◿◐▕╡◬◗▆╙◰◀┘╎◗◙▩◶▎◢▀╏╖╬╼┝◥┳◧◎┟┃▛◩╊╕╓▂☀◠◰▰◹┸┍┅╓▓┐◃┻◸╒◡┨▅┲◖▎╙╳◉╯┲◼╃◦▿╡┪◣☀◝┅◃▢◶▼▴◙▼◨┟▃╍┫▙◚┘┾▎┽▼◼┙◗┙◖▌▌○┰┼▨╂◊┚╧┹▹◹●┥◩╯╓□◂╔◯┥"
  _894a4bbf[391] = "□◾◜┵▯◽┊╃╲▂╓◦┐▎▸▃┦▫╝╪╪╚◵◵▒╭┑◾◂▙▯◽╓╣◠◵╴▓┃▢┶▯▒▾╳┓┡▮┗◑╀┯╚▼▧◽┗◣╧◿◰╒►▋╔▀▹┑╣▱◛┫┋┡▛╂╬┩◎▪╳▽╘┺◈▵┧◪┞╖◧╌├◜┆▐┉╯▲▆┥╖◼┝▥◂┄◪▫┃┭┰┤╯◻◝▇┍╏◬▖◈◾├┌┓◂┠◅◡╅│═▵▉▣━╴◣┝╬▘◿╡◆▂◦◴━◛▄╺┡┙▉┄◮╣◹░◚▜◮▴╣╭◘╵▴┊▢◨╹◾┰╃╀┹◛╩┾╢╓┅▆▚┖╾└◆▅◑▨▻┏┼◓◘╶╎▞┻▓╝┓┭◐┹╓▮█╕┥┙║▵╩┐◓┵▘○◅╁◬▷▄┶◒◙◀┟┋◗╌╉╚╍╈┽╪▔╠║┘◝╤╢◞▾┈╋┱◞╋◌╙╿▎╁▱╙┥╩┚◭▐▰╸▄▓▓╖┪┾▓◱═◑◱╼◹◗├◲╶◎╞╎╩▟▻╻╻▍╶┶◲╳◲▚◌╼┙◍◍┑╃▶╨╕╂◐◡▦╠┍▞▏╤◁○◗◵◓◞▴╸╋◝╋◅╵█┅╫▍┴│┈╗╗▣◝═╎╮┮╋│┍╙◈╟"
  _894a4bbf[392] = "╼┃▇╁▩═╴┘◇╆◖▮▥┴◪▼■◫║▙◭┍◵▢◿◐┛▽◺▻◱◝┰▝▉┰◗◉▒▃╹╞╏▄◀◉╬╧◶▮▄◩▒┠◥▤╞▜╉┽◺▥▨╖●┡▸┋╛▀┐╀◔╹╘▲┶◫▧╧┓╾┬▦◯▣▾►┿◱╜┆┵▴◈╇╬╮▭┤◜├┑╷▻╦┤║▖╱◾┍◲▦├╹┈┩┠╽┓╓▻◁▱╝■◉▓┄╏╮┹◲▭▂┝▲▋▽╀┧▕┲△╡┛◡╻◷◆▩┢◃◹◀┦╞▔╛▗┾╭┬╘╏┞╃╽└╭◤╱┦┌▇◅▀╶◅╫╵╸╧▢▓◎┋◶◍┬▉╒╾▪▿▰◁◿▯▘▦▐◪╍┺▦◎◎╣╟╔◤┩▧▫▝☀▴█◄◎┄◅┌◕◠╋◍┺▦╈▘▎╬╇◼▞◿▄▹┡╪◶◼┗╭◻◙╸◊┦╷┢◂╉▸◰▽╊◜╶▣◼◢◬╾┺╶▼└╒┞►▂┩╲▣┺╊◵▌┳┈▜◃◴▻◷┐◿╼┛╛╶┌╾◕◗╊◝▉┳╊╬┶┃◟╽╿▹▧╣◱╺◶▧◞■◙▝┡▚┡┒┲│╈◥▘╊▮┿┣├╢◪╽◶▙◡▢┷◜▆┭╼◭▗◰┩◭┌╯"
  _894a4bbf[393] = "╂┟╅┫╫◈╖╌╖┷┬┤▪┿╟┓╇◎◧▀▊╹┇◡◸╍╿◯◀╵╃╽╲┶○┆╟╗◛▗▷▯╷┹╉╕◉▻◼▴┝■▇▼◟┙╽┄◮▍╄▊▒▟▓◭╞┰◆╢╅◓┓◉▻◃◵┭╢◂◼╫╞╙╯◤○╱▓▧▅◸┬▣◛◄╜╢┐╞▢▛╫◻┿╦◡┈▯┺▧╾◤▇┕┣▯╨◷╃▮╝▀╨│△▖►└◂╕▥┗▣◐▟╙└◐╣▩╗◩◻▖╮▀╸◧◙┝◎▚▒╀▶╌╫□╝▄▟╥◾▞╽▪╢┗◀◚▣║◕○▮╠◵▞░╒▣◱╠╮┸╩╛◺▵╏▰╕▎◕┄◱┞═◣━┪◨╓┢┌╒◠┳▚▻◷┃▉◶╚╺▝▶◖▖▖◆▁◒╇▵┯┄◜┅▹◘┍◄▥◈◔◶┐▮╭▭╖◑┛┐┿◪╂┴╾┬■▃├┭◀║◘┖◅◟╮◖┇◧■▜◁╺╣┨◈▧╩◇╄┑━▖▎◂▎◭┴╌╀◘◘▬▇◹◡╶▣╈┧◝◖▨◙╲┈◬╋╤╊╡├┧◍╏╣◾▚◄╸┍◔◗┲┰╼╹◥●╸◧┹┯╊╯╄◓▙▐▍├◀┏┪╎▚◗┙◶┊▞┨┡┍╜┽"
  _894a4bbf[394] = "╭┹╾▜□╁◞◲◟▢━┑╃┵╢▹◷◖┦◗◪◙┌▮┟◿◵┙┠┑╬╾◵╂▫┎┍┠▼◑▎▇┋◑◝╾╔╤╫◫┩╲▪┩◌┠◩┬╮╤╠╉╜◜◵◽╲┛▩╚╣◖◦║┴╏┽▐▶◘╆╀╉▱▙╭┏┱◻┷◛╆╝┯┡▅◌◫═├╾▤◶◁┪╒▝▨◬◕├╥■┱┕┕╤┵╺▎◲◒┱◂╔□◵◚╢╸╘◧╇┖╶◜╈◘╩◠├╺┙╍╜╋▶┛▘▓◑┓┭◣┫┾┹╸◺◱▚☀◛▽◼▬▟▴┖◵◦▌◪▥◡▃┌▯┞╊┎┬◱▢╷◨◰┎┘┊┇┹◡┶┱┗┞▞╩◠╼░╗╘◔◍├▌◻◴╈╲▃▬╕┕╫┧◐╼▵▫◁╷◤╴┺┑╳┆◌◁╃☀▖▖┏▬◃▩▤╫┡◍▒▊◵▣◫◮▅◀╦▛╬▦◘┡╈▙╉◊├◐┑▓╟┄┈▀┽└◘▴◮╆└╋▹╉┈◛◵╼◸▦▊◠◼┃╘▦╝◨╲◗╓▓◬┎━▮╖┻╃▵┕╦┩┆◉╭═▿◫▉▾┽┎┲┸▀╦╾▋┪◜▭▣◳┟◇◩◟┲━┅╻┪╡◜▯◅┺╄┨▤▢╆╎◛┒▚█"
  _894a4bbf[395] = "╠◕╚╢┅╕╿║╬┍▨◩◄◍◅■┚▇╰┘▾▆▩◃◵▁▮╥╘◞┫╇┽◑▐◯◻┪┼╵◶╿◱▵┮╊┹◍░┉◐▪◙▱═◯▜╱▣╦◴◎▾◻┃╿┚╰╝▼◎╥╂▐▣┫◅╱◳╚▝◻◬║╚◄◡◵┢◘┧▄┹░┊╞▆▶○◡▸◍█▐╱▱◙┓╃┑┨░┨▵▋╇╓╮◽□◊╄◒◶╶┒◽▅▓╫╿╷┳┽┟▕▎┲┎┌┳┒▆╇▆┶◪╋┹╤▞╡┮┹╥┙◢◗┄◸■╅◐▪◅◹┓┳▵┅╬☀╶╰║▔╱▖◴◀◝╒┤╬╈╒▤╍╻┕┛◫▵└▜╁▶├┠┌╂╕╄╯▔╙═◳┲┙╅▣╛▁▹╔◨┭╀└╙◍┥◼▮┍▏┸◬◪┳▲◴▤┑◛╅◱△╡▭○╞┗╲◆┓┑▴▆╆◠╀┾▫▉◖◴◕┠┄┠╱▣┅◍◲┾▽╸◨◬◕╧◿◰▅┵◅▇┞┠╪◲┇▝╲╾╓╨◚◐╃┯╺◌▲◹╖◥┝┾▀┻╯◑╹▰◽╿◲◃◴▊▗◜╵▍╨╍╦■◪┱◠┩▏◻╁┛┣┉▭╉╅┧╄╲┲┺╶◙╳▿╤▻◈▅┷╈▒┩◲◞"
  _894a4bbf[396] = "▬╧◧▞▣╾□◡◎▷○║╅▕╻╩┹▽┌┞▵◈▯╏┩╤▪▯┫◇═┑┩╔┸╎▭╂◧◕┥╝╥▭┛┑╠◬▝┛┋┷╏▄◕╧┨┨▬◰┪┉◢◢▔┏◞◝◞┏◣┆▔╕▇╣▿▅╎┽►◝►╽▂╂◧▽╤▧◳╴╕┥┎╱△┷▉◷╁▆▿△┷◌▚▷◂▀▮◘▸╏┷▫▣▌╍◯▬╢╚┺┾◄◀◸╌║╂╖◸╸╍◻╿▀┭◫▘◊◴◃╉►▪◝▐☀┠┈◖○▭▥┃▓╴┇▗▝╙╰◮▭◬◚◨▉╱╠╻╈▪◜▾■╸▞▅◍◛▫◺◜◶▼◘╃◮╕╛▸╧▛█◩┐◝◑┝╳┘▢█◈╊◝▼┴┙▃╶◿╪▍┣▪▛◗◤┷▷╪◉▋◖╨┽┽▷╠╆╈◥┇◙▂▀╰╈┮╭◡╒◮╌═◽╚▸╈◪┍▥╬▣◯▽◐┢┰◐░╄╞╢╸┕┓┙╆█▽◷┋┘◣└▁◼▥◴◽╵◀◿◑┯╹╵╛◾◽▟◚▞╝┏◽┍╇┘░┭┰▝▵◮▙▙┤▩◻◺╶◹◤┊▵┻▽╰◝╻▪╌╞▎▔┎◌╚▔▓▽╫╚┿◪▥╝◅◺▼╤▼◫○▏◷┈═"
  _894a4bbf[397] = "▕┃◻◢╥┳┽╔▝▟┟└┎╧┨╒■╃◠◰◸◳◿┓╳◐╤▌╬━╸╧╴◩╮┢◧◰▝┑▷◁╶╚◷╨┤╓╖╙◔╚▙◑◃◻▴◗╣╇▢▴◂◓▕◁◁┲◌╊╼╤┒▴◠◫▨◡╋╘┕└▇╛◯┌◘▴┦◰╔╬┾╹╦◻◥┢┐▿◳╍┪◛╳╍┻◤╥╺┐┇╘◭◰▮◞╹┛▭╮║◛◑▯▤┕◧╠▃▍◢╒▞◺┷◦◣◧▔┕╇╤◢◈◤┦┭┨▵╯┩╫┑◂◍◱┹┌◻┾╼┽╴◯◜◡┑╧■◈▢┇◗┆┟╨┋╡╊╆◪◻▃◒▨◰╗◦▄╹▟╬┴┽┙┅▻━╨▦┼▨▊▁◖▁┢┰◂┿▥◩▹┟▌◡▼▋┡▱╨▥╃◬◙╹┸╔┏├◳┬▆◨▩◫╼▝▗┤╺▮◎╸◷▇┳┲╺▧▢╽◇┾◈╢╊╗╺▶▨╟◥┘◙┯◧◓△◐△▎┎◱╗┄╃▰┿◴▭┬┩◹◸╖╇╒▂╝┢┵┨▻◘▿▾┐◈▉◟╼┪▂▻╛▥╧┧┖▻▛▫◻▥▪┫╦▫▐▸┐▗▮╭▎╸╚╨┛┫┷┆▌▜◎┗╾╁╓▛◊▴◉╩╱╘▮◟┃┭╝◿"
  _894a4bbf[398] = "┛▏▟┩▎◚○◟▪◫◰┦╻╠┡┆╀▮╋▣╾╺╸╾┲◌═◒▋▌┚┩▂◨├╯╊▄▿╢┥◭▪╲╩│┝◫┭▧╇▾◹◠┉◒┍┼╃◀┈◲◗◎╥┊╌╪┷◁◯╨╽◍╖═◭┣╧○╪▿▋╶◨┻╪▊┥╢┦╞◴◨▐▹◔◥┌╢◻╮▯▼━┰┼┍◎┕◙┘╫║┐┠▌╻┟◬╇▲┓▛◹╼◁╸◙╟▅▩◜┲╨▮╇╻╸▦┪◒▞┖╝▸◁┼▉┾╥┥■┍▹◱▩╓╒┇◹▢▲╥◫▵▫◫┥▽┛┸┾┈╪┰╾◯┹◵╧◺╠◭╝▛╭▥╖◮╦◝╍◆◺┴├▎○╘◯╣◐◾▃◯▶╵╉┙┺▻═┕▢◵◮╒▿◷┴◨▙◛╰▨┱╩╯╭◷◵▜▻╨◰◶╃╌▮╺▋▃◚▸◆◍◈◊┨◀▿◬◽╦┊╆▘◺┓▅╺▪◝┩◙◌┶╙╓╪█╮╰▲╘╊┯╆┡╚┻╘◊╗┤□┦╴╹◺╭┝╿◀┡▢▔▅╇▨╖╤◹◹▌☀│╠╟▼┴▏◴╽▎▛┝┓●◲▵╁╳╁◰╡◫▁▵╀╗▻▜◒▏┫◥│├●◯◦▦━▫╰■╕┒▽◍▝┒"
  _894a4bbf[399] = "◙┩╷┍▿┐◎╵╇◠╀┊╣╜┴┸╚┑┟◅◷◫┻▓▄▂▕╄┘▛╰◫▒◊╅╕╪◠◝▴▄╪▩┻◛▸╛◣▱▋┾▿┍◿╀◾╺┛◅▙╳┏╧╕◓▂◼▅┠◆◄┯╓▕▟┘◢◾╦┰╲▗▯┭━►╡┑╊△◧◑◷├▾╘▣▭╅┊╶◥┹▊▀▝◼▦╸▉╫┱┚▰╆◧◌╼▊╹◟▻┴╒▜┠┇▤┗◷┺┏╷┞╽┫╹┖◇▀░◂▷╏╗◓┘▆╅╔│┛┍▴◄◪▁◪┚◈▍╠╊▖┢┏╢┵╥╀◖▅◾╗┤▫╤▥┄◘●▤╌▂╇◳┵╰╽▉▃▝◬┧┢◦◀▥◳◯┦▟┗┻▣▢╤╹┼◧┵◙▬╹═▩╸┞╜◉╱◀┒╿▤░┡┱◐╫╹╓║╋║┽━┱◣╦┈╃▥┠◔◣▾▌▞╺◂◳┋┳┛◩◂┌▸╽◶╄▹▐▀╋▧┝┬◦┧▯▇▱━┮╷◍╚■╴╼╚◑□┢┈▄▙║●▛╔┺◇│┺▋┉◳╺◗┮◰┹┤◡┗▰┲╾╗╷◤┼▩▒┅◺◴◄▝━◧▃┕◤┳◾╗╚◛▻┊╥▜┓╊►◄▝▖▊▆┹╎┲└◨╈◕┣○▇"
  _894a4bbf[400] = "◼┆▎◥┊▼☀▽┯◰◮◴▼◯╓╶╟▪▴┫┭◓╟╓◥▘▿▞┣◭┸◔▛┇◟▜◞◡┽┕◉◊◦◼┌▟╦╁┈┡◈╭┬◪◇◯╪▞╱╁◑▩▄◠╽◚┫┖◍╦╲◕▌┆▯▀┱┵┣┭▔◝╍◍╧◔┙▮◯◜┉┏△◗├┐◳▘◗▷╇◧▆▊┞╈╪▉╔▢▣╊▽▏▹┏┊━▨◚╂◦◄┲▆┅╈◉▄╽┪╦╆▃▢╆╥┲◡┳╆┾╛▩▊┰▊▗◰▘◿╙╧■▖╟┹┹▶▆◯▦◘◧◤◨▞┢╯┢┉▅◦╮┿┄┬◘◔▸╥╶◞╆┋┒◘◴◷┆┉◆▿┢┚◓▞▾┋╟▊▕┒┛◱◲╗┦▖▁┣◜◶╺┍┼┰▻■╼▤▇╇◼║┚╨└◭▬◆┖┈▐│┙▱┷┺◾╍▜☀►◘┪▤┨◄╇◌╸▻☀┹◷┯┖╠╳◼◕┄▒▚▙╱▩◨▵┴◲━╎╶┴╂╂╠┨◛▲▴◈◵◷┅█╷◄═▴◞◾◊◹▗┑▶╦▛╡┪╬┿◤╌▁▿◤▬◵▬┽┕┭◹┮◣╬◎▲▓◉┼┨◸┲┷◄╂┧◻┾┞┕╷◃▰┭┇└┟╔▛┦┤▻◗┍▆◫●┥"
  _894a4bbf[401] = "┼▌◊┞╴╎◳╲▹○┉╷▊╭┧▆▧┡┛┠▪▂╎◢╬▿▂◻◾▚╰▒▙▽╎◤◳┖◮┸▞◫┡╪▜╱◓◧╳◂◹╠╯┢◡┝▊╿┝┤▷╜◦◪●▤◾╤┡┶◦┖╳┪▥╇▴▻◝▢║╈┡┘▥◪▣└╋▆▦┨╌◽▹◽┼╷┭▛▹◥▁╸▽▰◵╹╵◍▒▪▰▇┎┧╛┣┞▚╮║╾▩┗╸◱╢┃◃╕┈△╒△◙▯◍◔╛◞└▴╌░◉▔┢╵╴┉┍╔◫┌┰▄┑┧╔▾║╀┕┚◤▄◦│◌▊╒▽┋◰▀┖▢◨◎╗┯◪╲▵◯╚▇╽◀▰◣┇◢╹▏━┙▂┷░├┢◄╯◚▟◘╏┧◽▓╤◿╻┅▦┛┗┴▰◄◞┲╫▇┸┲◬╝╯◩╈▪█┭◣┾┧▧◁┆┲◵╚╊▊▹◽▷┥╮┌╆╢▙┍╢╷▍┞◖◵◝┴▉┹▽┸◛○◦┸┭┤◿◠◩│┚╡╛┢┾╺▐┽╣├┳◲┸░◼╥┩▅┏╽█┽◷┭◳◯◪┰▥▭╴▷┫┃┅◺╫▨┋▇│☀◚▎┐╳■╪◦┊╆┥▬◴▪┯▻┗┌┨╼▚▭╣╬╋╺◡╱◕┚▦▩▯╣"
  _894a4bbf[402] = "☀┺┗┓◒┞◫┽┨◬▵┈┳▄░▒◧┬◰╘╵┖┕┝┾╷┵▛▸╿◃◉┙┏┡◲△╸▞┦╕╨◝◭╚◹╈╡◤◢◄◅━┏▃╴╦┥◞▫▢◎╏○┤◖▐◂▥┏▕╖┳▄◆┡╔╬╉▎◄▄╫◀▶◆╇◱╈◚┝◩▟┹▹╆▥┥▥┧▤◨◹┦╇╖┍▗╙╳┶┓►▅╞╎╺│▗╀╶▚◷╠▤◞▯◺▢◌┻╵┒┮○◯▙╚╎◿┍╽▍●┎╌▯╓╂▝▌■◯┶◾◹◼╆▀▟┑◲●┃▗╫╯◸╼■▓┋╙▄┅╊╋▤╀◅┗┪╮┉◎┛┗╿◾▷▋▙▉╍░▇◸╳▵┱┩┏▝┗┻▼┵╇╠╭◔▞◳◨╆▍◚█◀╆▴╨◩◶╕┳▟◅┓╿▝┨▫╙▅╀◺▹┫◉▤◵│░◬◦◻╹▶◈╡◍▦▏◷┄┤▎▍○◛▏◍▤┟▇◨┞╵├┋╅▼├◁╣▨▝►╒◎╏╹▥┋◹╡▙┓║╲◭╸╦▿╮┘┢╗┎┦╓╽┑▓◵◽┊◜◲╞▤▸◒▫◻◊□╚◼▕┦╇▖┻╟╯┫◳┇┰┖▁◴┍◗◗▧▕░╓┥┪◚╒━►╫◂┉┹┲▨╌"
  _894a4bbf[403] = "◡╂╤◻◦▃▨╚┰┝┭◆◘◬┰╦◠▘▔◒┤╼▯▓┸▽┄┍◉◟┸◉◹╇◄┡◞◗◭◹╄┚┑╣▼╜┪┢╄┧△╬▵◥╙╂┯◮◩○╧▎◠┍◅╻╻┣◴┢╆◭┄╡◾╵▒╽▝┚┈┎┭◰┳◯▙☀■┫●╘◄┯▀╒▼┦╀◡◙◱╍▢◸┍▵╞▃╦▍◢▴╏◌╵◠╋◖╳◢▴┃▄└▸╁▇▀◿╣┨☀◘░┨▦▔╡◁▍◡┿╕◑▇━▓▩│◭╆╤▅┦╗◭▉▼╓├┑▘◧╩╚◟╹╻┩▌▔▖┷┛╉►┤▇╬╄▔◝╅▰╭╥┸┾┊╄┅╸▟╗▣▟┶▨┚◘┤╌└▛╈■░◾▏◀╓┚◈╢├┯◟▮▘☀╦◛┿▞▙◰╕╃◂◭╬▤╜△╠╨╓◦╰┄◚▕╜◍◛╳╽◢┶└◯◆◘◕╗◄╎╔┣▝▕▙▌◔◛╳┆╆▸◺┷╪▹◹┛▩╃╵●▇╻┡┕═◣◊┼▜░▙▀┤▀◐◠◅┒▿╩╡╱▅╿▙╵┒▀┹▵◂┨┠╱◢╭◱◉╸┛◡▣┐╯●┼▭◁▔╥▆▌┣▘┐╍╞●┉▢╘╰▩◭▃▍△┍◊┝▜◍┇◢"
  _894a4bbf[404] = "▫╘┴▝○┋┡╒▼╫◢┨┅▪◇╹◎┤╦◅▨║╖◝┷┖◿◕╹▜◦┓◥╶◓┎┻┆╚╕◧┝◳╽▸☀╰┺◱◡╍└┖╔◈▭◓┫▔┞◾╜┖▟▊┟◗◅■▭▒◝◓╺╆█┏╁╆◘◰┴┼┉┆▙┉░▼○▼╚▪░╍▌◪┖▰┶◟◘◾┌◇╡◬╿◬┬┰◸┦▦┤┴╮┄┩●┴┪◖╓┐■╿▥▷◥╵◂┖◉◒╓◜◨▧╲▨╝┳▷┹◼┃┛◟╆▊┭┴◒╗┖┠◶╠▱┷┋▅┉╞╤╨▘◓░◡▼╽▿╨◤▇╯╼┙◝┇▗╔╅▏╸▎◲▨►▍┷◰◘╥▻╳╔▎◔┌▖┽▏╯┾┗◘├◄▧╡┆╡◭┟◙╳┣▎◴▏◆◨◳◿║╗╌┇╹▁┸╂△◱╖◡┄▪╢╬┓▸▾▀▶┋▆◹◅┒▾▆╎┥┡╢○☀◎╪▄┣┧█▣╓╻▛◒◺◶▞◐┧┒▐◬◍◻┄╞┘┯◽▭╾┢┟◴◔◤○◁◬▂┻┊◥┎▽┫◝▀┃└◈┝□▕╉┺┞◠◇□╇▶┌┃█╏▨╹◩╂░◮◙┝◞╖◿╏╇║╚○◜◤┽◪▣║│┸◴╦▚╸┭┨"
  _894a4bbf[405] = "▯┛■◲▝▥┩◎▎╣◦╘┏◪◔╞┅╴╱┗╠■╄◞╻◳▵┒▰◩▾◀◯◞▒►▧◩▣┤◨╼◘╛╀◱◱┝▹╟╓◫┵▧◡╭◨◌◘▷▫◥◴▍◕◊┬▫▩▿┏◬◛│┑┮┢◜◩◐┛┴◵═┈┘╱▔◁╈◩▯◩◓╞┋▶◨╌┋▰▻▞╦┖┐├┺┑▪┛┞┽╵▷╣┴╽◝▜┕◍╋┗╼◿┢◵▟▼┻╘▃▆◖┨◪▒●◌┶◿╵◽◴◍■┭╋◮╸┣▲━┝◆┣◺▙▮┶◜◷╘┖├╪□◳◔◤┊┄◟◛◃◑◙╱╷▖│╟╋▴╡┶▽◁┙◃▔╦┐▓╾▅┻◗▁▨╁▊◵╕╘┣┿◿▴▨╙▗◉┪╨◼◞━◇┅╹▰┩╯┵▥╢┉◰◃◿╅▅┗┛╌╪╘┨╂△◙▍┣◗├▦▖▀│▶▸▷◾▀┲▿◐◩╔╝┰┍◿┑┕◫┏╤╎◓│◴┋▂╥▖▄█◂▾┕┌╁◌╮◾▕○▢╞┷◸╮◤╝▚┎┾╂┝╚◚▝◟┮┮╔▾○┏╄▉▱┢┨◶╋◣╪╫◮╁◃◘◔╭╂╋╸◊▟▵┶┃╝▼╥╯╹◽◛║◔▄╂┆▛▂◂◐▧◞"
  _894a4bbf[406] = "☀╓╨▊◿┕◞▷╤▜┺◫▝╧╇╌▐◽◛◐╏▙╋╎▽◩▃└═╂┥◉◓╥┭┞◘▼╤┘┲╓▲◮▱╫┙◴╲▦╡╟┠┎◥◱◇◁◹╳┼◷╆╳◀■╰┒◛◅◫╙┒╔┒▯┤┦▚╩╲╓▒┧▫┸╇╿◚○┺▐▎╤▗◲▕┺►┘╶━▒▬╪◐╰╇▲▩╃┞┦┒╃╵┋◇◍┬┩╰┻╸◨╎┞┑▤╤┿┽╪◐┥┦▭╯╶┙┛▭◔◆◰┫╠◠◕╕╜▁┃╞◧╏▧□╊◙●◪◖▝░┰╏▝┵┊◾┦╪│═◜╚╉◔◂◨▮▀▄◜┎▔◮┉▍║◟▲◕◁◳╵╈╹╋◁╂◝◗┡◟╺┐┹◤◙◄▁╻╛╲◵◔◑◃◊╀▅╦◚╜◝◪◦█╷◩┱◧◅▉▧▉◄▰┰┚╸┠┑▻╖┼▒╣◬◬◡▽┴◻▷◅▩◃┡◠╺▌▤◜╭┾▂┸╿┷╎╬╁╡◼▙◰▢▒┗┖└╥╪┫┹◄▜▜▁▰│▮◇▰╎┟┪┞┱╿●└┬◕╷▓━◯┦◨╒◥◑▅║┧▚╸┺╈┦╱▕┄▐▍┾◹▋╗┳╛◇┳╃◟▲╃┇◖◆┩╦▱◪◲▄◷▵╌┾"
  _894a4bbf[407] = "◜◃╺◘╚▣◨┞╹○┕░▯╱┌┤△◀┹◈▿╬┅◝▧╀◡╢◁╎▘╶┙◔◕▉◪▙═◺◰╀═▞▱├▝╠╨╽╆◝▂┠▱╺◙┎▪┻◂█◴▉◪◝▮▻▫▆┏┵▨╛╮◕┯╁┪◛▇◣╸◝▊◧┊▞┛◰◌┧◨○▌◎◃▔▟▟▉┈◺╢◛╸▝◺◮◮◞◙☀▉━◗◆◮▋▁┶◰▎◢◪╗╘╮┤◖◒┌┯▼╗║┧│╩╭┪◯┾◖┽┧╂╺◝╴▕┏╂╺┧┚┸╀│╌┼┼╦▉◘┋◠╔┕░◎╈┍▞┽╀▸┯◒├●▰┸◖╙○◛◕┆▿▜▇▿┮╋╸◩╨╯◚╩╄╲━◘╲▘▣●╨┰▕◉○╭╭◺◱╜┣◯▦╤▛┹◴◧▐◘▫▧◅╕┆◕┐▊◩┽┤▼◳◼┠┧┚╆┖╊▩╻╷◜◲☀◹▐▣╽╷┷╗╺▵◻◩┧┐◧╯▊◖◍▨◽╄▦╏☀┗▙▦▕◎╥◒▫╪╋◓◅◌◺▹╭►▷◷┹▭┅◦═╣◘┱╃☀◄┃◨◆╓═┙╂┽╦▷◵╒╃┉╂╼◂┨┄◓╒╋◡▮┋◡╆◩◮▻┳┰◢╹▖▩▂┶◃▌◅┙┆◌◷"
  _894a4bbf[408] = "▖┆◔╁▢╿☀╞╆◯◬▢▅△▦▁▗▰▔╙┢╳▛╓◜◸┙╜◘▄╎◅╴┶┏◢╙╟▐└┎┍┢━◪◢▰◉┡┻┒╡┌▇┿┰┴◩▃╜▰◗┏▿╣╧▵◒╓◞╰┥▍◦△╓◰┪▾▓╫╷┮╡┨▽◓▻╪┮◠◛╈▻◚▼╔┧▶◙▐┪╲◁═└◞▍▦▸◔┴▨╏▁◓┿╠▂┣◉◤▤┅◥╝╽◶▬▖◚┺◅┲╪◬◡┴●▸☀▜▼◪╭▉━▽╮◣◶╂▄░╂╵┍╧┵┒◟◣╂┑╿▣◅◦◦╤┮▚╢◘╷■╔▦◾◴▌▶◾◲┷◊◯╠┹╡║▸╒◭◵▬◌◊◎◚┫┠▎▎▂┟◇╅┨▉╅▹◑◥╕│┑╨╾╍▏╞◖▷╉▟◃╊╍╂▷▗┬▿╒▮╨◫◃┵◂▎╘▋┨█◑◛◃┛┵▙▥◮│◺◊▲▍▨◓○▘╭╵◳╛☀┲▢┴◨╜╯◣▏━◔┦▒┛▏┙▗◐┙┑╰┃◯╺┰╸╄▹▥╼╲┡╓╓■◎●┬┊╛▂▰║▂◔◇╟╽┾▔▵▐╇■▹┽╘┪◛╢▃▲◪╦▔┑╕◂╄▧╒╰▛◖▼┇▻▯▸┱╇▸┙◥┗◔┯"
  _894a4bbf[409] = "◅▮╞┢╋┃◤╀◇┤╣┻▲┎┠◶◺▯◸■┈├◵╵┱▛╄╒┙╒◫┻◭┣╵╧┝◐╮◺┣▸╤◭╤▾┉▛┈◈▀╼◟▫▲▥╍◸◴◳◜▛▯┙◑◉╖╺╺▨▆◬╟┩╗├▙┝┚◭│┸┧▋╼▂┎┓▝◆╠◌○╈◗◽◯╂┱┷▯◦┋◲▄◚▦╙┹┘╀▿┇◦▿▢┉▸▽▛▆┧┪◆◬▪╗╹▲◡╪◯┄◚┫┷═▥╭▃▿┲╲╖▋┌╍┆┫▢╣◄┸┯▙╕▼╦◞▧▕╙▲╝┒◾▋►▖▢◬└◜╓▻□◍▊◍╃╪┹▍■▲╤┘╌┶▙┨╊┷◀╤╉◧╒┕▽╡◎◿┄╼◗┹▰═┪■┠▄◆◴◃┺◔╭▆╒▽┧┫▁◥╭┈┃◯┍┬╽◀╜┨╹╘◉◁╿▟░▢╁◞●▽◯▙◠┲┆▤▚╞┓◐╕╡○╲▋┮┝═◛◗▯╕┓╭▧◢▚◖◯┻▪╫╀◥┡╧┎╨◀▰┋┷◽╫┑╢▗▗▯▻┧┆╒▷╓●▕▏◚┪┷▤▉┟╅▦┈◓┕◈┺◨◑▱╏╁┥╓◆▯▇◢◄┵△▜◧╓╀├┻┼◸┳╆□┌◆╣┊◃╠┯╴◱┎"
  _894a4bbf[410] = "╲◚╁╮◞┫╊◡╻▽◦┕◝╈╾▦┕◥▽▶╺◧╭▭▮┧◵◃╴◭▙▚╰╇◅╼◲┙╱┣▟▇■◞▭┭◆┻┌┝◝┠◲◈◚▢▱┣┋◜◃◙█╞┅┑╰◷╓╔┃◬┪◡◾▄◧┖▋▹┎╷◷╡┚┌◤▯╎◪╦┭╫▰▰┅┲▿▻╷◮▛▥╇┭╜◐╉▿╎╥┦╮┪◉╌┹◁▿┏╉┬┘▥╏┵▻╸◍▻╓┋▾┉▧┙◐╅◬╃◣▩▥◺╼▉┃▱╬┵◖┽┪╅▷█┟▪☀◵◡╻◨◴◶┥╦╥┴◍◁▍◛◑▽┴╬╲▯▟╜▆▴┑╸◛◗◂╋┈│◄▁◑╴◊◑▩◛╣╚┓▧┓◖═╟◃┶◭▓◩╟┇╦╵┨┷△▷╬▲◖┪▴┺╹▄┭┢◬╥▁◌▕◐┺▂▬┻╠▅▗▝▣▜╣◈┣╂╭╞┈┑▋╲╫╶╮╤◰▞┷▾╇╎▻▤├▋█╔╂▚║┾╦┼▭╍▅▇◬└◡▽◳┥◶▽╜▼╓┽▏╎╍◭╠▖◉┮┥◍┊◅▏▫◹┿╘▝┦═┤◷╄┑╊◈╥╢┞◫▒◆╢▱◡╲┉╵◱╟◭╟╓▉┅▂╀▛┄◳▇┾▫◞┟┒◢◿◤▼"
  _894a4bbf[411] = "◑┮◮◐╂╞╴╚┦┖◥▰◾◌□▍╴▜☀◀◚◜╢▓◶◖▱◿┈┤◑┾▗◳┤◨╎◊◦▨▗◪▎╨▘▞╔┠╄╴◲◛╷◨◘┍◭◢═╺◿◮┞▓◳┕☀╧◔▏▕┲▣╮┕┦└╢╟◗◇◦◟┐▨╽╮▞◻◻┷◢◛◜╊╼▒▫╁┛◦━╏┉╖◮┰▧┿▊╄═◭▪║◅◼┅╵▖◗┻┦┿▰▒◞╾╕▽◤◺◚◄╂◡▚┧▿╸◺┞◼┐╂▙╻┧▨░╗◅▾▽◯╘▫◔└▗┫┳◨◃╟┗▄▮▍▕┗╷┍▞◘◀╅╮◎▞┻□┠┷▷┣◃┶▉┑◨◜┤▲▾╚┚┣◬┠▐◃◆╭┃▝◖╌╱◬╹▓◼▪┬┘◒╠◥◭╩◑◂┙▽◑◜●◿┕┃▕┚▩┟╌╚╲╸▪▾╽▿◡╋▮┗▙│▯┦╚▒┤▿╃┥┭▨╖┩╄╲╰╤▬▕┈◖╈┳▞◃╠▅╆▐▐●┽┢◨◽╈╒◕╪━◈◥◄╥┺◒┘▫╂▶◢◊╈▧◞┠┞┄◼▥┪◆◖▊◟╎▊┅┼┪◰▶╤▷╻┨◩◺◝╳▋◯╘◍╯┏◩╰┹╕◸▱│╼╨◩╝▅◚╢╡▞▞◝◔┞"
  _894a4bbf[412] = "◧╀▢╒▱╭┸┈◵◱◿▤◪◤◧╊▽▅◀◴▁┄◘╼△╱╂╀╓┳▅◳▷┽╚╚▨┤▵◺▝╈◶╍┑┫┢┿►▃▙┒╷┣╎◊◄╥╃╤╌╬▸┣┒╹◥═▂▜◐╒┝┃┼╽┯╖◎◶◦┾◿▔╩◎◛◅◝┰▁┝┟◄┙▘◐┋┫┆╶▗▒◢◍┸▲▢◇◰█╏◹╲◢◈┼╕▴┐┾◉▜┬╶◁▟╥╮●◬▩▞╆╭◟◆╯╷◝▃◁┌╨┓◎╗╠◉◦▍┼╍◷╒◎┶├╮▧┌╉╋┏▧┽▜◳╪╌▽╵▄◘┬◜╟┫║╒◀○◥┗▢▷▃┑▲◃╶◖□╽▃╪┱┆▎▏◘╍◰╵▦◪┬◳▧╗▯╍┲▼◌╟◣◗▇┬▤▓▣●□▾▩◳╸◇▱▉┙◨◵╋▩╡▣╱╢╬┥▉┬╫╴╂▐╿╤▤◃╸╪┌╹◖┖◗◠▇┲╺┄╽◍○┞╣▶▽▩▶▲╫▫▌╲◁╇▉╱◛▗┴┹╏◤┆◝╓◝┴▊┏■◩╫▅┩╟▥┅╋╢▧┤╵╯╩╝□◡◙▜╞▼┺▫└╼┨◯◱┰▆▉▂╲◢▋◨▃╃▷▫▝▀▦▼◀┴◫╎▛┈┖◆◒▭▋◌┢"
  _894a4bbf[413] = "▆▹◐◳◑▒┓╇◣◦┶▄╖▩╼┤╕┙▉◨▐▍┷▁┽╂╆┞╆╂█┼├☀◒▵▵┚◇┥╚◳╏╗▪◄┥╡▾┕│╯▪┺┒◾━╊◱╴┓◉◸▼┫┏◓▼╗▏▧▥┌▻█▐◝▴◁╻╍◌┘▬▸┓◊╽▫╏◒╨◔┏╜╉◄◾▢┋╨◆┣┲◨╺═╯▾┉┺╣▅╻╱╕▼▩┒◾◦╈┯╕◬╚╚◿►◔▇╾┓▓▨├◱◵╱╝╤◑▋▀┿╳╉◁▍┶╙┬◜◞╜◵┢▭◉◆╤▍▇┕◹◐┦◭╴╹▀▹△╘▽◡╀╂◘◷▞◕◺╡▔▃┰◄╮▉◐░┒▗╸╊┈┕▀┘╪┯┵▕◽◡┕◗┡┇●◠◶┠▊┖╅┆╈┐┩┟┇▆◌◯◔┯◶┸┒║┡◯╉◡▪┓╸◘╶┱▪◭▶╦╧▾▄▧╖►◇▗◇◛┑╅▰┢▨╓▚┓▘◑◙╛┍┒▽◇┾│┈◒╟◪◍◓╫▧┫╬╣▲╲▭▚▊┵▔┫╪◠◑◾┓▏◲▋┬▕╳╛◽┤╄▐╁◽░◡▅▶█▔▤┠▢╅▦┖╗╔▖◆╱┵╼◑▗┿└╿┕┪◸◢╞╊╽◔▘┤◹◩╚┶▶╥╛►╥"
  _894a4bbf[414] = "◞┡▬◠▹┊┢╎╺◤╸◒◝┟▩╉╦◅◔◼┘╧┪▘┄◱◇╝┶◝┉▩▓┻▤┲□╘┽╡┙┆╜◻◝╊╣┥┎┣╚◩╻◾╰┲▦◰▼▷┍┯▒◩╅▙◩▒╻◣◠▭╤◊╰▤▿┠◛▰┿━╏▽╛╮┳╃┢○┆◵◈╩▖◔◝◼┾◄┱┻▪◙◎┪▱▬◙▦◐▦┧◁╫◳┉┥◒▟╿╽◘◙┯◼│╳▵▀◨▄┙▛▝╿╺╓╨┰╌┪▕┃┺╔╚┇╩┖╃◥┤◇╓╯╹╲◝▪┻╳╏╞◑╴►┒┧◇╘◃┓▗▃┥▞◛▶╣┠◘◣┯▿◫◾◇◳▪◤╃╻○▜┇◙┐◒▪┱▔◤▍╿◺╅▵◶╊◵▅◵◻┲┌◣◬╷╗◞┺╧╝┣▔╈╧▮┴□┒╲╜◫╠╠╎┆┢◒◧╂┐▲◢┺▏┘╮▄┦░◪┫╾╃╥┨╷┱▧◲╟┡╘┐╹╋◳╟┘▢┬▩▶║┡═▗┓▓╒┃╟◚╄╉◨╉┷◚╜┡╍╇◩▪┵╬╔◇▖┄┮╉╛╕╃◬┨▾┠◦┢┱◦◦▂┱▝┃╻▘╇│◍╆┭┚▨╻┳◷┞◡◙◺┘╣┸◁┇┣▗╊╟○▜┊◦┇┽┟"
  _894a4bbf[415] = "╎┌┯┵▽◀◳◎▿╘┷┮├╡┟◈┵╢△▭▴╊╢┯◮╁┏┣┘◕┩▓▆▒┻▒┇▖◷◷▓▭◙▌◼┝◗►◟┘◊═◩●╅▝╧┐╗▂╔┩┗┣◮┠▤◿■▯▪┨╄╕▦▛━◁▬▟◬┿▹═╬╃◶┉◜◇┩┘┿╼▟◜╴▅━◁◳┦▟╚▜◳╛┗╘┨╼▻◛┶▕▙◳▾╶╉╢╊╫╄▨╫▍╯◎╼◀◢┋▽▙╸╏◌┉▦┆╱▾┼╈┄┿╳◳◌◠▷┇┘┿◁╼◫▜╿╡╾▙◐◝▭◨┬╍╙◭┣╲┈▁┼▤┫▌▝▖□╧┽╭▖◗◘╅╤◾┟╖▕╼▓┄◰┟▪┊◚▩┰◓◡◞┱▹▚╩╉▲◻┍┮▫┩▣╻┑◽┽▤▞▝◳├┗◸◥┹▫▘┥┴╣┶○▔◎┉└┑◹┚┑┋◼╏╽┞╿▦╁■╯╾╖▀┈▸╵▪◡▸◤▧▏╵▶┫╦◴╻┘╪◓▭╏╰▥◞▹╸◺┝○▔▃┋╍◙╎╓┒╕┎◶┅┐╔▓╀╄▭▮◑□║◧═╉┽┉┩╽╻╬┒▛╳◼▹╙╶◔┯▯◩◲╘◠┣▒┲▞╫◅▝╊┴▎╸╁▔◌╻◝▘╪┆┉╳"
  _894a4bbf[416] = "╧╍▼┒┶╤┓╘◴┏╃╅◕◅┷◒┃▨┍╍┖╉☀┩╄┕┙▣◬┠○▞╘▛┤╏▥╰◣╀╝╆▨◗◌▫╷╖◹╋├┲┧║◑╯┣┇◶▘◍◯╲╸┣▘▛╖╯╗◅◴╉┞┼▭╒▧┧╬╆╺◓●╫╹▜╋▽┡▚┌◑┄│┘┝◲▢┣╖▚◁╤╴▉┫┎▄╽▯┯┘◹◗┤□┩┬╴◎▀╖◫┪┅▩╋◴◚╨◉◦┛┵╳╰╎◔▏╸┰◶▦◔╜▭▬◗╤◶╩◃┦└┓▉▤◿▉◸┚◛┼╣◠■╎╔□╩▫┝◣┿╻▤┎┠▔╺┅▮╲▁┧╜►▐▗▀▷◗◩┓◛┟◕▦◤┐┈╯┹┥┍╫╧╪┞┬╧┎▟▒◐┹▚▄┺╅▍◹┓│┒◊◛▄┣▻◿╜╹┦▮╧●╯╣┉◫◉╔╫╒◩╪△┒☀▬◝╧╨◘▅▴◅└╮▟◄╃┓┾┟╰▷┿╓◽◷□╌╎╘╏╤┷▅┶▁▯▍╘◹▪▆◍◕◁╦▞┓┍╴┮◔◬▢┠◶▅▵┙◗▛╰╱╰╻◞╔┗╈◟║◩┯┅▟▋╸▥╉▃▧▄┗◺▆◔┭◸◘◐▄┧◗┩◟┇┙╌╀═╄◱┮◽▲▹╮"
  _894a4bbf[417] = "◶┐◢▆╃╉╠◗└◻◍◊▨▄╃┯◲╮╂◡◭╥┠▪▟◄▖┠■◢▱╟▄┅┅▍◸┽▦▧◎┏╰◮▢┑┫◀▭┵◎╾▅┆◐┌▚◨▇▌┥◑▔╪╼▒╪▯◊◶◫┺╿╏▫▧▫╱▵▭┉╳╞╖╩◎╷╽◛┝◭▟┍╀└╋┕▄◀▭╻┕┩▤╩┨┳▥╀▻╜┏◪▙┒◊▫┙╬◬▹╔╒╛═▏▒┼█╇┑┫▪╎◤╄◶▪▪◞▀╮╣┍┉┶◱┩◯┡╲┾◴┅┹◮▭╻┃◭┦◔╇◠┤╍▓╣┰╱╌◌▱╃▥◡┗╳┆◇▾◴╮╮┭△╏┦▐┬╮╰╾◘╠╓►▥◈◡◽┓╳▂▭╸╅┃┋◔◡═┈◦╰┕◡◲◃░▴╊╌◒▣╡╄╤╄╧┅║┧◁▖▱┓◥▆▪└╅┹◠▄┃╋╾┴▷┷◃▱◸▯╔▮◾┎▄▼▄╷├╧╳╦◕▗▨▕▼┯◂╵┗◙┺┡━┊┬◼◳╼┮┷▤╌▪◹┖▫▔╘◙▝├├╭┛◬╘◒╘◨╨┓▩◐╓◫▯▍┐╕┙╭┺▸▭▉▁═┽▜┒◰◍╰╉╹◈┆╭┅╺▴▏◞▮┑┭┌╖◳▣◯╋◣▥╳╆◭"
  _894a4bbf[418] = "◝├▷◰◚┅◅┙┕╘┞▂▿◟┣◎◫╮◳▍┰◈▰┓◒╉▋▶┯┈◎◎╩◿◁▬▉╎┎◉┸◃◻▪┗└▀╛◉╝┍○◅◤◁┳▞┸╼▤┰╞┶╋◹▛╬╏┆╊╞▂╙┡┯█┾◥╙◂◹╚┗▱▴╙◈◓┝◔▔╢╪▦◩◵◖▾╊◔◄▘◐▯┸▄┟╧┡╋◞▿◘▤┞△┋╼╋◾▆●◇┇╊◭▉◈◉◑▤╒▰┢▼◁╰╻╀╅╏▛▜└┊◺▇▔▊▾▵╥┼▃╲▪╿◴┬░█◮▯◤▢┱┓┻╠▐╣╿▐◥╠┇╒▄╏┪▾═◬╯▕╬╂╵╷├┟╣╝◭◽╄╓╤╶▷╎┬╁◐┶◑▧▚▅▜▫◟━╒▩┙▉╀◉┈▥◱┌▱◧╆╙╿▢╶▴╔▵◮◜╸┖▄◲▹╍◒╆▵┚┅◄▗◔◝◄▻◎▙▚╀◊◇╟┅┾▕▅║╳╞╘▌◵╙╰╹△╠◾╏┢◶▔▛╬┘┺►▿┹╴◉╊▎╰◮┎┲╴◚╾╗▣◀◹╧┱◴◄▴◳◪┺╿◾▇◝◡━╎◺△◞╧╵╡◶◊┘▂┌◹◀▻◍╮╷▒┙│┖◙┻▓◼┏┉━▍▊◺╒▦◲╷▧╧▁"
  _894a4bbf[419] = "╆▱╼┉▰┕▮╈┛┻◦◖│◒◃╗┻◁┃◦▩┯◦▻◫◤◉▶▩◾▪╚╓╭╙┬▿◒◦▀◥▓┝┾├╏◚┆┗▼┹▚▮◄┭▪┭◝┨╭◍◖▝▐║◃┉◳╡┴╹╼◘◢▊╺◼┚◃╷┽╇╵╵╘▴◂▬△┫╺▐╭◟╺◂╓◤▊┡┊╏┫╮◚▶◥╱◠▞◜┬├┈◀◵╴◵◸◵┢◻╓┟◜╺╛▗╤╏▾◦◊┝▵┃┾┮╊◶┸┌╀▮◶┮◝█◱└◚╊╻╒┶▋└◸▀◍┆▔▱╛▦▣▬▆┚▮▼◣┳▹▌╺╃▷╈▹╣▬◕┰▇◕◑◲╁◙╃▒▭╕╩◟▍◁╰◄┅◛▾◆◾◖╝▌╉◽┗◷╹▥┧┇▚◴╬◷╽┉►▧▁◀┱◸╴╞◫╂◟◃┶╞◖┢┵◺┳►┑┛┕╾◍┽◣▐▼◚┖◍▛▘┊◖◚╢▕◼╍▃◣┙╌▎▮┸┢◉━╤▕╿╻▹◼▵◡┿┞┸┤┊┯╧┝▗┥◎╔╻◩◕▪▣◡◿◅╣◌┡┻◎▃▐◖╦┱◂▦▕▒╱┥┖╳╫┑╭┧╕▎◮▓▜◻◻╸█╁▣◔◊▥□○╇▭┡▱╚┊┿╗━╕┽┅▣┱◧"
  _894a4bbf[420] = "╉△◃┷◌◟╜│┕◁◨◻╯╔┋◿║╂◖╫┸◑◫┫◭▣△┖◫┣┳◅▤╂◖┥▩◹╧┪╥◈┊◷┅╛┎▭▰╌◶▲◽┩◜┆◧◷▨┶▀▸◾╡╃▢║█▃▍╚▚┳▩◮◻▮◮╏▋┸┠╇┒▞◙▏◻┨▙┐◂◞◠╵▶┛╊◇╍◠╚▦┞◝◸◞▩◥◒◿┽┶┾◝┥┚◁▞╜◖┦▏━╟┠╷◣╼◙┈╅╼▵╅╋◳┫┥┖╵┇◊▎└╻◓▙╷╛╲◵▪▶▸◉╇┍◌╵▘┲◭▲▏╛▉◎▩╾┵┘◓╖◔├━╅│┛◸┬╟┲◀╹╕▩◒╸◾▁┴┄┈┸◃▬╚╏╘╄▼◹┮╒┈┅╍┭◶░◔◷◃◲►┲╼╛◭▫┖╖┵╂▓━╡┓┿◚◷▼╎▣┑▻▝╮┪◽▌▐▶◶▇▎◿╯╞◔┅▸◬╤┵┋┝┐▟╶▷┆╍◨▸◧┖╶◕◞◹◅╰▶▱◗┍┴╵┡╃◵■═▬╺┛┞╎╤┧╄╶◲╙╇▱╅╀┬╳▟┶▇◃◼┺╖┆┯┏╭◦┃▂╎◷◿▢◗▦☀▋▙◿┢╞█╭╋┼◭╜╮▖○┻┵╽╿▻┳┩▅◤┰┃╅╆▕◻┺"
  _894a4bbf[421] = "◣◅┆┼▿┯╆◽╳▲┨┾┋◥◧▊┨┸▎▱◸○◴┐┴┦╬┄◽▽┈◧▤◵┣╿╧╀┪╼▤┕◣◑┺◴┽╩┦◪╚┶▵│┱▪┑┈━▖╵╟═┎◰┈▛◚═▤◰▀▔▪▉▛╄━◳╧━┽┾▩▰┋◫┮┊╽◟▱╃▞▻◼┱╧█▉╯◅▊├┚╞│└◊■┳┩┬▘│▢◹┐╭▬┆╖▣╆▀╦◲┯◟╳◖╌◦┖┗◚◡┗╧╰▩┌┗◈┚┘┳▻╫▻▘▨╅│┻▋▗▱◴◱◔◠┘┖◩◇┵◸☀▞╉┯╟▎▰╱╝◆╭╓╋◊┍◇╢▚┒■├◟┹┏◚┥▧┰╲╩╤╂╔╋▖◗╀▩╨▃▅╲◳▭╍┞◳◅╭▴╬╻╠╢╬▂┩┡◿▐◮┗┭╦╔▊┪┹▉◛◂╵┫◜◜█◿◧▣▷═◍╭╉┌╉╒╬┘▞▍┼╠◈█┫╀◹╳◸◘┯┬╄┆▫▞┛┎┼╋◴┴╂▢┷▀┻╈◯▫╠◸▄┫▘◩◓╋◹╊┻┎╢◓┶►█▚▱╚◱│▔╄╍◥▿◆┨╸◯╣┕╚┸╬╳╨◿▃▍┾╺╹╊▂┋╭◭◊╓◫╵┅┉◧┬┻╡┟┭▖┄▅◔"
  _894a4bbf[422] = "┸▰┆▍┎◃╺◙┤▉◴┤◗┌☀◥╢▘▰╭◵▿▄┓█◐▇┙▀◝╷◒◧╸▮╁◟▗╽▙◎◴◀▉◃▶▛╳╞◗╩╫▢┨┼╒▂▆┟┨▲▯▽┯▉▮╻┳◹◅╕◎◕▿◲◴░▮┖┫▟◪╃▅▔╹┻╘◥┟▛┠◺┷◭┎╝▽◱▪◖┣┌▱◆╇◮▁┻▃◴▕◢◆═◶╲◰╋◍◾◉▒╅╮◯◎▽╎╺╒┅╼▌▗╆◶▤┻┨└╩╎▜╨╓┒┄╋◂╝┼◵┲╝▎▱╛◍▦▪╶╢◒█◼▐┯◨▊▻┈◞▊▆┌┦▢┓▣▊┎◬◑▁▗┑╿◿╡╮┗┞◾┫╛╕◫├┑┟◦╀◣◟┍┚┹╋◠▤╈◽▯◧▭▴▵▀╹╚╵▝╱▎║╖╋◽╱╜┩◟┋┹┲┳╡╒▟╖◱┱━╇▩━╧▖▫◽▤▟▖╙┹┹◾◳◈▹◈┦▊╡╬◰╾▼╸━◡╃╿◞◠▝┳▼┎╳◽◐╬◼▵◙▧▒┭╢►╅╊╭◹┎╂┟◊▐▪╙◹◙▧┉┗╈╟◢◤┵┷◓╚◂▵╂┗◵◭▒┿╯▛◀◸┍╄▰▾◊┹◍◠▌◉◓╍◭◇▕╺┰▓▵◾└╨◒◜▘◅"
  _894a4bbf[423] = "◵┻◈▱◘╏┼┐▪╆◛○◾◐╢┓▥╬▞┫▹╔◇▲╫◈◜◔◁┒◻◴╎┕◈▕▫◼╟▞┭╧╡◲◺╈◣╰╓◪╾┋╠┳╉╜▶┚╍┩╯◂│┺┪╸◬┙◛◟◬╷△┟◕▻╢◣▴┹◗╢◾▃▥╨○☀◘▥╝◩◹╇└◕▤╄▊▩╞◷╬┡╘╖┱◉┪▕▇┢═▃◩▽◕◒┎◄◤╲▉┲◦▥◯┷┏╬┸╖━▜▫├╘◂┘▬●╹╿╳▸═┏┒▜┞▍◠╘▝◈┞▕╯◶┝╔▌▍◪┹▰◊╭┢╌┐┗◃┤▓▢╖▩┭┉◖┾◤┪┖◵┧◅▷▷▆╂◍┥▇╨╏┳╔█═▝◺▫╮┋▉◨┈▼▔▘▊▃┽╠▁▖▂┹▁◆▚┴╘┪╴╒╬▊╱╀╝┶╩◿◩╿▮┄┨◀╣▬╖╊▄┦◘┘○╮▿╓┸▢╋┣▻╎┪◴▽◫◕◨◔┒◲●◟◜◥╵═┷╯◟╏▲►┗▬┕▇╰╸▕╊┵◆◽◶◜┕▷╴◞▍◿┨╉═╝▙╎╜┍╻╈◿╬╺◻╓╲◹┺╖◧◍┒◟▬▬╛◕◠◨▃├◅╦├▞╘┿◑╨▼╌▖╷╮◔┳┋◱╧▫▬▩┤▙"
  _894a4bbf[424] = "◡▢▽┬▧◅╕┍┆┖▫▎┣▁┮┳◁╡╘▫▗◎▌▱☀◒▤┈╮┋▰◬◿╡▭▢▁◚╞╫╮┧┿▬┕▋▧╻◔◹◅┱◽┕▫┢◵○◍▃◨▁◖╳◶▦◒╼△╾┊▖┋◞╃◐╈◬┖╯╗◤╯▏┾┶┾┨╁┰▌▫◻━┩┐╺▭△┨▷▘◧◀▇▓╷▿◅┚◽▆╋╭╼╫◇┌┿▥┙┰▶▜╡╟▴┬━╡╃◌┩╩┬◬┇○┝◓◼╇▜┌┥◻▜▙◆■╿▇┣▣▗▫▤╡◆◸◶▣◤╘╟┉◘▹◸╧┥◑╢┼╩▗▔┖╔┭▰▵┭▥▨□╯┿┠▅◟└▜□┖▭◌▸▀┽▞┫▄◫╁◿◖▘╠◖┞┆┺┌▒▪╌◝◡┝┈┪╦◒╈◂┑▫┄╄┍┫╽▘╽┓▇┡┫▓┺◄◎◓╵◖┻◘◹╒▉┷◎◨◥┟┈┰╫▥▎◙┚△╅▞╳▿┟╢╠▉┵◾╋╩┄┮┏▅┗◻▪╆┒┎◭◧╸┣◽◗◖▾▞╒┽▾═╵╳╂╔╻▷▎░▞▫◵┯▸┪┞╢▔◗▥└▫┱╮┄╿┫▥◐█╩▎◧╗┴┳▫┤╱═▇╭▢◴◻▯◂┳◮╃▙◑◥┿╀▿"
  _894a4bbf[425] = "◬◼□╚╉┥◖╤◃◈▲▒▣╄┽╚▉┘◳╊▍╨━▕▓╎▽╤┝◄▩▅☀┹┈◇╗╙◬▧┢┻▨◖╇╓▩◧▄▦◴┩◔◣◤◊┸▼▥▭┋▂┛╳◿┤┖╴▀╳▏▇◼┢▉○┓╘╦◃┣◚◐┍◖◌▖╜┭▛◧├◷◔◢╝╤═╅╻╘▻▯◺╒┇▜╧▹▂◤◝●◛◁◫╍□┻◘▪╭◖╻▣┧○╳▭╸□▻▋◐╾◛◍╮┩┝┊╇□▦▾◄╕▝▯◷◇▽╃▃╤┉◮◷╩█▁╢◉◜┉╔◶◀╒◔◭┞═◕┲╖●┵╝◘▯┢◍┰◸▵◲◤■◰╻┭╋◌┟╉■╠╕◑╤╍▷▦╾╳┅◈┷┸╓◙┦┉┎▢▙┻◜▾╈┷╦▰▇◊▞┋═┿▩┊◚┰◒╰▸◺▫▮▯◣╻╞┠◙╌▼◵▄◍▆╉◘╶╦┼═╭◍╜▹╙╄┌═╊◃╁┭╵╽◹▇┳◊▻▚◈┵◜╳╋▰◅┓┣┆┍▃▬┒╥◕┢┓▼╄╧△╎╀┞◣◶┚▹◨╠┑┪╕╲═╬╂◌▭▛┣╒┹┄┮◡□▮┬╩▾◷┣◾◅┃◦◑╲╡▆║┪◘└┬┶▵╤╆╷◫▯╰▰"
  _894a4bbf[426] = "◖▿▷╢◖◫╔▭▪┸┡◻▽◀╶┊╤▨▟╟┰▩◾┷□╓┇╒▿◨▛◬┨◄╄◤┚╴◜◌┪◝▵╞╾▛◠◩◃╦◚▂╓┓┥▔├◴╌▢▸╼┯╨╜▅▒╬◟▀┣┣╀┦▯┠▰╀╡═▭╳◇◕▬◎┸◽╯┿▒╪╒▂◲╻╶○╽┇╪█┗▱▉╞┦▵└┆◅╾◌┃╆▪┭◰┹┄◰┓▚◳╊▕╰◠┮┎┣◱◟╥╵┆╽▟◯◉╪▆┳▍╅▐┑▗◣└╱◷╶◑◯╀╬╰┶▻╢▣╛◣┈╙▨┵┐▚◜◣●┤◎◶░╛◹┗╓╯◁▪┐╛┈▙╩╝▿╋█┣┖╇◉┓╮╣●◷◬▌┐╬┙◌╮▿◃╼▒╥◢▫◴◚┄┼▲╦╊◡╠╚▣╴◡┄╳◿◴▼◾┫╫│╵╧╠┳╳▀▤▖▦╫╌◂▟▏┅▬▎▜◴╓█◄╻╠╬╵◯╵◮◍╷▉▚┒┏◥◜▍◱╍▘◡┯┋╩┲━┌◅◕┞▲╴╊▆▓☀╘╽▗◯◈▲▖┣▔▰◦▚◹╴┋▱▼┹┵◂╨╁◗╂┾┗┳┨◵┮╀▸╒◢▚═╼▯┷▓▍◬◳╿◺◘▼╮╟▉◑┓▭┐┫◹▼┎╌"
  _894a4bbf[427] = "╟▙▷╬▲╄╶╭┲◶◠┬┅█▆╄┇◨╂╈▹▎◮╸▲┾▗◿◰▘╓┛►┝◤╙◄▴►╇◪☀╘▍┲▛┑▢▐◗╔┐│◤╦▟▭╻┬╲◦◇┚▗◼┊┟╵│◰╅▴╜►●┘◻╬╾▝▖▪▯╟┋▢▻◫◓┝◎┕├◰▔┟╷▏▽┤┍╽┃┆┰┦╫□┽▉┽╁╀▤╓┙╫╖◸╨●▻▪╚┖╌◂╸┽▍╽┳┳▵╯▒┥◸◷■┤┃◖╾╔┙┬◛┮┃┞┘╿◇┩◅┲╀◬◈◤◦▊▤┙▒▪◇╞█╼◎╎╘┯┼│◤△◢┃▒▁╚╏▴╒◠◹▩╣◟▉┥╽╺◃▭╣◣◙┲╘▆▄▸◫◳┍◲▢☀╫△◎◼●┐▞╳▤◺║◖▀◚▼◝╝◪╤├◈┍┧╇◫◺╦┶▋▂├╉◊◎╰◌▣╤╎┼▇◉▃┠◭═▙◱◐◧┃╫◭◌▶╯◾┺┺▐▣╣║◊◁◥╘┎╫╁◝╻│◐╧▵◯┛▁▵▧◦◓┭▩▊┣┇╘◗◢◪╷◠◰╊▦╭┱▀☀━╔◕┪◯┸━△◓▃☀▛◟┍┢┖▅╖▬╫┊▨○◔┿┭┫◉◫▹┯┭◵◯▾◊╁╉◩▷╹"
  _894a4bbf[428] = "▦╟▷◤╛◇┠╘┟◼▷▾●┧▊□┈╰◾◅┩╶╷╺▋┴╏╩▨┌◷┍▟□┌╸╯▸┒╅━◖┩┴╧╺▏▫▣◌▯╅┏◃▖◾╡▟▅┾╯┱▂╷╸▮╀◇◮▯╪◾┠╕╅◺┧◬▭◷╔╣◅▸◘▥╬╦┰◘└╒►┾▁╹┑◀▪┚┵│╎◷▣▗▕◺◚╥┤┖┹╝╫▴╿◮╚┚◕◤▯╻◀▤▍╅◸◴▸┥╢┹▯◳┵▴┧╝┏╲┲┟◬┎╤╎╆┘△╡╗╼◄╆◺▚▍◃┪◓┎┷▇◸┏◈├╽◁◓▾◆◪▮╠┋▛◘●┚▕◊┝╟◥▊═┆┐▦▘┇▃◄┰╮▘╞▎┅╶╒▫◹╈◖┮▄◴◝╏┌◦◙▱┆┤┉▷◀▤◛▸│◱╺╕║╋╷╯◎┾◔▂╓┚▀▓▜◪╕▪╝▚┧╎╿╘◱╴◃╌┐◡▕┙▋┩╃◾▋▝╣◈◡┯◡╔◕◵◝◓◍◕╙◼┎┘╓╔◗╚╜◩┗┥◚┎◤┊╲┊┧╡◂◢╩▬┙╷┠◮◾╠▞┖▭╅█◾●▛╩┥│▦◫┡┴◲┰◤╠▶▮┯┫◽╇╀╃┐╷┙┎▥▄┠▵◣◮╀◇╾▯╸◲▭░◂◚"
  _894a4bbf[429] = "○◭▦○◎╸▲━┸▰┞┴╹│▘│◫◮┖╓◾◐┝▻┱╁▙╇▫╧╋┧╅┯═▕▃╇╮◓▎┓╭▊◲┮╹╹◯┪┖◛▔║▿◁▞▬◜▝┗▽◂◲◴▃◧╓┡╫◟╫◭╉▻▔╦▏┤◴◩▷○█◂◐┚╁▖╂▮┧►┋▐╲╾◓╅◻◹█◘▶┗▴◹◩╕▥▧┸╕▘◚╀▢◪┍▪║▚◨┇┎◆╓╲▙◯▾▚◔╙◧╕┱╤╠▨▏◁◅╁▗┡┑▃╦◎▼┶╵◦╶◰┨◒╧┘▗◮╮◮▒▮╟┢┇▒╵◥╴▉◒┛┥▉◻◘◜▊▻┋┠┷▊◝╅▿◦▖╴◁┢▷╮╪┝╮◌▟◐┦▧┻│▝╦▁▹╬┲◓┵▜◴◝┻┋╉◕┓◌◓┩▂╉▶┊┴▨╡╊▿◘┭▃▦╉◛▊◸▬▫◈╃╡◕▢╃◨▸╼┘╤┌◟●╗╩◘▵┯▟╚▛╍╯╆◟╘╾┪┱▖╫▅╌┸╘▾◐◍┯◊┨▩┶┟┥▶╡▖╦┣▄╂┑◺┬╀▶╿▅▖◩╲◵▶╉╾◥┛║▇┆▉╞┗◤◮◟┳┅◢┺┴▙▻▗▜╻╩┕╨◾╦┨◗█◦┄▛╧▣▗◘┫■▐◇◕╛"
  _894a4bbf[430] = "▤◠┷┬╜╁◯╠╒┑╊▒┨╂┃┉╃▒◡▞┙▞╮╪╎▰┠▽┚┚╰╯┛╃◎◟○◅◘◍┌▉░╊█▍╌◔◩┕█╻╓┰┭▿┊△╓◢╣☀┒►▊◉┅╟┮▼╄━╷◅▅╥┕╟◝┓■╆▎◥◻╅╩▃┳┬▯▟┡☀╔╥╹┩▹│◌┸◜╘╭╴╾┣┛▏╊┨◪▭╶╛▖╢▩┭◚╻┟▟▫╁◕▓╙◞◆╁╀▚┚▇▊┎┿◂▞╩◿╚╯▒┖╨▘┤╏▂▄╟▍◾┰◃╜╗┍◹▧┴┠╹▞◛╗┉◗╒╎◸┙┒◝☀◞▆◢◎╂◚◲▧☀┆┚█▒◑┡▟╪◤┵┑╵┌╄▾☀▮▰┹╟╂╺◩◳┢┲◈▬╥╦╃╉◫╳▢◇◆◟▧╞◭┲▷◡▾◽◓▚╙▚▗▻▩╚◾◭╍◧╍▣◜▄╅┞▬┸◔▤▲▩▇▄╤△▔◓▷╢◝▅▅╿●╥◄◀┳◭╢╢┭▘┡╷◭▄┅╘┠┷┰╩█╨╏◕◽┕┏╰◤╰◰┰┋▒╚╆╊┺◸╊◿┃◤╨◯┷┅◶▇◰◝╥◈┝┿╛◙◑┤☀┼◽▹▂┠▷┭▎╶┲╟┣▣│▏┱┅╤╍▉┒┘◛╦◀"
  _894a4bbf[431] = "☀▙╙◥┝┉╤○◃┮◙◩◧┱◶□▝◝◜◫┷╣▗◟◜┘◒◶▗◼┅╓┏┓◨◄╚▖▞┿┖◚╯┆◘╡╿┿○▷◲◼┖┛◍▭◾█╹▗◌╹◇◅◙◲◂▉◊◯╢┷►◷◲▪┆◘╝▹╢▋▷◧◙◵▰┭╛┘░┫┧◌╥┪▪┃▰◸▤╣◹╣╲◒╧╆┮▶┤◕┇◱╥▎╫◠┵◿▉◅◔┇◂╷◄◂╤┘│◳┻◠█┻◇╞◠┤◞╽◉▬╺╂┾┑◟┦▽╜▧┥◕▕┄◣┨┾▖▁◡▜┸◼▌◔◈▒╉┺▵▛┰┝▖▽┆┚◜◖┢┗╤◆◣▓◳◯◃▛▒○▛☀◾╩▨◃◫┹╔►┋╈◜╧╗▄╚█┯▆▃█▖╰┹═▅╛◒◜╶╱┌╞╢┵◦╒◇◭╶╤◭┗┰╓◝▓◜◵╪▹▸┳━◂◮◚◓█▇═┷◰◴▬╔▇◣┨▪╬┏◄│╏┢▹◎◽◸▛◲◓┬◡◛◑┳╖▻╻╽┿╹╾┪╔◝◴▁◬╤▯◃━◦┳╚┈┰╼◀▼▇╠┺╤╽┒▴◽◌▲◾▮◔▔◇▔┒◇┼◡┞▶┷◇◳▨▫▃▔┬╰◍▅▸┍┌▼╃╨▵┃┙▧◶╠◯"
  _894a4bbf[432] = "◿╆▽▱╩◓┨┖▏▎┢┾┺◈│╯╣╔◀┡▫◗╆◻╊╙┴◰╌◫└┴◀◊┑┱◞╙▨◳╍▱◧▷╓┛┝┬◊┑┲┣┗◘▌┻┕▖◄┍◹╞◓▪◼◓┼╼┉╲╬▷◫┉╏╬◨┹┶╅┕▒┗┉◰╈┙┉┺▐╈◾╲╾╝◅◤▗╃┐◢╍▷╽╷▨◃◩╢◙┗◬▸▮╢◱◂►▐▩└┱┢╲▛╾◁▊╩◀┒◿┥◚╊┒◖╙◐▲▛┬┌◦│▏┛◧┦┒┮┣╯┿┸┊┏┴╤┬▬╝┺║◀◈◈╺┢◧▀╖◧╿▞╾┪╯◍△╜╨└▍┝◃▒▇◃▚◖╟┈◱►◅◾╆▞╼▻▨◙┘▭☀╌┱◎◅┋┱╪░┙╨┲▀▵▸┳◴◆╢┑┴╜▅┭▷╍▅▆◑▭○╱╿▦◝╖╵▢╃◷●┑╕◪╶◫◰◲┋╬▁◆▇┳┙╉└▤┿◥◹╄┋╅░◌╏┨▲┼◇╖◓◃┠▞┗▗╷▓┭┭╂◅┳▇◓▙▨┦┟┼┷╾☀◜◞▢▎┚╜┦┲┐╔▧▞◑◜▒╔┽◎▊▾▿┸▌╹▝▱╻◿◔▨▟┬╟▤▿▃▂╙◜╆╴▅╓◉╯▆┵◉◢┛┲┌▵╄"
  _894a4bbf[433] = "◄╭┇╍╋◧┺◎╤◻╮▊┼┹▷╲╬◞┯▯◰╏╼◻╴▚▃╢╂┐╥╺◍╍◨╋▥☀╍╼▋◴◂▻▽▎▷╷▛┏▢▰╵╲╭◼◓▚┓▮◸╫╾▆▌╍◄▀◔┤◥◺╝┗◧◻╠┇┄▴╽▭╳┆▴◛▎┸╵╏◛┝┐┽╕◰╜▫◠╰●╆═◃▵▷┻▄◸◊◕◬▸◨╪◬◌▢╴▇◹┐┾╧○╢◯┰◨┈┼║╴═◇┛▚╶┢◬╸┦◈┺╹▦◦┞◘▧▏☀╟◢◚┕△◝┦▇┕◞╏◍┯◈┪╝▮╳◯┬╌◑◱█╣╖◌◃┑━▟┏▪╶┮┋◽○╿◹▓┥▞╿┑╀╴◎╯▾═◹▯◚▗◶┟┣▖◩╼▚╿◀▩║▄┋╍╉◶┐▚┘╚◴╺┤◗☀▗╼╈▨╣╒◉▔╆║◀▢┱┌┨╱▒┣┋╟▱█╇▪┪┿┦┓┕┺├┛▲╳╧○│┋◵●◘▣╀┊▞┢◈┤╡╇┻◛▯▉◈◟◙╘╉▛╺▧╎▱┤╒┆▒◌╧┚◪◂▧╺△○╱└╦▆┪◈┕◓►╍╣┘╢┕▽┡╘◃┛╬◉╒◔◟◲▕╊╴◽┶╵▂◷┃◡◯╩◈◛▣╕┿◖╙┓"
  _894a4bbf[434] = "┆▭▖██┃◹╈┛▘╥┰┈╹◨╀┅╚◗┥◣▷╻┕◻▣╷▔▯◶╎╳◭╿◼│┊┸▆◩╤○◢▂╔◐◻╞▯▐▰◷╷╄░┤╝□◀║◹┃■┙╧┲╖╌╻◍╓▓╜╺▬┫◯▪◌╀╊┸┇╱█╔╾┳◂┫▒▣▲╀┨┉═╤┦╉◔╣▅╪╺╢┝◻╀◣╀◳╚┠┾┑╿┙╹▂┞╕┓◩▐╛▜┬┰┼╲▒◬┟◐╘├┚╩╂╉▮┗╋◳▚╓▒◰▊▶◤┌╔▷╢►┼◁┊┉━╍◹▦╣╪▌▤╱◠◕╡┊▇╸╰▄┚┅◜◎◮╦╤▴└╺╌╋╕╢╽▃┋◺╩▆◄◦┅╽◍△╇┊╎═◘┟┒┎▦▓╇┚◨▖◙◐┻◀╍◝◽┭┩▽█║┖┷╱▙┙┗◇◔╮╢┧╴▒┠▖◆┮▌╠┣◼●▷┉◐◹╇▁╍●▦◪╎┹◘□╗▭┱╇┙◳╕◤◟╣◼◃╲╏▬╘◫◙○▸┚╸╟◒◓┛▮▌┵◶┦╩╒┐◗◚▩▽╃▼┏┹╃╛╦╋┦┯┘╳╂▕┪▜┟┧╁╠╫╉┑╎◟┘┰■▞○▔▨●┇▅◮▒┑┕▃◼▉▜░▐◿▪┩◇▢"
  _894a4bbf[435] = "◓◃▛◃◚┞╁◽◫◛╗╰┅╲◃┿╬┚█△▾▾┿◣╓◃┙╞▆╮┡◩▍┈▜╎╺◝┑◖▲▤◢┳▗╣▝┉╯╮◃╉╘▃┫▜▲┢└╩▙┿┿▲◠◊◶╙▯◣◟┕▎☀┍◲╝▷╞▸╣▎┮┨├◶▬▐◟◊◍╜┨┬▂╩◻┕▿◮◓╠◭┸◖┟┵◉▔╗▮┷◽┦▙═▱▔═┠╥◟◙▥◫┯◽◿◃□┱┒╈◯╮◻▿┗┰╏▢┮┫◴▲▌▜◗┃◯▄┟╮▰╿┠▖╃┺┇╠┉░◵╜▟◪╌╕╀╾▲╉┃▩◿◸◛◀┝╕╒┩◉◾◚╦◁┤└▟┷▼▪◨◈◈╩╊┻╂▨◌◨▲◠┞┯┈┣╥◗┢◙╡╞┄┐▍╿╛╣◮◭┽╼◮╎╀▮┱┍◀┉╮◔╰┍╏╸◧▪┾╛╘┃▀┼┾┅▖◸▻▏◗┚╩┶▮├╦◀▴▒┩▕◼▏╻▱╰◕▽┯▰┘◩╿▐╜▏║▍┘┨╫◹╺◚◘╯◼┇▏▆◍▗▤◨▢◍◘╞◸┱┱▟╩├╜╭▤╥┇┎◛▥□◇▒┵╃☀╏┅╎◽◓╝▟┞┱╟┓┐▎┲┰┟▆┠▥◷╾◽╨▒╺╽▞▟▄╡╊"
  _894a4bbf[436] = "┤◮╾◭▁▁▩●╗◇┻▹╿╉╗┋┴┷█╲╭┒┅▂◝┲┘┋▮┆╋┍┰▊╁┖◴◫╂┇┍╫╍▉▤◝▇┮┰◃╣◄╕▽◦╬╳▼◣▬▅┮▐◶▢┭┕┓◧┟▜■▙┝▙╺◂┟▰┋┼╴▒┊┮║▙▢╿╂◄▢┊◮┠◱◧╌▰▭◶╈◮╏◘●╫□█┠╓╮┦▒▲╠┑◶◿┿◼◪◘▆◼▙╙◛▖▮╄╢╇◖▇┦◀┗┍▁┅┐◉┍╗▹◽◣▭╱◙◨╗▤╘┘╌◩▜╽▦▐╖◿▜╶╧╱▹►╵┱◀━┽▾╕┻◊╯╳◪╵║┵╭▀┬┊╘▩╥◊┖╓┲┺┥╴╯╚▏╝┧┈▙╪◮┦┶▨█◆┋▊╤▐▹▌┖◪▮┹┏◫╂▨◥╻╴╭▐╆◍╗◃◢▒╎▾◝◘▆┃▀▷╈┺▼╖╍◠▢━┣◀┥▔╨┝◜▫┤▝◩╩┘◭╪▦┮┱╻◧◌╁▧◌◑◁▮▷┒◚◣▻▍▆╙┞◹╊╰◽▒◻╳┑╦▶◡┴░▧◍┗◍╋┢◠┳●╡╝┤▅◅◸╝┑┼╜◆▞▀▢▪┿◠╌◯╹▪╡┹╶┿▔▽╞▓△┛◢═┮╄┬╜┥░┤▴▰"
  _894a4bbf[437] = "┈╌╠┷◀◵╶╿▆┕┝┒▙╡┩▿◒┚┲╱△▏◒┴○┦▪┙┘▞╖╼┃╼╌▜○╄═◎▱◪┲╥╢▌┉▧◃◟□◢▋▅◟┻◢═▝◆╞◦╁╡▵◲▰▃▴┕╿╉┏◁▪▲╀◶▗◐◼┱╩╦▻┼┬▦┵◾▮╾╰┦◑╱▮┚▕┋◭┶╗╚┌▌█▗╫┚┮◡┯▷▞╼╬▍┐◒◊┛┞┐◶▣▿◆▸◹●◒▚◙┢◂┲╥╙◩╙□┷◄╴◔▦┻◴◘┵▝▨┒┍◿◽└┦┴□╷╺◀┮◺◦▘╤┾▥╥◢╭┾╠▃┆◑▓◑╏▓◵┱◇╤━◵╨◙◔☀◠◚▃╾┉◫╓▔▣◎╿╯╛╈◾┈╒◂┩◥┯╃▚◬═╊●▎│┬╮◉╿▇╈╪╘│╙┰◃┇▲┉╿┺╜┮◣◇◄▇╢◪╗▕◐◕┆□○●┈╟▷╁┮▭╌▊◗◭◾◁◄◫╉◖╏╧┮▞◧◿╟◐▋◒▓▏◈▖╍◔┼◃▔┝▨┵╓╜■▜◠┊◀╬▔▴◭▢▎■▞◒◇╯┚┷╟╁╫┵▗▶◩╰╂┃╞┐◍╱═├┨◓┆┡╭╄┞◞╂◠▖▩△▥▿╝┍◕░▁▖┘┲┟◧"
  _894a4bbf[438] = "╣▊┙◫▫◾■▾▐╥╇╳╦┓▮█◛┅◡▙┳┱┕▎╅┞╥━╌◁┧╌◁▲▎┟☀◕╽◭◬┯◌▴◌◗▏╲◛╛┠┑▬╻┃┐╃╇┳▩◁▰◕╹┭┞▲┚╓▶◉▙┼▄┤━◩▎▷┤┄◿┈┚◘╞┣▀┦╻┒▪▒┺┭╪╹┽◮┥■▓▫◶▷╳┊▰┼╪┼◙▾▣╘◦▒╏◚╚┠▣▛╥▼┇╱┧▰▦◯┮╦▞╼┍╀◯╍╩┭╳╻═▮◡┆╉▙◮┵╂╳▾╮▷╴▚┝╶╾┐◧┭◎╯◄╶▎╻◤◇◆▄┖╹╚┙╚◛╁╳□◡╹┑░█◲╥╍├╀▊┄╋◅╱◨┯▓╪╼☀┥╋║┱◨▌┈◣╵╱╛▯╵┃┩◞┥│╵┗□╶▖┰▮╪┼◊▉▓└◄▙╂□┨◘◤▖╿┒┍┙◻◝▯┎╳●╭◓▎╈▭◨☀▏╌▢▀┕◹╘┑╚◀▐◞╨▿┉░◙┋◿▾◲◅╗◪╩┓▽┢◳▅┇▕┎╥┥╭╡■▇◮▗▱▊╋◣▎◙▩◼▜▔┺◐╺┓╛╔┾▓◝▝┺╭◡╯▩▟┚╮◟◢╪◹╮╁┇┽◔╪╩◡┃╍┫◐╖◳◻╊◥┙╇◑□"
  _894a4bbf[439] = "╱◛◂◜┲╾┉╗┲╜▌▇┟▘╈◯◚┎◂▅▒▄◬╤┶┸◴▎▰╝╨◔◘╹╇◪╒╛╠◡╚◲◌◫╷╁◇▫◣╜▇╌▥◉┽╦◢╸╯▸┥┽◽╏┅▩◢┱☀╟▵○┗╼┐█▋◥╡◧▜▦◧▱┉◸┪╓╪▎╣╺▫▒▮◦▍┍◡▪┲┧╟╇╗▟┶┗╍╂▷╰◌◉►╾◯◐▻┢◽╣◳┏╔◡╍╲╤▥╹▆▮◸╔║╈▬╴┧◬╈┚╔▴◆◽┟▔▍┙┝▁◖▊┄┲╺▟┪▔◎▍◖◓◛╊▌┏▾▤▖◼◅▥▲┠▧┠▔╽▉╳◙╽╔◼┣┪▊╯◛┻╳◗╟▦▷┚◧┽╡▐◻╞◶◦▝▀╀◑◆◒◈▗╝┽◮╘◥┆▅◘┞◰╱╤╉◄┚╔╎┊╲◴╺▕╨◈▍◕╔┕▫┸▦╂┣┖┬┑┅▴▋╵◊┪◡▯┤◄◲╎╗┟◳◟╆▫┵╵╌■╝┿▮┧┟╌◿╨╱┒◲╲┈┯▏┮◂◬▢┢┋◕┸◪◟╛▊╒┽▨┪┢╚▶┚╆▏▇◼▶◀┑┣┭▻◔▰╥╽┩▹▾◠╄▣╬╔╣◊╓▧▅╪┸▥╷╩┴◭┝┚╟╵◂╭┥╔▀◨◇┗"
  _894a4bbf[440] = "◼◽┺◴■╬◶╙◜┬▶╯◞◴┠┉▵▊▚╮◖▪▚╫▪╒┃◸╭▒▧╏┅▁┇▴┣▕╼╎┸◾╬▧□◔▼╙▪╃▁╽▜▫▝▛▋┝╉▙◩●▩╡╇▜┠┐┇┼▁╌┬○┋▧◰◵┍◗╖┧═◒╣╼┹◊▥╨┲▒◲┦╠╥◷◙▟╷▚╕╳◊▷╈╾◳┥◦╢┡╺╙◘┿┑┯■◛╉▂┊┧╦┡╍○◎◊╨▥┓◆┮┕┢◜╡▨┧◔◑◽╺╉╡▰╾┿◼┡◵╝╗┅┦▬◛┪╖╈▌▋▒└▘╸╉╱┶▫▴◐╜◦◩┬◗░╨▏▝┏╴▜►◬■╪═╶◛◰▉▾▏▗┕┯◉╯▃╚╧◇╲◑╎╁╈▓◔◲▆╍╖┆└▏┅╰▰◉▩▞▩◕○╽◼░╰▁◡╏▋╳▐╮▹▘┼┎◦◽▬◦╵◴△▱┦╾╌▧▹╗▎◑▄╝┒╏▟■┶│┊┾►▸◾╁△╭┟┸▢►╏╝┨△▘▽▸┳╲╂╪◢└▫╦▱╇┺╉◜╪▙╺╂◂▣◑┇│▋╽╎┇╠▕╜╴◖╋╇┠◴┉┻┙╰▼┈┊◉◟┉▜◄◭◑◜▛┗►╵◄┑◤═▍▽▣▙◚╕▁┹▵"
  _894a4bbf[441] = "╰┇◸┟╓╟╄╛◀▤◿◂□┧☀╄┩◟▒╳│◽╂◭◵▓▖╧┱╖╥▬◎◢◭▥╉◦│┈╞◶┨╠▩┃╸┠┥╹╆◹┗▼╧╿╢╃▘╘◛►◐▟◳╌┭╹├◇┍╬╵╹◐◓│╄◗╇━◰▫╭╁╙╽◁◪○▜◤┞◝┰┿▻╡▁╟┊▔┸▼╩◍╱▋╫▧◘┦┘╋▝◽╋╆╠┸┝△╮┘▰┧╛◥┪▯┺┸◇▕┆□▶┑▰▬◌╥╃┾◐▛╚▧◾┮◅┑■►╛◲▶┱◍╳╫◿┲▕╜┋░◑╕◮◶╸▙◊┹▮┲◵╴╰◡╙◸├┽┰╠▨◯◚◲◕◓▻▾╤╪▤╏┸◱┏╅◐◺◣└◘◉╤▸◦╪╘▲▶◓╸╭▹╯╎◟╠▪◜┝└▩▎┇◣▝┯┱└◼▻┒◩╣◾▐┯◨▫┤╖◹┽◞◠┑╜╡◂╞◤╛▥╌◢◟▣○┩┰╖▊▢◄┋┓▅▲◛╊╽▭◘▩▛╓▝▃┞◎╤╇▸│▂╾◪╞┨╥╡╦▩▚◫┦┠▻╁┱▋┩◬┥▜┢◔◢►◴╴┳╚┫◰┅┳◐╰┎╱▱▆☀◆╤▟◉╪◗◲◑╔┿┽╶▵╴◯▂◕▼◛┵▜┚┩"
  _894a4bbf[442] = "┆◿╼□┰◀╦╒╜╖░▴▟╴╢┡╾●▗▤◣╶├┘▆▱◊╭┒▹╼┝╿◜▫┻╖┓┲╟▌╧▬╵▆┒╻╗◃◰╹▢▅▇┘╂╴◆╶░┮┑╵▤▀◫◀╓▴┹╼╋▢┙┚╾╝┞□►◖◍◎▒┊◙▁╣▇┢◶◍◜▊┞┵◺▝▨◣┵┘╎◂╢╰╄◆╋╂┖◠┷▤╶╱┠◦▦◗◭◶◓▦▢┫▢┐╁▻┹┬┢╠◊◄╛◻╊┢┫▕╬║╣╺╃◾▀▒╈◕◭╱◻╜▻◔╿╘╲◃◪┚◥▾┰△◊┢┶▨◩└▸◀╉◍□◕▂▁┱▊◒╧┤◼▬╳▗◳╽╛╾◈◌┷◤◓╈◵┪□◬└◊═┺▣╙◄◐┞╞╖▬◤█◎▾╢┇┑◐◸◠▸╺╶▫▌◴▴▻╌╦◦▉◣╡┤▵┦┛│┴◩╀●┸◸▇╪◝▪▹┟┨◬╭◒╠╔┵▃▴◠┛╌╕▋▖▌▼◰◠▸◓╶╛═┶◾╻╮◙▂▯┣◛▛◧┐┖◿▯▊╷◕▵╅◹╊┅╘┼╊╉┨╲╷╳┬╢▻┫▽╔◗◟┩◤╯◊□▁▧◛◍◟▉▉╓▆╥╅│╌┵╾╽◘◄┼╫▲▘▽◄┖▒╏╜"
  _894a4bbf[443] = "┵┶╮◸◴╗▄◟◚█▊▶═┸▎╷▜┼▧▹◜┖◉╁╱▨◲◀╇┇╵╗╬├▆□┰┵╞▍┓△┳▅╙╠┙╣╎▱╖▹▩█╂╓◉▢┵╜╧╌╣┷╹┎╲☀◑╟┮┼◨◠╪┨◝╙┡┡▙┵▫◔┸◚┑◿◗╔●◟└▶◭▄▤◙◨│◵┫◶▟╌┯▝╄◞┷◸▄◽◎┝▞╞╉┦▢☀┐◶┊◤◀◐▋▮◴┹◉▯╂┪╰◺◹◸╿▇◓╇▓▸┎╈╴◴□┺◯╹┶◈╏╣▦┹╮▜◑┉╮╛▭╊◓╱▜╸◁┪▞┞┮┪╟┴└▄▌▦▁┛◄╏┤┬▛▵┽►○◨╁▌╱▧▸◱┒◾▛◴■┉◔▼┷╪╧╮█○▜┐┺┓◠▁┥┉◝╰◤◜┿┎▹╜┦┓╘▫▬┧◦◖▸▏☀┚◣▱▎━◛▢▲▥◩┛▗▔╔╿╋○╎▸▆◸┚╆╍▏┍└▀┕◷╩╛┄◘╽▤└╦◗◍┇╠╩╥▧▰◷◾▊◵◝╭╜◙┑▁□▶┊◇▸▾◄◓╬▕◜┮╬▋┟▢┾◚▼◺╰◵╹╳┱▃┽▖┤▉▵◉▘╘▨┞▣▯┢▀┌┚●●├▫┷╆◤╉╭╶┇◍▞╹"
  _894a4bbf[444] = "╴┸▲▬╒╓▟┵┪◓◺◃┕┑▌╣╂┳▄┷┓◨╲╜┴◨◺▫◈┐►┇▿◳┊▄◢▬▋●┠▏◾┸┎▾╔◿╀╈╧◦▏┰▽▎◓◌┷╹▉╵▆╉┙━◕┬▉▐╫╔▻◽◙◼▛◉◛◂◍╊╼╻◗╸╺╪┥╶┞╖◵◱◦▜▿╙◇╔═▅▴◓╵■◓┏╱╅▖▲╩┶◤◜┇╳◛▎▀▁▟╭▄┕╏┴╉○╈☀◜╤┅┲◅◽┿◫▟╜◍┼│◱◢┯╡┑▍▢┢┵▸┯┗▥◎▌╽╿▇╤┪╵┦▶◆▝▄╮▪◁▻┨◲╘◂◾▼╍▢┲◓▏╹◞◠◮▢◵╋◚▅╨▢▜┳╫╭▓◩◁▄╹┓▅╜▜◑┇╳◝┩▣▁◸╮╷◒◇▕◟┛◰◰◧◐╟▫┆◲╰╿▄▓▶◶▤┼╯╀■┚╢░┋┃◜◿╾━▹┭◃◦▞┡▵╾╷◺▼□▝◛┆▋╳┲╬┭▦▊┲┖╪◻┟╙┓◮╉┶◒▆◙╖╎┢┚╦╘┄◷┯▼┼□◕◔┾◲◣┭▽▧╥┱◯▵◐╝◑▥◙┨◂╹◨▀◺╁◛╄┛╋╮▕┶┹◳▬╁◕┕┆◈▵◰●╭▿┝◁┺╼▩╷▞╪┲┦"
  _894a4bbf[445] = "┨█◩╚▣┉┬▗╳╝◖▍┢◵╧╛┘╏◗□╡╏●▩▸▲▕╨┨╢▩☀┅┹▏◰▙╢▨▪◺▦╯▇▕▀┫▪╴▏◪◶├◟▌┄◊╏╺┮╬╫╤◣◦◷█╶╿▾┏▿┏┠◈┟▲┷●╛┆╃╉◞╷┲◒▻╂▻┅┛╹◞◕◗◭╫▃╒◵□▚┋◦┞▫╣◢┼▛▥╺◈▟┽┨▯╙□╏╧◒╆▽▮◃╦▿╎◇┗╏▛▸◴╔▤┿┿▕▃▆╕▸▋┶┯┈╿┦▕┍◡▗◡┓╶┌╛▩◲╆◳╈◮╔╂┴■╡╭╠◝┻▫☀▨◠╹◷◯◽▋╗▐┪┶┪┭◌│▏◁┻┉◳◗┩┮◇┩◞▿□╍◛╂╋╒╣▜┩╂╞┎╿◓┖┕╏▨◽┛┿╾┘╭◍▌◍◐┛╒◙┨┐╁▸◗◲▱┷━┓▮◛◽╵┻▘╲▶┗┅▎┌▯┸◶╖▥╔◑▸│┫▘▘╲◮◧▇╼┚▿┡┛◁╔◕◊┶┫◛▜▮┭◻▂▱┨▸┭┷▷◬▗◂┿◒▥▇▝◿▦╣▅◫▪◍◅┼▩┞┡○▕╙╮╼┘◅◻┈│┩▚┶┶╞║╨╮◵▨▗◸╚◒◧▘║◧△┎┛▝◐◁░▣┉▃"
  _894a4bbf[446] = "◳╆▗◙▨╰▀▪╂▙◩┸◼┥┷╒▉┛◨╘┙╾◶▿┳┧┴┃◡◱┇◤┩▦◐◽◩◫┚╱┋◗▝◿▵▮╢┰╘╁┈◉▘┽◞◉◆╄█┝┻╡▬◡▼┒□┣┓▹▥◨┾◤╘╗╴╠▀▐▋┅┏┹■▓▏◓╨┱▫◄◱╯◀╪▖◄▚╖◠◎┖┸━┥╳┳►◥┯◳▻╜┊◠╾◐╽◱►╨◔━┸╋◘▉╩◭┨╙░◛┰┷◅■▂▕◹◜╁▓╠┎◥╔╶▍◣◶┫▮║◯▞◭▜◷╙┒┓┄▙┵◗╭┵┤◌□▦╊┃╹◞╢◭◠◬┶╬┣╕▦╨┥╵┒╥╟━▰╔◓◎▦│◪◄╾◄◉╽▋◍▓╦╒◪┦┷╝╝▅┩╆╋◖▹┦▎▍◷╭┋▪◕╃▻╂◟╞┐◀╭◒╥▚▙◼┤╢▌◞◡▨│╧┏┃◎▓◥╮▚╔▹◻◫┯┑┅▷◿▮◱╰┍┶▩○▶╙╩◮◩◳╖◾▸┓◪▭┆╭◵╴┍◶┞┷◉┩┪◡┸▁┠▲┇╪┅╗◾▽▙╵☀┚▤┘╛◎▛◭▫│┈◗┆│▯◄┹▣▞╝╉┳▷◍▬╂▖▙╸◗▭╒┫◼◯┒┽╭┤▫┝╈╎╩◚"
  _894a4bbf[447] = "╭◆┮╒▄╡█┋◊╼┠◳▨◞◸▊╻▄▆╩┭▔▄╱◓○▔╍◡▨▣┹▫╊▇╁▒▼╿◾▔◷▣◽►╋╇╛▭◇▄┌╧┚┈◠╗▊┹▧━▙▘◠┺┟▱┓┉◧╄▔│◌┞▗▚◟╅▸▞╍▀┇┇╵▚▂┿▽△◎╢▉◲◡▌▐▼▔▣◫▉◇◥◾╢╿◠║┦▸▤┢╊┻╩▄╙▬║☀▲◙╶▰╄╒▇╃╱╽▁┼┤▜▦▥◼◝◶╘┝┬╏┾▕┶◭┖▙╙╗┎╂┲◸╻▌▯▅┟◔○◘╥╤◱┍◸┈╵▥╛┩┟┃├┅▄▲╕┎▏╔▓◍◂╂◖◢┄◁▭╹◨╴╜┟◕□╴▝◾◴▓▟╢◥◗◞◵◘┨▔┹━▏┷┹┘│╗◿▓╓◮╊◥╇┣╺┮┻△◿◧▲╹┳┣◤◁▥╆┮┬╩┍▜┓╵▤╍╨▢◃┰├╗╿▙▋┿◩◒◁◊┐█╰╁╗◿╥╭◲┒◜◽◌╍╙◁◍◰▚┕━▙┑╚■┕◆◻◅╂┵┖▎▰◰▗▘▾▉┈◆◡▲┴╸▪▤╦┄◕╈◸╍◦◉╄◈┊╜┧╵◍╳╳▩╣◱╪◄┵╣┆▢╥►┋┕▫┳┢◢◗▉╀▝◿"
  _894a4bbf[448] = "▥▂╻▼◱▯◘┩╒▧▰▖╟▾◎┗┳┴╳┚◂▛◶▴┯▙╷╛▾╢┃╼◃├╺╉▴◟╠◛▯▼▵╞◱╛╗┖▥┝╀┳△╙╰◜◍▦◒╭╱┲╉┄▧◒◖┺▬◐╥◻▨◿◸╾┘╪┲╸┷┯▿┝┟▪╯◰┪◸┪●▐▙╛▝▄◐░◁▷╹╝○┟┟┣□◓┦╊▤◞▽◵╎╪╡◛■═◢╞▝▻╝┏┥▿◉┴●┺┈▝╆┮▔▒┘▞▬┎▱╊▁┱┫╭▋◣▥▬╵▯┟▝╱╌□╪┉┵┃╺╢╿◍▴◷▨╪╟║┣╱▄║▾◁◐╼◟◧▂╽┚╺▔╘┊╩◉◘▃┤▝▎◠▹╱◻▌┍╚◑▾☀╰▐┎▀░◑◼┷┲◩▌┦┻◱◃╥┠╝╻◘├◤┚╹▘╈■┢◝╙╼╔▊▝┋◬◃▶╵▰┿╥╾░╩◵▀▅┸╌◭░╻┗◳╱▣╁┋╏◿╠┎◺░◲║┦▵▊┤◬◠▓▾▤╘┆━┿╓╇╳╤╊╅░╷◱◭╻┈▛┒║┈┿▹╂◂◱╿◫┦▆▙◅╹●■◀◍◣╹┻╺◜▴╃╞┴▷◟╗▐╻╏╛┅╸╼╗◠┴◖▵┬▙▓▃▭┘╀◖│┨"
  _894a4bbf[449] = "╮▐╍═○◭└┐▥┅┗╢▁╩┮░╾┺▍┹░┠◶▹◪╜▮┯╵┒╉▽▒┥┇◗┫▣╃╂╘▌┍┏▤◵╔┿◞┙◱▾┾┮╴┠◩◈┼╭╬┷▛┰╟◚╻╉◡╌├╵╰◁◁◔┉║◧╅◂○┢┱▏┦▋▅┼╇╓▉◣◛╘┠╾▞◁▖◈┅◆┓┿█◔▰═▬▝▂└▅╆┰◢◀◲╰◦▇┽◺╧╜▝▽▇┭◙△┇◈▃▱◹▲└│▖╀◖╝╝┑┻◲┠◨╍◡┎╮┘╊╋▃┣▞◴┚◈▝┼▃┢╰╺◬◱┫▫╭┲▏╕▚╄░▾╋╉◁┦▪◹┺┏◹◗◸╎▚◔┙╴┼▀◑▟◗╓╌┨┸┊┢◦■┧◸┦◕┕▾◓┗▮┾┋◧□◙◑◷╲┋┵├▣╆◃╳┺╆┶╺◷╥╢╧┬┓├►◯◘▧┇┥╋╪╿◓╙▀┰┟│┏◷╵┵┃◂□╊▿◓□┖▣┷◺◂┫┲╫┳┽◇◻▧◊╿┅╉╾┫╨╌◳◭━▍▗┷▚▘╸▊╝◣●◷┐◸◮┿◽▋◜◖┃╗▔◟◅◵╓◇■▖▘◠┙◡◿╳▆╨┩◿▃╹╘╂█◜▛◻◮┇█╊╦╮╩▦┺▜┮▨"
  _894a4bbf[450] = "◪◵┠║▉◪◾▫○◾▞▨╂┯▭╩┤┣╅◃═▿▮┳◉▕╺▓╘◂┼▂▦╝◨╇◈╳▀┍█◧╍┥░◭○╽◤╣▖▯╀╪◯◍◀╹━◖▥╞▊┍◚┴└┄╨┕╜▋┯╗┰┄┟┾◦▴╜┻◦╲▌◁◁┵◀┕╱┲┴┪╚◓◟▧█◻◄┓▷◚┄╜▃╇▏◰┯▜▴◝┿▲◅◉▾┷▢╴◴━▼◌▵◔╕┦◚●╇▰▋═┑▭◽◉╚◪◂╘◤┐░╘○▏╤┓◉▀◈◅╀╊┒▃▄▔◺◨┎◑┋◚┢◠▴▥╛◙▆┞◶┌▁┞◫◌╬◂▞╛┴┆◧╟◈▉▃◙┲◜╋▛╋┎╀┗▦╙▿▰╽◃◛▍╩━┐▯╻╿╃◙▝╾┞▔◞┫☀■┯▕▎┞╦┩└◟►┗┤▐◓╜╭◉┫◿▬◔◮▬▤▶►╢▭◀◦◧◦▋╋╆┚╿▁◶┥═└◓┳◵▏▲◾│◁┉╓┹┟▝◯▙╲█┘┣╼◇┬┢▰┩╓┆┚┨◵▃╆◴╡╥◠▮◦╃◱◃◀●◙┽╏◳▧╰╻◱┸┧╟╪▚◛◠═┯┅╬╦▫░◚╏◇┩▨▖╕┵◁┌▷▘▼═▵┌╜╷▅┖┲╆"
  _894a4bbf[451] = "╎┪▆▰▻┸▏▙┊╱▬╉╾╭┍╗┺┎┶○╋┫┾◄╰◎┝┣◲◞▗╱┭▞╃┓◬┼╿╮▃┎◰┌└┦┿╴▽◖▮╾╬▩▱╅◊◆▕☀╟◒△┮┹○◪◫┩◈┃◂╜╞◴╜▜┙╖◟▴◇╏▞◮╊╝▚◖┉╂┶◹▱┻◈┡╈╆◨▁◠┏▭┗▪┾■▰╒◆╱╖┊▛▝▧╻┿▌╿◚◦╨┼◎▢◪│╔▅◝┤▰◺◘┲╫▙┭░╟◠┄╶╗◽▏◮◐▨▦┖◼◭◒╷◯┡▹╍▵▟☀▮▂┼◌╄┥┲█◷┿◰┒┏▲◙◜┉┢□◫▨┊◢▫┿╞▷░┚╜╊┟◿╠◟▗┘┵┖◖▃╓◉╡◍▄╨◑▼╅◵╨┌▟╷◠◗▰▾▸┼▾◸▽┗▰┥◦◊┛╗▰┞▟▋┟╴┪▃■┠◃◉┉◾◒◶▤╎▍╖┲▇◀╲▫┶◽┓┷◁▱┞◄◼◂▁◿╡┧┑╥▚╳◬◉╯▓┡◗┷◂▕○▾┉▦◬┌◲▵╃┌╁┍┦┺┕◦▅╝╣▐◲◅╗▎┏▲▀═◼▞╤━▾□▶◠▦◡▲┰▣◵▨┚┵▱►▲┠┤╧╯┒├◢╴◗◿▿┘◉╊◦┕╕▛┳"
  _894a4bbf[452] = "╫┺╼┴●▙▌━◧▭◅▂◌◒▐┫▛┦┰◸◎┾╆◌◛┮┕◹▅◎▁╲◴◷╉┍┗▴◦┸╖┾▇◛╽┟▣◥╖◾│━╼╡┽╻┱┓●┾┞◅░╙◂┒▅▭╁■╙┕◇┦╊╺◛▂┎◶┚◵▣└▛╆┝┑◒╬╭┰━┝▝◯▛▸▟╒╌┒┎▃┘▛▮╅╼╵╦▋╂▮┻┽▿◹┖▃╚◷◸▏▾╟┢┣◼╕◓▧◆╴◷┲╻┴▬┽╫━◻▚╞╱◖▱◪┲╉◑◓▦┺▩◝◹╪■╊╹╻◑╗▖╔►╁○┐○▟◰┿▨▥╟◣▌►╌╈◮┦┳◘╹┠◷▽◛◳◪○┇╃┭◳┞▀╂╸△┙╪◐┦◄◱▷◟◣┮╜▂◚║┤╘▷◊┈▣◞▌▪╜┃▦▲╍┋┬╫┇┄▷▖◹╝▙╒╅╰╔┭┑╏╭▛┨┋◂┽▰▶┘╈◸╨┟┏╿┕┝╵╍╫┾◼╍◀║┏┚┄◊┓╎╋║┡│┚╦╬╌┳◲▩╎◖┚◼╓┯◜╜┐▚┵▷◪▟╎┆╤▦◾◴┧◵▾▲▞▩◥◸╡▞▼╎╬◈┷┶▮╈┻╌◴┩◠╲│◐◅┏▭◀▆╊┙╖┹▖┱▻╕╱△╽◪"
  _894a4bbf[453] = "◽┊┟╜▣▄╹┺▾▨┕◄╛╠△◊◒◭△▮╀▞☀╞╅╬◮┾┣━┅◜◱╙╀◎◹┨▖◞╼╻▭┇┒◟◤│◨┩▥╱▛▱▧▵▦◟┘◶╷┾◫┳▿◹◳┎◞┻◾◠▂◲╠═╰┲▫╒╀▻◑▲▋▓╜▂◔▇◲┿▋┈╋┗╻◃◟┛┶┤◛▨◦◊◁║◳▦◳┭┣┽┆┅┴◗┹╻┯◚◔┊┃║◞┪▉┨╜◆◱◠▾◓◫┥▉◅▰▪╜▊◞╚▾╅╂◈╿◤╛◶◾█┇▅╞╱┑☀▪▴▞▼░◜┙┳┠◌▊╫┑┎▿▃■▆◅△╞┌┝╻┊╛┱▐┞╟┵▆│╲▙┯╊╂▩░◾┾█┚◿┾╎┍┘┕◊◃▶◘┽◈△┤▍┻┄┽◼┚╬┉┝┎◗┽┟▯▻◾╥┛◚╴▣▁┐╅◒┗▌╋┑╙┖╹╅┺┒┬┫╂▙╄◐◞◖▒▶┩◱◮◱┱╖┚▕◱▁╣▲◔┃◬┈▚╼▒└◇╻◱╃▩▍╊┶╮◞▬╮╂┹┊╣◓◹▮╦┃┊┠□┐▌╜◡◥▭┠▗◤┬▏◎┽┲╯◮╣▾▤▽▉▙▍▒╎▆◜┾◥◘▪┴┆▐▾┈●◟▊▂◃╚╧┲◨"
  _894a4bbf[454] = "╣┆■╔╫◆▟╄╷║▟◂╩▯━◓┶◮◃◛▁╩◟┺◐◵┌◦╨┕◦╔┦╼╡▥╽┧┖╔━▛▰▩╙◤◌╔╁┹◮┊┮◠┝◰◈┮╪╺╏△┰╆╔◥▆◶▄╎◹┛◨◡╡┳╇╈╀┩◠▪▷┦◢○╹┸◬▴▉┅▶┃┢╘◚◮┙▬┻◱═◪▵▱◞╞▛╁░▨┶◀╣┴▾▍▍┳◙┏▣◤╗╮▸╔○▸├◿╝╓╹▣┊┦▬◞▄┶╊╫▀┿╼╨╜╾▣┃◙▲▰◝▷╻┶◥▜┊▛║▟┡◑◙╾╤◰◚┪▅╡┲┥◽┡◧◹▌◐╒◞◅▪▯▾╖◑▵┿◖▆╮╊┹┫┯▷┻◭╩▃╨▄◗▁┖┘▣┽┠└◼◱◀╢┋╿▹┗█┰┃╞▻┥▶┱┇╦╼◷◯▝▱╎◦┲┐┛◍┏◧╯◡┚┐□■○┿▴◒◵◴▼╓┚┄▅▾◵┢◓┋◘▧◆╹┮╘◀┥╵▄╊┸◨┮▝┚▘▐▸►┻◊╂▊┒╘▯▖┓╅╗┽╶□╰┫◑▤▤◽▃◡╿╹◵◴▘╦◾◰╃┲■┰╜▸▙◹┍╨◒┄╬▼◶▍◰╪◰┞◿┠◥▢╺┯▸╩●╌╭╇╤┱╴┰"
  _894a4bbf[455] = "╄┝◭◬▆◬┮◐╏▘▘◯┻►◾┤╫┌┨◘┿╣╁╤╧▀┿╁◚┌▩╥◾◻◸◩▏╁◱┝◴╍○△┇┦╕◜◝┓◄╧◁▢▸╿╡◺┎╩◼◺╈◚◫▽◟◉◷╋▢◿┈╁▎▗╲╗╢▼╺▷┰╡◙╴┸░◉┍┊▄▎╖╀╛◺┃◕▅╰┝▃▧┋▲▎╭▾◪┆┾┃┺╗║╮╡━◯▲╙┥║╈□╡┃┽┍└╘◪▵┾┣╒┝▒┱╔╍║┌╛◆▝▏▜┽╖┚▢╔◶▅◼┊▁┊╌◼┹▰┶◆▾▌┧╫◿┠◅╭┶◑▓◻◬☀▒☀▓╲╻◤▂◈◔╈▛▪╿╆▀╱┞╽█┐╁╬┧┺□╴◧▯┫◀◻▽◉╴╪┹╙┰█◺▛╻├▊◑╷┲╀▞╂╲◥◙┠╕┯┮┦╱═━┩▘▆┤╣◛▸┚╜╭▍╦◭▆┻◪╸┹▎◀╧┯▁╕╶╍◬▼╨▯◠▂┑┘╧◚╕◚┍▵╎╋┠◿▾╬┨╯◂┃◒┦╌╊◀◹◼╤╆◦▾╱◠└═┡┝┬┿◊▧┰┙╶▥╘◿◟╵▖┄◼◊┉◝◘╋▏◑╋╶◉╼╜■┓╳╦◀┡╽◗┒┏┇◣┻╇◢▷▄┉╴"
  _894a4bbf[456] = "┰┱▏┛▵◸┅╉┄╇◟◐◁╓◯┃▅◁┹╊▩┢◡▖▐◲◃┰◜╳◷╰╽▇◒╦╳╏╫▋▊╗◪╘◥◒▱│◕╈╶└▍┇◚▆◱◥╀╟┩◰┲╭■◦▢◊◝▍╮╮┆◕◄◲╬█▙┭◊◸━△╩■◛▥╡╇╘◘┙╔┼┨▏▇◥▯╢◞◍▋▯╴◹▼◆┞▦▽╊┆◭▾╡◖┦▵◙◨┊▾╵▂╅■◃▻╚▆┢▣┖╶╎┓▹┋▅▇╡┵┻╡╅╖◦╏╈▔▐◣╅▜╯╸╔◝◥┞┒┟◻▪┯▆◖╒◼◉╧┒◸◕◳┼┶╨▜╴◷◷◛╲◣◱◯┣▅┘▍╌◩▓◎◫┕▆╼▌┤┠◜□╨▆░║╵╁╀◵╉╻╒◱┮┉╮△╶◹◊◚◝┍◬☀▛▂┏┑▼◞╍◻╏╦▯║┮═┇╏◱╘╞╚╣◯╉╔┞╧▊◖┌╁▽└◷◦╽▸╸┮┍┦┻╆╜┕◉◱╣◬◫▯╄╌╽┐╊╭┉◡▨┲◠▼○╔┆◮╅═╗╥▞┍┓▄╜◁┑▅┴◌◸╣▻◦╖◮╌◽▞╞╍▍█▬□╎◳╏┮╒▇┋◞▱┚◢╤╦▤▢◷▃╼☀◮▬◵┱┭╀◆╬┖▉"
  _894a4bbf[457] = "▗┩╨◤┻▉╌▱╪▲╩╞╜┋▗▧▝┕▻╠◆▥▼╲◃╁◠◷╧▀└┴╀┦◴╎╊┻┥◍╮╒╨▖▮┗╜┄◫╈┰◚┶═▣╂╴┑◦◹▴▭▏┌┟┿◉◝┹┯◔╕◢━┝╫▹╺◀◖╒━┲▨┏▹▼┧┹◕▒◡┡▢◈╃◜┏┵▜◻┞▚┨╀┍╁◱╈╇▉┻╋╌▙▴╁╷╯◠├┍╖▘▔┵╖▗◤╷▐├┾┿◡┘╫▙╜◴▫┌▻◸┿▁▮▻╜┤▕╪▣┶◔◰◥▘╻▉◧◀◺╖╧▹╔○◢◈◙◯╡◝▻▩▜◤▼▴◞◾▀┐◷┎┾┠┦▉◰▌╪┼◉╎◉╩╨┣▞▱┇▹▹▱▷┇┕◄╳▽▕◾◩◅┏┛┭◆◑╆◍┕┨╸▩▵◲╩◭├╋╨┭╙╈╎┏┰◤┮▌┡╌◁▻▞▏┠╸┒▂┭◱◐△▅▛╂◊►◙╈┡┗◌▿◯╤┛┌│▉┋┘▹▭┝▇╨╛◼╬┹◞▿┠▭┆╟█░◶▐◘┷◭┗╋╠▥▽▪┦╉╕┚┲║◡╌╲╊◄╤◥►◞▚╌▌◐┠◇┄◁╟┐◙┾▧◁╸◵◈┰╕┇┶║╖┥▲┬┸▌╉▦■╤┰┺┮"
  _894a4bbf[458] = "◄►◪▻▝┩┩┐╷┇◙╟┈┚▀┪◔▕▝▥◚╓╘╀◲▩◈◌◓╿▽☀┛▖╠└◟▅╖┏◜╢┾╀◑▯▨◕┷┷▛╁◅┄◗◮╛┴▃▗◩┏▱┽╞▓▦┼▓━▂▭◁◅╲◄◆╪▫┳╕◳▓╫◹◃▱╚┈┯◜┙□▸■◹▂┨◥┤╜╔▖◓┄▔╈◅◺┹▫╯╲╈◦▞╂■╲▒▟╝╃◰▚◦╒╅☀▘┩┧┅▢▨▮└▪▊◿┼▒╗┸┄▒▪┹═░╼╼┮╧╊┋◼╗┚┣╧━◁▾┄▆╶╏┽┨╎╙╥┈▌┞◻┅▂╅┗▜◢◩▰╞┝╨┿◕◭╩╘┎┌╹▬◍▏╤◟▕┦◪╽╾▯┄┠▇▷◾▛╟╩┥▲▲□┸┱┯▒▵┣╬╯┷━┻╟◒┌◭◅▭▪▌◁▆┌►◧◴╫◠◕▝┣▝◣◇▨▿╩┛▌┃◜╖◶┊◂╄◿┥┘◓▗◭┿△▎▚▄╜▸◸◬┆╫◻△╁█△╦╿◨▔┡├┴◑▓◽▵╧┅▿├◘◖┲◎▓┌┶┫◄╡╫◲╲◾◕◰┳╕┹◉◨◾◧╤◃┯▅◐▮▔▗▢◰▣▔▛┌◗┤◗┐◟◃╯◰◳┼┦┅░▼◟◵"
  _894a4bbf[459] = "◆▱┮╚╙▩╤◧┌╧╄◅┑╤◇╄╃▛╩╧◫╩╚╮▅┆┠▽╽┣╮╴▔◻├╥┾┊▬▴◜◅▆◮◆╴◎╣┱╽┅▒▎╄▜┢╮╒╥◗╹◊◱▦◦▂▄┩◆●◑┿╂╗▛☀╫╹▰┺▨◞╎▾░▎╀╯┒╵╝▙┆┩◿╦╬▝▴▎┯┡┇┫╀┟◄╧╤┾◟╵┧◓╝◑◮▓╋╴◘┣◷╊┌►◌◻◤◀▂◫╸◅▹┘┘◶◎┙△▽▜╾◷▕┗╲╋◧╣▿╨╜◤┏▕▕╀◕▣╣╟▒╦▕╰◱▔▋╣┱┼▩◥◌◀┌╣▩◣┘▷┡━┹▀░◑╜╦◼╮►▢◚╿◐╝┟◒▦╶┰◃╴◻╧▞╚┠▓◕╘┶╕╏◼┬┶◆┬┄◌◯◄▄▘┇┱▍◓╿▀◆╌╸◟○┑◳┳△▫▅◍╭▛▴▽◊◾◥╔◥▨▹┢▝◇◴┆┌◞◕╅┳◽╞◀▤█◊┡◥◾╏╶◯┊╙╤┗▍┡►╧╍┆◌┩▀╟▜┃┅◐▊▙╔┈┚┞◱◜▰▯┻△◤◱╋╁◝┿╈╜┆└┚╬┢┷◑▄┷▎◔┴◥┨╸┶▢▲◦╲▌┝┇▵┷◸╠□╍◁◨┱┇╤┑◾╫"
  _894a4bbf[460] = "▟╢┭┲▏╍┧▵┭╸◝╕╉┺◸▧◝▄▞◜◇┘┼▗╻▻◫┦╨┅━╔☀╰◝◳╩╩▯▢◳═┶╇▼◄┦┙►╀▴┖▴▷╏◚▹▥▅╀╃┤▾┫╣▽◹▙◀◆◷◉┰◺╃┾◌┊◂◧┚◔◣╭╆┳▹◣◊▬▥◥┝╝╠▓┳╆◣╝┟┢◽▹◐┌▢◛▧┠┊▩▋┮▾┆◀╞▴◼◅◸◊◟◰╃┱╋◇◇◚┖╍╢┛◅▞◃┦╛┧╖┻┽┄┿╢╊◕▖┵○▀◲╼▋╹┢┿┦◙┵╕╗┃╪┛┵◿┼┰▀┑▏▹┩╔▤┭╞┢╹┤▻╝╣▦▘◧◘◥▴◪╪█◖╥▫╊◫▬┅╤╹◭◳╢▲◆▁┰▽▄┥╚▷◟┺▥◵◓▁▜◊╾◔◷▤▉╎╢▵▦◸◹▹┱◆◢┱┬╻▖┍┱╢┖◪▬┤╵☀▉╮◿┿◝╆◆◟╔╹╤▹▜▄○┤▎▀┎◒◅◨▸╶◌┽◢╙╰■▔◽◔▩┲◆◨◝┮▾▯◕▞╦◳◢╺▣┪┵╄╨┋▞╌▯■┻◧┰╹╥◖┬┺╽┙◢╬▏▶▶╄◙┍◮╖□╃┷◈╏◱╢◃╈┑◞╞╵▥◆◯╩╦▭◌▬┈╶■◲"
  _894a4bbf[461] = "╼▁╄┣█▩┙◆┃◝┒╅▬│╠◲┝┠┍┛◑╤╠┨◾▅▗◟◌┸▦╛╲◙▃◹╻╬╚╙◇┦┿▇╍▊┕┩▋▱╄◰╓╕┌◪◈╃▹╰┟◅◴█╉▞╙┽◕▘╦╇▜╈▪◢╎┻◞◄▒╳▻▩▼◗┒▖◯╅╆◯▰╰╺┙┊┫▎╣╏▌▉▖▱▗╉◩╿▁▓◠╃▽╞╵╉▵◶┖▇▚┶┏▰╛◮▌╔▫▬▻┣┑▌◮▰┑▬╟◝┹◜┫╎◨╽┵◓◃╿◔◿╘◌└╌┨▱◒┒━▻▦▼┵◣│◐◶◶◂┈╵╺╥▮▉◪╶╃╊◵╔▙▁◛┄╢╥◬┋┒╆┞▕◳►▍╚▽◎┭┑◿╍╨┎■╎┅╛┉▒▞╫▅◼┳╒╪◝└▂┷◉◴╎▦╄┠┟┪▲┛◃▜┿◬▱◓┰◣◿┿╆◔┗▵▙▟┥◙◷╫▿▅╫◚┃┙◤╠◢┛┝╣▀▛▦◞╩░▵▥░▏┺┗┕╬┘╆┴◰╊▅▬◤┞╊▢◛│◀▒▟╘═╗▰▴◐◭╅┊┬▛◌━╛▁╪◠◁▎◂┓◛╽╶═◝◥╤◁▁╍╸▇◩┸█▿◝┶◴▢▜┧▯▐├┐┆▹╶◻◷▒╟▗▻╢"
  _894a4bbf[462] = "┖╂┾◒▞┐╒▧┪◸┫◇▐▋╧╳╕◗▧┐╣│┖◓┍┵●╎◃◑┣▚╲┒╀┨◊╂▴╒▲═┃╝┺╾╅┓▬╲┴◨╭╽╁┵┛░◫╈╯╏▰┠◸▟┞┮▰◷╋╲◹▷┕◼┳┺◅╾┴▟▤▹◜▀┟▅◷▏┉╯▗┱○╒◧└┏▃◆◡╃◽┶┎▻┶◱▛┮▔┿╦╘◷▁╎▜◞▘┕┕▎┗►╇╳▱◦▚┹┲◊◴╘△◤╬▲╯◊┴┑╝◐┏┴▬►┄▧◤┯┍┗◫┓╚┼◄◥●◚╋▊▾┖┗▾▫┐▞◣┶┽┇▩╽◣┿▃▰┆○◉┐┻┭▸│╅╦▻◒▭┷┖┈▕◸◳▋▚◿╈▢╋▐◠┞▚▚◰┥│▾▚╂┬┍╍╠┓◚▛▰▎▬▣╽┝□│▵┑╷┢╘○└┳▆╢┘▞┈╼┛├╬▊▔◾╳◒╷◰△◸▶╢┃╢◠┱▩┤╉▴┆╫┤━┫╷╆┭━▐┺●◼┍┕╁▉╉┾◽┝◃╁▛▮┋┖▣▷┞▨◍▒┕╈◤┒┇◹◃▃◲╲▖▙◤╭┃▐▵╳◓║╽▄◎┌┊◮╨┌▝▐╻▹┻◢▹◈╸╜╌┮┰▗◃◍◩┵╼▵◉╶◅"
  _894a4bbf[463] = "■○◺◖╵╎▜◦▔☀╗╡◼┉╰▵╬┘┧▙┿◷╉◇◡▗╟☀◽▣┾╂╗┎┖╨▯◶┿┢◃▰┡◍◥▧◢╜├┴╸▩▵╘◊□┌◤┄▕╸◖▋▜▶◉┙◛┊▱╔◮▴╎╿╷◭▏╍◰▏┕┕┹╵╽┞█┄▦╇╩◒◤▯╘◽◯◍╵╒┸║◸╍┫╘┞┯◝┑┃┱◺┹╙┽◽╶┝▴◜┘▼▢╂▫◒┊◶◫◕■╞▯┊╩╍╍◛◂◪┊▯╇╱▽▎┭◚▁┰╺◐▐┴◀┵╔┵┽▉┪◄▓▟╨▁▖╛┰┎◲┊◲┶▅╠◟┸╭▎┣╞╶▀▎▎├╓┧┺▍┋▜┇▐╭◔┞▙┸◣┐┝┉┴╇◰▎▌╄◣┣┾╤◸╕┆▪◘┎◴╍◵╮│┳◷╼◘╾│◥▯◢╸┬╹▆╦┮▦▆▧┙╨┖▷▏◿┫╷◰╡┍┫┆╼╃◮┵▆◳╿◼◩◒╏◭┿◽▣▧╾┛╉┩▗○▗▫◳◕◊◇▋┦┚▚┛┣▨┞▶╫▌▾▵▶▉▯╔◎╏▖╢◚╅╽◍▸┗◆╧◥□┫▐▨●┥▖╶○╈╥╲┼◧▖╙◔▶◂◸◸╌◶◂▆┧▹╍█┤╨▷◷╘◱┖▦╠"
  _894a4bbf[464] = "▕◯┢╧╏▏◩╬┻◬┩┳┧╍┧╜┊┧◇┎◶◾◻◻╔◑◩►░◫╃▢╟►◊╨█△▰◞▼╉╟┊▲╚◂╽┭║◨◯╡◒╺┻◰┙┨┯▲▚┝┓▉▍╥▓◔▅▐┦╚▩┖╞┪┳┨╓╔┍┎┯▥═╢╲▰◐◡╱┸┄◮▣╀┕◰╙┯╖╰◩◥┈┟╂▖▿■┕┬◤╤◹╧◧▲╼▓◔╜◕◅└┇▰◚┈╤◉╇┹╀┷▜┉━◟◟◜╞▞▷┘▥◌┿╺╅┧┰◓╬┣╸╻▅█╿┋╥╈╩◡┫╝◾╪┰▏▪▯┦◚◺◽┬┎┣▻◠╲┱╌╹◡◒◾◝▝▤◉▌▝▗◽▵▾╼◓╰█◁┓┋▞┗◃▚▮▢◮▦◊╔╓◶▭◶◕┿╠┼◠║◕◧╷╢☀▔◧┤╳◔▔╽┠◮╍╡┼◫▭┍◠▒▉▲┳┄●╀╩△◛◇▇┴┛╟┑■○┒┇◔▥┾┳◑◨╍◅┏╥▇╷╉┎◗┢◶┗◠◖◺┿◶┹┨▁┑◅┪╄▜◙▸╵▆┎┝▞▨╞╔◁╁╛╱╳◷┅═▤┷◪▨◌┪◽┵┨◼┟┊╞╷◇╗╜╪┐║◦╞┫▓┻┴◁┣│○◮╴◘┯▉▕◶"
  _894a4bbf[465] = "△┌▻◊┯┐◘◧█┵╵█◕╽▊◄◩╉┿▯╯╜╡┕╾▭┊◠╢◶╳◧╺╤◗╟╠▣╏▣▌┸━┿╩┝┙╗◗▵▨▱◞▕▾◸▓◛┠◲◉◵▮╅╱◮┟◒┷░◸◟╦╠▯┐▌╱◪┓┏◉╁◿◛╫■┾◘┇┥╾◪│╽░▲╤◕☀▆┵╊▧╻│◚▻◫┭▮◍┴╺┕╰┩▊┊╀◈◎╤▕▴▨◨┢╌┆╀┾▶┫◔◥◬┨▚◶▚┱┲┓▅◒┺┅▞╅●╈▆◱▮╱╝▌▧┫▰┗▭┝▚◅▏◔┌▋◌▪◗◡┞▏┈┿▃┷▓◔▁▽╘▆╽╵│┝◮╹┇┎╿╀╸╲◠╮▜┾┕┻■▞◫╂┥◘◼┐▪│┌◜◊╞╰◧┐◭╦┢┽╰┩◤┭◌╖┐▛┒◧▂╥▵╨◣├▪▍◩▞◂◃┙┺┾◼▤◠◪▥╅┞◄┉╔◗╨╠┫◄◱◂▼╙▧▚◹┋╖╥┯╘┍◑┋▅┭┥╁▮┬╕▕╕╧◊◕╺◙▵◆◝╈◷├╞▤◰┺■╜▫◫◦┆◐┫▚╒┮┝╝╄╎┏◑▄▟┨╸╭◅━○╽┓╺┷┓╩◕╿◝▭╙◎┶┘◢◁╃◌╤▿┬┖┒▰☀"
  _894a4bbf[466] = "▵┴│◍┰◍◢▦◥╓╞◘╁◗◑╜┰╪▷╣◯◖┍▓└╨┿╏┕╶◎◻╺▧▂▆◓◷◳╂╶▽▴┶╲◱┣▝╛◲◓┘◠╒╹◛┆○┏╄╱┯□▘◐▻╸╰▿▣┲▫◌┿▏╛╧╟▓╁▅╕┅◱◐▚▐┧╴╙▇△╊◹╗┠┼╂◁╶◬▕▛◉═▜╝◉◿◐┟◃╞◌◌▓┉◫╠╿┑▶┬┺▍╧▩┯┚┰◥▀▽╝▢▌▴▞╎┐◾▹╉◪╻┓╠▂┗▐╧╗█◴┰◯├╭┝┙╲┈▖◠▽┘◰╚━▌╥└◹◺◮◶┱▅╓▞▔┾◡▮◠◟▐◌╊◬┚╯◂┹▨▼▐□◐▔◄▊│┴○▛◍◻▫┉┗◾▦╃┭┥┪┣▝┰▧◝┛╓╎▅◔┴╱╳◿┘▅┗┼◺╹╖●▹└◞▊▅┑▦◓▄╬╊◕┾┇╙◔◗▾▫╥├△◗◵╣◊▥◎├┭╯▛┸▿╈┍◙▨▂╖╈▽▿◎┻╄┛╴┿◞┘┒■╤▒╏◤◮◀▴┹▍▓▃╣◄┝┕◸◗╓┒◲┮╂╉▐│◸▶╾╀▹┍▽┄╁◍┦╗┗◝▼◄┐╢┼═▒◾■╚┍▹☀◟┦◿╅╱◔┠▌╝○"
  _894a4bbf[467] = "◱◵╙┋▃◓┌┸┨▖▜┗╱▝╇▢╩◵╃▗╥◣┞╩▍╸┏╢┘▲◼┋╓╞◹◃┵╚◊▗◝◾▱╋◹◈┣▦◳┻╿◒◬╴╱▩◜◌┈╆╾┟◪┳╯▿▚╡◂┄▴◭◷◚╮◻╏◪╋┋╷┱╳▃┐┄▜┱▿╽▚╁╉◮╸◉┰◓▟┽◲┦┈◡╞╉▴▆▛╝╈░▄╓◆◪◸┘◈╒╰╝┕┭╴┽┐□┖╖▽╠▁◞╹╃┶┾┤■╮◪▩▄╠▏┞▻▹◢┾◃╇△◠┘●▽◴┋◚▧◼╬╵◇┬╂◾╟╃┟█▂▬┃┭▪║┶╟▼╯╝▸╥╀◤▨◥┻◊▀▅▵◝▁▽┳◴◀▆◭╥◂◇▬▰╖◗◲◀┟▗╦╦▹☀▷◓│╹◐═▸◣╮◉▭▭▴▯▾╾╴◤◃◎◎◸┸◨╓▉╅┤┨◼╪╪┬┣╈╤┪▕▉┷┊╫◁╦▏┠░┓▿╉┠╍┣◥▯▒╯┪▹▧◿┡▍▪┳◰◨┺◪◫┨▪◼╭▘┨▖▉╣╏▘╜╋◮┌◝┐╨▵╋▉┘◴◕┪╩┾◂╠┋┟◘┕◷▟┧┋◘▷┒▁◪╮┥◚┙┈▌▭╨▗▱╹▂◁▃▕◼◜┩┪◬◉┼┩╿"
  _894a4bbf[468] = "┤▭◙◿▐◕◼◎■◑◠◨▵╽╖◢◷◻◟▼╺┪▰▇╪╪◧◇━╖▬┪┧┟╏▚▴┘╜◻◄▽┧▥╫┶╷║◄╍▘◗┛╒◡◯┌◭┲┹◖╮◇◔◦╥◁╅╯╞┫╈▃◆╕┏╅╷▮├▀╆▐◵▻┊◸▨◯▼▆╅◑◯▹┼┑╌╆┪▩░╆▮┅╪▛▼┒▆┭╩▀┿┝┚▕┄╢┛▆▯┾└┙╀▌◿╺◢◡▎◯╒◐▆┅╵╡╕◬◖╷┸╃□┞╤◽┇╳▸▄┯●╓┭╇╨◹┭▢◑▛▴◘┺▩┆▝╶▫▶┈╣▚╾◌◌┅◌╁◖┄╸╳◜◧◬┚╭◦▍◰▍◉┙╊◰┽◽┇╶║◝┑◙┷┇╖◢┲▉╶◵▭◈┠╶╼▨━┩╗╌◱◖◗╼▹═┾◠╬┈┊▦◚▢╶┎┐╮╡◲┿┒┰▰▼▙├◹▆◦╘┿┊☀▢┾▽▿╹╶◎╏◖└╧━▢☀▻◂┬▣┿╴▋╏▂╧☀◞▂┎╤╂┯┙╷◍◮╒◖◸┠◢╠◖┖╏┺▟┏┞╇┐▮▵┯┈▮●◼┰▟◯◆╗◗█╵╇▛▾▣╏╈┄◷►◝▬▯╥▥╠▲◕┮╘┼┼▏┩▿◶░▭┈◾╿"
  _894a4bbf[469] = "▐▽◸┳◸►◆◣╇▃◉◝╙◩◹◁◬━◮╿◢┆◘╋▓┦┶◅◚▟┌▂◎○◔┾▪◺▨├┽┰◑╆╱◻┵╹◨◣╛◅◾▌└▸◒╅╠╂▀┎▔┟╇┠╹◪◺▓┭┱┟▭◯▅╎◘╘┞◲◛▌▤▩◧▪◕┚▷╯┐▮◣╛▰▍▛▿●╕╊▨┡╍▖▽┑┳┚╀◦▰╍┴╍╆▣┢┶┗▼╩◴▷◥┦▗◆╦▫▼◜▚╙┾◩╯╌◇╌▴╄┤│┍▄▶◡┒▏╒◨▰◦┚◸╄◠╕┨▩▭╎▪◨╉╞▞┇◓╝╱┆╊▔┟┅╝◴◑╊▟┗▎▧╢┳▰▜╯▊▒┨╱◉◙▨▽┴▉┎┈◧◞┈◮▤▟╂╨╙◌╯║▓◥◔┫╂┯◣╇▿╉╟▒▧┌○┅╣┭▏▋◝╷◤╹▀┼◩▂◭┆┬◪┫▃▛◐╱◦▩╮▵◱▫▣╚▮┒╳◛◧█┑▭┑▼▌╙╓╚┙┕◍┅╺◥▙▜┥┕▔▾┯◈┑▝○◳┱┌●◠┬▗◗╓┫◣◁┯◢░◇▟┢▖╦◔╶┦▇▗◃▘┪┺╨╡┴┳▪▏▫┫╨▹┅┙┑┡┼◮▖▶╽▹◞◹╇┋┮▆◧╝┚╢▆╟┤┆"
  _894a4bbf[470] = "╣▚┩▄╂┛◳╞▂◀◇◕╫╪┑╨┴◅▋▋┝╣▋┵◾┄╠○◤╒┚◗▪┱◈▜┹╅┳┾◟╻┄▭△◿▫┣▝┿┉◷┣◅▍◑◡┟▦╌┻◻▤◎▞▅◔┹╖◤◣█┊►◑◄┆╾╽◮╌◔┣╔┫◴╥┙╏╔◩▕╠╝┤▫┣◭▛▵◸╴◶◷▏◎◁◇◙╨┹▒▨═◐┐┙┢█┤◶╣◸║┴▕▊◉▌◽╇▾◦╖╵╯▻▘└┦▊┻╝┥┏◱◮┡┢▃╉┄▧╷╡╹▣┎◥┉▿▶┮▮┰◎┙▒╏╦▣◆▓▴◅▖┝╦◛▴╉▢┊◧┩◼◌┃▖◾◚□┥◺◖◔╍◚╄╕◙▌┶◕◽▄┬┘╱▲▊┕◉▏╙┐╓╽╆▶◍◣┖╣▟▚╖┣▎╖┉╵▞◭╣■┃▎◔╯╰◓◗╭◤▟┿┳◕▇╔◢▅▬▔◂▰►└◦┥◴┽╔┸┄╀┓◲░◴◵►╞◜┭╷╶◣▕╲◝◸▁▕▷┟┒╈▾▿┱▻▶┆╡◒╤▲◺╜◇◼╥╸▵╄◅┰◕╣◎╟╫┭◌◗┺┝◞┦▍┵▔┅╣╖▂◞╵╝╅◲╮┻┶◹▾╫▗◪◶◗◘╥┣┮▅╝◷┗┟◕◽"
  _894a4bbf[471] = "┾┥┞╊◡◷╻◬╬◨━◠▐┄◭◧╥╌╼╤▓│▎◧▨╨▷╲╺▉╁╺▗├╭┩┱◟▴◵┾◧▻└▞▊╒◃╬╊┼◙▵┈╟▀╕═▼┲┷◩◺◟╄║╓┑┌▖◓░◅┼▱▩━▏┄▩┏▖▤┘┮▾┯┏┊╾╭◐┻╒┸▩◸┴╏■▮╅┧◣┴◼┝┎▓╯▃▍◺◙◒◻┚┐╌┖╒└╀◇▮☀┚◃┊▖◳◎▨◄╶╘◡◞╯◨┥□╥╣□└◣┄┝╖┋◐╼╮╷┖▬▔╪▱┊▱┨▁▐┬┩◨┻◧◴▗┒▦◓▋◢═┝▀┲▤▱◭╉┹◃┚╮◨◒┗▻◛┵◵┽┭╨◶◥┕╳◚▿┒╚▧▗╳◨╖║┨◆╒▊╷┬╉╊╨┥◅▆◌▔└╫╖╇┧┥▛┑╌╍▤┬┃┘┩◫▱◼◇┄╂△▥┉▉┖┊╻╹◥◥╇▇┵╆◂┈◢◺╘◍┆◍┄▒◽▔▼┾╰◂┄▁╭┆╵╉▙▬╢┢▖▆╺└◄┊▰▊╻╿┬┫◓◪┎═◩┌┱╅┡◖╢▱◍◒╝◆▇┒╇▞▌╶○┩◞┈╎▥▟▞╈□◔▟◿▧◧▞┟◻┞◎┧╓┳╿▝◲┿╿◨╿▅◥"
  _894a4bbf[472] = "◸┉▍▛◼┤╁▋◕◂▰╖╸▗┵│▬◖▊╷▅◺╂┗◚◳▼╯┤▎┉▗▮◥◰◝▌│◁╎▻▔╔┝┤╰┭┘◮○╉◧┹╂┈┹◀▋▗◴╪▚◮▂┙┷▯╬┽╴▴┑┡┟●╾◛╔◂╖╣◍║╚▔┽╙◅┷▙╌┛◞┫╋◰╍╔┄┕╬▣□◼▣◊◌╱▼◜┡┓╘▲┅◆▇┕┒┽▗╫┍┊┓▁◔╏▷▉┋▇╁┹▗◞▏│◕╏▸▶▵┷▏▷▀▗▻▃╆┢◆┫◖╘◓◾▪◥┷◨○◆┤┝◹◒▎╯╘┵◓◪│║┽◤▉┖◬━┻▷┺◒╕╫┼┑▕╗┐┐┳┝╚╆◩┳▼▅▵┞╷▣┛┊╶▏◪╤┅◉▟▲┇┟╏┱┾╊◆◉┕┇╯╇┬┬╕╩╜╶┮◫◲┠▟┵┩▞┵○◓◭┼╹╕┹◀◑▚░╘▂▃╢◹◩▿▟╁◮◗╇┛┻╿┭┮▱╪▉┓┾☀╃╼◎╲◤◄◀║▪◚▟◀├╱■┵▩╽◱◉┴┆┟◭▰◌▕◀┫◅┏╤┶┈┅┗╍▷◩◿╭◄▜━◬╜┟▐╙◍◴◲┉╂┨▂╴╰╾▬◉▒┉▋╜┤╝▸◵╁▸┬◛▄╽◑◀"
  _894a4bbf[473] = "╲◕╲░▋■┰▝═╗╢┝┆◖▥◵◔╙◘┏▆╢◳▬▟◃▧◢◊┚╫┘╅▯▐▀◄◭◖┉►╿┧╸┰◦▎╯╗╹┋▾┌◢┫╺╶◽▎┷┃▧╟┻◡╈◙◾┫╼╻●▚▾╙╧╻╓╸╼▬┱◝┼┖◮▾◚╧┱◟┿╛◪╻┕◸◃◆╄◦╯◤◙▤◤┈◞◃╃◛▞◿▤╿◡┉┑┠○╊◣▝▕╂▩◛┖▜▇╅▉╮◕◍◌◎╬┣┯◛◴◨◫▍┣┭▖◜╋◝◂┞╠▌╷▄○┕◐▸┓▅◻┩╇◛▎▋◢╈◘▌▬◍◅○╶┦░╅╫╢┥▝╏◇◪╭┛╖▏◧◟▬◺┻┯▨├┎◩◬◱◒▦╚◝◟◆▬◀┬◚┥╏╛╈┩◩◞╃◀▱▽▿◤◉╹△□◀╩╷┞╰▁╾┳┉╼◃◰╅┋▶╍└┛▽╼◛╇▇◛▍◪╤▧┗┤╭▷▷╄┆╚╘╚┼◇◼┉╄◤╰╨▏█┧┑◭╚╤╯◳╚┃┅┲◟◭╖▜╭├┝▶╷┋╕◶╓┠▌▘►╂◙◛┐▗┎╔╆╜╲┺╄░┟░▟◕▎╘╴◭◉▅△□▪◛▆╀╁╰▼◀╋╕╆▾┾╁◓╰┏╤▀▉┃┸"
  _894a4bbf[474] = "╖╮◽◚┍▾◠┻┝━┬◅╙◚╅━╂╀▿┮▶╷▸║┇◼╊┿▮◚◚┙█□◱┻▸▶◻◰┛◧◕┮▼◸◼╬╃┦▇□◄┼▴╩┆╭◅▧◰◹▢◻◧┯╨◹╼╍┱┰▐┇╬▝▝▏◗╌◗◣□┮◄╮◛▗◴◔◼╦╘▄▶▟◸┴╴▵┰╬┫▦▧┴▱┋◛◑╀┣┈┚╵┱▕╁▬╊╱▿└┘╙◺▊◻┓╱◐┮┇◥◽◛╨◈▙▉◄╧║┸├╩┞▞▩╔╲┞▾△▄┎╈┟╏╂╔▓╉▻▶▷╎╍╴◀◆━◈●║▁▷▉╎◖▮╴◝╊├┪╥━◊┥◀╿▘╓┷┻▜▸◱▞▛┟◀╤┽┘╸╉◐▇◷╦▼┈╕△╟▷╛◉┵╹┫▗◜┩▻╡╁┙╝╞◱◂┪┼◹▥╜╁╰┙◩◎◱┉│▹┬┍┩╶▝▆◉┾┧◵╛╸┨▔╞▗╱◥└┨▞◱┠◠┚┞┉┄◇▨╌┴◁▻●▉◉╺┳╮╰▱▾┨┅▀╆╀◙▄▯▥▸┱▴╽▿┗┿┞┠◴◊┡┢┽┘◫◺╬╼◁▛░▾▖└╪▥▭┨▫▢┨▆╰▰◈┍▔◴█║◢▅┢▄▐╼╝╫▞◚╏▏┿"
  _894a4bbf[475] = "▰╁▐▘┸╃▚◭▛╅▏◗◲▟▀╸┬▻◰◊┘◵▸┅╮▵┄╜┉◺╡┧▶◳╼╝◮┺◄╀┰▿▲╆█╋▂╤◥◬━▿╌◌◵╂▝▇╰▌◧╡═┣╎▔△┞●┩┗▢┟▜┬▾┤◐╁▋▹╡◟╲╁◤▮┅◈┭╅☀╆◝┯╅◵┩◀║◫▷◻╭┉◔╉◦┠◸╶╌═┍╶◯◍◼┡┡◡▐◭━╎◯◬╀▧╋△▛◟◚▟▏▭▂◾┬►▥◒◝◆◀◄┋╫◌◻◎◗┿◌┛►╫┦◇◜◁◤▂◧◻━╩╜┹▱◰▍├▤▷╣◗╞╬┡◱◒◉▫☀◦◁┻┐┇█╼┠◟◗│┖█◍▨╿▏╗◞◉▪▢◅◀┾┠◖┹┣┤▥│┼▯┣◢╰┤◪▩▹┚┇▵╹▪◸◨▉╁▲▿▟◩◸┱╼╮▋┎◩◝▕┌╶┝┯△╟╽◞◩◲┆◂╔◰▹┻▛▫╛╗▼▂▙▸◄▌◚○╗┘▫▏☀╟┄┐╂▁┋╎◽╹╨┌┋◷◹┱◽▲▕▊◧◒╂▦▯◕▃╍►▇◡╝╷▦◐┖☀║┩◊▉◪╻┎╤╣╭╁╌├▪▗╊┞▬◣╗◿┘╸░╨▗◑╇▬┠◯▘┾╈╸╎"
  _894a4bbf[476] = "╼◢┵▐◃┈┙▘╛╶░◜╇┰▓◰◎●┈┖▆◬┗◯┩▻═╒▢┨├▫╘▭╲◇☀┨┕◾┆◝╚┹▃◉▩◓┌▚▸▙◝┦△◖▘▁◠◆┢┙┺▓╇▵┩◐╻◐◻┨┍╪┧◑┧●┬○┌╨◃▉▖┬▷╫╆┺╧▋┟╆◦◢║▘┻┑┖┄╓╾╎◱▰╒◐◈┩║╆┌╠┩┨▪▂╮┆┋╵┚▧╟◴►╺╨▛▝□◦◼┬◭◟╋╟░╃╎◮┲◆║◂║▸◐╡▣▭┉┸◖░▼┤┞▰┕◊▣┵┛▮◩┢▸┐┸╒▉┞▟┈●▁╁╚┯│╞├┡╱◴◟╍☀┇┿┘┰▷╣□┣◠╅▛┧▼╅╧▨╤☀◫╯▻┛╦┒◂╗┙┳▝┏╌┨◩╨◰╳┿╩┷┗▩┾┿▫◫◶▉▔┩┙┵▝▻▄▐┎┚╏┄╿▭╲╘▆┰◱◹┎╈△▼▫╷┩╽╩◒▢▲▿◘╄◹◻┰▇┊◚▸◝▦▘◽◹╪╍┟╔▕▹╆◳▮╘╌╠┩◪▌┞◍◃▏╉◵◍◾▨◠◉┷╛◌▫┭◥╉┵◕▂╣◯╧◼▱◵▆▙┤┯◫▰◴╤╍▏╡▂▜▷║■┹╎┕▒◱╔═◕◄┉"
  _894a4bbf[477] = "◊◛◐▚┫╿▾┯◀╠◸╤◭╜▧▉▤◣◹▄┞▄╯╴┹╫◌┑◷┄┾◿◻▮▷◰◶╋◓◪┶▷▏◹┅▖╻◧┝┙◿┟╻╷╝◥╀◍╬╯╹┹◉▛▬┑│╇╟╩╨╴◜▧▚│◃┡│┓◎┦▾┦▙▹▂╷╮▴┥┱┍╁┑━◹▯◙◖╮┒▴┥╯◣╪◿═╷╼└╷◳◾╗▭▴◇▱╜◺╀◞◌╪►◶┨┕○▌┈▬┅╋┞◥▱┕▌▻║▊◍║━╊◕▒▻◀╏┵╓▙◍╜▸▿▅▜┍▚▙▓╼▪├╩╤▹┦╸┻═┄║◜┆┤╗◶╓┵◶▎┇┹●◠┺◔╘▤◲╿╙◬┯┯┟╪┳▚▦┽▧◧═╫┲┴╺◐┠┕◳▦━╚◈╼╌◬╬━◈◓│▰▾╺┃┇┰═◗┝◢▏◍┊║╳╣▣╨◃┾▆▉▅│━╯◙▃▙◀◼▏◫╎◶╮▊▼◿△╈╆━▲◷┒┃◅└▩◛◊┼◢▫◜▦╀┴┺╇◹▝◥▅╺◠●◈◧◳▥╝◑◓╼║╘┲◮┉┫▵▗┥▒◈╃┥┙╾╏╍▪┩▝▩◘▮▵┟┷▤▤╧▧╟┓◶▧◘◳▦▖▧◔╏▫▯┕◱▏╚┲"
  _894a4bbf[478] = "┴╲◛◪◙┙△┩▦▻▴▄◣═▴◕◗◱▢▀◍▟╾◅▋◕┿┍╙═◴┠▿◌╗◨╕▖▵▸◮╁┡◡◗◻╈┶┾┱◇┙╾╗◀╮┅▧╺┙◪◲╗◗◫▚╯◟◥◍◼┩━▅◗◬┫╳▥◄╙│◨▨◥┑╶╋┫│◱╲▻┨╵╙◡◱┹◗□╤◨▔▓┐┏╆▸▼┵◱▗╚┟┍┑╍╍▆◈▯┭┸╜◙╞╰◺╶╡╚◅▆╊◻□△◩╿╏▿┘╁┩├╓○╃▷┏◈▶╺┋◯▼┏┢┰◫┒┟▄▃◪╹┒▚┕◝╥▕◈╮▽┽◐◻▰▔◗◸◯◽□◇◅┿╃┆▤┃╹◛▥╇┄▌┦╉▻△┨▻╱○◻◞◳▐┍╸╃△◰◡◁╇┧╾╯◓╈┠◰╉┪▚▏■╀◟╄╊◗┦╵◾◖└╵┢▒◥◣◒▧╼▔▅▥◙┭△◑▇┱╇◛█▗╮◢╈□▾▲▚▩◻▌╝╛╾░▰┣◱▦║▁░┍◨┇▋╴┃┏╞┹╽◝┺┆◙┨▖▸▚╘▎╢┝┸◳╙▧▗▴╿▘╀▇┲┣┺╗╲◂▒▻▔╩◹◆▔╔◂╢◖╣▭│▉▩╡╭┚┫┹╟╺◅┢◒╊┻╱▣┙◣▍"
  _894a4bbf[479] = "╵▢◤╭▶┓◙▮◐▒╴◛├╬◢┘┹╡╮░▿◟╸┕╆◠▷◎▣◭▞┅☀┧┼┼░▀▜┭┱╆┖◲◨△◮┣◻┤┖▆┙▸◘▰┷┷▫◮┘◾╛╗┎◣▂┨○┵◄○▙▚╚╎◺◒◰┹╰▶◔◥▟┐▤╋◤┮┍╄╢┕┓◵╲┰┐▘┼╦◭┠◡●▤┬┺╡╔┧◣▨┇◿◥╉▲┽╓╦◤├◿◮◷◄◁╕◼◻┍◙◕◤◑◆┚▬╧◶◤┣▙▸╰◺╲╴◔┯╲▥●◐╝◓┫╳┚□◽◛┠╃◛┴◡◹◌◷□┫◫◹┈┸◩◠╓╍□▕▵╴╷╌△◶┋┪╥╓◖▲◤╻▪┑╒╳▫◤▤■┹╜╷╪▞◦◦▤▿╪═▿╂╚┃▗◾▽┡▁┅╏▆┾▐◰╙╜┠▖▝╉╬╲╔◆┏┽△┋╡▿◊╱▸◯▨◶┬┺╒◫▬▪┥◡┞▍╃◧┥╗┠┘◕╛╬├┌┍▜▆┊┦╻▫╱┲◡┧┐┺╛◕◔▰╞◠▊▆▆┈●▭┥┬╀┻╹╷◉◥◵│◈┎▆┕▓┴◡╔◇◭▅╭┸▩┄┧┵▲◁┢▫◻╟▲┆◘◹╨╷╯╚┲▪◂┷▰▒◕╗╲▁╩┕◶"
  _894a4bbf[480] = "┭╨╿▸◙╾║┑╄▥◃╥◛◾◦┡┯╛╸▋▓┥◫▵▏◪◿┢╻◸◇○◺○╦▭┆╆╎◷◽━▙┣═══┤◯◍◴◘╥◣┙▌╴┗╮┝╟┝▽╇▵┢◁┒╏▂▲□▿┌◫┺○┇┲▶▛◗◮┨◕▜◺┰│▭◙▎◔┟╆▤┠╤━┻▥▒┦┄╖◠║▂┛◼◾┝┊┷┋◚▛┤╹╉┐▫╖◘╨┬◑◭┞┙▦◿╁◜▲┩╍◂┇╮◀◡╀▾┉╯┠╓▟┡┒▉╼├▃□╹┰┞▥◩▫◕▁╩╩◁◑┵▣┫▦◵╺◪╓┟╆◥┙╬◓┨▜◦▹┋╜╚┇►┈◟┠╒▹▨┟╰◯◩┬┌▙▹▔╴╁╍◻◧█┢╸▌◜◚◚◡╯┺◿◵┮◾▋╺◡┧◟╁╹└┥◠◢┖◪╦╏╜╎╸╵╰┈╸┅╫▰└▦╥╲◚▶╹┍┟╸╷╚◝╞┤┼┺◡╰┮╠╉╲├▦▝▇┦┦╢╭◽╽╀▔◊┈╷▓╲┲╾╢╀▧┙┌◙┢┚◔▇▌╱◖┚╘╔┥▐◰▄╰◊█▞╥▣╏┿▕╈◡◘▁▏◴◛┄◺╄◜▆┟┒┞╢┏◘╏┅┽◀┤▉◬╱◡◉►◉╪╫┖"
  _894a4bbf[481] = "╌△├┗┏◇╃◆┨◁●◓┋╎◂┼┮┞◌╧◲◳┺╀◻╤▉╰┽◶╍◅◉▹◍╷◞┷▹╲┷◈◟┰▶┶╶▞┬◄◝╊┲╫├╬◭◓┽◒◽▇▛┵┪▒╲◞┸╁▅╗═▰◆┧╏╷◎┪╒╻▃▄╹◨╚▯╣┏┫┱╍◇└┛▍◅┶┼▲╴▃□▢┩╮╚┇◮┿▱╕◞◖╗◝▫└╒│▪▜◖╰▅◱━╞◎▰▨╕◙╏┙╳┻◁▱◹▍◜◈┘◛╔◎╻╾╓◪◠╱╻╅┣┻▢◠●▁▨▅┾◤▗▓╅╂┽◞▸╫╣╙▲◨▃╺╟╰╾╱◶┳◃┲┻◷▞╤┠○┄◴▅┥╦╁╖▏▔┊┯◣◷╄╀┯▛◒◕▒▗╰◐▘▤┯▋▗╱╣│╳┝◔◒┽┏┅┵▭╺◅┱▬┤╯┄◜▷▶━◊╟▷◅◎◂▐◟┈┛╀◤├◘╻▕┽▴┅◙▱◜▌╺╥◜◍▭◄▭◟▇┼╏╕╞◹◸┑▐▋◄▪╢▾╮╢┻╡┽▂◬◴◴┽▍◻┠▌║◙□▍╶◖╗◦◞┲┛◲▫◲◢┚╟◩▔◥╚┕◽┫◢◙◦┄┷╫◿┰▷▕┙▜╏░┉┽░▇┏╈◮◴┿□▊▖"
  _894a4bbf[482] = "┌▵▸╱◎┋┐╭◬╤╜◻▋╂┨┛┞◁◝┒◹◷╧▕╊╘◳╈╊┙◛╫◮▝◭╈░▒◃╈╤╁┤▇┖╝╣▣◳▛◂▚◶┊▤☀┋▙▥┍◟▇◁╪▩◥┘◊┫┝▹╂◸▟◮▽╼◫▕╶╔▚┧◑░◕◩◨●┌┆┉▅▩▤▛╶▻◘╸╱█▦╸┰▱▟┌◵╍●╇▗◬▹╘╾╁▶◽▸┲▨┯█┏┿◯┭╫┄▙╈┑◥╆┲┍◪╋╵▂▿▊◾◡╡╕▁╮╅╏║◯▔╍◘┨╽╔▉╼◞▚◶╞◹╸┢╯◄┾┉╬┣╁◌▌▧┏▥╗▙┻▘┟△├▓▫┧△╁◯□┘◅╂┯◡▹╀╝╯▆┹◬◴◄╔▵╕▉╆▂◱╠▐┒┝╞▢◣╼╼╲◵◼┤◾┍┴◪◃▐┃╮┖◰◐━┪◗◂┗┤┭┖▅╳▻■▘▦◴▭▶┟▆╂╶◦▬◡▮▊▲╱┐◥╀╷┭┅△║▂▦▢╔◇┣◛▊▨█┺◄▅▊▊╪╞╧┦━╆└┑▅╹╠┈╀▮╶┗▃╩▰┓▃□◊◧┊▪◽▥◙▍┶▯▊◒╦╉◰╴◉┼┐◥▓▦◓◕◄▆▗◖╲◣╵◮╃▒◢◩╭░▯▧┽"
  _894a4bbf[483] = "┌◊╦▣╔╍╌╝▭╷◾╴◔▰◃┊◇═◐┒┶◺╂╺▄╃╤╠▵△◺╁◘┩╶┹┶╖┖╋░▾▓╔┒╕●╭┌┠◧▽▂╏┒┆┲╿┝╘◅▛╭◶◺◴╒◐◜╾┖◬◦◟╖╃▾┩▴▼╮◉▗◃╏◀┟▗┇▜╖▻◡█◵╶╪┓■┌◯┣╦◶┦╨┊┺┏◦◸┋▇╮◔┹◭▿▊◜╣┱┷◷▘▁◭╖◡▁╷╸▄╏◱┈▨▚╢◘┕┸┞┻┙◑╢▤▾╷╇◂┘◲▰┱▖▧┈╅◁┼╠╲┤▅■▬◔▃◯▸◐◮◬▧╖┎┪▐◑┤╁┤╹╧◍┛▶◗┓▔╵╁╭◹╲┨◩┣╬◿╜◝▼┑╵▲┧◌◱┝▷▏╮╼▥◮╁◹┹◦▮◒▰╱☀╢▔┃├◛◻▞◔▞╬╱◌◚▰╨┞╱▆▔╯╎▣╸△▻▁╦◞◞◞┹◺◂◫◐◳◤╣▂▚╶╖╉◠▝◣▍◴╫◜┉┾▭╴╔┏╁━▚╼◟◱◇┖┸┥▸▬●╲▼┰╉┢◒◐◆┒╓◡◓▲▸▼┷▨◕╞▦△┘▖╌┪╈╚◲┋╥◸╨╊◤┆╵╔◡◼┩┑╛╬◗◴▅▷◀╭▤◔╏╡╬┃◧┓┄"
  _894a4bbf[484] = "◉◷◑┒┝◊◓┛▭▌┚┴┑┇△┒■◞▭▟┎┛╅▷┈◂┭◂◊▾▵┩◤╁╱◦╚◈┶┣╤┇▨◯▉╹◌◚◺▇◜╗▛▝┮╢┛▒║╥┬◞╂▜▨▤╦╫┈▢◑▒┈╮▜◅┐◴┦╭╥▮◶◼▇█┆║╀▮▖║◜▐┫╸◭╏┳◍┵┨▔╓▐▵▯╨▯◉╨▤╩╇◩┅┾◊▔◪┩◅◭╤▎┵┝◈◇▻┺╏▟╹◮┻◕◔╘◭┣╶╝▟┠┿◂┄▰▍▁╦△┕▊╚▻╊┼◬┐◈╝▱╆╌◝╄▂◜╉╜▹◈┅◡┝┇╯┟◄▯━◹┙▐◟◳╱╦╧◴▁▢┙╰▊┵▝╧▊◢╋┸╔╝◪▫┹◙┥┬╫◁┞┩◿╫╍╻╏◝▘┲◫▹◬▂┳╧◤▖┡╧┨◚▃◕┣◟╥►▴◑▖◬▇┃◆┍╚◛▁◦◩◶▤◻┮╡┏◓┇┝◖┚▲▂┹╰╜┧╕┭╺┌┢╳╝■►┗━╄◯▤╂╣☀░╊┟◵┸◠┠▦┸╏◣╼═┶╪▹▙┪╁◦▵▴╥◨▔┃╌▤◽▼╎◂╋▘┡◇▬║▶╒╭╡▃┣┎╘┤┕╺╠╾╀┋┱┛██▽▀╬└◢▎◡╓"
  _894a4bbf[485] = "▖▙┾┰┠┘▞◽╄◇◬╕▹▶○╎◵▵╛╖╰▱◍┲▐◌○●╢┼◢◀▐┴▘╗╰╃▛△▤╃┆◐◒┋◂◵◦◎▟◜╦◓◪▀┹╯╆■▂◅▱┌▉▊╌╴┥▴┮▽┳▹╣◊◖┐╹┒▾◎◳▋▙┼┿◯◭●┅▵┬◍◡▎▉═╵◅┞▚◃●▰◢╫△◇╔△╭╖△┌△▵┉╳┻╜╺◀╃◾└☀┫◀┒╞╗◊╢▂◫╬◦◍╫┩▢╪┊╊◊┻◱┥╢◿┮┠╮╡║◀╽╏△■▱╘▔▏╅▐◇◸◸◬▌┐▝┢▾┄▌◮◕◦╂▩◈╂┬▟╁◴►▩┝◜■◜▄┖╒╡◝▥▗◉╄╇╢┌┬◊┟◞╵☀◊■┵◎┤◇◹◜╕◭▕▎◛║┫┏◤╺▌┪╝◨┿▐╵◈╓┺┧◱║▕◪┑▃╾╳▵╌║╷◺▞▷┽╍▗▃┉▞◗◁◘╃╿◸┍◲▃◖◢═◱▻▾◁◛▸◒▟╎┬╌▎▴▮║╇╮◇╃┦┗█▒┉◽┅▞┥▆◰┹╾┵▧╌◛◾▖┑◦▶▷╩┖╎▒┗╻┑╖◆╗▞◰□▮╷┋┽▇┎☀▵│◑▣┺╶╱◾◖◍┸◽╈╇▱◙◠"
  _894a4bbf[486] = "◈┨◷◳╰┱◉╝╟◙▊│░┆◉┲╹◺▅╌╅◦◁◨◵▲▞╯◍┮▊╞┡╉╿□◑┊▌┥▸┐━╏▻═├▅◥┲┝◞┡╺◑◽┺◺▖◮╓◖☀┋▟▌┮┖◭◹◟╎▗▒┈┻◐▭◜▰┑▕╗◡▧▓╻▍╷╒◡◕┇╂▲┈╽┏┶┸◙▆◱┅├┳┴╫▩◤▜▨◼▇▫╰▼◁◜◨◘┧◾╚┈┓▎◖◟┪▝◢╕┒▛▂┍┴◖◮┊┰▏╒▀◦◥┘◮┐╲┨◌╄┿░▙▓╵┺╛◬╥▻┍╽┛◘╘█▓▷◶╴▲╷╚┘┺◂┒┒◝╠┏╗▞◘▿╎┤◎┐◓▵○╺┖┕◤┩┠┦▰◫◣╰►◀║◪▄┮□▪▏○╻►╺▔┴╃◖┮●◼╵╟◠◃╝┡◴◦▸◒▁┆▢◩┝◘┳┌╛╃●▵◖┿╩╇■┹┩◪╠◄╌◿◝┒◀▾┯▰▤╻◒║╅▵◜┋►┙◢◵╡╖┊◼┄╸┨◥╁┴▾◷╽║┾╾◈▄◞◫▁╆◘▖▿┹◶┮╽╕◠└┿┰◣┑▿▲▇┬▍╬◢◟▟╏╷╿◩◪╇┠╨▕◦┊▹┭╲╒░◀◢│╷▙╢◵╼┺▮◹┍┩╎"
  _894a4bbf[487] = "◊◮┤◍╖▇▐▜▴▫┑▭▪◂┄┲◆◍◍╞╤┞○╘░◭●▋╥▞◘├▓╭┯╋╄╳╹▎▚╏╤◬└◐◣◳◒◗◘◠▄┺◫◦╉▪╡▣╝◒┮┃╙▵▪▋▍┉┿▫╇▬╓▟▀┪◲□╕╔┬◕◟╙┬╒▮▴◐◱◃╎◄┺╘◶▖◤┙◼◜△◄┟┫▛╢◍◌┛╫█▝◁◁┩╡┡◻▀◓┍◃◴╻◧█╻╒▂▋▭┯┈┢▋╒╝◿┛╄▤╙╳▫╒▯╈┭┸╠◑┈┼╃╆┠░▲◪┚┸▷╇┏▝◁┖▇╣▂▅◚▻▋╻┽╋╁▓╾┑│◙╟◆╙○◽◄◾┧┡┫╍╨▼╮◽◼╵◖◈╆╰▖┐╁┿╛▊▐◅┷┛╯◤┄▏╼┎▧▮╅┸◙┆◺◅▆╇▬┐╎╸┲┆╼╯╻◝◭╷◽●┧☀╪►╇╡┶◼▙◨◘╞▄◊╛╣☀░╠╃┊◄╺◘▬┭╜╿▴╈╙◔◭┐▻┑◕╮▨◢▩◡┕┏╥╭╎▾┊▢┧▙┸┅◺▞▶╴┪◾╠╉╆╴◫┖◎╩▕◾◐╪┥◫┼╇█╦╹▁◷┊┩△▆◂▮▪╵╾◘◷╒▴╙▵▇┤╈╅┓╻▌◇┰◻◛"
  _894a4bbf[488] = "◓┱◢◐◃╉╮┦▊╞┇┦╋▽┐┽╪▃◲◳╞◲▌◡╃╃╻╖╮┩▋◥▯◰╞╦╔▝▶┗│▹■◣◠▛┒▁▲▧▃◫◚◓╵┄╿╥◼◡◐╷◈╭╁┲╋▭▭▐╣═┧▾┧▒◭┟◢╬●┮║╚▵▯○╽▀╨╭◜◡┒╞┃◠▗┠▀╡┣◨◁╧▚╶◘◝■▀▒┑┊◾▪◖☀▁▄◄╙░╇▵▯╀▓┈╷○┘▻◐╒◙╪▣╮┩┺▖▎▣╏◝◵┾◊╆╬◣┈┇╢╄┎◄▊╟╭┊┳◖◖╱▝▕┴◽▩┚╿╠┌╙┞▜▇┅┢◗╆◜◀◰┣╸◷◰┋━▕▱┒▎▲◘┍▣◂┷▖◝▎╮┊▵□▴△╛╒▭▋◎▻╼▫╊┡┬▤┈◁▇┖◥╤◽━┠◜◑▘▩▘╝◨▄┗▆┧╡◖╠▊▲╇◬┳▼▌▙╝╳╘╂╀╥┌◰◸╡▥┚╔▿◷◠╈┈▉◟▗◟▘╍◪█╗╻▦◿◄▇▹╨◽┵▱┯┷╌╏╫┬┓╰▃◠▽▩╜╞◈┌◃▅▢╕▣□◡◻◧┹┹┤╲╘┤┇┴┻▿╔◤◧┸┅━┖▲╮▋▯◅▿╝◕◕┼▿▒▵┥┴┇▤▝◓┦┦"
  _894a4bbf[489] = "◨┸╤┑╛◎┞┏◞┃┦▍┅▖▦▫▓╡╥▊▘▉╺┦◇█◟┹◒┵┾▱╵┼╾▙▀┹┒╰▨◴┥┨┿┛┉╥┱╉▌▝▄┻╧◆┍▛┟▞◙┽▭╭▮◨◞▉┖▽▷▟◬◱┓▞┊◳╮▲╢▴┋┫◴│╮╾▞╻╇┸▽◡┒┌└┐╥◸╚┵▔┄┻╕╄◲┢╢○◆◟╢◽▵◼○▸◵╩▦◌▫▋◪▔┏┠╤╣▎┲▱┼┦╒▲╙◍▱◑▁┨┣◦◥◧╈◴▯◨═◌┉▄□◌▧┐▏◯┗◳▌┎▦◎◲╦╽╊╨╞▛╇◁╸◙┽▬█▄╺╫┿▩│╿◻▣┩◓◇┒○├╒▧□╻┰◤◯╩▫┡◁◪┒┅▏▟◩▓▽┱▦◎┅┋╉◅◄╮▣┾━◁▛◒╦◻╞┓▬◪╩╖▘╖◢▛▘◰◳╵╲◪╯┣▼◊╵╬▵◴┘┟◧▴┲◲◨◕◅╮┟◄◯┥◥┕┱┡▋╺╀◒┧▘╆╈◭╳┏╶║◧┏▗╓╣◕▽╭┢◯╰☀╿┬┳┼◄◸┅◫▬▶▝│▲▿◻┘▸╥◴╝╀▘╿▲◂◔╣▏▥╉╒◙╂╰▵◀◽○┧◊┍┏╩◻╝◒▬┮┲▂▭┩◰▴"
  _894a4bbf[490] = "▚┥○┋┮╹◾╋▂═◯╼╘╠◁◸┇╥╜☀▛◕▸◴┯╧╜┨▽═◃▜▾◞◫◢╱┙╡▾┋┗╭▏╌┉◻▚▬▸▪▾☀◢╵█┫◑▇╄┍▹┅┚◵┘┯┩╛◙◲╕╁┻│╏┖▲▮▽┙┦┍▔╔┿└╌◨◀╘┾╱◭┸▌▅╴▣▻▜╤▽╮▵▇╁┒◿◸┤◠┵◱┶☀╁┑◼▅▮╄▋▲┺▙▒▧┓╞┿▉╜┱▘◟◨▄▉●▭┉◰◐◸◒┶┙┡◡╵┠┫┡●►▂╁◃╿╰▌◫┙◚▧◝╫╈◆╏┦└▁▖△◡◦▓▶┫☀┉◕╈╎►╤╳╮☀┠┾┻▢◺╷◛▦▾▪◉◠◦┕█┯◟╭▛┠╛◔◸◇╗◵╎▟◥☀◑┫▶◤◠◐╴┑▞╯△┘┱┥◠╵╁║▨◊╃◷┃┆╓┗━╹◽◈╏◘▓┅◓┩╬▟│◬▔▝◯◳╉┺╱◟╹▮┗○╤▮│▐◌┶┉▽┉╲┯┓◪▁┹╡▥▅┕┎▙▘◢╊▾▫╟╃◒▹┈┅◝╠▂▌◼◾◟▀╀◚◼◐╔▁◄▅╫┲┘╝┕└◌┈│╾┟╯┦◘┕◠╎▯▟▌▗┲╽◊◯▬▓◀◸╯╖┩░"
  _894a4bbf[491] = "▮╷╩╱◭▜▝▛▎▱┼═╊◲◵▬◕┭╫┲╎▲▪┛▇◭◵╼┹╛◇▋▣╒┍▁▆┲╵▨◿◶╤◢┴┩▭◆┈┈▜━╢┫╕╞▓┩╹◽┟◴┪▀╁╡┽┛┧╴┘▿▛┚╯◝┲┕╾▪◲◬▇◈┭●┩◴▓◣◆├╈▕┶╀╪┮╄╂◮▿┸┸☀╏┗╚▢▰▾▼╘▶┛╛╰■╖┇▍△◨┥┘◾●└┱┌◗◒╟┰◛◫╝◬║◾┌▗▮┙◍◥┄┺◊◼▤╻╿┠☀┥●◡◠╗┐◪◉╥▄◲▁◃▨▊╄◵◎▯▣▆▂╍┣▱╒╶┞┇▨┧▍╥▕▗╥▧╻┋╙┛╁◛◤┲◼▭▷╿◝▯╧╥▹▇╲╆◶▮▸▖╤◀▆┩▿▓▭▏╭╍┘┨┯┣◰└◨┠▯╌▜┺◀◎▁◧┴╒╥┷◳╕◬╬◴◃╓┝╫┵▽◁┠▅◯╯╋▲▶╟▾╒◷╌▪◹▊╿▩▫╁◞▢╪▐┃▎◳◼▇╇▦▥▕▄╫╬┬▬╸┻◶┲◰┨╻╧◤▬░◽┢┶◇▄▲◎┛◼▱╱╕╟▒◚▘◁▸┴■□┤▴▐▊◉╓┷◟┦╸┮◆◣╈┬◁┮◁◩╪◒╝╁╳┛◳┙"
  _894a4bbf[492] = "┋◳◓◔◩╠◸╹┅▙◎├┓┭▏╿┦╽┆┇▙◱▎╜╡▞┬╵╢┪◠╧┺┌┇╠┳░█◅┎◠╎╪╔◻┩▰◕╧┟┋╬╊■╺▁┨◪┥┋▯▲◦╓◴◧┟△◶◨▏◳┊●▼╠◕▷░▔┾┐◟◽▕┝◫┒▢◦┝▱▄┎▼╢◰◴╅┌╁◨◾◦╇╇╡◤┠▄╎▍┘╭◰└┠╉┵■▓┻◦▊▄╁▂►▅╀┴┹◍┕╉◲┝▱┉╰┩▜╉┎▆▥╞◱┍╯┐╷▜┼┆┏▄◲◽┎└╤▼▌╸╱━▮┫╀◒◰╅◢●┼▒▲◻┅◈◶▷═╰◎◼▀┽▷▁╖┘╺▘┾╷┈◄┞■╳○◿◄◮▗▘╮╀◯┶┖┊▩▘▣▎◺┄╁┿┗┐◫◈◅┣▖╸▓┕╱△┒▜┽◞◍▉▀┮◫◈△╅▯◊◶◳┎┟┝▶╶║╛┏┭○┒╇┴┌╾▫▧┤▛▯◓◔◾╕◪◳┣▝╛╂┢◺╆◷╷▽◇╚┬■▌▅▌◫▦▕▓▷╽◈◣╯╆◃▀┃◹╀▍◅◶╿┼┰◮┚┴┨◳┊▚☀◅◑╸◢▤▫┯▗◨▻╄┍◞└▞┲◅╋▛◈◍╯◣▧▮◦▽◐▐◒░"
  _894a4bbf[493] = "◧▕┫╾╭┌┻┞◦╏◼╵◆╮╱▽┢┊╋◀┧╙╍╣▰◣╨╊┳┓◜▧▃╏▽◊▱═▋◍┭▿◺◺┑▎┰╕┑┋▮◔╄┡╰╁╥╱▆▚╕┴╸◶▅╌┼╆╦╒┡◠▋▫◜┫▣╭△╤◽◘╴◸▦◪┼◇┵╙◳╏╈▼◝╮▭▯╣╤◎┹┴►▖◛◇┷▶◡▛▼●◲┵┵◶╞▓▭╿╋◻▆┰┊●▨┾▲▇▅┯◟├▚▅╝╌▓◡◶▅◞┻◙┸◎╁┹┻▶╺◰▏╘╍┊╺┾◫╁◙┑▬┷╩╫▪▩▍╪╊▂╷╪▒◼◈╚╰◌△▋◭┓▒◞▭┊▭╃╳┾◬┨◴┗◥╕╼◩┗━▨╼◍┯┙◡╯╪╞╇◿▓◞╮┮┃═╻▜▣╩◽┎╇◶╛┉▟┘◊▝◹▼╓╍▜╸◭┧┫◶▟├╋◤►╲┵╻▶┅◀┆┇▅┟║▴╥┋╢┙□◨◻▵◉┝╎┠┑┼╆◇╯▖◀▤╚┫┥╕▛▭┎◵▲▷◴▓┇╬◄◇┾▟╅▛┟╠┤┏▁▮╢◪▽◡┴▱◤◜◜╟▿▌◌┊▒◢▬╟╗╘◅▔╙◅◻◖◤▏◐╘┐▼▮►▾╼└◍┌△┪●▇▛╓◮"
  _894a4bbf[494] = "◢╸╍◑▆┿╔╍▸▵◡┷┗┨╕╩▬◝◫╔◪┴▧▞◣◁□▟╸◫◭▇◫▮○┎╢◚║◺┭□╕◌╆▆╄┣►╄△╞▮◓◆╱┟▷╥┿▵╅◄▏▱●◘▜▏╕┒┕┩▱┩▵╰◣═┇├╤▤╂▓╽╝◧┚╺▊╯◍◮◥╏◽▏◢╬◱╛◙▫╝◀┙▎┳▓┧△◓◦┐▞╋╗▶┿◜▉╞◯▽┷▹╋◝╬┡◝◜┱╂╉▎█╼┺╀▨┻╾●◻▐◱┺◾╉▏┝┆┷▌╍◁┖┿┶┈▞▪▙╕▣▿╙╮┗┹▶◐▬╏┍◟╒▱┻◛┋◺◞◟╼◢╗☀◕╥║┳░◒◐╲┌◉▥◺►┈╂☀▂●╜◵┩╎╧┅╹◔▗└┕◼═◉╝◤┃╔╋▰◸◄▴╧┱╧┡☀◅◷┠▕◮╥◂┾◁╜◥◃◺┬◰┄▊╍┱╛╄◁╔▗▇┧┦◯┡┉━╌◠╱╛▗▵┒▼┕▋█●▏▣◱┩▷◟█◵▤◆╲►▣╲┑╤◫╄◥◵┢╇▵└◀▸┼▼▔╃▹▢◥◵┵◈◚▬◈╾▤▞║◝▞◉▫▹◡╩┭▂╙┘◊╴▍┋▓◦╽╜┥▨┵┘▥╈┪╽┋◎▍▚▉"
  _894a4bbf[495] = "□╻▂┻▒┳╯◥◊┴┕◊╊╝◘╀▴▶┶◺▚◃▥▾┡┥╌┕◃┠◡╹△┟▦┦╤┥◾▕◁◈┇┺┓◮╍○◍╗┍╣▬◴▌┤┺╸╌┤▮▏▕┈▆╧┬▓╈╳▻╨┚◊┯▪┈┋◒◄╌▬◫┲┦╴▭╮▵◴▎┼┧◌╧╣┵╭▟◹▅▜◐┈╻╲╟┖┴╜┙▔╴╳◳╠◵╀▘┩▎┵┰━▟◃◻◎┝◄▿►▨█◥┞◥▼◯▓╢┆└╞╢▵╶┑┽╡▄◖▛╨┐┋█╒╛╜◶╧◓╗◟╌╔◯▽┹╅▨┌╵╼▵╜□┙░┾▘┨┤╾◃┋╜▸▎○┓┳┦┮◽▟◤╍┐╈▋█►▴▞╪◥╆╔┖▙◵╣┊◅┷◸◟╿◬◐▻▔▝┴╬◜◠◑┧◄▆╦◜◲◣╬━▎╳◳▜◜◃╧┸╕╝◲◤┤━┏╛┏╉▩╁◰╰◷▶◓╡┬▖◙░○▣◱┺◞╡┣▙╊◌◇┰╻▒┫◳╽┼╮┥◳╁☀▶┈┬◕╍┝┯▅╍╽◺╕┋▇◍◆◫◀┐┃╬╠┝◬▛┇╾┨◬█┋╆◘▰╮▰╤◒▋┛╻┓◺┏╮╛▪▱┑▜┞◈○▝█▒◞╶▘┄┦▪"
  _894a4bbf[496] = "║▞┫◞┌◨╭┝╜◪▦◇◟◓╄█◾▙▫◍◍▓┽▋▴▓▩◴▊◐╔▄┰◐═┹◲║▖▎╨┞◺◝◢◬╁┕▸☀▔◫╪╴▂▔▜◈┝╕┢╞▊┱╄▭┞◗◒╢◺◌◌┍◷◢◃╜◌┙━┳▎┆┺└▷▉▞╯┴◔┸▦╀◕╡┘╟╒◺╰┄▥╂╀◜◈▲◚┨◾◫◲▿╶◌═╍╬╽△┅┉◗┷▎┢╈┦▔▲◾╴━◢◶┚┨◝◜◱┨┤╳┊◢╂┵◽╺┘╔◳╰╩◄◪▕┨╒◢●┧┾╠▅┫┣◸►◢╇╢╇╂█╫▎◄▾┷┘╺◉▘◥╎▭╼◒╔◃◃┟┣█┒┄┿◎◎▤┰╾△◐◿╋┰▐┎◿▽▼╊╈◒◐▆◗▙▭╬▓◡▆◌◑║▮┮╵┚◸┕┅╣▆▵┢╮╄╮┝┼◯┆◀╖┐▸┓▝┕▶▾┫┅╙└┙◲┕╅◞╊◸○▷┯▄╤╮▬▫┃╩▽▚▲╬▇┸▌┉▆┧┅●╩▛◑◌◱╱┺┢◈▃╲┹┳◍╳╶▂┒◣◫┺╋◀╤╝╀━═╿┝╁┺◯┄┌▰◐◱■◪╸╋◰┰╢▍╨╗▐╩┈▻╳◁┟┶╋◭┡╸◵▌╗◱"
  _894a4bbf[497] = "╁◝╶┴╳╫╖━▔▉▻◫▔◠╃┋▵►┟◹│╎◸◳◙╅╬╨◙▶┌█╬▮◀◖◂◾◹┳┣┡┴◦╇▘┴╫◗╾◠╣┍┱▥┐▮▫┌┹╰┞▐◨╜┗┭╊□▛◵╛◎┺╡▥╾┥◢■▤╏▜◥┓◛▪▝┛╅▨◢▉▔◨┿┳◞┭╞◧▎╔▟╭╛▘└╩╽◦▘▆▞◸┏◷◝╅◁▏┻◒┆╓◪└◩◕┝╴╖┾├◄☀┅◰◇╎▨╞▛▋△◇▐┃╠┅├╍┹├╔╊╘▙▦▾╊◬◚┃▣◲┭┖▰┉┇╹╇◻◜╯╟┅▔▞◶╭┅╪╨┒◁╴┡▒╬▬┺◷▾◯◰║╶╿┟☀╕▕╖╽◨▔▞┮┰◮╣═┒▆╞◫╹◳▸┳◗╫▔┐┙◓╝└○◫╌▌▴╊╹╣╎╂┅┷┌┉◡┋╽▲╊▨┒╵╷▔◡◰◖┻┇╹═┪▥╵▤╗┲▎╶╅◭┓▎▌╷┉▮╛═╔╵◯◈▍▔╽◯┺┹┴╙■╎▣◭┣◤┳╺▻┾╜▵▶┇┥│►◴▸╘╛▭◶◠◵┄▝▕╨┻┄┹╻╌┗┦▱□◸┭◄◬▁▍┿╚▦┖▯┘▚┧◃┻◼╠┹┒▬╻┾▐╦"
  _894a4bbf[498] = "╝▽◥▽╉║◝╓▋┤▖▮╥◳┖▪◻├▙╲▆◣▸┕■▴╋◨►◍▪▘┓╣▚┸▽┼┠▛▒╍╺▉╟┅▼┼╥╪┗◔▭◉▖◡┘◍◁┦◨◻└╤┕╀┋▤┺┸◿┓┝◽┵◮◡◈╃◅◼┤◹╼▔◂╥┏◘╰╫◒┚╏┩●┱◡╀╌╘┗┊◞┵╖┢◀╦◢╲╹▓╌◾╞┏◫╪◉╜◯╢▏╩◉▅▂┶◲▕▴┫▸◄╖╖┞◎┫▮◃┍┾┮△◱☀▦┩◇◎◕┲◵┦┵╩┴┖▱┊◗┍▎╨●╤╂▥▊▿◴┥◒┭◩┺◅▣┇╂◉╽┪┈▊╉╻╹◑╇╵┢▝▼◄╜◖╃◅▅◃◃┌┘╬┳▪◞◥┇▧◓▒▹╓▖┞╌▟▅◉░◠▂┌┊┼▙╥▆╠◤╫╭□▅◍┾◼◲╕▣┽▛□╶┝╟▟┦▎▰┡╷└╁╪▟┳┿◁┲╢▏▢◪▏┌┯╦┽╎╇▅╄╄◃▜◱▮╊▀░┙┝▬◖╈◻╋╴╫▄╟◠═╿┠◠┎┚╶┋┻◭▩▭┿╲◧◸┏╾└█┗╵◍◕├◢┸▐▒◅┑◄┏▄━┏╺╗┬╨◎│╮╚┨▞◪◵▂◷◬┇╞◱◑╀◟"
  _894a4bbf[499] = "┿┚╫▷╓╪┕▞┶┰┴╆▨╙◿▐▖▏◍╒┪┥▇╤╕╚╵▫━╮╒┥╼╨┩◗┞┺▤▥◶◍╆┢▉▚●╒◴▒║┦╉◿▩◱╜┄▘┻┄┟▲┙☀█╾╨╏╫┆┇▦┵▢┠┙┽▽▹▪◐┫◭▲┚▘▷▩╙┶╎╸╜╍◎◴◞◱┦┚┞╹◖╘╫╴┬▸╱◉▚╸◶┫╖╣┩◴╣█▵┲△╰┷◭▞╕┪▀╒┞◹╶▜┺▃┇╳△▵╮╖╊╙▒┫◑┌◴╳▲▩┩┟◚█╾┕▌┷◍╲▋│╣┗▤╁╬○┶▯╞◻◹◱┟└▂╅╵◚┲◎▿╔◶▎◻▍◽▞◮◄▇╹◥▼┦╹┤▖○┢◫▚◹▽◊◰◌┌◘◃▗┻▰┭╜▤╭◩▶▰╄◶▌┏▃◔┰▋▩▚╝┢◟◫◧◷┨├└►◊┋▼┛◒▖◬┩▰┆╮◣┶◀╺╞┗┎▓┵┵╚◡▖╯▃┯╉▖▔┬┾◗◮╼▛◌╊▮◲╅▤╗╜╩╜╍┘╳◔╳○╈◧┏┄┤◳┃┞▮▚▓╕╪┒▋╘○┹◂╰┗╭▪╣▘▟▟╜┽◀◇┏◬╠│┝△▬▱◄╧◸╛▒▁▃╎└└▩◔▭╅┨╒▐"
  _894a4bbf[500] = "▰╺╊┨┬┆╰╒╝╿╖▉┒▂▹═╥┒◱╱┩╀▩┺▝┗╷┡┖◎◗╕┷◟◯║├┞▙║▞◕◁┼◎▧┲┍▶◰╓╶◩╳═▔╴╥╱╧◗◼▬┢╩▧╺╕┘◾╘▞▟┯┭╜░┹▻╫▥◻╗╔◣◊◠╔▕╯┋┙╍╌╦◴◎▝▀┉╌◑╯▪┴╞◑◅△◉╚┩▥▛▇╏┟◊◾●◡╢╺╏◈▒╽┬▧▰◒◂╍◲┕┉┾■◱▼▭▗╶░┃┹┚╌┶▔┆┩▛┠┪▌└◫┼◅◨▅▎┍╤▏◽▶▍◼╍┾◉┇▶▛┑◖╁╚◄╧◆◵▦▜┙◚▞▧╇◰╉┆◜╂▋┩◺┤▵▥╒┭╾╩┢▯◜▏┇◂◕◬╞┈▪◂○▕◷┋▚◸▅▓┣▼┭┈▛╥▿▸◛▣◴╡○▯╯▔▬┥◞╢▖▆┒┘▮◄╟◙┕◦◡┑╰┺┸◬▁┕╞▜▊▝◝╁╻┿╫◐◅┤┌┒┷▤◶▢▻┊◽┒┾▪╧▉╡╣┼┪●●║╙◸╬◊║▖▟▔┤╂▴┊╹┯┷◺◢┛┶▓┫▓╅┲◒┣◡◚┹┣▎▌╟▘▁┫◰┣╕▭◥╝▇░◌╊◟◣╒╪◴▉╿┰◕▵◪"
  _894a4bbf[501] = "◺┉╤┐◦▋┌┩┹◩▝┐◞◨◺◡▦╊╬◉█◍┫┑┡◡▛┙┝▝┶┗◖◒┎┪╽╙┕◞┏┴▤▾╨┞△▀┭╶┿╶┙◠┉▥◹╧┹◩◭▞◣◹╋◆▀▤◪┦═▁◗☀◆▖╉▁▐░┒╡▆▮╘◦◫▿┉◯╺┦◫▂◙╡┴┎◺▩▬┸▙◆┯◍◕╛╤┤╡▓◭┵╜┛◼▓┺▁◃┸▕╒◜┈╁◊◘┗┘▾┌╎◑╭▹╒╠▼╠▫╙□▎╻◀◼▣▽◬▴▀║◠◰◖╍■┮┅╺╅╺┈╺╬▗╿╧╯◶╮◑┌▒┧◒◿▽╴▀╧╫┽├╪◉┋┃▒┫╼◆┩▘▾◍◪┦╄▷▎▆╶┨┳├◥◒┥╖◰┹▼╶▻┎▚┼◱╖╼◤╘┭◽╽╔╳▲╈┩╚┹▴╏┊◥╨▒▃◣▲◬█◓◽▢◞┅╴◣◾┄◦●┄┠◑▁█┣●┎▆╣┤▦┳╯◂◐┱┎◛┗◽◰╷▊┝▪◿◿▫┙▏◳╩▦╟┉┮┯┝┞▾┍╁┓┘◊╹▼╵╚□◧╶╥╫▱▿╠▐╫┩╒╢◚┚◒┪▐┯┅◷◾◺▄┭┋▊○┷▊◊▱╲┡▫◛▦▏└╋│┭■◈◠▓╓"
  _894a4bbf[502] = "▚╔╘┹╙┱◝╻╍◦◣▥╺╿╋╱┛▜◎┾▻┺▶╟◡▞┶▭▽▶▤▖│┶▩○◫┲◀◫└┖┅╼╾╣▌◹╾┾▹○▮╒┹┥┕▙▶◃◗◥╞╳◸◩╧╔┉┓◬╞◛◾╄╧▖╭▥◩╸◑┟┹└▪┅╱░╨╧┽◹▱◒▪◍▽┠┑◯◼▪┌◬┄╉╟▬┺┿○◄╫┟◥◂▎◍▻┅│◖╫╕╼◴┻┄┯▹┡◇◷┗┾┺▗╋▂◡◅▂┱▤┗◘╋◢▌▀╯┑▔╅╅◸╺┾┏◧▍◣╭►▵┆╥◧◱▨▇◸┖┻▞▀╔◣╣◝┪┏◾▏◓╭╱╔▽▲▔◀┄◲▞▹▿╄┸┒◄╺◆┠◄┴┰□▆┣◲▦◹▪╂╆◑┢▿◺╵◄┄▭┵◴▢╤◽╨▛═┐┴▒╫▮╲◌╬▁╉╣▅□┭╁╶┲◳┠◕◱▋┌╂◮╮╝◈◨┷▕┐◪▆◓╗┐▧┷○▭╷┾╛├◞╴▶◩╡◃┺╫▗╻┸▁▾▴╜▴╀◿◾╥▤▱┫┃┑┸▭┻▮◦┗╵▞┝┃╔▭◳╗◚▊▨╆◡╝▬╏┒☀◳▮┢┘◯┴◅╱╳▞▐▘◗╬╕▏┳◈▗╀◠▏┺◍╠╯▛"
  _894a4bbf[503] = "◷╃▒☀▒▟│╶◾◷▲╃┮╭┍◘╎◠┬┥║◕┨┟▝┬┫▥┰╦▎╝┱◀┻◚▒◜▟│┼┿▿╕◤└▛◅╱╽△┦╁◰╹◘▨┏◥◆◰╤▤┑◲╞╚╱◄◰◊┞╳◀╨▷◗┹┒╿◅╟╒┵○┋┥╬╦◶╾┊◡╡◢▮╔╾◝┫┠◮▷▌◢▾┼▔┆◂◐◽▯◸┟└┌■╽╈╧◛┺┕╶┐▚◇◀╓╺┨┳▣◂◑▍◦▇░◒◨└╶╄▋◗├▁▄◤┶◄╀┨◈▬◙╨┅┏▱▫┍┛◇◡▚▒╷┋◲┼┠◉▇╊┸╫▯╈┎◭╛☀▇╓╜┳◡╞┝╬◄◂╚╠┯▫╒▗▫▸╄▌╏┳╌◮☀╭▰▋▲◛▎◡▹┢◽╸╭┫╒▂║╛▥▪┙◽╄▢▴┗▋▕┇▢▮◓╧◙┈►┡◙╒┪┶▗┖╍╅┴┤◨◜△╣◱◺▓▔┘►◨▉╄╙┸╮━▝▵▛═┑┏╅▶╂┛┇◻▢▰◢╊◟┩▣◑▿◖┗┲◮┅╺╺◥▎◮┯╿▽┐◫◶◰┐├━┲╹▉┥▶◺▫▐┥◮▶▞▘▯◼▛▾┑└◖▸◦▂◈◮◛◌┪┏╨┑╝▭△┵◝┊╳▰╸"
  _894a4bbf[504] = "▀╬┗◯◅┤▵▤┠◷▪▛╸╌┒┑◶┗┨│┶┋╂╌▜▕▂▲◖╜╪╲◛▢┒┠▥◤╖┚◧═▃◫▀╆┉◀▢╖╜╧╡◿╄▻╱▚◈◅┉┗▕╗◄◜┭◊╼┱◲▮◥┗╷▪◊┿▬┊◅▁◭╮▫╽╏┸╷◥╂◱╬◜┙◲◵┠▤╱┻╟◨┑┤╵▥║▫┵◯◃▰▫├╗╎◡◶┧╯┖┻▭▦▚◙◩◬▙◚▦┋╦▜┻┘┡◮░╋┚╓┌◔┺◌☀┙╗┣◕◰▋┘▪└╕╵╰▎▨▻╭╛╵▍◼┘═▖┨╭╳┩╃▨╄◠◯╚╝╈┙╩▟┝┮◁▩┛▕▃╸▽╾┻╳╴┑▭◎┕"
local s = table.concat(_894a4bbf)
_894a4bbf = nil
local _d5545383 = #s / 3
local function _c9de3f41(i)
  local o = (i - 1) * 3
  local b1, b2, b3 = string.byte(s, o + 1, o + 3)
  return ((b1 % 16) * 4096 + (b2 % 64) * 64 + (b3 % 64)) - 0x2501
end
local _4819ecb9 = 0
for i = 1, _d5545383 do _4819ecb9 = (_4819ecb9 * 149 + _c9de3f41(i)) % 2147483647 end
if _4819ecb9 ~= 357780762 then error("bad loader") end
local _25ee189d = _ef3cf7e5(_a1bee22a("p", 22878, 0), 47)
local _36906dfe, _39d7af2d = 0, 0
local function _dbe11c10()
  _36906dfe = _36906dfe + 1
  local b = (_c9de3f41(_36906dfe) - (_36906dfe % 239)) % 256
  local a = math.floor(b / 16) + (b % 16) * 16
  local p = bx(bx(a, _25ee189d()), _39d7af2d)
  _39d7af2d = p
  return p
end
local function _0e65437b()
  local val, sh = 0, 1
  while true do
    local b = _dbe11c10()
    val = val + (b % 128) * sh
    if b < 128 then break end
    sh = sh * 128
  end
  return val
end
local _5652191c = {[0]=1,[1]=1,[2]=1,[3]=2,[4]=2,[5]=2,[6]=2,[7]=2,[8]=2,[9]=1,[10]=2,[11]=2,[12]=2,[13]=2,[14]=3,[15]=3,[16]=3,[17]=3,[18]=3,[19]=2,[20]=1,[21]=3,[22]=3,[23]=2,[24]=2,[25]=1,[26]=2,[27]=2,[28]=2,[29]=3,[30]=3,[31]=3,[32]=3,[33]=3,[34]=3,[35]=3,[36]=3,[37]=3,[38]=3,[39]=3,[40]=3,[41]=3,[42]=2,[43]=2,[44]=2,[45]=2}
local _7e776c7e = _0e65437b()
local _20b1c54b = bx(_0e65437b(), 440)
local _b505682f = {}
for pi = 0, _7e776c7e - 1 do
  local p = {}
  p._394f7335 = _0e65437b()
  p._547cfa66 = _dbe11c10()
  p._e9b5d6af = _0e65437b()
  p._a8e309d2 = _0e65437b()
  p._d93669e2 = _0e65437b()
  local opSeed = _57a00403("o", pi, 0)
  local _83940db5 = {}
  for i = 0, 255 do _83940db5[i] = i end
  local _6a0cd410 = _fccd75de(opSeed)
  for i = 255, 1, -1 do local j = _6a0cd410(i + 1) _83940db5[i], _83940db5[j] = _83940db5[j], _83940db5[i] end
  local _88de11e5 = {}
  for c = 0, 255 do _88de11e5[_83940db5[c]] = c end
  local _304ff2d0 = _fccd75de(_57a00403("m", pi, 0))
  local nc = _0e65437b()
  local _b8459bb5 = {}
  for k = 0, nc - 1 do
    local _d4dbd239 = _dbe11c10()
    if _d4dbd239 == 0 or _d4dbd239 == 1 then
      local _9f80fd37 = _0e65437b()
      local t = {}
      for j = 1, _9f80fd37 do t[j] = _2b420219[_dbe11c10()] end
      _b8459bb5[k] = {_d4dbd239, table.concat(t)}
    elseif _d4dbd239 == 2 then _b8459bb5[k] = {2, ""}
    elseif _d4dbd239 == 3 then _b8459bb5[k] = {3, ""}
    else _b8459bb5[k] = {4, ""} end
  end
  local ni = _0e65437b()
  local _e0d4ca9a = nil
  local _4637a658 = _fccd75de(_57a00403("r", pi, 0))
  
  local _eab962f5 = {}
  for i = 1, ni do
    local _ce665724 = {}
    local _aab12be5 = _88de11e5[_0e65437b()]
    _ce665724[1] = _aab12be5
    local ar = _5652191c[_aab12be5] or 0
    for k = 1, ar do _ce665724[k + 1] = bx(_0e65437b(), _304ff2d0(32768)) end
    if _aab12be5 == 21 then
      local _c3f34985 = _ce665724[4]
      for k = 1, _c3f34985 * 2 do _ce665724[4 + k] = bx(_0e65437b(), _304ff2d0(32768)) end
    end
    _eab962f5[i] = _ce665724
  end
  p._eab962f5 = _eab962f5
  p._b8459bb5 = _b8459bb5
  p._f870cd5f = {}
  p._e0d4ca9a = _e0d4ca9a
  p.n = ni
  local _741b2f88 = {}
  local _0eb81c6a = math.ceil(ni / 64)
  for q = 1, _0eb81c6a do
    local acc = 0
    local a0 = (q - 1) * 64 + 1
    local a1 = q * 64
    if a1 > ni then a1 = ni end
    for ii = a0, a1 do
      local ins2 = _eab962f5[ii]
      local v = 0
      for j = 1, #ins2 do v = (v * 149 + ins2[j]) % 2147483647 end
      acc = (acc * 149 + v) % 2147483647
    end
    _741b2f88[q] = acc
  end
  p._741b2f88 = _741b2f88
  p._0eb81c6a = _0eb81c6a
  _b505682f[pi] = p
end
local nLoc = _0e65437b()
local nIns = _0e65437b()
local prog = {}
for i = 1, nIns do
  local _7827ad62 = _dbe11c10()
  local arg = 0
  if _7827ad62 == 0 or _7827ad62 == 10 or _7827ad62 == 11 or _7827ad62 == 12 or _7827ad62 == 15 or _7827ad62 == 16 then
    arg = _0e65437b()
  elseif _7827ad62 == 1 then
    local l = _0e65437b()
    local t = {}
    for j = 1, l do t[j] = _2b420219[_dbe11c10()] end
    arg = table.concat(t)
  end
  prog[i] = {_7827ad62, arg}
end
local _2db0f8e5, st, out = {}, {}, {}
local sp, _293d753b = 0, 1
while _293d753b <= nIns do
  local _ce665724 = prog[_293d753b]
  local _7827ad62 = _ce665724[1]
  _293d753b = _293d753b + 1
  if _7827ad62 == 0 then sp = sp + 1 st[sp] = _ce665724[2]
  elseif _7827ad62 == 1 then sp = sp + 1 st[sp] = _ce665724[2]
  elseif _7827ad62 == 2 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a + b
  elseif _7827ad62 == 3 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a - b
  elseif _7827ad62 == 4 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a * b
  elseif _7827ad62 == 5 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a % b
  elseif _7827ad62 == 6 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = bx(a, b)
  elseif _7827ad62 == 7 then sp = sp + 1 st[sp] = st[sp - 1]
  elseif _7827ad62 == 8 then st[sp], st[sp - 1] = st[sp - 1], st[sp]
  elseif _7827ad62 == 9 then sp = sp - 1
  elseif _7827ad62 == 10 then _293d753b = _ce665724[2]
  elseif _7827ad62 == 11 then local v = st[sp] sp = sp - 1 if not v then _293d753b = _ce665724[2] end
  elseif _7827ad62 == 12 then local v = st[sp] sp = sp - 1 if v then _293d753b = _ce665724[2] end
  elseif _7827ad62 == 13 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a < b
  elseif _7827ad62 == 14 then local b = st[sp] sp = sp - 1 local a = st[sp] st[sp] = a == b
  elseif _7827ad62 == 15 then sp = sp + 1 st[sp] = _2db0f8e5[_ce665724[2]]
  elseif _7827ad62 == 16 then _2db0f8e5[_ce665724[2]] = st[sp] sp = sp - 1
  elseif _7827ad62 == 17 then st[sp] = string.char(st[sp])
  elseif _7827ad62 == 18 then out[#out + 1] = st[sp] sp = sp - 1
  elseif _7827ad62 == 19 then local i = st[sp] sp = sp - 1 local s2 = st[sp] st[sp] = string.byte(s2, i)
  elseif _7827ad62 == 20 then break
  else error("bad vm") end
end
local _3e57a41f = table.concat(out)
prog = nil
out = nil
local _c5169b75 = loadstring(_3e57a41f)
if not _c5169b75 then error("bad runtime") end
_3e57a41f = nil
local _373500b2 = _c5169b75(_b505682f, _d799906d, _2b420219, _31faf2a7, bx, _1b54cdaa, unpack, _accd2a6c, _ae2090ec, _ef3cf7e5, _a1bee22a)
return _373500b2(_20b1c54b, {}, ...)
]=====]

local function loadChunk(src, name)
    local fn, err = loadstring(src, name)
    if not fn then error("[" .. name .. "] " .. tostring(err)) end
    return fn
end

local Patriot = loadChunk(UI_SRC, "PatriotUi")()
local License = loadChunk(LICENSE_SRC, "patriot-license")()

Patriot.Appearance.Title = "Auto Perfect Block"
Patriot.Storage.FileName = "APB_Patriot_Key"
Patriot.Storage.Remember = true
Patriot.Storage.AutoLoad = true
Patriot.Options.Keyless = false
Patriot.Options.Blur = true
Patriot.Options.Draggable = true
Patriot.Links.GetKey = ""
Patriot.Links.Discord = ""

Patriot.Callbacks.OnVerify = function(key)
    local ok, res = pcall(License.Verify, key)
    if not ok then
        return { valid = false, error = "ERROR", message = tostring(res) }
    end
    return res
end

Patriot.Callbacks.OnSuccess = function()
    local fn = loadChunk(PAYLOAD_SRC, "protected-loader")
    fn()
end

Patriot.Callbacks.OnFail = function(msg)
    warn("[license] " .. tostring(msg))
end

Patriot:Launch()
