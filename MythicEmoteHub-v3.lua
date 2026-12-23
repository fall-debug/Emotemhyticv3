-- ============================================================
-- MYTHIC EMOTE HUB v3.0 // 10K+ UGC EMOTE LOADER (ROPROXY)
-- Live Catalog Search + Infinite Next/Prev Page + FE PlayEmote
-- Dev: fall-debug | Mobile & PC Executor Ready
-- ============================================================

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local StarterGui = game:GetService("StarterGui")

local LocalPlayer = Players.LocalPlayer

-- Hapus UI lama jika di-execute ulang
local oldUI = CoreGui:FindFirstChild("MythicEmoteHubUI")
if oldUI then oldUI:Destroy() end

-- ============================================================
-- 1. UI EMOTE HUB v3.0 (NEON GREEN COMPACT MOBILE)
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MythicEmoteHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
pcall(function() ScreenGui.Parent = CoreGui end)
if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 325, 0, 390)
MainFrame.Position = UDim2.new(0.5, -162, 0.5, -195)
MainFrame.BackgroundColor3 = Color3.fromRGB(14, 17, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 8)

local MainStroke = Instance.new("UIStroke", MainFrame)
MainStroke.Color = Color3.fromRGB(0, 255, 136)
MainStroke.Thickness = 1.5

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 32)
Header.BackgroundColor3 = Color3.fromRGB(20, 25, 29)
Header.BorderSizePixel = 0
Header.Parent = MainFrame
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -65, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "EMOTE HUB v3.0 // 10K+ UGC"
Title.TextColor3 = Color3.fromRGB(0, 255, 136)
Title.Font = Enum.Font.Code
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local HideBtn = Instance.new("TextButton")
HideBtn.Size = UDim2.new(0, 24, 0, 22)
HideBtn.Position = UDim2.new(1, -56, 0, 5)
HideBtn.BackgroundColor3 = Color3.fromRGB(32, 38, 44)
HideBtn.Text = "-"
HideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
HideBtn.Font = Enum.Font.Code
HideBtn.TextSize = 14
HideBtn.Parent = Header
Instance.new("UICorner", HideBtn).CornerRadius = UDim.new(0, 5)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 24, 0, 22)
CloseBtn.Position = UDim2.new(1, -28, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 45, 45)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.Code
CloseBtn.TextSize = 12
CloseBtn.Parent = Header
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 5)

-- Floating Pill saat di-hide
local TogglePill = Instance.new("TextButton")
TogglePill.Size = UDim2.new(0, 92, 0, 26)
TogglePill.Position = UDim2.new(0, 12, 0.52, 0)
TogglePill.BackgroundColor3 = Color3.fromRGB(14, 17, 20)
TogglePill.Text = "UGC EMOTES"
TogglePill.TextColor3 = Color3.fromRGB(0, 255, 136)
TogglePill.Font = Enum.Font.Code
TogglePill.TextSize = 11
TogglePill.Visible = false
TogglePill.Active = true
TogglePill.Draggable = true
TogglePill.Parent = ScreenGui
Instance.new("UICorner", TogglePill).CornerRadius = UDim.new(0, 6)
local PillStroke = Instance.new("UIStroke", TogglePill)
PillStroke.Color = Color3.fromRGB(0, 255, 136)
PillStroke.Thickness = 1.2

-- Search Catalog Bar (Server-side RoProxy Search)
local SearchRow = Instance.new("Frame")
SearchRow.Size = UDim2.new(1, -16, 0, 28)
SearchRow.Position = UDim2.new(0, 8, 0, 38)
SearchRow.BackgroundTransparency = 1
SearchRow.Parent = MainFrame

local SearchBox = Instance.new("TextBox")
SearchBox.Size = UDim2.new(1, -64, 1, 0)
SearchBox.BackgroundColor3 = Color3.fromRGB(22, 27, 32)
SearchBox.PlaceholderText = "Cari 10K+ UGC Emote (Enter)..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(110, 120, 130)
SearchBox.Text = ""
SearchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SearchBox.Font = Enum.Font.Code
SearchBox.TextSize = 11
SearchBox.ClearTextOnFocus = false
SearchBox.Parent = SearchRow
Instance.new("UICorner", SearchBox).CornerRadius = UDim.new(0, 6)

local SearchBtn = Instance.new("TextButton")
SearchBtn.Size = UDim2.new(0, 58, 1, 0)
SearchBtn.Position = UDim2.new(1, -58, 0, 0)
SearchBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 136)
SearchBtn.Text = "SEARCH"
SearchBtn.TextColor3 = Color3.fromRGB(10, 15, 15)
SearchBtn.Font = Enum.Font.Code
SearchBtn.TextSize = 11
SearchBtn.Parent = SearchRow
Instance.new("UICorner", SearchBtn).CornerRadius = UDim.new(0, 6)

-- Control Row (Speed, Stop, Wheel)
local ControlRow = Instance.new("Frame")
ControlRow.Size = UDim2.new(1, -16, 0, 26)
ControlRow.Position = UDim2.new(0, 8, 0, 72)
ControlRow.BackgroundTransparency = 1
ControlRow.Parent = MainFrame

local SpeedBtn = Instance.new("TextButton")
SpeedBtn.Size = UDim2.new(0.32, 0, 1, 0)
SpeedBtn.BackgroundColor3 = Color3.fromRGB(24, 30, 36)
SpeedBtn.Text = "Speed: 1.0x"
SpeedBtn.TextColor3 = Color3.fromRGB(0, 255, 136)
SpeedBtn.Font = Enum.Font.Code
SpeedBtn.TextSize = 11
SpeedBtn.Parent = ControlRow
Instance.new("UICorner", SpeedBtn).CornerRadius = UDim.new(0, 5)

local WheelBtn = Instance.new("TextButton")
WheelBtn.Size = UDim2.new(0.32, 0, 1, 0)
WheelBtn.Position = UDim2.new(0.34, 0, 0, 0)
WheelBtn.BackgroundColor3 = Color3.fromRGB(24, 30, 36)
WheelBtn.Text = "Roda Emote"
WheelBtn.TextColor3 = Color3.fromRGB(120, 220, 255)
WheelBtn.Font = Enum.Font.Code
WheelBtn.TextSize = 11
WheelBtn.Parent = ControlRow
Instance.new("UICorner", WheelBtn).CornerRadius = UDim.new(0, 5)

local StopBtn = Instance.new("TextButton")
StopBtn.Size = UDim2.new(0.32, 0, 1, 0)
StopBtn.Position = UDim2.new(0.68, 0, 0, 0)
StopBtn.BackgroundColor3 = Color3.fromRGB(160, 40, 50)
StopBtn.Text = "STOP"
StopBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
StopBtn.Font = Enum.Font.Code
StopBtn.TextSize = 11
StopBtn.Parent = ControlRow
Instance.new("UICorner", StopBtn).CornerRadius = UDim.new(0, 5)

-- Status Label
local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -16, 0, 18)
StatusLbl.Position = UDim2.new(0, 8, 0, 102)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "Menghubungkan ke RoProxy Catalog..."
StatusLbl.TextColor3 = Color3.fromRGB(160, 175, 190)
StatusLbl.Font = Enum.Font.Code
StatusLbl.TextSize = 11
StatusLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusLbl.Parent = MainFrame

-- Grid List Emote
local EmoteScroll = Instance.new("ScrollingFrame")
EmoteScroll.Size = UDim2.new(1, -16, 1, -162)
EmoteScroll.Position = UDim2.new(0, 8, 0, 122)
EmoteScroll.BackgroundColor3 = Color3.fromRGB(10, 12, 14)
EmoteScroll.BorderSizePixel = 0
EmoteScroll.ScrollBarThickness = 4
EmoteScroll.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 136)
EmoteScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
EmoteScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
EmoteScroll.Parent = MainFrame
Instance.new("UICorner", EmoteScroll).CornerRadius = UDim.new(0, 6)

local GridLayout = Instance.new("UIGridLayout", EmoteScroll)
GridLayout.CellSize = UDim2.new(0.47, 0, 0, 32)
GridLayout.CellPadding = UDim2.new(0.03, 0, 0, 6)
GridLayout.SortOrder = Enum.SortOrder.LayoutOrder

local Pad = Instance.new("UIPadding", EmoteScroll)
Pad.PaddingTop = UDim.new(0, 6)
Pad.PaddingLeft = UDim.new(0, 6)
Pad.PaddingRight = UDim.new(0, 6)
Pad.PaddingBottom = UDim.new(0, 6)

-- Pagination Footer (< Prev | Page X | Next >)
local PageRow = Instance.new("Frame")
PageRow.Size = UDim2.new(1, -16, 0, 28)
PageRow.Position = UDim2.new(0, 8, 1, -34)
PageRow.BackgroundTransparency = 1
PageRow.Parent = MainFrame

local PrevBtn = Instance.new("TextButton")
PrevBtn.Size = UDim2.new(0.3, 0, 1, 0)
PrevBtn.BackgroundColor3 = Color3.fromRGB(24, 30, 36)
PrevBtn.Text = "< PREV"
PrevBtn.TextColor3 = Color3.fromRGB(0, 255, 136)
PrevBtn.Font = Enum.Font.Code
PrevBtn.TextSize = 11
PrevBtn.Parent = PageRow
Instance.new("UICorner", PrevBtn).CornerRadius = UDim.new(0, 5)

local PageLbl = Instance.new("TextLabel")
PageLbl.Size = UDim2.new(0.36, 0, 1, 0)
PageLbl.Position = UDim2.new(0.32, 0, 0, 0)
PageLbl.BackgroundTransparency = 1
PageLbl.Text = "PAGE 1"
PageLbl.TextColor3 = Color3.fromRGB(220, 230, 240)
PageLbl.Font = Enum.Font.Code
PageLbl.TextSize = 11
PageLbl.Parent = PageRow

local NextBtn = Instance.new("TextButton")
NextBtn.Size = UDim2.new(0.3, 0, 1, 0)
NextBtn.Position = UDim2.new(0.7, 0, 0, 0)
NextBtn.BackgroundColor3 = Color3.fromRGB(24, 30, 36)
NextBtn.Text = "NEXT >"
NextBtn.TextColor3 = Color3.fromRGB(0, 255, 136)
NextBtn.Font = Enum.Font.Code
NextBtn.TextSize = 11
NextBtn.Parent = PageRow
Instance.new("UICorner", NextBtn).CornerRadius = UDim.new(0, 5)

-- ============================================================
-- 2. SISTEM FE EMOTE PLAYER (RODA EMOTE RESMI + PLAYEMOTE)
-- ============================================================
local CurrentTrack = nil
local SpeedLevels = {0.5, 1.0, 1.5, 2.0, 4.0}
local SpeedIdx = 2
local CurrentSpeed = 1.0
local EquippedWheel = {}

local function StopEmote()
    if CurrentTrack then
        pcall(function()
            CurrentTrack:Stop()
            CurrentTrack:Destroy()
        end)
        CurrentTrack = nil
    end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then
        for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
            if track.Priority == Enum.AnimationPriority.Action or track.Name == "MythicFEEmote" then
                track:Stop()
            end
        end
    end
end

local function PlayUGCEmote(assetId, emoteName)
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then
        StatusLbl.Text = "[ERR] Karakter belum siap!"
        return
    end

    StopEmote()

    local numId = tonumber(assetId)
    local desc = hum:FindFirstChildOfClass("HumanoidDescription")

    -- Metode Utama 7yd7 Style: Daftarkan ke HumanoidDescription + Wheel + PlayEmote (100% FE di R15)
    if desc and hum.RigType == Enum.HumanoidRigType.R15 and numId then
        local ok = pcall(function()
            desc:AddEmote(emoteName, numId)
            -- Masukkan juga ke roda emote bawaan Roblox (maksimal 8 slot)
            if not table.find(EquippedWheel, emoteName) then
                table.insert(EquippedWheel, 1, emoteName)
                if #EquippedWheel > 8 then table.remove(EquippedWheel) end
                desc:SetEquippedEmotes(EquippedWheel)
            end
            hum:PlayEmote(emoteName)
        end)

        if ok then
            task.delay(0.12, function()
                for _, track in ipairs(hum:GetPlayingAnimationTracks()) do
                    if track.Priority == Enum.AnimationPriority.Action or track.Length > 0 then
                        CurrentTrack = track
                        track:AdjustSpeed(CurrentSpeed)
                    end
                end
            end)
            StatusLbl.Text = "Playing (FE): " .. emoteName
            StatusLbl.TextColor3 = Color3.fromRGB(0, 255, 136)
            return
        end
    end

    StatusLbl.Text = "[INFO] Gunakan avatar R15 agar UGC Emote FE!"
    StatusLbl.TextColor3 = Color3.fromRGB(255, 180, 70)
end

RunService.Heartbeat:Connect(function()
    if CurrentTrack and CurrentTrack.IsPlaying then
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum and hum.MoveDirection.Magnitude > 0.1 then
            StopEmote()
            StatusLbl.Text = "Emote berhenti (karakter bergerak)."
        end
    end
end)

-- ============================================================
-- 3. ROPROXY 10K+ UGC CATALOG LOADER + PAGINATION & SEARCH
-- ============================================================
local CurrentPage = 1
local CurrentQuery = ""
local NextCursor = ""
local CursorHistory = {""} -- Menyimpan cursor setiap halaman untuk tombol < PREV
local IsLoading = false

local function ClearGrid()
    for _, child in ipairs(EmoteScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    EmoteScroll.CanvasPosition = Vector2.new(0, 0)
end

local function AddEmoteCard(name, id)
    local btn = Instance.new("TextButton")
    btn.BackgroundColor3 = Color3.fromRGB(22, 28, 33)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(225, 240, 230)
    btn.Font = Enum.Font.Code
    btn.TextSize = 11
    btn.TextTruncate = Enum.TextTruncate.AtEnd
    btn.Parent = EmoteScroll
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    local st = Instance.new("UIStroke", btn)
    st.Color = Color3.fromRGB(0, 130, 75)

    btn.MouseButton1Click:Connect(function()
        PlayUGCEmote(id, name)
    end)
end

local function LoadCatalogPage(pageIndex, query, cursor)
    if IsLoading then return end
    IsLoading = true
    StatusLbl.Text = "Memuat halaman " .. pageIndex .. " dari RoProxy..."
    StatusLbl.TextColor3 = Color3.fromRGB(160, 175, 190)
    PageLbl.Text = "PAGE " .. pageIndex

    task.spawn(function()
        -- Endpoint RoProxy untuk Category 12 (Animations) & Subcategory 39 (Emotes)
        local url = "https://catalog.roproxy.com/v1/search/items/details?Category=12&Subcategory=39&Limit=30&SortType=2"
        if query and query ~= "" then
            url = url .. "&Keyword=" .. HttpService:UrlEncode(query)
        end
        if cursor and cursor ~= "" then
            url = url .. "&Cursor=" .. HttpService:UrlEncode(cursor)
        end

        local ok, raw = pcall(function()
            return game:HttpGet(url)
        end)

        if ok and raw then
            local decOk, data = pcall(function()
                return HttpService:JSONDecode(raw)
            end)
            if decOk and data and data.data then
                ClearGrid()
                local count = 0
                for _, item in ipairs(data.data) do
                    if item.id and item.name then
                        AddEmoteCard(item.name, item.id)
                        count += 1
                    end
                end
                NextCursor = data.nextPageCursor or ""
                CursorHistory[pageIndex + 1] = NextCursor
                CurrentPage = pageIndex

                if count > 0 then
                    StatusLbl.Text = "Halaman " .. pageIndex .. " (" .. count .. " UGC Emotes)"
                    StatusLbl.TextColor3 = Color3.fromRGB(0, 255, 136)
                else
                    StatusLbl.Text = "Tidak ada emote ditemukan untuk kata kunci itu."
                    StatusLbl.TextColor3 = Color3.fromRGB(255, 180, 70)
                end
                IsLoading = false
                return
            end
        end

        StatusLbl.Text = "[ERR] RoProxy sibuk/limit, coba tekan NEXT/SEARCH lagi."
        StatusLbl.TextColor3 = Color3.fromRGB(255, 90, 90)
        IsLoading = false
    end)
end

-- ============================================================
-- 4. EVENT UI (SEARCH, PAGINATION, SPEED, WHEEL)
-- ============================================================
SearchBtn.MouseButton1Click:Connect(function()
    CurrentQuery = SearchBox.Text:match("^%s*(.-)%s*$") or ""
    CursorHistory = {""}
    LoadCatalogPage(1, CurrentQuery, "")
end)

SearchBox.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        CurrentQuery = SearchBox.Text:match("^%s*(.-)%s*$") or ""
        CursorHistory = {""}
        LoadCatalogPage(1, CurrentQuery, "")
    end
end)

NextBtn.MouseButton1Click:Connect(function()
    if IsLoading then return end
    if NextCursor ~= "" then
        LoadCatalogPage(CurrentPage + 1, CurrentQuery, NextCursor)
    else
        StatusLbl.Text = "Sudah mencapai halaman terakhir!"
    end
end)

PrevBtn.MouseButton1Click:Connect(function()
    if IsLoading or CurrentPage <= 1 then return end
    local prevCursor = CursorHistory[CurrentPage - 1] or ""
    LoadCatalogPage(CurrentPage - 1, CurrentQuery, prevCursor)
end)

SpeedBtn.MouseButton1Click:Connect(function()
    SpeedIdx = (SpeedIdx % #SpeedLevels) + 1
    CurrentSpeed = SpeedLevels[SpeedIdx]
    SpeedBtn.Text = string.format("Speed: %.1fx", CurrentSpeed)
    if CurrentTrack then
        CurrentTrack:AdjustSpeed(CurrentSpeed)
    end
end)

WheelBtn.MouseButton1Click:Connect(function()
    pcall(function()
        StarterGui:SetCore("EmotesMenuOpen", true)
    end)
end)

StopBtn.MouseButton1Click:Connect(function()
    StopEmote()
    StatusLbl.Text = "Emote dihentikan."
end)

HideBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    TogglePill.Visible = true
end)

TogglePill.MouseButton1Click:Connect(function()
    TogglePill.Visible = false
    MainFrame.Visible = true
end)

CloseBtn.MouseButton1Click:Connect(function()
    StopEmote()
    ScreenGui:Destroy()
end)

-- Muat halaman pertama otomatis saat dijalankan
LoadCatalogPage(1, "", "")
