-- Функция поиска одежды в TSUM BETA
local function UpdateESP()
    -- Основной контейнер, где обычно лежат вещи в этой игре
    local ClothingFolder = Workspace:FindFirstChild("Items") or Workspace:FindFirstChild("Clothing") or Workspace
    
    for _, item in pairs(ClothingFolder:GetChildren()) do
        -- Проверяем, является ли объект одеждой (ищем по имени или наличию внутри папки)
        if item:IsA("Model") then
            -- Пытаемся найти, где хранится редкость (Rarity)
            local rarityValue = item:FindFirstChild("Rarity") and item.Rarity.Value or "common"
            
            -- Если у нас уже есть метка, просто обновляем её, если нет — создаем
            if not item:FindFirstChild("ESPTag") then
                -- Создание Visual ESP (Highlight)
                local highlight = Instance.new("Highlight")
                highlight.Name = "ESPHighlight"
                highlight.FillColor = RarityColors[rarityValue] or Color3.new(1, 1, 1)
                highlight.OutlineColor = Color3.new(1, 1, 1)
                highlight.Parent = item
                
                -- Создание текста (BillboardGui)
                local bb = Instance.new("BillboardGui")
                bb.Name = "ESPTag"
                bb.Size = UDim2.new(0, 200, 0, 50)
                bb.AlwaysOnTop = true
                bb.StudsOffset = Vector3.new(0, 3, 0)
                bb.Parent = item
                
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = item.Name .. " | " .. rarityValue
                label.TextColor3 = Color3.new(1, 1, 1)
                label.TextStrokeTransparency = 0
                label.Parent = bb
            end
        end
    end
end
