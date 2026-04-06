local P, CG = game:GetService("Players"), game:GetService("CoreGui")
local MG, AG = 35601550, 11475162
local R = {["Moderatör Adayı"]=1,["Öğrenci Moderatör Ekibi"]=1,["Genel Moderatör Ekibi"]=1,["Kıdemli Genel Moderatör Ekibi"]=1,["Deneyim Genel Moderatör"]=1,["Uzman Genel Moderatör"]=1,["Yardımcı Genel Moderator Başkanı Yardımcısı"]=1,["Genel Moderator Başkanı"]=1,["Yardımcı Genel Moderator Lideri"]=1,["Genel Moderator Lideri"]=1,["Moderatör Keko"]=1,["Moderatör Yönetimi"]=1,["Topluluk Yöneticisi"]=1,["Genel Yönetici"]=1,["Co-Owner"]=1,["Owner"]=1}

-- UI Kurulumu
local S = Instance.new("ScreenGui", CG)
local M = Instance.new("Frame", S)
M.Size, M.Position, M.BackgroundColor3, M.BorderSizePixel, M.BorderColor3, M.Active, M.Draggable = UDim2.new(0, 190, 0, 260), UDim2.new(0, 10, 0.4, 0), Color3.fromRGB(15,15,15), 2, Color3.fromRGB(200,0,0), true, true
local H = Instance.new("TextLabel", M)
H.Size, H.Text, H.TextColor3, H.BackgroundColor3, H.Font, H.TextSize = UDim2.new(1,0,0,30), "🟥 AKTİF YETKİLİLER", Color3.new(1,1,1), Color3.fromRGB(40,0,0), "GothamBold", 12
local L = Instance.new("ScrollingFrame", M)
L.Size, L.Position, L.BackgroundTransparency, L.CanvasSize, L.ScrollBarThickness = UDim2.new(1,-10,1,-40), UDim2.new(0,5,0,35), 1, UDim2.new(0,0,0,0), 3
local UI = Instance.new("UIListLayout", L)
UI.Padding = UDim.new(0,4)

-- Admin Ekleme Fonksiyonu
local function Add(p, r)
    if L:FindFirstChild(p.Name) then return end
    local f = Instance.new("TextLabel", L)
    f.Name, f.Size, f.BackgroundColor3, f.Text = p.Name, UDim2.new(1,0,0,40), Color3.fromRGB(30,30,30), p.Name.."\n["..r.."]"
    f.TextColor3, f.Font, f.TextSize, f.BorderSizePixel = Color3.fromRGB(255,80,80), "SourceSansBold", 13, 0
    L.CanvasSize = UDim2.new(0,0,0,UI.AbsoluteContentSize.Y)
end

-- Kontrol Sistemi
local function Check(p)
    if p == P.LocalPlayer then return end
    task.spawn(function()
        local mr, ar = p:GetRoleInGroup(MG), p:GetRoleInGroup(AG)
        if R[mr] or R[ar] then Add(p, R[mr] and mr or ar) end
    end)
end

P.PlayerAdded:Connect(Check)
P.PlayerRemoving:Connect(function(p) if L:FindFirstChild(p.Name) then L[p.Name]:Destroy() end end)
for _, p in pairs(P:GetPlayers()) do Check(p) end
