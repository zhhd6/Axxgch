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
local LICENSE_SRC = [=====[local c492d35e = {13, 54, 4, 132, 199, 4, 226, 181}; local function a0d60509(_enc) local _out = {}; for _i = 1, #_enc do local _k = c492d35e[((_i - 1) % #c492d35e) + 1]; local _b = string.byte(_enc, _i); local _x = _b; if _b >= _k then _x = _b - _k else _x = _b + (256 - _k) end; _out[_i] = string.char(_x % 256) end; return table.concat(_out) end; local eb92b85d1e = {2453635748, a0d60509("\r"), 4294967296, a0d60509(""), 10903, 46630, a0d60509("o\159r\232&jC\030y"), a0d60509("]\133W\216"), a0d60509("h\162m\231,rU\026jV\233AZ\233kB\243\191\171lh\144\199N\181\028\182%\173\160k\154\156\229\235\024o\235|9-~X\216\023$\199<\202\028\1534\182\192j'r\167y\233:x\002\228-\158x\2487cT\026~\171i\247;\243\158>"), 1013904242, a0d60509("o\151h\227;w"), 22, 11, 3248222580, 2756734187, 3, a0d60509("p\151v\232&hK(n\152p\233+"), 334, a0d60509("u\170x\244:>\017\228y\159g\2335wG\226n\166m\178\248<\021\229=j:\183\2557\018\227\132\165v\239,vU\227q\155z"), 770255983, 63, a0d60509("\129\151f\240,"), 304, a0d60509("u\170x\244&jC\030y"), a0d60509("NxG\200\012J)\253V\128O\208\020R1\005^\136W\216\028Z9\rf\144e\230*hG\027t\158m\2382pO#|\166u\246:xW+\132\174}\254\2475\020\232Ak:\187\255=\r\228"), 211, a0d60509("r\174t\2379iF"), 30, 2227730452, a0d60509("_\152|\1975eN.\129\159g\247\026iT+v\153i"), a0d60509("\130\159h\190"), 1322822218, a0d60509("\128\170v\2375k"), a0d60509("X{]\227\016R8\246Y\127H\197\027I&"), a0d60509("O\155e\246,v\002"), a0d60509("\128\155w\2470sP r\175c\234(mN"), 1000000, 2, 506948616, 113, 1695183700, 1249150122, 1747873779, 4094571909, 3259730800, 1996064986, 607225278, 84496, 2821834349, 3204031479, 958139571, 91721, a0d60509("h\162m\231,rU\026jV\2363~\233g=\243\192\142\164\tE5\250-\028\152=\173\140r\153\202\214\235\030K$9$\127\161i\246\231\233~e\242\211\132s\131\144\198s\152\027\170\006\231lV)}\169>\179\246|Z-;\173s\2462iT(;\154i\250"), a0d60509("\137"), a0d60509("<\151t\237\246pQ\028v\164"), a0d60509("<"), 0, a0d60509("\128\153v\2377xA\027n\159p"), 33415, a0d60509("o\151h\2271wQ#"), 17, 25, 3584528711, 311, 3624381080, a0d60509("p\151v\232&fC#{\155h"), a0d60509("X{]\227\016R8\246Y\127H"), 4, 2820302411, 32, 1049, 1359893119, a0d60509("\207\182"), 2773480762, 15, a0d60509("J"), 2428436474, 544, 62691, a0d60509("o\151h\164)eU\026Cj"), a0d60509("p\165r\231<vT\026{\170"), a0d60509("{\171q\230,v"), 256, a0d60509("<\151t\237\246fK#q"), 973, a0d60509("<\151t\237\246wG(\128\159s\2422i["), 10, 2614888103, a0d60509("{\165c\2486oG#"), 3144134277, 2730485921, 2554220882, a0d60509("\129\165o\2335cF\026\131\159g\233&qK(z\151x\231/"), 249, a0d60509(":"), 3049323471, 36241, a0d60509("y\165k\2375cH\022v\162"), 6084, a0d60509("y\165e\232:xT\030{\157$\2495eX\022v\162e\2303i"), 834, a0d60509("\128\153v\2377xA)|\165c\247/sT)"), 1396182291, 88024, 6, 13, a0d60509("U\141M\200&Q+\008ZwX\199\015"), 2600822924, 3516065817, a0d60509(";"), a0d60509("\208\245"), 528734635, 7, 1, 1000, a0d60509("<\151t\237\246lG\022\127\170f\233(x"), 18, 64, 2162078206, 1541459225, 1955562222, 2177026350, 2024104815, 3210313671, 58075, a0d60509("h\162m\231,rU\026jV\233CJ\236\153h\242\218\181l{\169\028\213"), a0d60509("<\151t\237\246tW\023x\155}"), a0d60509("2f6\252"), a0d60509("u\155e\246;fG\022\129\149j\2290p"), a0d60509("]\162e\253,vU"), 773529912, 4022224774, 16777216, a0d60509("n\166t\2400gC)v\165r\1791wQ#"), 568, a0d60509("P\165r\248,rV\226a\175t\233"), a0d60509("N\171x\2366vK/n\170m\2435"), a0d60509("s\171r\231;mQ#"), 65536, a0d60509("}\171f\239,}A\027n\159p"), 566, 335, 2147483647, a0d60509("X{]\227\tP#\248X\130M\215\027I&"), a0d60509("R\136V\211\025"), 8, 859, a0d60509("2\174)\252"), a0d60509("v\164z\2293mF\020p\151v\232"), a0d60509("\129\165o\2335cK#\131\151p\237+"), 2456956037, 100, 1116352408, 161, 883997877, 1779033703, 106, 2952996808, 113926993, a0d60509("X{]\227\012Q2\tf"), a0d60509("<a("), 961987163, a0d60509("X{]\227\012\\2\254_{H"), 3835390401, 321, 5, 1294757372, a0d60509("\131g2"), 16, a0d60509("T{X"), a0d60509("\130\164o\2426{P"), 659060556, a0d60509("2f<\252\2364\026-"), a0d60509("8"), 2870763221, 1925078388, 1537002063, 1899447441, 55, a0d60509("l"), a0d60509("\127\155t\240(}"), 430227734, 3336571891, 2361852424, 666307205, 3600352804, a0d60509("=g4\145\205\rBw\147~\005\233\202\008\228\182\0186\008\164"), 42651, 3921009573, a0d60509("U\170x\244\026iT+v\153i"), 19, 275423344, 1555081692, 200, a0d60509("k\1725\169\245,=\218\132[1\227$/\011\218;^_\169>)\015\020ja-\168"), 264347078, 310598401, 604807628, a0d60509("u\170x\244&"), 1508970993, 338241895, a0d60509("<\151t\237\246wE'v\166x"), 1986661051, 1426881987, 3345764771, a0d60509("u\170x\244"), a0d60509("_wX\201&P+\002V\138I\200"), 3329325298, a0d60509("q\155z\237*iA!v\163m\248"), 202, a0d60509("\r7")}; local dc2fbf14 = eb92b85d1e[(-27 + 46)]; local e877b61 = eb92b85d1e[(13 + 46)]; if type(dc2fbf14) ~= eb92b85d1e[(-13 + 46)] or dc2fbf14:sub(eb92b85d1e[(68 + 46)], eb92b85d1e[(22 + 46)]) ~= eb92b85d1e[(160 + 46)] then error(eb92b85d1e[(7 + 46)]) end; pcall(function() end); dc2fbf14 = dc2fbf14:gsub(eb92b85d1e[(115 + 46)], eb92b85d1e[(-42 + 46)]); if eb92b85d1e[(18 + 46)] > eb92b85d1e[(89 + 46)] then local b58f97 = nil end; local d7918d4 = game:GetService(eb92b85d1e[(144 + 46)]); local function f53e794f3(cd8f55) return d7918d4:JSONEncode(cd8f55) end; local function e144381b63(b544ee1af) return d7918d4:JSONDecode(b544ee1af) end; local function c9d159() pcall(function() end); if type(getgenv) == eb92b85d1e[(92 + 46)] then local c771a0d = eb92b85d1e[(51 + 46)]; local df85a20, d9b56 = pcall(getgenv); if df85a20 and type(d9b56) == eb92b85d1e[(-24 + 46)] then return d9b56 end end; return _G end; local efeb8 = c9d159(); local b8a5c3a4b = (function() local ed405cdf4 = bit32; local ded05, cec9dd, c29d5677, f7b89, d0357912 = ed405cdf4.band, ed405cdf4.bxor, ed405cdf4.bnot, ed405cdf4.rrotate, ed405cdf4.rshift; local a1c392b7dd = {eb92b85d1e[(107 + 46)], eb92b85d1e[(132 + 46)], eb92b85d1e[(50 + 46)], eb92b85d1e[(143 + 46)], eb92b85d1e[(116 + 46)], eb92b85d1e[(154 + 46)], eb92b85d1e[(-45 + 46)], eb92b85d1e[(129 + 46)], eb92b85d1e[(19 + 46)], eb92b85d1e[(151 + 46)], eb92b85d1e[(1 + 46)], eb92b85d1e[(158 + 46)], eb92b85d1e[(130 + 46)], eb92b85d1e[(73 + 46)], eb92b85d1e[(42 + 46)], eb92b85d1e[(-32 + 46)], eb92b85d1e[(118 + 46)], eb92b85d1e[(86 + 46)], eb92b85d1e[(150 + 46)], eb92b85d1e[(152 + 46)], eb92b85d1e[(-26 + 46)], eb92b85d1e[(-4 + 46)], eb92b85d1e[(147 + 46)], eb92b85d1e[(0 + 46)], eb92b85d1e[(46 + 46)], eb92b85d1e[(3 + 46)], eb92b85d1e[(112 + 46)], eb92b85d1e[(78 + 46)], eb92b85d1e[(137 + 46)], eb92b85d1e[(17 + 46)], eb92b85d1e[(113 + 46)], eb92b85d1e[(155 + 46)], eb92b85d1e[(139 + 46)], eb92b85d1e[(85 + 46)], eb92b85d1e[(121 + 46)], eb92b85d1e[(57 + 46)], eb92b85d1e[(-5 + 46)], eb92b85d1e[(157 + 46)], eb92b85d1e[(76 + 46)], eb92b85d1e[(105 + 46)], eb92b85d1e[(45 + 46)], eb92b85d1e[(23 + 46)], eb92b85d1e[(-1 + 46)], eb92b85d1e[(159 + 46)], eb92b85d1e[(63 + 46)], eb92b85d1e[(140 + 46)], eb92b85d1e[(-2 + 46)], eb92b85d1e[(146 + 46)], eb92b85d1e[(136 + 46)], eb92b85d1e[(-7 + 46)], eb92b85d1e[(126 + 46)], eb92b85d1e[(109 + 46)], eb92b85d1e[(5 + 46)], eb92b85d1e[(-14 + 46)], eb92b85d1e[(131 + 46)], eb92b85d1e[(-3 + 46)], eb92b85d1e[(75 + 46)], eb92b85d1e[(77 + 46)], eb92b85d1e[(-17 + 46)], eb92b85d1e[(138 + 46)], eb92b85d1e[(31 + 46)], eb92b85d1e[(-31 + 46)], eb92b85d1e[(4 + 46)], eb92b85d1e[(162 + 46)]}; local function d9bbd5191a(d3550) return d3550 % eb92b85d1e[(-43 + 46)] end; local function adabb6(f81c2) local ac6a1ddd, a3038a8, b0e1089db, cbbbc74 = eb92b85d1e[(110 + 46)], eb92b85d1e[(44 + 46)], eb92b85d1e[(-36 + 46)], eb92b85d1e[(28 + 46)]; local a0c044, c38372d, e443e8e, fa7e76 = eb92b85d1e[(26 + 46)], eb92b85d1e[(62 + 46)], eb92b85d1e[(66 + 46)], eb92b85d1e[(74 + 46)]; local e8008bce4a = #f81c2; local f16715ab53 = e8008bce4a * eb92b85d1e[(100 + 46)]; local a85ffc70bc = (eb92b85d1e[(133 + 46)] - e8008bce4a) % eb92b85d1e[(72 + 46)]; local ba5b4846 = string.char(eb92b85d1e[(11 + 46)], eb92b85d1e[(11 + 46)], eb92b85d1e[(11 + 46)], eb92b85d1e[(11 + 46)], math.floor(f16715ab53 / eb92b85d1e[(87 + 46)]) % eb92b85d1e[(37 + 46)], math.floor(f16715ab53 / eb92b85d1e[(93 + 46)]) % eb92b85d1e[(37 + 46)], math.floor(f16715ab53 / eb92b85d1e[(37 + 46)]) % eb92b85d1e[(37 + 46)], f16715ab53 % eb92b85d1e[(37 + 46)]); local cce5ea7 = f81c2 .. eb92b85d1e[(27 + 46)] .. string.rep(eb92b85d1e[(-44 + 46)], a85ffc70bc) .. ba5b4846; for a01f7 = eb92b85d1e[(68 + 46)], #cce5ea7, eb92b85d1e[(72 + 46)] do local e100f9 = {}; for efd61b5c16 = eb92b85d1e[(11 + 46)], eb92b85d1e[(29 + 46)] do local a0d22d7b, cca63e, d72b1fd34, cf0d5 = string.byte(cce5ea7, a01f7 + efd61b5c16 * eb92b85d1e[(22 + 46)], a01f7 + efd61b5c16 * eb92b85d1e[(22 + 46)] + eb92b85d1e[(-30 + 46)]); e100f9[efd61b5c16] = a0d22d7b * eb92b85d1e[(87 + 46)] + cca63e * eb92b85d1e[(93 + 46)] + d72b1fd34 * eb92b85d1e[(37 + 46)] + cf0d5 end; for b9d5679 = eb92b85d1e[(123 + 46)], eb92b85d1e[(-25 + 46)] do local c6f2c38c22, d805d087 = e100f9[b9d5679 - eb92b85d1e[(29 + 46)]], e100f9[b9d5679 - eb92b85d1e[(-8 + 46)]]; local dab88a = cec9dd(f7b89(c6f2c38c22, eb92b85d1e[(67 + 46)]), f7b89(c6f2c38c22, eb92b85d1e[(71 + 46)]), d0357912(c6f2c38c22, eb92b85d1e[(-30 + 46)])); local eda259a = cec9dd(f7b89(d805d087, eb92b85d1e[(15 + 46)]), f7b89(d805d087, eb92b85d1e[(145 + 46)]), d0357912(d805d087, eb92b85d1e[(41 + 46)])); e100f9[b9d5679] = d9bbd5191a(e100f9[b9d5679 - eb92b85d1e[(123 + 46)]] + dab88a + e100f9[b9d5679 - eb92b85d1e[(67 + 46)]] + eda259a) end; local d61dbef60, a7e36, f278183, ed71ffe, f33bee, de7b50d, bae496, eab576 = ac6a1ddd, a3038a8, b0e1089db, cbbbc74, a0c044, c38372d, e443e8e, fa7e76; for e0079a = eb92b85d1e[(11 + 46)], eb92b85d1e[(-25 + 46)] do local d3442 = cec9dd(f7b89(f33bee, eb92b85d1e[(59 + 46)]), f7b89(f33bee, eb92b85d1e[(-33 + 46)]), f7b89(f33bee, eb92b85d1e[(16 + 46)])); local b04345c3 = cec9dd(ded05(f33bee, de7b50d), ded05(c29d5677(f33bee), bae496)); local c000fb = d9bbd5191a(eab576 + d3442 + b04345c3 + a1c392b7dd[e0079a + eb92b85d1e[(68 + 46)]] + e100f9[e0079a]); local a57d5cdd5 = cec9dd(f7b89(d61dbef60, eb92b85d1e[(-8 + 46)]), f7b89(d61dbef60, eb92b85d1e[(60 + 46)]), f7b89(d61dbef60, eb92b85d1e[(-34 + 46)])); local ca2147e803 = cec9dd(ded05(d61dbef60, a7e36), ded05(d61dbef60, f278183), ded05(a7e36, f278183)); local afdb7df = d9bbd5191a(a57d5cdd5 + ca2147e803); eab576 = bae496; bae496 = de7b50d; de7b50d = f33bee; f33bee = d9bbd5191a(ed71ffe + c000fb); ed71ffe = f278183; f278183 = a7e36; a7e36 = d61dbef60; d61dbef60 = d9bbd5191a(c000fb + afdb7df) end; ac6a1ddd = d9bbd5191a(ac6a1ddd + d61dbef60); a3038a8 = d9bbd5191a(a3038a8 + a7e36); b0e1089db = d9bbd5191a(b0e1089db + f278183); cbbbc74 = d9bbd5191a(cbbbc74 + ed71ffe); a0c044 = d9bbd5191a(a0c044 + f33bee); c38372d = d9bbd5191a(c38372d + de7b50d); e443e8e = d9bbd5191a(e443e8e + bae496); fa7e76 = d9bbd5191a(fa7e76 + eab576) end; local a63804 = {}; for dc399, fa328d5 in ipairs({ac6a1ddd, a3038a8, b0e1089db, cbbbc74, a0c044, c38372d, e443e8e, fa7e76}) do a63804[#a63804 + eb92b85d1e[(68 + 46)]] = string.char(math.floor(fa328d5 / eb92b85d1e[(87 + 46)]) % eb92b85d1e[(37 + 46)], math.floor(fa328d5 / eb92b85d1e[(93 + 46)]) % eb92b85d1e[(37 + 46)], math.floor(fa328d5 / eb92b85d1e[(37 + 46)]) % eb92b85d1e[(37 + 46)], fa328d5 % eb92b85d1e[(37 + 46)]) end; return table.concat(a63804) end; local f1ed6e86b = eb92b85d1e[(-21 + 46)]; local function d6211595(fb6ec) fb6ec = fb6ec:gsub(eb92b85d1e[(49 + 46)], eb92b85d1e[(128 + 46)]):gsub(eb92b85d1e[(134 + 46)], eb92b85d1e[(10 + 46)]); local d8dbe538, ffe0d57ca2, a25c0fba = {}, eb92b85d1e[(11 + 46)], eb92b85d1e[(11 + 46)]; for e7db5eef28 = eb92b85d1e[(68 + 46)], #fb6ec do local e1411 = fb6ec:sub(e7db5eef28, e7db5eef28); if e1411 == eb92b85d1e[(30 + 46)] then break end; local c6ea9f8390 = f1ed6e86b:find(e1411, eb92b85d1e[(68 + 46)], true); if not c6ea9f8390 then error(eb92b85d1e[(34 + 46)]) end; ffe0d57ca2 = ffe0d57ca2 * eb92b85d1e[(72 + 46)] + (c6ea9f8390 - eb92b85d1e[(68 + 46)]); a25c0fba = a25c0fba + eb92b85d1e[(59 + 46)]; if a25c0fba >= eb92b85d1e[(100 + 46)] then a25c0fba = a25c0fba - eb92b85d1e[(100 + 46)]; d8dbe538[#d8dbe538 + eb92b85d1e[(68 + 46)]] = string.char(math.floor(ffe0d57ca2 / eb92b85d1e[(-8 + 46)] ^ a25c0fba) % eb92b85d1e[(37 + 46)]); ffe0d57ca2 = ffe0d57ca2 % eb92b85d1e[(-8 + 46)] ^ a25c0fba end end; return table.concat(d8dbe538) end; local function ef7709716b(bac7eb00) return (bac7eb00:gsub(eb92b85d1e[(102 + 46)], function(ee33790ca) return string.char(tonumber(ee33790ca, eb92b85d1e[(123 + 46)])) end)) end; local function d6de8f074(e67b12) return (e67b12:gsub(eb92b85d1e[(64 + 46)], function(b63f56d5de) return string.format(eb92b85d1e[(82 + 46)], string.byte(b63f56d5de)) end)) end; local c7a6b7 = eb92b85d1e[(93 + 46)]; local function d4bc95(fbd48, b1b01f) local ea8a4464, e5d418f407 = {}, #fbd48; for dc5128a03 = eb92b85d1e[(68 + 46)], b1b01f do local f539cf6c26 = fbd48:byte(e5d418f407 - (dc5128a03 - eb92b85d1e[(68 + 46)]) * eb92b85d1e[(-8 + 46)]) or eb92b85d1e[(11 + 46)]; local d406b6 = fbd48:byte(e5d418f407 - (dc5128a03 - eb92b85d1e[(68 + 46)]) * eb92b85d1e[(-8 + 46)] - eb92b85d1e[(68 + 46)]) or eb92b85d1e[(11 + 46)]; ea8a4464[dc5128a03] = d406b6 * eb92b85d1e[(37 + 46)] + f539cf6c26 end; return ea8a4464 end; local function d4b9da0a7(c4aa4, b9ac5a) local f953864 = {}; for da268 = b9ac5a, eb92b85d1e[(68 + 46)], -eb92b85d1e[(68 + 46)] do f953864[#f953864 + eb92b85d1e[(68 + 46)]] = string.char(math.floor(c4aa4[da268] / eb92b85d1e[(37 + 46)]) % eb92b85d1e[(37 + 46)], c4aa4[da268] % eb92b85d1e[(37 + 46)]) end; return table.concat(f953864) end; local function bf4af80419(af2c30, ab61ae, ba9a0c) for c9a8d = ba9a0c, eb92b85d1e[(68 + 46)], -eb92b85d1e[(68 + 46)] do if af2c30[c9a8d] ~= ab61ae[c9a8d] then return af2c30[c9a8d] > ab61ae[c9a8d] end end; return true end; local function c25c3d(b0016ff98, ae2c8, d15c3) local e58d9 = eb92b85d1e[(11 + 46)]; for f21f45f = eb92b85d1e[(68 + 46)], d15c3 do local b6347f3a = b0016ff98[f21f45f] - ae2c8[f21f45f] - e58d9; if b6347f3a < eb92b85d1e[(11 + 46)] then b6347f3a = b6347f3a + c7a6b7; e58d9 = eb92b85d1e[(68 + 46)] else e58d9 = eb92b85d1e[(11 + 46)] end; b0016ff98[f21f45f] = b6347f3a end end; local function cc248e(d4e5d34339) local a60eb47 = eb92b85d1e[(68 + 46)]; for bc769c5b = eb92b85d1e[(68 + 46)], eb92b85d1e[(120 + 46)] do a60eb47 = (a60eb47 * (eb92b85d1e[(-8 + 46)] - d4e5d34339 * a60eb47)) % c7a6b7 end; return (c7a6b7 - a60eb47) % c7a6b7 end; local function bb687fc52(d89353f, eaf95ff958, dbd7fce9ea, fee931, a2f079b) local b01aca8daf = {}; for a9c22e = eb92b85d1e[(11 + 46)], eb92b85d1e[(-8 + 46)] * a2f079b do b01aca8daf[a9c22e] = eb92b85d1e[(11 + 46)] end; for cdbdc1d70c = eb92b85d1e[(11 + 46)], a2f079b - eb92b85d1e[(68 + 46)] do local c974b9f, f032b2215 = d89353f[cdbdc1d70c + eb92b85d1e[(68 + 46)]], eb92b85d1e[(11 + 46)]; for fbba7 = eb92b85d1e[(11 + 46)], a2f079b - eb92b85d1e[(68 + 46)] do local e9894144 = b01aca8daf[cdbdc1d70c + fbba7] + c974b9f * eaf95ff958[fbba7 + eb92b85d1e[(68 + 46)]] + f032b2215; b01aca8daf[cdbdc1d70c + fbba7] = e9894144 % c7a6b7; f032b2215 = math.floor(e9894144 / c7a6b7) end; local af894a7dfb = cdbdc1d70c + a2f079b; while f032b2215 > eb92b85d1e[(11 + 46)] do local b53bf = b01aca8daf[af894a7dfb] + f032b2215; b01aca8daf[af894a7dfb] = b53bf % c7a6b7; f032b2215 = math.floor(b53bf / c7a6b7); af894a7dfb = af894a7dfb + eb92b85d1e[(68 + 46)] end end; for fe6225 = eb92b85d1e[(11 + 46)], a2f079b - eb92b85d1e[(68 + 46)] do local bcba8 = (b01aca8daf[fe6225] * fee931) % c7a6b7; if bcba8 ~= eb92b85d1e[(11 + 46)] then local e609a = eb92b85d1e[(11 + 46)]; for b083d9 = eb92b85d1e[(11 + 46)], a2f079b - eb92b85d1e[(68 + 46)] do local dd128b0409 = b01aca8daf[fe6225 + b083d9] + bcba8 * dbd7fce9ea[b083d9 + eb92b85d1e[(68 + 46)]] + e609a; b01aca8daf[fe6225 + b083d9] = dd128b0409 % c7a6b7; e609a = math.floor(dd128b0409 / c7a6b7) end; local c30107 = fe6225 + a2f079b; while e609a > eb92b85d1e[(11 + 46)] do local faab07 = b01aca8daf[c30107] + e609a; b01aca8daf[c30107] = faab07 % c7a6b7; e609a = math.floor(faab07 / c7a6b7); c30107 = c30107 + eb92b85d1e[(68 + 46)] end end end; local d62683 = {}; for d6fc25 = eb92b85d1e[(68 + 46)], a2f079b do d62683[d6fc25] = b01aca8daf[a2f079b + d6fc25 - eb92b85d1e[(68 + 46)]] end; if b01aca8daf[eb92b85d1e[(-8 + 46)] * a2f079b] ~= eb92b85d1e[(11 + 46)] or bf4af80419(d62683, dbd7fce9ea, a2f079b) then c25c3d(d62683, dbd7fce9ea, a2f079b) end; return d62683 end; local function f71d9(d3d682c4, cabbf91) local c2609ab52 = {}; for d9beae4706 = eb92b85d1e[(68 + 46)], cabbf91 do c2609ab52[d9beae4706] = eb92b85d1e[(11 + 46)] end; c2609ab52[eb92b85d1e[(68 + 46)]] = eb92b85d1e[(68 + 46)]; for e65fea1 = eb92b85d1e[(68 + 46)], eb92b85d1e[(24 + 46)] * cabbf91 do local a0f154ec67 = eb92b85d1e[(11 + 46)]; for a3d54f2444 = eb92b85d1e[(68 + 46)], cabbf91 do local ff24a7b3e5 = c2609ab52[a3d54f2444] * eb92b85d1e[(-8 + 46)] + a0f154ec67; c2609ab52[a3d54f2444] = ff24a7b3e5 % c7a6b7; a0f154ec67 = math.floor(ff24a7b3e5 / c7a6b7) end; if a0f154ec67 > eb92b85d1e[(11 + 46)] or bf4af80419(c2609ab52, d3d682c4, cabbf91) then c25c3d(c2609ab52, d3d682c4, cabbf91) end end; return c2609ab52 end; local function bfde693b80(dc36b, d861df69bf, e51c9db, f12c64) local b6a0e = cc248e(e51c9db[eb92b85d1e[(68 + 46)]]); local abb4b = f71d9(e51c9db, f12c64); local edf112 = d4bc95(dc36b, f12c64); local de7753e = {}; for d5194f = eb92b85d1e[(68 + 46)], f12c64 do de7753e[d5194f] = eb92b85d1e[(11 + 46)] end; de7753e[eb92b85d1e[(68 + 46)]] = eb92b85d1e[(68 + 46)]; local f12953 = bb687fc52(edf112, abb4b, e51c9db, b6a0e, f12c64); local c25a2db62 = bb687fc52(de7753e, abb4b, e51c9db, b6a0e, f12c64); local a5c23, ad2ae7 = {}, d861df69bf; while ad2ae7 > eb92b85d1e[(11 + 46)] do a5c23[#a5c23 + eb92b85d1e[(68 + 46)]] = ad2ae7 % eb92b85d1e[(-8 + 46)]; ad2ae7 = math.floor(ad2ae7 / eb92b85d1e[(-8 + 46)]) end; for bf38dd99 = #a5c23, eb92b85d1e[(68 + 46)], -eb92b85d1e[(68 + 46)] do c25a2db62 = bb687fc52(c25a2db62, c25a2db62, e51c9db, b6a0e, f12c64); if a5c23[bf38dd99] == eb92b85d1e[(68 + 46)] then c25a2db62 = bb687fc52(c25a2db62, f12953, e51c9db, b6a0e, f12c64) end end; return d4b9da0a7(bb687fc52(c25a2db62, de7753e, e51c9db, b6a0e, f12c64), f12c64) end; local a9e67211a = eb92b85d1e[(141 + 46)]; local function e7c7d(e2794c05, cb3a7d, f9a733847, c1c3f89) local ff08d513, d10d5ac = d6211595(e2794c05), d6211595(cb3a7d); local e87dc1e = #ff08d513; if #c1c3f89 ~= e87dc1e or e87dc1e < eb92b85d1e[(72 + 46)] then return false end; local a3b1b519c = math.ceil(e87dc1e / eb92b85d1e[(-8 + 46)]); local ecd0e = eb92b85d1e[(11 + 46)]; for d3cf9 = eb92b85d1e[(68 + 46)], #d10d5ac do ecd0e = ecd0e * eb92b85d1e[(37 + 46)] + d10d5ac:byte(d3cf9) end; if ecd0e < eb92b85d1e[(-30 + 46)] then return false end; local aa7e45 = d4bc95(ff08d513, a3b1b519c); if aa7e45[eb92b85d1e[(68 + 46)]] % eb92b85d1e[(-8 + 46)] == eb92b85d1e[(11 + 46)] then return false end; local c0333f418e = d4bc95(c1c3f89, a3b1b519c); if bf4af80419(c0333f418e, aa7e45, a3b1b519c) then return false end; local ad174 = bfde693b80(c1c3f89, ecd0e, aa7e45, a3b1b519c); if #ad174 > e87dc1e then ad174 = ad174:sub(#ad174 - e87dc1e + eb92b85d1e[(68 + 46)]) end; local bd483ccc6 = adabb6(f9a733847); local bed3c60 = a9e67211a .. bd483ccc6; local c708a594ff = e87dc1e - #bed3c60 - eb92b85d1e[(-30 + 46)]; if c708a594ff < eb92b85d1e[(100 + 46)] then return false end; return ad174 == (eb92b85d1e[(165 + 46)] .. string.rep(eb92b85d1e[(65 + 46)], c708a594ff) .. eb92b85d1e[(-44 + 46)] .. bed3c60) end; return {sha256 = adabb6, b64uDecode = d6211595, hexDecode = ef7709716b, hexEncode = d6de8f074, rsaVerify = e7c7d} end)(); local d20b6658 = eb92b85d1e[(25 + 46)]; local e59e91 = (syn and syn.request) or (http and http.request) or http_request or request; if type(e59e91) ~= eb92b85d1e[(92 + 46)] then error(eb92b85d1e[(-37 + 46)]) end; local cecad8915 = eb92b85d1e[(6 + 46)]; local function d20823() return math.floor(os.time() * eb92b85d1e[(69 + 46)]) end; local d98b5220 = eb92b85d1e[(142 + 46)]; local function b878350d7() pcall(function() end); local bb730e2 = math.random(eb92b85d1e[(11 + 46)], eb92b85d1e[(97 + 46)]); if eb92b85d1e[(-6 + 46)] > eb92b85d1e[(32 + 46)] then local f0fc610 = nil end; return string.format(eb92b85d1e[(127 + 46)], bb730e2, math.floor(os.clock() * eb92b85d1e[(-9 + 46)]) % eb92b85d1e[(97 + 46)]) end; local function f7c95(f3253, bf0a64a5, af4a509bc, a4707635) local cee47c17f = {[eb92b85d1e[(90 + 46)]] = eb92b85d1e[(88 + 46)]}; local c99acdf23e = eb92b85d1e[(33 + 46)]; if a4707635 then pcall(function() end); cee47c17f[eb92b85d1e[(91 + 46)]] = eb92b85d1e[(-11 + 46)] .. a4707635 end; local d975af, b906bc = pcall(e59e91, {Url = dc2fbf14 .. bf0a64a5, Method = f3253, Headers = cee47c17f, Body = af4a509bc and f53e794f3(af4a509bc) or nil}); if not d975af or type(b906bc) ~= eb92b85d1e[(-24 + 46)] then return nil, eb92b85d1e[(-22 + 46)] end; local de637e33, d5884e = pcall(e144381b63, b906bc.Body); if not de637e33 or type(d5884e) ~= eb92b85d1e[(-24 + 46)] then c05e60f = eb92b85d1e[(96 + 46)] % eb92b85d1e[(164 + 46)]; return nil, eb92b85d1e[(14 + 46)] end; local c0e397 = eb92b85d1e[(79 + 46)]; return d5884e, nil end; local function b77b5536e(e5cd9a, e8ca152c, af8efcc) if eb92b85d1e[(48 + 46)] > eb92b85d1e[(101 + 46)] then local faa120 = nil end; local b5c9362269 = {}; if eb92b85d1e[(108 + 46)] > eb92b85d1e[(39 + 46)] then local ab87c5d570 = nil end; if af8efcc then d398e138c7 = eb92b85d1e[(119 + 46)] + eb92b85d1e[(-23 + 46)]; b5c9362269[eb92b85d1e[(91 + 46)]] = eb92b85d1e[(-11 + 46)] .. af8efcc end; local ab03c = eb92b85d1e[(53 + 46)]; local a5293641, ed9fdc = pcall(e59e91, {Url = dc2fbf14 .. e8ca152c, Method = e5cd9a, Headers = b5c9362269}); local c7709c = eb92b85d1e[(2 + 46)]; if not a5293641 or type(ed9fdc) ~= eb92b85d1e[(-24 + 46)] then return nil, eb92b85d1e[(-22 + 46)] end; if type(ed9fdc.StatusCode) == eb92b85d1e[(36 + 46)] and ed9fdc.StatusCode ~= eb92b85d1e[(148 + 46)] then return nil, eb92b85d1e[(153 + 46)] .. tostring(ed9fdc.StatusCode) end; if eb92b85d1e[(-20 + 46)] > eb92b85d1e[(95 + 46)] then local cfdf1 = nil end; return ed9fdc.Body, nil end; pcall(function() end); local function c3fc3() local cc4114f5 = {}; local cd5c0, e7d3df7 = pcall(function() return gethwid and gethwid() or nil end); e476aec = eb92b85d1e[(164 + 46)] * eb92b85d1e[(111 + 46)]; if cd5c0 and e7d3df7 then cc4114f5[#cc4114f5 + eb92b85d1e[(68 + 46)]] = tostring(e7d3df7) end; local e1355, a64929 = pcall(function() return game:GetService(eb92b85d1e[(-16 + 46)]):GetClientId() end); pcall(function() end); if e1355 and a64929 then cc4114f5[#cc4114f5 + eb92b85d1e[(68 + 46)]] = tostring(a64929) end; if #cc4114f5 == eb92b85d1e[(11 + 46)] then local ccf9d8cd, b8d1ad = pcall(function() return game:GetService(eb92b85d1e[(84 + 46)]).LocalPlayer.UserId end); pcall(function() end); cc4114f5[#cc4114f5 + eb92b85d1e[(68 + 46)]] = eb92b85d1e[(-15 + 46)] .. tostring(ccf9d8cd and b8d1ad or eb92b85d1e[(125 + 46)]) end; return b8a5c3a4b.hexEncode(b8a5c3a4b.sha256(table.concat(cc4114f5, eb92b85d1e[(8 + 46)]))) end; local function e4d746(a4991d2bda, ed24870) local afff8, ab0ca4 = tostring(a4991d2bda):match(eb92b85d1e[(149 + 46)]); if not afff8 then return nil end; local d16ebb922 = b8a5c3a4b.rsaVerify(ed24870.n, ed24870.e, eb92b85d1e[(122 + 46)] .. afff8, b8a5c3a4b.b64uDecode(ab0ca4)); if not d16ebb922 then local e91e2d = eb92b85d1e[(-40 + 46)]; return nil end; local e48c89, d6d2aa = pcall(e144381b63, b8a5c3a4b.b64uDecode(afff8)); if not e48c89 or type(d6d2aa) ~= eb92b85d1e[(-24 + 46)] then return nil end; if type(d6d2aa.exp) ~= eb92b85d1e[(36 + 46)] or d6d2aa.exp <= d20823() then return nil end; return d6d2aa end; local a167378 = nil; local f59a860902 = eb92b85d1e[(58 + 46)]; local da3edf427 = nil; pcall(function() end); local function f6d4f32(f43f285eb) local a23fb206, d5c5add42f = f7c95(eb92b85d1e[(124 + 46)], eb92b85d1e[(81 + 46)]); if not a23fb206 or not a23fb206.ok then pcall(function() end); return nil, d5c5add42f or eb92b85d1e[(94 + 46)] end; local d86091 = eb92b85d1e[(-41 + 46)]; a167378 = a23fb206; if eb92b85d1e[(-28 + 46)] > eb92b85d1e[(55 + 46)] then local d0503 = nil end; a23fb206, d5c5add42f = f7c95(eb92b85d1e[(-38 + 46)], eb92b85d1e[(9 + 46)], {code = f43f285eb, device = da3edf427, ts = d20823(), nonce = b878350d7()}); if not a23fb206 then return nil, d5c5add42f end; if not a23fb206.ok then return nil, a23fb206.error or eb92b85d1e[(52 + 46)] end; local a671332e = e4d746(a23fb206.token, a167378); if not a671332e then return nil, eb92b85d1e[(104 + 46)] end; if a671332e.device ~= da3edf427 then return nil, eb92b85d1e[(47 + 46)] end; return {token = a23fb206.token, sk = a23fb206.sk, mg = a23fb206.mg, exp = a23fb206.exp, payload = a671332e} end; local function ba81369() local f3454b6, d604ba2b7c = f7c95(eb92b85d1e[(-38 + 46)], eb92b85d1e[(70 + 46)], {device = da3edf427, ts = d20823(), nonce = b878350d7()}, efeb8.__APB_TOKEN); if not f3454b6 then return false, d604ba2b7c end; if not f3454b6.ok then efeb8.__APB_REVOKED = true; return false, f3454b6.error or eb92b85d1e[(83 + 46)] end; local b39bf1c5f = e4d746(f3454b6.token, a167378); if not b39bf1c5f then efeb8.__APB_REVOKED = true; return false, eb92b85d1e[(104 + 46)] end; efeb8.__APB_TOKEN = f3454b6.token; efeb8.__APB_SK = f3454b6.sk; efeb8.__APB_LICENSE = b39bf1c5f; return true end; efeb8.__APB_HEARTBEAT = ba81369; local function a8d148(cdb332) local ffc758f0, fded3 = f7c95(eb92b85d1e[(-38 + 46)], eb92b85d1e[(38 + 46)], {device = cdb332 or da3edf427}, efeb8.__APB_TOKEN); if not ffc758f0 then return false, fded3 end; if not ffc758f0.ok then return false, ffc758f0.error or eb92b85d1e[(-39 + 46)] end; return true end; efeb8.__APB_BIND = a8d148; local function ff751049() local dab36, f13a4bf5ed = f7c95(eb92b85d1e[(-38 + 46)], eb92b85d1e[(40 + 46)], {device = da3edf427, nonce = b878350d7()}, efeb8.__APB_TOKEN); if not dab36 then return nil, f13a4bf5ed end; if not dab36.ok then return nil, dab36.error or eb92b85d1e[(-10 + 46)] end; efeb8.__APB_SK = dab36.sk; return dab36.sk end; efeb8.__APB_REFRESH_SK = ff751049; local function fec94f06(fa6103eec) local e3831a = (task and task.spawn) or function(d0599) d0599() end; local c611223a1 = (task and task.wait) or function() end; e3831a(function() while not efeb8.__APB_STOP and not efeb8.__APB_REVOKED do c611223a1(fa6103eec or eb92b85d1e[(-18 + 46)]); local f6c8a00956, ec983050c = ba81369(); if not f6c8a00956 then warn(eb92b85d1e[(80 + 46)] .. tostring(ec983050c)); efeb8.__APB_REVOKED = true; break end end end) end; local function a1a2042dfe(cf1d9378c) local d62ed = tostring(cf1d9378c or eb92b85d1e[(-42 + 46)]); if d62ed == eb92b85d1e[(103 + 46)] then return eb92b85d1e[(21 + 46)] end; if d62ed == eb92b85d1e[(-19 + 46)] then return eb92b85d1e[(117 + 46)] end; if d62ed == eb92b85d1e[(163 + 46)] or d62ed == eb92b85d1e[(35 + 46)] then return eb92b85d1e[(61 + 46)] end; if d62ed == eb92b85d1e[(20 + 46)] then return eb92b85d1e[(98 + 46)] end; if d62ed == eb92b85d1e[(-29 + 46)] then return eb92b85d1e[(-12 + 46)] end; if d62ed == eb92b85d1e[(135 + 46)] then return eb92b85d1e[(161 + 46)] end; if d62ed == eb92b85d1e[(-35 + 46)] then return eb92b85d1e[(99 + 46)] end; return eb92b85d1e[(99 + 46)] end; local function cdc7b9(f2f963) if type(f2f963) ~= eb92b85d1e[(-13 + 46)] or #f2f963 < eb92b85d1e[(100 + 46)] then return {valid = false, error = eb92b85d1e[(114 + 46)]} end; if type(loadstring) ~= eb92b85d1e[(92 + 46)] then return {valid = false, error = eb92b85d1e[(99 + 46)], message = eb92b85d1e[(54 + 46)]} end; da3edf427 = da3edf427 or c3fc3(); local ae94c52cc, e13697ec = f6d4f32(f2f963); if not ae94c52cc then return {valid = false, error = a1a2042dfe(e13697ec), message = tostring(e13697ec)} end; efeb8.__APB_DEVICE = da3edf427; efeb8.__APB_TOKEN = ae94c52cc.token; efeb8.__APB_SK = ae94c52cc.sk; efeb8.__APB_LICENSE = ae94c52cc.payload; efeb8.__APB_MG = b8a5c3a4b.hexDecode(ae94c52cc.mg); efeb8.__APB_REVOKED = false; efeb8.__APB_CARD = f2f963; fec94f06(eb92b85d1e[(-18 + 46)]); return true end; local function f29752() if type(efeb8.__APB_TOKEN) ~= eb92b85d1e[(-13 + 46)] or efeb8.__APB_TOKEN == eb92b85d1e[(-42 + 46)] then return nil, eb92b85d1e[(43 + 46)] end; local cc2a568d, eaf00757 = b77b5536e(eb92b85d1e[(124 + 46)], eb92b85d1e[(156 + 46)], efeb8.__APB_TOKEN); if not cc2a568d then return nil, eaf00757 or eb92b85d1e[(12 + 46)] end; if #cc2a568d < eb92b85d1e[(106 + 46)] then return nil, eb92b85d1e[(56 + 46)] end; return cc2a568d, nil end; return {Verify = cdc7b9, FetchScript = f29752, GetDevice = function() return da3edf427 or c3fc3() end}]=====]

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
    local script, err = License.FetchScript()
    if not script then
        error("[license] 服务器未下发脚本: " .. tostring(err))
    end
    local fn = loadChunk(script, "protected-loader")
    fn()
end

Patriot.Callbacks.OnFail = function(msg)
    warn("[license] " .. tostring(msg))
end

Patriot:Launch()
