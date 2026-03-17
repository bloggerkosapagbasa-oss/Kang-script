-- 🟢 CONFIG
local getKeyLink = "https://jnkie.com/get-key/kangkagow"
local externalScriptURL = "https://api.jnkie.com/api/v1/luascripts/public/c1f26cbe57c4dd0988ad3a52a0ff9e684cf48287cc29ca6d6fc4719e90ef6ef4/download"

-- 🟢 USED KEYS TABLE (session only)
local keyData = {} -- [cleanedKey] = firstUseTime
local VALID_TIME = 24 * 60 * 60 -- 24 hours in seconds

-- 🟢 FUNCTIONS
local function cleanKey(key)
    return key:gsub("%-", "")
end

local function isValidKey(key)
    local cleaned = cleanKey(key)

    if #cleaned ~= 32 then
        return false, "Invalid Key"
    end

    local now = os.time()

    if keyData[cleaned] then
        local firstUsed = keyData[cleaned]

        if (now - firstUsed) > VALID_TIME then
            return false, "Key Expired"
        else
            return true, "Key Valid!"
        end
    else
        keyData[cleaned] = now
        return true, "Key Valid!"
    end
end

-- 🟢 UI SETUP
local player = game.Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 220)
mainFrame.Position = UDim2.new(0.5, -160, 0.5, -110)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25) -- dark background
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "Key Verification System"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(255, 255, 255) -- white
title.BackgroundTransparency = 1
title.Parent = mainFrame

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.8, 0, 0, 40)
input.Position = UDim2.new(0.1, 0, 0.3, 0)
input.PlaceholderText = "Enter your verification key"
input.Font = Enum.Font.Gotham
input.TextSize = 14
input.BackgroundColor3 = Color3.fromRGB(35, 35, 50) -- dark input
input.TextColor3 = Color3.fromRGB(255, 255, 255) -- white text
input.BorderSizePixel = 0
input.Parent = mainFrame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 20)
status.Position = UDim2.new(0, 0, 0.88, 0)
status.Text = ""
status.Font = Enum.Font.Gotham
status.TextSize = 13
status.TextColor3 = Color3.fromRGB(255, 255, 255) -- white
status.BackgroundTransparency = 1
status.Parent = mainFrame

-- GET KEY BUTTON
local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.35, 0, 0, 40)
getKeyBtn.Position = UDim2.new(0.1, 0, 0.65, 0)
getKeyBtn.Text = "Get Key"
getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.TextSize = 14
getKeyBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255) -- blue
getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255) -- white
getKeyBtn.Parent = mainFrame

-- VERIFY BUTTON
local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0.35, 0, 0, 40)
verifyBtn.Position = UDim2.new(0.55, 0, 0.65, 0)
verifyBtn.Text = "Verify Key"
verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.TextSize = 14
verifyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100) -- green
verifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255) -- white
verifyBtn.Parent = mainFrame

-- 🟢 BUTTON FUNCTIONS
getKeyBtn.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(getKeyLink)
        status.Text = "Link copied! Paste in browser"
    else
        status.Text = getKeyLink
    end
end)

verifyBtn.MouseButton1Click:Connect(function()
    local key = input.Text
    status.Text = "Checking key..."

    local valid, msg = isValidKey(key)
    status.Text = msg

    if valid then
        wait(0.5)
        screenGui:Destroy()
        -- RUN EXTERNAL SCRIPT
        loadstring(game:HttpGet(externalScriptURL))()
    end
end)
