-- Mars Hub UI library. Load it with loadstring and use the returned table. Executor script; file features need writefile/readfile.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Http = game:GetService("HttpService")
local Stats = game:GetService("Stats")
local Teleport = game:GetService("TeleportService")
local Market = game:GetService("MarketplaceService")
local Content = game:GetService("ContentProvider")
local LocalPlayer = Players.LocalPlayer

local Config = {
    Name = "mars hub",
    Logo = "rbxassetid://74580154961304",
    Folder = "MarsHub",
    Link = "mars hub",        -- watermark text, e.g. your site
    KeyLink = "",             -- unset: "Get Key" reports it
    Discord = "",             -- unset: "Join Discord" reports it
    CheckKey = nil,           -- unset: set function(key) return boolean end
    Font = "rbxassetid://12187365364", -- Inter
    ScreenFill = 0.8,         -- largest share of the screen the menu may cover
    ImageIcons = true,        -- false: draw icons from frames instead of PNG files
}

local Theme = {
    Accent = Color3.fromRGB(10, 116, 255),
    Background = Color3.fromRGB(10, 10, 10),
    Sidebar = Color3.fromRGB(13, 13, 13),
    Selected = Color3.fromRGB(17, 17, 17),
    Section = Color3.fromRGB(18, 18, 18),
    SectionTop = Color3.fromRGB(22, 22, 22),
    Element = Color3.fromRGB(24, 24, 24),
    Text = Color3.fromRGB(240, 240, 240),
    Dim = Color3.fromRGB(95, 95, 95),
    Track = Color3.fromRGB(42, 42, 42),   -- toggle pill
    Knob = Color3.fromRGB(77, 77, 77),    -- toggle circle when off
    Handle = Color3.fromRGB(46, 46, 46),  -- slider grip
}

local Library = { Flags = {}, Setters = {}, Keybinds = {}, Speed = 0.2, Origin = "Top Left" }
local connections, themed, searchables = {}, {}, {}
local popups, drag, capture = {}, nil, nil
local dragInput, locked = nil, {}
local scales, uiScale = {}, 1
local Regular = Font.new(Config.Font, Enum.FontWeight.Medium)
local Bold = Font.new(Config.Font, Enum.FontWeight.Bold)

local function connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(connections, c)
    return c
end

local sequence = 0
local function make(class, props, parent)
    local o = Instance.new(class)
    if o:IsA("GuiObject") then
        sequence = sequence + 1 -- list layouts need a stable order
        o.LayoutOrder = sequence
    end
    if o:IsA("GuiObject") then o.BorderSizePixel = 0 end
    if o:IsA("GuiButton") then o.AutoButtonColor = false end
    if class == "TextLabel" or class == "TextButton" or class == "TextBox" then
        o.FontFace = Regular
        o.TextSize = 13
        o.Text = ""
        o.TextColor3 = Theme.Text
    end
    for k, v in pairs(props or {}) do
        if type(v) == "string" and Theme[v] and (k == "Color" or k:find("Color3")) then
            o[k] = Theme[v]
            table.insert(themed, { o, k, v })
        else
            o[k] = v
        end
    end
    o.Parent = parent
    return o
end

-- stop theming a property that now holds its own colour
local function unbind(o, prop)
    for i = #themed, 1, -1 do
        if themed[i][1] == o and themed[i][2] == prop then table.remove(themed, i) end
    end
end

local function recolor(o, prop, key)
    for _, t in ipairs(themed) do
        if t[1] == o and t[2] == prop then t[3] = key; o[prop] = Theme[key]; return end
    end
    table.insert(themed, { o, prop, key })
    o[prop] = Theme[key]
end

function Library:SetTheme(key, color)
    Theme[key] = color
    for _, t in ipairs(themed) do
        if t[3] == key then t[1][t[2]] = color end
    end
end

local function tween(o, props, time)
    TweenService:Create(o, TweenInfo.new(time or Library.Speed, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), props):Play()
end

-- recolor() that eases into the new colour and stays theme-aware
local function glide(o, prop, key)
    local before = o[prop]
    recolor(o, prop, key)
    o[prop] = before
    tween(o, { [prop] = Theme[key] })
end

-- accent outline shown while an input or dropdown is open
local function outline(o)
    local stroke = make("UIStroke", { Color = "Accent", Transparency = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
    return function(on) tween(stroke, { Transparency = on and 0.35 or 1 }) end
end

-- action buttons: grey at rest, white on hover, accent while pressed
local function actionStyle(b)
    recolor(b, "TextColor3", "Dim")
    local over = false
    local function isClick(i)
        return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
    end
    connect(b.MouseEnter, function() over = true; glide(b, "TextColor3", "Text") end)
    connect(b.MouseLeave, function() over = false; glide(b, "TextColor3", "Dim") end)
    connect(b.InputBegan, function(i)
        if isClick(i) then glide(b, "TextColor3", "Accent") end
    end)
    connect(b.InputEnded, function(i)
        if not isClick(i) then return end
        if i.UserInputType == Enum.UserInputType.Touch then over = false end
        glide(b, "TextColor3", over and "Text" or "Dim")
    end)
end

-- one UICorner per object: a second one is ignored by the engine
local function corner(o, r)
    local c = o:FindFirstChildOfClass("UICorner") or make("UICorner", {}, o)
    c.CornerRadius = UDim.new(0, r or 4)
    return o
end
local function pad(o, x, y)
    make("UIPadding", { PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x),
        PaddingTop = UDim.new(0, y), PaddingBottom = UDim.new(0, y) }, o)
end
local function list(o, gap, dir)
    return make("UIListLayout", { Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = dir or Enum.FillDirection.Vertical }, o)
end
local function box(parent, size, pos, color, props)
    local f = make("Frame", { Size = size, Position = pos or UDim2.new(), BackgroundColor3 = color or "Element" }, parent)
    if not color then f.BackgroundTransparency = 1 end
    for k, v in pairs(props or {}) do f[k] = v end
    return f
end
local function label(parent, text, size, pos, color, props)
    local l = make("TextLabel", { Text = text, Size = size, Position = pos or UDim2.new(), TextColor3 = color or "Text",
        BackgroundTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left }, parent)
    for k, v in pairs(props or {}) do l[k] = v end
    return l
end
local function button(parent, text, size, pos, color, onClick)
    local b = corner(make("TextButton", { Text = text, Size = size, Position = pos or UDim2.new(),
        BackgroundColor3 = color or "Element" }, parent))
    if onClick then connect(b.Activated, function() onClick(b) end) end
    if text ~= "" and color ~= "Accent" then
        local before
        local function hover(i)
            return i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch
        end
        connect(b.InputBegan, function(i)
            if hover(i) and not before then before = b.TextColor3; tween(b, { TextColor3 = Theme.Accent }) end
        end)
        connect(b.InputEnded, function(i)
            if hover(i) and before then tween(b, { TextColor3 = before }); before = nil end
        end)
    end
    return b
end
local function textbox(parent, placeholder, size, pos)
    local t = corner(make("TextBox", { PlaceholderText = placeholder, Size = size, Position = pos or UDim2.new(),
        BackgroundColor3 = "Element", PlaceholderColor3 = "Dim", ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true }, parent))
    pad(t, 9, 0)
    local glow = outline(t)
    connect(t.Focused, function() glow(true) end)
    connect(t.FocusLost, function() glow(false) end)
    return t
end
local function autoY(o) o.AutomaticSize = Enum.AutomaticSize.Y return o end

-- 48x48 white PNGs, tinted at runtime through ImageColor3
local IconData = {
    eye = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAADIklEQVR42u1ZMYsUMRT+Mrsr15w2glu4YufJNnsIYmGhjVdYXCXYKFiIP8ArBCvv/sJZCseJCPaLIJyVhWhxWCgWggvaWenCFbsz89m8wDNkMtlbB3aGfRAmk8l7ed9L3pu8xJBEnSlBzWkJYAlgTmpXJNcUtHNRARiZTQMgl1I044kAyf8HIDNnGG3JM/Moespp++PpV8Rf+QxYK9qBVwGsA9gE0AdwDkBXWdgA+AXgO4DPAIYAPgIYOzOYVT0D7kBXAdwDcAPA2RnH/gngDYAXAN46holXimRsaan6NZIH/JdyklOSKclM3nXJ5NtU6poOSF4vGCtYYpVvy/M0yWcepXPOTrkHzL6MEQ2irINRgjZIjtTgaUAxa2ld0gDQVAEZkdxUIMxxARiSidQfqcGnJYqXUQiIlv1Yxk5CIIqc2KiYvg/gjortvr93rtrHAN4B+ABgJG3nAVwWp1/18LiyKCH2OYC7QecuWTZPxRqTkuknySOST0j2ArPakz5HDq+PJvJ8GVpOIYfddQSFlP9CcuBEkbZTtFMOhCcWxK6jWyEA2+FhhPLW6b6S7ApfR/lOywFk13JH2rrCS09Y9YHY8oHwxfkrKnLkAYfNZCn0lfJQju8ridO3LzKykrFsuL3phlg34qyQ/BZhFRstth2FrOBLJPdIfpKyJ226j+XZLoludELsio5MrvV3IoRZS41JnlHgrXVvF/BP5RtUfyMyxo7skNF2tM56Wi8624Ayxx06yljnzNTazaRMlCUHHr5hhEPr7cialZGoLe19qeeBhEQnJe/V5s7G8y2pTwF01LeOtCXSR+cGRmSVJTz2v9QC8MDKSACk0rghAmLTzB9qwFSe6+on5MsdKH00D0XWLNv4WwBOAkgTha6q9LKKVPWErdsllAJ4raYphnpKoAV/KG2+xCSTb4cOjxFZMWRlvALwG0BbO/FajZz4gpXRiDDaiB9Z7bcSjdjMNWI7XbuEppEpZa2S+kYfqzTiYGvhjxZrf7h73PsBd6Ci43ULmotyvD7rBYcOx5VccMwLoPZXTI255Ktc0eVF9xLAEoCf/gLFuxMozgwpPgAAAABJRU5ErkJggg==",
    user = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAFRUlEQVR42uWaXYhVVRTHf+fcq05o6IQkZpKK2URBBEmaWBhRZGQfUFBv9SB9EBO+1Gs9BEIaUdZjb/WkVC9lmWb4UBkZRGJajJClppFmmDn3nn8v/zMtN/fOzL333Jhww+Z87bVmrbXXXv+11p1MEv/nUa+ARxYmgMKc0grkno02wtaBwnPKKVADmhauDiwF5vvbUeAHKxbXThkFcgu0CHgKWAdc7fdYqUPA+8AbwGF/689OSOpk1nx9UtIpXTiannGc8tpIW+nsRvhNQcBRC12Ed4XfjYZ3m/qlRKfCr7dA5xOh243Ca2XaypXIJoEDuaPMAuAAMOCQmU/SSwvTnwOGgJ9NX8mZyCe5RsAwMNP3eYd/Q6Yd7oJ+fBCaYAeyEK0OAIu7FKAwrxHvQiOAXl93IPMfWWrhI+J2g9aLzUtd8ulKAQxSWbBkNwqUtPMT3n0/A1N6TKSAQnqgcCA7xstAe7Qq/5+sAplzm5EessySbsS8sv9SgRowCmzrIX6X/r/NvGpVKXBRAFnhdUeADSE91iRdp2maDeZRbWZ6sSRzUzadzroo6ksX6EdBk3ca6bIuuxKxTKyqpIyhddJhNuuhrRKLenoo6qOwS7xjxWSV6DaVyEKEyW3lumct1M1FC7payIPK6wxgK/A98CkwmHxP6bpSILeAedL7KSxsw7MZYn+pXKq0ApYIuBl40OtWA/cE92tF11FXohZcobToNGDWBHRngb8T4WcAy4FvgdPm00yULoCffF+3UVK6MfeqT+AmeTiAN9kyt/jQzmmTEpd++4dznz3Ai0bwD4FVwEHgdqNyHbg+1Aw5cB2w10aYCXwMrLSLrQGOjSnRJr5m4f5WSR+p+1GC2B1+PufrPknPStofADBeRyQ9J2m7n8/6+pj51dsBWR4WbE4QdlRSI6Bvu1mu+c78cklzJR0KCJ52L4qEdxwNX3+TtNQGzlspkHnOlLQjIGyjQ6uXAj5tvtN8XShpbxA2zlSh8v2onw9JuiExMqnwNVv+k9D/6XSU1jsjaZ751iUN+O880WYXjkjaGVwq7rokbTT9DMuZpQqUucrmHoSP270jtZbnwbCuTPqGJc0KcqyV9EvC73dJs1OPSYVfGaxTdKlAabGXg/uslrQmWL8Igg0n569UeLkPfHThZyRdY16z4w6URLsSrXtRoPT/d1u4WDO4zTQbMA+uPD2hjQYtafdLWpCHTPFG4Dbf1yooNY47JbjPZeR5g1LMcfb7mwJIKsjwVYJLzVDdXQusi1B/f5WlnoHuNPC5EXe6QSumAwuTxlcq7KIW9XnNoPgrsLMekHZVlQ0n4CobYy1wN3ASWAa8FuqGIeAuYLsVLLPQUWCud09BwTeBL3y/GxghgNbhxMd6PQNb24BkjC6Fn1ck666QtDs5j39JGmwXhS4LJWLRowIl/XEDYooDwy0OZkPSe5JekPSWpBPBmKVBXjX9gPldgMSDjrNVKBCt9oAVKJH4UkkfBIAaHSfipUj8paQr01ytrMgGnSHOqahzXLZSdgF3+v4SZ5Urwve4nqSkrLXg96PrhWNj64ML9WusT7LRMqs8LOkVSSfbZKNnJG2R9LWf//T18ZiN1kPx8bzDUyUdvxBRyjLzG+/yMkeke12gvAQ8BLweStQtwEYXNvOBz1yDnPD9v+G+H72aceqLyyU9ImlJSMywbxchMj0cDmxJ92igGzsD9Yr/b2K89mJm8Hkn1NglMg+F+D8AzPZzI9C93arlEoVu9Pm3CIXDWSS/9uxz43jIB3Rn0hhO6SrpC1HheREwz4i9p5PfEP4BVeZJTx5hjoYAAAAASUVORK5CYII=",
    folder = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAFr0lEQVR42u2aWahVZRTHf3ufcwe8aFpa5FAilk1ClkRavhjRYFQPGvmQFDRAFIoP+WJEL9FDEFLhQ1BCRG9pUJpBDilWJkoUFlQolQNqhbPee8759+D/k+VmHz33er1ewQ8+vr33+Ya11l7Df619Mklcyi3nEm+XGbjYrXqW3zIzKF9nTeYpjI2BZiArMeLcvdaX/QJDF4WBSEAXMA94DNhfwlCaOxyoA4uBX4GK7wecgUTQ9cBc4DlgQi/22glMB/YMJBOJgaTrtwNfAyP8e929cQ5HkAFtwHbgPmDvQDFRDUTUgBdM/Amg3c8rLezTMLG3WAAzgH+9tq+GnYW9z/kGkvpsBqZ6UZLsOmCTGVSwkdzz7gIeNgOyUL4BHgKO9YOQK4ERlTGQXvU9wEZPzDzOAZa3cMgnwJPB0KtmfJ6ZUC+8UxLmUNO1q6CujWYMrLDHOQl0mJkZlkDehIAs2MjnwCygJ6w5CnT3UfKd3vsj921W7TNdtaSKJCR9plPthMe3JOWS2vx7s567d0la67Xdkmrq37ZD0uxwJpJO6znAgUJkPdhM70oMGEt7llWnLcAUnUev+Y02gPHAMmBUQAdnYKFqE+OhRS+UW98fAVYV3G/Wx14NwuhxcJ1jBipFotUE4/SWiaP2ShN7KYSibbUB9wLzgRuD7j8LvG8BZdV+jiuNcNDv/bDfT4Yna4IHmmJVXQFUqhcgOKqfoHpSo2/tSsdYjfKgOdmFYIBWImgv4kENOGQGElOnHc7ljGwA2hBgWHCtdWBkekuDnYEsCFoBXNYGowoV09YUrI4BLwH/mPAPgC/MTL06CFQ4qcYNzkcO2W12B0fwKbAWuBL4o9Wk/kJLO0KGaQGyV4GngI9DUiTgP/czEGl+kVWlI9BRNwPdwJ8ht5Dn3VoGp/OLQPyDwHf26ydM5G0hQLX7foh/73KW97ODWseZYVOqGpouM2w97vE1P6+eA0632jNJDwS4vkXSAknbfd8ojDskLZK02veHPD4T960OoORz4A1L+CRwp3uEH/WgXuOBN8PzoS7vbIhJzUCpUApAjzvvbg8Vj3oAgZVAUz3YRW5weL/HrMwGsiZBpD9cZeYU8S8nJVnA9Knvsqv8pYSZzK70R9tAVpbQFCtv/VXTSVndCd8vDEQ1fO4C4CZgJjDZcHlPwWM9D1xh9UuuNasG/RtVkPzw83wLWVCfaX4DkxywIuReCCwpBLaVLjBscGJTNz3zgK+A0cBW4GBM6pcXkvqVwQtlLfY8JNzp2aQSL1P39d8uGlQK69p9vcLzesL6tHa7pDExqf+yYBdT7ZdrvUjCGyG1TO0OB6fj3iuWRbY7SYml+XRdAbaUlHCSOt4MPFoNCzd5Qno2yobzit3X2YpTZcWoBAMOhzJlNVYUgHGF6KxwX7MrjZ6sEgoO+4A1maS0sMsHD/PBFW/UAxxpUe87vNciYKmv24DZFsIk4J0gjNyRebWZbIQzR9ojXRXeyFLge89ZD+xIES3ZwauhkFSz7vWlnZR0XZMi2O6wf8P3dxfmjZa0PsxLCGFEMboXQz2SZkpaV0JUo4VeD0Y3LuxdldTp6/klhllzZfB1SR9K2h8MNglxidd3er9cEmUSSteLjT/q4aCztYYJOSzp5cKbTeNQSas8t8e9WQmyFrSgIWmzpLEFYZd+I4sfJkbbMHvTDgO7g2Emve6yrk8PNlYMmtGIi79XnMzM8AeUU/PPghwr54E88xLVnFJAlTslvS3pQBM0eljSe5K2+v6Ix6fjW20FAue97FnJHunAH0zgXkmT/XyUpBeDCjYkvRts6FpJv5n4PZImxjPoJ6zfam+XNFfSBN93eBxbYOCJYLBIurqwbsDzgdS6/TUnfpfLDOSS/+80aMvC7/vCukFT2GoEFLDNRdxOG+iaApLNmlW6s0Hwd5uEBK7xh8GNIWk5J3H/A5QtM9JsB0lNAAAAAElFTkSuQmCC",
    search = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAERklEQVR42tVazWtUVxT/vftmOmophaoxW226KaWFuhC1xUCMC6mFLgSDSGi3+jfM/1C67kpCshCEUhdmY4uGVhK/wAoanIIgStUiFmlNMu/XzblwOL7PO3fieODw3rtz3/m8595zzpuEJN5maEWklQhqoODIKpCK0JlgnrBOkAD6sRVIApZQIgJZYbYC2A7gXXl+CeAZgH9zlM5ieaapAqkR/EsARwB8AeBDADsAbJHf/gPwFMB9AFcALAK4XEIrDEjWxVSubZLfkVxmc1iWd9uGZjDWmZSQdHI/TfKGEigjuS64VoD+90y9d0NoQWgnw1JAC99VAqyT7JPcEKyCDYXrarw7qBJlMeC3RQI4C+CkrNlE7TypzH0O4BaAVQAPZWwcwB4AnwEYk7FM0aS8PwfglBkfOAYSki25nxNrrcm1ryz4G8lvSY6XWOkDksdJLhqPaJpzMrfV1BNVAds1jDzjZyRnzTtOBNDozJxjJP9Uy1DT7oYEdpnwk4aRF/42yQnjqaQijlKlzBjJS4p2pnhMNlWiKGjbJO+oJeOXzR9qubQDgs4vy20kf8mhf0fo1g7qIgazyuqZMPib5G4zLwS9dd8n2VP0vYdnm/Ao8sBNIay3yVMDWL7IUIeMApnwDvKAt8wB5doNdYJGOTlzlDhvzhaKDLX4ObPvA8BXas/28IOZEwMo9L5XWWtmZKjkpxXwLx80CdcLABfkOWY67PktAeiplFvLkDVVoCOnp4Zrkha7yMWJP4nXTZYKkaGjTu5KBfx1DMBOxQCSHiRG2dhw1zzvVOlHbQ9AipGOGXs07LIQwGOz5juqMEqaKFC2VocJwTysAi8BvDJjuyLvPnkwZpbtK5EFVd53xgJ/AXhi5kwIkWF64iPz/ERkaeQBJ5r3zNr7HMB7dXaEAOgL34NmvCeyuLoe0PdLhsEOANMifBpReE9rL4CPjYGW6saoM/syAPyc89uZITSpfAV2Wi1jZ2So5lcjmfP5ydEImajNuz6VgiZKMleUTveF8AMpDwdN6pyqOa7nJI5R0umiguZXKUZCPaEVXzBGilLQFJWUuuy7ZDyR1mDmlMIdkvOGdp/kPzFKyqqi3itxj+RUzjutHNRz9pK8amh566+E9IhC2iq6kXWO5GGS71RYfz/JH02DIFPC++tCUyVCG1v2e8AqgN8lq9SNrQkA+wB8kpP3OLN99uVsWAAwow4xDtLcLWstbpgALINMvaO9sFLQ6Jqv64lYzd28Zq4ds83dKbMbrYUo8abb694w86FKvOkPHJlqFM8DOCElZltddUy8VjuMwiempIESyWs5UoScJq+Jm3eIpTXjrGw5+T5sEhIDdYNdYxLwfpkSi3KSu2EoENMIZUp8o3OxFkYLqA65Gbn3McFBv1JuJjrljYtqG75ol1DILrRZ4NMYB+BrGfvJfGcbaQW0EpvyZ49hxURiDjEOepCNFPwPkLTF8JgZ3mMAAAAASUVORK5CYII=",
    chevron = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAABlElEQVR42u2ZPW7DMAyFn39yv465QNMa6JTJl0jXDj1Ab9Opp2kcvy40oCiyLclUgKAkQMiWEPJ9Eo1IdkUSj2w1HtwMwAAMwAAMwAAMwADuANDMXGtbcp4qYjdaAWBE31bLylNHBu0AfIt30tfKuIa1C3mWc5Cc80baA2+tl7Hdwu9jfYrxFshz8LTc+FzQShwkf0gOJH+dliSPMt4qiN+TvHg5Bsnt67nyNqE+a3mwagAXACcZe5cSGBLLZgfgDGAP4CtQlnHlmVBCZ5KjXI9yn7sS7sxTZn90Smda5ZfcEpq8lraXgIMCxJr4KebJ05AF4NIfFVYiVXwzV/spAJWTeAtEqvh2TXwsADxRORBFxKcC5EIUE58DkANRTHwuQArEK8mnUuK3AMRAjN62QF38VoA1CHpA6uI1AGIgWEq8FkAIYghAqIvXBAhBTDtKdwerKl4bwP3D6gPloy6eZNSRMvVY2MjWugPwLP2fAD5kbNQ8jmoD3PscXey1CgNvGMrMlH0jMwADMAADMAADMIB/DPAHxU/yKb+hIrIAAAAASUVORK5CYII=",
    up = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAABdklEQVR42u2Yz27CMAzGnf55xz0BUrXtAhfOu8OjceJpIO23i5G8kmxpsCuYbMlKW5r6+zVWsRMA0CtbQy9uDuAADuAADuAADvBfAdrMsaoFo2IuEBEKrj3lCnQsdCCiE/vA1zoG0TMAmt7z+IF728/uUXEL8W8ARgAXAJH9whBbvqd7NgApHgAmdojzaAFhIX6ciZcQV20Ia/EjuxmEtXgkUkoVwkr8TeAXgHc+jhYQluIPYs5O/KYKYS2+E3O2FhDW4sNMlDrEGuKpEqJPPKMKoFUQXwvRPgrQ8PiZ+YddIr4UIs5qp6YW4Ea/SXwGa8UvXYnNXyuRCxCEmLMoyjTE5yDkC4qcqueEnh/eLai8JzH2RHQkoh3X+GNFsxJ57pHPD0R05R5lKu5VFqSQtEfefO4Lt0/EqU4hmUoEYABwYh/EQ4NCNRtEOqXi/BqjpCdeq7+tilOSZ0jsMFjsBFTFsdqV8I0tB3AAB3AAB3AAB3CAFewbnsaAmy895JIAAAAASUVORK5CYII=",
    close = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAACVElEQVR42u2ZvYoUQRSFv/5hhUmEZXZR830NQcw0NNSX2AcyElk3MtpQdjEUQzUYX8BARAwWHXf6mNzBopmZrp/b4GAXFNPU9Jy639St6lPVlST2udTseZkAJoAJYM9Lm3BvBTR2vQK8198s/SryOVBtEKwcIbL12wTxOfDU2l4CXy0FO4c07rboD0NI2lUrq0eSFvpbFpIO7Z5mQGNXrU3/9gb9o6D/rRpDk7ixf+AZcAL8BJZ2/RqYWb7WmWmD6T83zaX1cWJ9KpgXLqtQDRwAN8B94MIgukStymoHnAFPTPMgOabIFJoHQ/y793kpaRakRIzm+r4z01j2ND9bn4MpRGSHSDq2YEsgYoL/IOler+8igDCoWQFETPAfJd1JWRxSVoymAGKU4FMBckditOBzAHIgmrGCzwVIgbg1ZvAlALEQF5JebPmuOPhSgCGIVWANVmME7wHQh7jqBbySdNNrcws+xgvFlLWNuAYemb2ogvbGrivgHfAA+GLtq39lR7Y2XdfAtw02WNb2A/juupdwSKFwnX8VkUJXid5p1Dmw6SEVM4kvvSC8g++v8+8lvXFysa4Asa5yLqkNVid3iLGCD5fKqtDFugLkGDMPK+4CUBe4ylwDiPeGpsSYjTISKVvKuaTzQlcZC3HstaWM2dSnepsYiIXXpr61z1MT/uXkKndBrPs47cXgYuY6O3xqgU/Aw0xjFhrAx8Bb01wmH1UWHC3edbDE698e5h4txpxO7zrc9bDERYe7/8Xxeujnx3rBka0fOwLTO7IJYAKYACaAjeUPB25W9lCeLkYAAAAASUVORK5CYII=",
    gear = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAE9ElEQVR42u2aP4gfRRTHP7O/u3hc9CBBwRyxMQhnGkOEEwuLgDYprGxsTJc0CfYxNkl3cpBY5Y8gZ2NjkyvkCEggKZIIJ9pExGgjiGC4hPMSudxv99l8Rx/rzs7+LhslpwPD/HZm3p+dmfed997+MDN6rIXaXWZ20cx+V72oPj+nlxrMjJ5KULsduArsA8yNfQ28BtxTXy+CC/orAyl1SMo/kOJBv/cB72jOoC+hxQirGzrOnQWqGu9Cfa/2La/osKpBq2buua1UCb4F8EsHxQdOXsjtVpEZK8VoJzDunjdbVjPjJhnjkhmfi1FfIG7568AV4DvgJvCexuo7EYAxjVlmhQvNDQ0rX0jGTcm8Ih2qpK4N0DRQe8Cay0caHxMkDmr0C5q34Wji71MNsgrxQrybyoGabn/WFJYHM7su4nUzq8ys1G8zs/kazS4zO2ZmS2a2qvmVUyA+39WcY+5eiHXeySs1P8q7Lp2K3AsEtTskrK6IX805M9ttZmfMbMVGLyui3S1e9V2rv/iOmo6NF1lEnCeA74Fpd26bkOY34Cn1Dd3c0GKkldox9UUeVUKOAT8DLwDrTsdGI45QuQ6c1e8yYeQmwUOnUA5mo7GOiWYoHpYw0lLzz0qnwd9AosEGgjPOC4mt9Vv8sCXFI8q84Iw9dDFiagYz36Oyo77UfA1Y6PoC8SUivM1pRcp/QPlSsuYcXIfNeqPxXD4J/OQMNnS4Tb0bUHZ0RcwZ9nPAmjPmTflCQcQngSmnWJsfFJxBe59qzPFrk1dK1knHL03QsgMRrp4BftAutK1+RIw14FPgc0ExgsCDwNviU7Y4aVGhNWAP8GsdOptQKJ53XyfUHs0gkZnZUO01M5tpsasZzfE0bQh0tKaLryEacciEbZeECsMWozMzu2Fmk6IZd9AXIXlcY5Oaay2gMJTMSxndQjxCk4qWXgFuK+wzubXvatut4fjEbb0HvAT8qLM+TByPOPY88I3CTxJ8g47RGWBDz9uBp4EbwCfAfcxs2syWNwl5cavPO8jLBeJxzvkOR7OtLJvZdAGcA/Yrbh021Jx/D7A4QsgZ6RY7QnKTTg+k87lgZhuC01EDfH+k9gLfukAod7dUwIsKXEgcz1ypgKrPrMS/UgpgSe2oRyg4T3VPwu1OyQyiIXM5th2hAlgqgCPAV8A2oUS9drn63xwx2DfR0MHGmnTaJp2PeBg9BLzs7CH66G9pvO0F+obRWO4DnzmXolJdBhYijD7WF1nhEKC+TRNqF1t9kb/yR7PAF8CMLp7SrVipvhnNmc3ke8xBrdelfrRtyzhzqRrzMKc73pplx4Cly+1+OpUL+s8ENMHdmieERF1uzFxAk6M1yTrhUi1puq0Y1D/2aZVoNMfF4EFG8MYmX6RySqboo+zjKYPecqnFWCaVGWhSZqj+D+RGfwjc2URq8Y5o94pX0eCCxAWZSrozjyC9frclvb76qNPrfXzgONXygWOh7w8cqYxwAVwG3tA339vALWHzYZe1rtylNSG6jZYjFHlPuHiicq7FYcm4JZlXpcNl53N1diX8du103mQuWH+/ZQc+7hj8j0smua/7Y5mYc6B2xd2oVSYImXrIr/1xF1fcc0lLgEFmy73vU3ZQ4tmE71J1CDmtFmJaTmbXoN5GCBmvNWQnovJf9i3v/z97JNKBBxVNrasuqm8tE92NXP4AQSAfkyzX4RAAAAAASUVORK5CYII=",
    key = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAAEEElEQVR42t2ZTYsdVRCGn9M9EzCiC5kkgzsluouQnUQJSnYigeBG0GXyA3ST+QMBXQR/gYILCZKtQjbBD0aiMXEh0cUk6HaiLgYJ6Mzc7tdFqqA8dN/bfdNzpycHmj7dfT7eqlPnrarTSRIHuSwdAIwJKK1eAf/TeBr5CqQccP5uzCtQADWwArxj7z4D/opCjHUFCgP4NPAj8IK9vwu8YkIAqBip2WACfGzgd4B/rf6ufStd0rGBT2Y6V4C3gAlwqBWrpLFcSVJh9St6WHbsvmv3u5JWrO1D8x8J+KID+DuSng3CMhYBilBvA/+LpFVrU8b+YwG/IunzvuAl7SuNOlU+BdwyhpmYb6rt+6/AGWDTWKdqGmS/qfITA78bwCfgJvD6NPD7JUAbVS4HoRLwN7DVEk7sG41Oo8pK0iTUJelrSYfb7H/Rm3gWeGV138RfBSGKIQRIpo2l7CojP8/hpG5Jup69i0IczX1AXwHKJg20UGPZE/wdo9IlM5smITZyL9yVRj2s9XIMeAl4Hli1d5vAb8DPwP0sYarDhn3b2GY5UGakygQ8AXwJvBba7Fg89D7wkb2bdNnEUZPnJH0haUvtZcvanMtWoKuH9ZU6LOkba7Mt6R+rv2ffl7qYkIM/LelGBrQyEPGqsjY/SDoj6dOeHtbrz5jZKJjQkS4mlMxsKmANuBSeY0qnFn5XGMOLe9Yms2lyUp2ysTYT8uW53MDPE80ukcvrsDJVl9gmM72Z7/KcuDQtXbQN4+7dNeLa+hb4Hrhn/Y4DLwOnrU0dViSF55+AN2eFB5lHbj2RyFfAtXHKNLdrd79km/HEFK2dCBs29vNVecPaLQ/lIJuSitth0trulaQLWdvckUUfcSGYXh0EuNnDn/QSwLV/NtOY388HzRUznJhr93zLWGc72H9vARzUtaAxn/BqAJ86hhouxNUA3lfjWltcM68ADuqIpAcZg2xLejELB7pmWsn6bmds9MDmoqNCpl5F4OuTwJPGGM4A3wEbgUm6FmedDRvDubu2OU4OlY8UITs6HiZ3ulpvcEp9x14PtFhnc6UhBTjW8P33qdnQ7CIbIy9Hh0ysD3QpgobvN3x/7hGXOdkYefljyB8cLsC9BqFezWyXnhtZNkYM9uJcj36m8zjQqEzrfxpjKGj9kIXTfpydOppNaX0u2Rh1GHfd5iqGWoHHIpRYVDB3OzuJHlSAvQqn41inhtR+U0rpScZF4IOQ0KSQFnZNaNzG/dhwDfiwQyIz1x7Yi5RyEpjncn6asBcmlJ+8IWktgJgEUJOGU4n4LebFa8Fs0iIEGOpY5Yb1HdTm+56NDnGwtWfg5z1aXJ1xtLg5pe/wPxt6/GIqO8ZFHqJXi4hG5/lHlgLI+KtIWTK0kPIfOl5ndprqro0AAAAASUVORK5CYII=",
}

local function unbase64(s)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local value, out, acc, bits = {}, {}, 0, 0
    for i = 1, 64 do value[alphabet:byte(i)] = i - 1 end
    for i = 1, #s do
        local v = value[s:byte(i)]
        if v then
            acc, bits = acc * 64 + v, bits + 6
            if bits >= 8 then
                bits = bits - 8
                out[#out + 1] = string.char(math.floor(acc / 2 ^ bits))
                acc = acc % 2 ^ bits
            end
        end
    end
    return table.concat(out)
end

local iconAssets = {}
local function iconAsset(kind)
    if iconAssets[kind] ~= nil then return iconAssets[kind] end
    local asset = false
    local custom = getcustomasset or getsynasset
    if Config.ImageIcons and custom and writefile and isfolder and makefolder and IconData[kind] then
        local good, result = pcall(function()
            local dir = Config.Folder .. "/icons"
            if not isfolder(Config.Folder) then makefolder(Config.Folder) end
            if not isfolder(dir) then makefolder(dir) end
            local file = dir .. "/" .. kind .. "_v4.png"
            writefile(file, unbase64(IconData[kind]))
            return custom(file)
        end)
        if good and result then
            asset = result
        else
            warn("[MarsHub] icon " .. kind .. ": " .. tostring(result))
        end
    end
    iconAssets[kind] = asset
    return asset
end

-- fallback without custom assets. Scale units only: UDim offsets are whole pixels.
local function frameIcon(root, kind, color)
    local parts, strokes = {}, {}
    local function shape(cx, cy, w, h, radius, key, angle)
        local f = make("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(cx / 24, cy / 24),
            Size = UDim2.fromScale(w / 24, h / 24), Rotation = angle or 0, BackgroundColor3 = key or color }, root)
        make("UICorner", { CornerRadius = UDim.new(radius / math.min(w, h), 0) }, f)
        if not key then table.insert(parts, f) end
        return f
    end
    local function disc(x, y, r, key) return shape(x, y, 2 * r, 2 * r, r, key) end
    local function ring(x, y, r, w)
        local f = disc(x, y, r - w / 2, "Background")
        f.BackgroundTransparency = 1
        table.insert(strokes, make("UIStroke", { Color = color, Thickness = math.max(1, w * root.Size.X.Offset / 24) }, f))
    end
    local function line(x1, y1, x2, y2, w)
        local dx, dy = x2 - x1, y2 - y1
        shape((x1 + x2) / 2, (y1 + y2) / 2, math.sqrt(dx * dx + dy * dy) + w, w, w / 2, nil, math.deg(math.atan2(dy, dx)))
    end
    if kind == "eye" then
        shape(12, 12, 22, 15, 7.5); disc(12, 12, 4.8, "Background"); disc(12, 12, 2.4)
    elseif kind == "user" then
        disc(9.5, 6.5, 4.6); shape(8, 17.5, 14, 8, 4); ring(17.8, 17.8, 3.5, 2.4)
    elseif kind == "folder" then
        line(2, 5, 2, 19, 2.1); line(2, 4, 8, 4, 2.1); line(8, 4, 11, 7, 2.1); line(11, 7, 21, 7, 2.1)
        line(21, 7, 21, 11, 2.1); line(2, 19, 10, 19, 2.1)
        for a = 0, 135, 45 do shape(18, 18, 11, 2.4, 0.8, nil, a) end
        disc(18, 18, 4.2); disc(18, 18, 1.9, "Background")
    elseif kind == "search" then
        ring(10.5, 10.5, 7.4, 2.3); line(16, 16, 21, 21, 2.3)
    elseif kind == "chevron" then
        line(5.5, 9, 12, 15.5, 2.8); line(12, 15.5, 18.5, 9, 2.8)
    elseif kind == "up" then
        line(5.5, 15, 12, 8.5, 2.8); line(12, 8.5, 18.5, 15, 2.8)
    elseif kind == "close" then
        line(6, 6, 18, 18, 2.4); line(18, 6, 6, 18, 2.4)
    elseif kind == "gear" then
        for a = 0, 135, 45 do shape(12, 12, 21, 4, 1.5, nil, a) end
        disc(12, 12, 8); disc(12, 12, 3.4, "Background")
    elseif kind == "key" then
        ring(8, 16, 5.5, 2.4); line(12, 12, 21, 3, 2.4); line(17.5, 6.5, 20.5, 9.5, 2.4)
    end
    return parts, strokes
end

local function icon(parent, kind, pos, size, color)
    local root = make("Frame", { Size = UDim2.fromOffset(size, size), Position = pos, BackgroundTransparency = 1 }, parent)
    local parts, strokes, image = {}, {}, nil
    local asset = iconAsset(kind)
    if asset then
        image = make("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = asset,
            ImageColor3 = color }, root)
    else
        parts, strokes = frameIcon(root, kind, color)
    end
    local api = { frame = root }
    function api:Set(key)
        if image then glide(image, "ImageColor3", key) end
        for _, f in ipairs(parts) do glide(f, "BackgroundColor3", key) end
        for _, st in ipairs(strokes) do glide(st, "Color", key) end
    end
    return api
end

local function logo(parent, size, pos)
    local img = make("ImageLabel", { Size = size, Position = pos, BackgroundTransparency = 1,
        Image = Config.Logo, ScaleType = Enum.ScaleType.Fit }, parent)
    task.spawn(function()
        pcall(function()
            Content:PreloadAsync({ img }, function(_, status)
                if status == Enum.AssetFetchStatus.Failure then
                    -- decal ids do not load directly; the thumbnail url does
                    img.Image = "rbxthumb://type=Asset&id=" .. Config.Logo:match("%d+") .. "&w=150&h=150"
                end
            end)
        end)
    end)
    return img
end

local gui = make("ScreenGui", { Name = "MarsHub", IgnoreGuiInset = true, ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999 })
local ok = pcall(function() gui.Parent = gethui and gethui() or game:GetService("CoreGui") end)
if not ok then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
local overlay = box(gui, UDim2.fromScale(1, 1), nil, nil, { ZIndex = 50 })

local function autoScale(o)
    table.insert(scales, make("UIScale", { Scale = uiScale }, o))
    return o
end
local function fit()
    local v = gui.AbsoluteSize
    if v.X <= 0 or v.Y <= 0 then return end
    uiScale = math.min(1, v.X * Config.ScreenFill / 620, v.Y * Config.ScreenFill / 450)
    for _, sc in ipairs(scales) do sc.Scale = uiScale end
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), fit)
fit()

local function purge()
    for i = #themed, 1, -1 do
        if not themed[i][1]:IsDescendantOf(gui) then table.remove(themed, i) end
    end
end

local function fade(parent)
    local cover = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Background, ZIndex = 20 }, parent)
    tween(cover, { BackgroundTransparency = 1 })
    task.delay(Library.Speed, function() cover:Destroy() end)
end

-- roll a centre-anchored panel open or shut while its top edge stays put
local function unroll(f, width, height)
    local p = f.Position
    local top = p.Y.Offset - f.Size.Y.Offset * uiScale / 2
    tween(f, { Size = UDim2.fromOffset(width, height),
        Position = UDim2.new(p.X.Scale, p.X.Offset, p.Y.Scale, top + height * uiScale / 2) }, Library.Speed * 1.5)
end

local heights, opened = {}, {}
local onToggle = {} -- popup frame -> function(open)

local function inside(o, m)
    local p, s = o.AbsolutePosition, o.AbsoluteSize
    return m.X >= p.X and m.Y >= p.Y and m.X <= p.X + s.X and m.Y <= p.Y + s.Y
end
local function closePopups(keep)
    while #popups > (keep or 0) do
        local f = table.remove(popups).frame
        opened[f] = nil
        if onToggle[f] then onToggle[f](false) end
        if heights[f] then
            tween(f, { Size = UDim2.fromOffset(f.Size.X.Offset, 0) })
            task.delay(Library.Speed, function()
                if not opened[f] then f.Visible = false end
            end)
        else
            f.Visible = false
        end
    end
end
local function togglePopup(frame, anchor)
    for i, p in ipairs(popups) do
        if p.frame == frame then closePopups(i - 1) return end
    end
    local p, s = anchor.AbsolutePosition, anchor.AbsoluteSize
    local view = gui.AbsoluteSize
    frame.Visible, opened[frame] = true, true
    local full = heights[frame]
    local w, h = frame.AbsoluteSize.X, full and full * uiScale or frame.AbsoluteSize.Y
    local y = p.Y + s.Y + 4
    if y + h > view.Y then y = math.max(0, p.Y - h - 4) end
    local origin = overlay.AbsolutePosition
    frame.Position = UDim2.fromOffset(math.clamp(p.X - origin.X, 0, math.max(0, view.X - w)), y - origin.Y)
    if full then
        frame.Size = UDim2.fromOffset(frame.Size.X.Offset, 0)
        tween(frame, { Size = UDim2.fromOffset(frame.Size.X.Offset, full) })
    else
        -- auto-sized popup: a fade cover would count as a list row and stretch it
        local scale = frame:FindFirstChildOfClass("UIScale")
        scale.Scale = uiScale * 0.92
        tween(scale, { Scale = uiScale })
    end
    table.insert(popups, { frame = frame, anchor = anchor })
    if onToggle[frame] then onToggle[frame](true) end
end
local function popupFrame(w, h)
    local f = corner(make("TextButton", { Size = UDim2.fromOffset(w, h or 0), Visible = false,
        BackgroundColor3 = "Section", ClipsDescendants = true }, overlay))
    if h then heights[f] = h end
    make("UIStroke", { Color = "SectionTop", ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, f)
    return autoScale(f)
end

local function isPress(i)
    return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch
end
local function startDrag(input, fn, source)
    drag, dragInput = fn, input
    local o = source and source.Parent
    while o and o ~= gui do
        if o:IsA("ScrollingFrame") then
            o.ScrollingEnabled = false
            table.insert(locked, o)
        end
        o = o.Parent
    end
    fn(input.Position)
end
local function stopDrag()
    drag, dragInput = nil, nil
    for _, o in ipairs(locked) do o.ScrollingEnabled = true end
    locked = {}
end
local function draggable(handle, target, onTap)
    connect(handle.InputBegan, function(i)
        if not isPress(i) then return end
        local from, start, moved = i.Position, target.Position, false
        startDrag(i, function(p)
            local dx, dy = p.X - from.X, p.Y - from.Y
            if math.abs(dx) + math.abs(dy) > 6 then moved = true end
            if not moved then return end
            closePopups()
            local v = gui.AbsoluteSize
            local x = math.clamp(start.X.Scale * v.X + start.X.Offset + dx, 0, v.X)
            local y = math.clamp(start.Y.Scale * v.Y + start.Y.Offset + dy, 0, v.Y)
            tween(target, { Position = UDim2.new(start.X.Scale, x - start.X.Scale * v.X, start.Y.Scale, y - start.Y.Scale * v.Y) }, 0.08)
        end)
        if onTap then
            local c
            c = i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then
                    c:Disconnect()
                    if not moved then onTap() end
                end
            end)
        end
    end)
end
-- connected here because the loader yields before the rest of the script runs
connect(UIS.InputChanged, function(i)
    if not drag then return end
    local mouse = i.UserInputType == Enum.UserInputType.MouseMovement
        and dragInput.UserInputType == Enum.UserInputType.MouseButton1
    if mouse or i == dragInput then drag(i.Position) end
end)
connect(UIS.InputEnded, function(i)
    if i == dragInput or i.UserInputType == Enum.UserInputType.MouseButton1 then stopDrag() end
end)
-- pointer position as a 0..1 fraction of a gui object
local function fraction(o, p)
    local a, s = o.AbsolutePosition, o.AbsoluteSize
    return math.clamp((p.X - a.X) / math.max(1, s.X), 0, 1), math.clamp((p.Y - a.Y) / math.max(1, s.Y), 0, 1)
end

---------------------------------------------------------------- notifications
local toasts = autoScale(box(gui, UDim2.fromOffset(240, 500), nil, nil, { ZIndex = 80 }))
local toastList = list(toasts, 6)
local origins = {
    ["Top Left"] = { 0, 0, 12, 84 }, ["Top Center"] = { 0.5, 0, 0, 12 }, ["Top Right"] = { 1, 0, -12, 60 },
    ["Bottom Left"] = { 0, 1, 12, -200 }, ["Bottom Center"] = { 0.5, 1, 0, -12 }, ["Bottom Right"] = { 1, 1, -12, -12 },
}
function Library:SetOrigin(name)
    local o = origins[name]
    if not o then return end
    Library.Origin = name
    toasts.AnchorPoint = Vector2.new(o[1], o[2])
    toasts.Position = UDim2.new(o[1], o[3], o[2], o[4])
    toastList.VerticalAlignment = o[2] == 1 and Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
end
Library:SetOrigin("Top Left")
function Library:Notify(title, text, duration)
    -- the list layout owns the slot, so the card inside it is free to slide
    local slot = autoY(box(toasts, UDim2.fromOffset(240, 0)))
    local side = origins[Library.Origin]
    local away = side[1] == 0 and UDim2.fromOffset(-260, 0)
        or side[1] == 1 and UDim2.fromOffset(260, 0)
        or UDim2.fromOffset(0, side[2] == 1 and 40 or -40)
    local t = corner(autoY(make("CanvasGroup", { Size = UDim2.fromOffset(240, 0), Position = away,
        BackgroundColor3 = "Section", GroupTransparency = 1 }, slot)))
    pad(t, 9, 7); list(t, 2)
    autoY(label(t, title, UDim2.fromScale(1, 0), nil, nil, { TextWrapped = true }))
    autoY(label(t, text or "", UDim2.fromScale(1, 0), nil, "Dim", { TextWrapped = true, TextSize = 13 }))
    local time = Library.Speed * 1.5
    tween(t, { Position = UDim2.new(), GroupTransparency = 0 }, time)
    task.delay(duration or 4, function()
        tween(t, { Position = away, GroupTransparency = 1 }, time)
        task.delay(time, function() slot:Destroy(); purge() end)
    end)
end

---------------------------------------------------------------- elements
local Group = {}
Group.__index = Group

local function group(frame, section) return setmetatable({ frame = frame, section = section }, Group) end

function Group:row(name, height)
    self.order = (self.order or 0) + 1
    local r = box(self.frame, UDim2.new(1, 0, 0, height), nil, nil, { LayoutOrder = self.order })
    if self.section and name:match("%S") then
        table.insert(searchables, { row = r, name = name:lower(), path = self.path .. " > " .. name, reveal = self.reveal })
    end
    return r
end

local function register(flag, set, default, callback)
    local function apply(v)
        v = set(v)
        if flag then Library.Flags[flag] = v end
        if callback then task.spawn(callback, v) end
    end
    if flag then Library.Setters[flag] = apply end
    apply(default)
    return apply
end

local function colorpicker(anchor, o)
    local h, s, v = (o.Default or Theme.Accent):ToHSV()
    local alpha = o.Alpha or 1
    unbind(anchor, "BackgroundColor3")
    local f = popupFrame(190, 208)
    label(f, o.Name or "Color", UDim2.fromOffset(170, 16), UDim2.fromOffset(10, 4))
    local sv = box(f, UDim2.fromOffset(150, 130), UDim2.fromOffset(10, 24), Color3.new(1, 1, 1), { Active = true })
    local white = box(sv, UDim2.fromScale(1, 1), nil, Color3.new(1, 1, 1))
    make("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
    local black = box(sv, UDim2.fromScale(1, 1), nil, Color3.new(0, 0, 0))
    make("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, black)
    local cursor = corner(box(sv, UDim2.fromOffset(6, 6), nil, Color3.new(1, 1, 1), { ZIndex = 3 }), 6)
    local hue = box(f, UDim2.fromOffset(10, 130), UDim2.fromOffset(170, 24), Color3.new(1, 1, 1), { Active = true })
    local keys = {}
    for i = 0, 6 do keys[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6, 1, 1)) end
    make("UIGradient", { Color = ColorSequence.new(keys), Rotation = 90 }, hue)
    local bar = box(f, UDim2.fromOffset(170, 8), UDim2.fromOffset(10, 162), Color3.new(1, 1, 1), { Active = true })
    make("UIGradient", { Transparency = NumberSequence.new(1, 0) }, bar)
    local hex = textbox(f, "#rrggbb", UDim2.fromOffset(82, 22), UDim2.fromOffset(98, 178))
    local rgb = textbox(f, "r, g, b", UDim2.fromOffset(82, 22), UDim2.fromOffset(10, 178))

    local function refresh()
        local c = Color3.fromHSV(h, s, v)
        sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
        bar.BackgroundColor3 = c
        cursor.Position = UDim2.new(s, -3, 1 - v, -3)
        anchor.BackgroundColor3 = c
        hex.Text = "#" .. c:ToHex()
        rgb.Text = string.format("%d, %d, %d", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5))
        return c
    end
    local apply = register(o.Flag, function(value)
        if typeof(value) == "Color3" then h, s, v = value:ToHSV() end
        return refresh()
    end, Color3.fromHSV(h, s, v), o.Callback)
    if o.Flag then
        Library.Flags[o.Flag .. "_alpha"] = alpha
        Library.Setters[o.Flag .. "_alpha"] = function(a) alpha = a; Library.Flags[o.Flag .. "_alpha"] = a; refresh() end
    end
    local function area(obj, fn)
        connect(obj.InputBegan, function(i)
            if isPress(i) then startDrag(i, function(p) fn(fraction(obj, p)); apply(Color3.fromHSV(h, s, v)) end, obj) end
        end)
    end
    area(sv, function(x, y) s, v = x, 1 - y end)
    area(hue, function(_, y) h = y end)
    area(bar, function(x) alpha = x; if o.Flag then Library.Flags[o.Flag .. "_alpha"] = x end end)
    connect(hex.FocusLost, function()
        local good, c = pcall(Color3.fromHex, hex.Text)
        if good then apply(c) else refresh() end
    end)
    connect(rgb.FocusLost, function()
        local cr, cg, cb = rgb.Text:match("(%d+)%D+(%d+)%D+(%d+)")
        if cr then
            apply(Color3.fromRGB(math.min(255, tonumber(cr)), math.min(255, tonumber(cg)), math.min(255, tonumber(cb))))
        else
            refresh()
        end
    end)
    connect(anchor.Activated, function() togglePopup(f, anchor) end)
end

local function keyName(k)
    if not k then return "-" end
    local short = { MouseButton1 = "LMB", MouseButton2 = "RMB", MouseButton3 = "MMB" }
    return short[k.Name] or k.Name
end

local function keypicker(btn, o, onPress)
    local bind = { name = o.Name, key = o.Default, mode = o.Mode or "Toggle", state = false, press = onPress }
    local function show(k)
        bind.key = typeof(k) == "EnumItem" and k or nil
        btn.Text = "[" .. keyName(bind.key) .. "]"
        return bind.key
    end
    local apply = register(o.Flag, show, o.Default, o.Changed)
    local capturedAt = 0
    connect(btn.Activated, function()
        btn.Text = "[...]"
        capture = function(k) capturedAt = os.clock(); apply(k) end
    end)
    connect(btn.MouseButton2Click, function()
        if capture or os.clock() - capturedAt < 0.5 then return end -- that click was the new bind
        bind.mode = bind.mode == "Toggle" and "Hold" or "Toggle"
        Library:Notify(o.Name, "Keybind mode: " .. bind.mode, 2)
    end)
    table.insert(Library.Keybinds, bind)
    return bind
end

function Group:Toggle(o)
    local r = self:row(o.Name, o.Description and 31 or 17)
    local name = label(r, o.Name, UDim2.new(1, -90, 0, 17), nil, "Dim")
    if o.Description then label(r, o.Description, UDim2.new(1, -40, 0, 14), UDim2.fromOffset(0, 17), "Dim", { TextSize = 12 }) end
    local click = button(r, "", UDim2.new(1, 0, 0, 17))
    click.BackgroundTransparency = 1
    local right = box(r, UDim2.new(1, 0, 0, 16), nil, nil, { ZIndex = 2 })
    local layout = list(right, 6, Enum.FillDirection.Horizontal)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    local track = button(right, "", UDim2.fromOffset(24, 14), nil, "Track")
    track.LayoutOrder = 10
    corner(track).UICorner.CornerRadius = UDim.new(1, 0)
    local knob = box(track, UDim2.fromOffset(10, 10), UDim2.fromOffset(2, 2), "Knob")
    make("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
    local state = false
    local apply = register(o.Flag, function(v)
        state = v == true
        glide(knob, "BackgroundColor3", state and "Accent" or "Knob")
        tween(knob, { Position = UDim2.fromOffset(state and 12 or 2, 2) })
        if o.Risky then unbind(name, "TextColor3"); name.TextColor3 = Color3.fromRGB(235, 200, 50)
        else glide(name, "TextColor3", state and "Text" or "Dim") end
        return state
    end, o.Default or false, o.Callback)
    local function flip() apply(not state) end
    connect(click.Activated, flip)
    connect(track.Activated, flip)

    local api = {}
    function api:Set(v) apply(v) end
    function api:Colorpicker(c)
        local sw = button(right, "", UDim2.fromOffset(15, 15))
        sw.LayoutOrder = 5
        c.Name = c.Name or o.Name
        colorpicker(sw, c)
        return api
    end
    function api:Keypicker(k)
        k.Name = k.Name or o.Name
        local b = button(right, "", UDim2.fromOffset(38, 15), nil, nil)
        b.LayoutOrder, b.BackgroundTransparency = 4, 1
        recolor(b, "TextColor3", "Dim")
        keypicker(b, k, function(down, mode)
            if mode == "Hold" then apply(down) elseif down then flip() end
        end).get = function() return state end
        return api
    end
    function api:Gear()
        local b = button(right, "", UDim2.fromOffset(15, 15))
        b.LayoutOrder, b.BackgroundTransparency = 6, 1
        icon(b, "gear", UDim2.fromOffset(1, 1), 13, "Dim")
        local f = autoY(popupFrame(200))
        pad(f, 9, 9); list(f, 6)
        connect(b.Activated, function() togglePopup(f, b) end)
        return group(f)
    end
    return api
end

function Group:Label(text, description)
    local r = autoY(self:row(text, 17))
    list(r, 1)
    local l = label(r, text, UDim2.new(1, 0, 0, 17))
    if description then autoY(label(r, description, UDim2.fromScale(1, 0), nil, "Dim", { TextWrapped = true, TextSize = 12 })) end
    return l
end

function Group:Colorpicker(o)
    local r = self:row(o.Name, 17)
    label(r, o.Name, UDim2.new(1, -40, 1, 0))
    colorpicker(button(r, "", UDim2.fromOffset(15, 15), UDim2.new(1, -15, 0, 1)), o)
end

function Group:Keypicker(o)
    local r = self:row(o.Name, 17)
    label(r, o.Name, UDim2.new(1, -60, 1, 0))
    local b = button(r, "", UDim2.fromOffset(50, 17), UDim2.new(1, -50, 0, 0))
    b.BackgroundTransparency, b.TextXAlignment = 1, Enum.TextXAlignment.Right
    recolor(b, "TextColor3", "Dim")
    keypicker(b, o, o.Press)
end

local function slider(r, o)
    local min, max, step = o.Min or 0, o.Max or 100, o.Step or 1
    local name = label(r, o.Name, UDim2.new(1, 0, 0, 16))
    if o.Warning then unbind(name, "TextColor3"); name.TextColor3 = Color3.fromRGB(230, 60, 65) end
    local value = label(r, "", UDim2.new(1, 0, 0, 16), nil, "Dim", { TextXAlignment = Enum.TextXAlignment.Right })
    local hit = button(r, "", UDim2.new(1, 0, 0, 14), UDim2.fromOffset(0, 17))
    hit.BackgroundTransparency = 1
    local track = corner(box(hit, UDim2.new(1, 0, 0, 6), UDim2.fromOffset(0, 4), "Element"), 3)
    local fill = corner(box(track, UDim2.fromScale(0, 1), nil, "Accent", { BackgroundTransparency = 0.3 }), 3)
    local knob = corner(box(track, UDim2.fromOffset(16, 10), nil, "Handle"), 3)
    local apply = register(o.Flag, function(v)
        v = tonumber(v) or min
        if v ~= v then v = min end
        v = math.clamp(math.floor((v - min) / step + 0.5) * step + min, min, max)
        local a = max > min and (v - min) / (max - min) or 0
        tween(fill, { Size = UDim2.fromScale(a, 1) }, Library.Speed / 2)
        tween(knob, { Position = UDim2.new(a, -16 * a, 0, -2) }, Library.Speed / 2)
        value.Text = string.format(step < 1 and "%.2f" or "%d", v) .. (o.Suffix or "")
        return v
    end, o.Default or min, o.Callback)
    connect(hit.InputBegan, function(i)
        if isPress(i) then startDrag(i, function(p) apply(min + (max - min) * fraction(track, p)) end, hit) end
    end)
    return { Set = function(_, v) apply(v) end }
end
function Group:Slider(o) return slider(self:row(o.Name, 31), o) end
function Group:SliderPair(a, b)
    local r = self:row(a.Name .. " " .. b.Name, 31)
    slider(box(r, UDim2.new(0.5, -4, 1, 0)), a)
    slider(box(r, UDim2.new(0.5, -4, 1, 0), UDim2.new(0.5, 4, 0, 0)), b)
end

local function options(parent, o, height, onPick)
    local scroll = make("ScrollingFrame", { Size = UDim2.new(1, 0, 0, height), BackgroundColor3 = "Element",
        ScrollBarThickness = 2, ScrollBarImageColor3 = "Accent", CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y }, parent)
    corner(scroll); pad(scroll, 9, 4); list(scroll, 0)
    local items = {}
    for _, value in ipairs(o.Values) do
        local b = button(scroll, value, UDim2.new(1, 0, 0, 20), nil, nil, function() onPick(value) end)
        b.BackgroundTransparency, b.TextXAlignment = 1, Enum.TextXAlignment.Left
        items[value] = b
    end
    return scroll, items
end

local function choice(o, items, shown)
    local selected = {}
    local function result()
        local out = {}
        for _, v in ipairs(o.Values) do
            if selected[v] then table.insert(out, v) end
            recolor(items[v], "TextColor3", selected[v] and "Accent" or "Dim")
        end
        if shown then shown.Text = #out > 0 and table.concat(out, ", ") or "None" end
        if o.Multi then return out end
        return out[1]
    end
    local apply = register(o.Flag, function(v)
        selected = {}
        for _, x in ipairs(type(v) == "table" and v or { v }) do
            if items[x] then selected[x] = true end
        end
        return result()
    end, o.Default, o.Callback)
    return function(value)
        if not o.Multi then apply(value) closePopups(math.max(0, #popups - 1)) return end
        local out = {}
        for _, v in ipairs(o.Values) do
            local on = selected[v] == true
            if v == value then on = not on end
            if on then table.insert(out, v) end
        end
        apply(out)
    end
end

function Group:Dropdown(o)
    local r = self:row(o.Name, 47)
    label(r, o.Name, UDim2.new(1, 0, 0, 16))
    local b = button(r, "", UDim2.new(1, 0, 0, 27), UDim2.fromOffset(0, 20))
    local shown = label(b, "", UDim2.new(1, -30, 1, 0), UDim2.fromOffset(9, 0), nil, { TextTruncate = Enum.TextTruncate.AtEnd })
    local arrow = icon(b, "chevron", UDim2.new(1, -20, 0.5, -6), 12, "Dim")
    local f = popupFrame(180, math.min(#o.Values, 6) * 20 + 8)
    local glow = outline(b)
    onToggle[f] = function(open)
        glow(open)
        tween(arrow.frame, { Rotation = open and 180 or 0 })
        arrow:Set(open and "Accent" or "Dim")
    end
    local pick
    local _, items = options(f, o, heights[f], function(v) pick(v) end)
    pick = choice(o, items, shown)
    connect(b.Activated, function()
        f.Size = UDim2.fromOffset(b.AbsoluteSize.X / uiScale, f.Size.Y.Offset)
        -- height is restored by togglePopup
        togglePopup(f, b)
    end)
end

function Group:List(o)
    local r = self:row(o.Name, 150)
    label(r, o.Name, UDim2.new(1, 0, 0, 16))
    local search = textbox(r, "Search...", UDim2.new(1, 0, 0, 25), UDim2.fromOffset(0, 20))
    local holder = box(r, UDim2.new(1, 0, 0, 100), UDim2.fromOffset(0, 50))
    local pick
    local _, items = options(holder, o, 100, function(v) pick(v) end)
    pick = choice(o, items)
    connect(search:GetPropertyChangedSignal("Text"), function()
        local q = search.Text:lower()
        for v, b in pairs(items) do b.Visible = v:lower():find(q, 1, true) ~= nil end
    end)
end

function Group:Input(o)
    local r = self:row(o.Name, 47)
    label(r, o.Name, UDim2.new(1, 0, 0, 16))
    local t = textbox(r, o.Placeholder or "Type here...", UDim2.new(1, 0, 0, 27), UDim2.fromOffset(0, 20))
    local apply = register(o.Flag, function(v) t.Text = tostring(v or "") return t.Text end, o.Default or "", o.Callback)
    connect(t.FocusLost, function() apply(t.Text) end)
    return t
end

function Group:Buttons(...)
    local all = { ... }
    local r = self:row(all[1].Name, 28)
    local n = #all
    for i, o in ipairs(all) do
        -- created blank so button() does not add its own hover colour
        local b = button(r, "", UDim2.new(1 / n, -6 * (n - 1) / n, 1, 0), UDim2.new((i - 1) / n, 6 * (i - 1) / n, 0, 0),
            o.Primary and "Accent" or "Element", o.Callback)
        b.Text = o.Name
        if not o.Primary then actionStyle(b) end
    end
end

function Group:Divider(text)
    local r = self:row(text or "", 16)
    box(r, UDim2.new(1, 0, 0, 1), UDim2.fromScale(0, 0.5), "Element")
    if text then
        recolor(label(r, "  " .. text .. "  ", UDim2.fromOffset(0, 16), UDim2.fromOffset(14, 0), nil,
            { AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 0, BackgroundColor3 = Theme.Section }), "BackgroundColor3", "Section")
    end
end

---------------------------------------------------------------- window
function Library:Window(gameName)
    local Window = { tabs = {} }
    local root = box(gui, UDim2.fromOffset(620, 450), UDim2.fromScale(0.5, 0.5), nil, { AnchorPoint = Vector2.new(0.5, 0.5) })
    autoScale(root)
    local layers = {}
    for i = 1, 14 do
        local f = corner(box(root, UDim2.new()), 6 + i * 2)
        layers[i] = { f, make("UIStroke", { Color = Color3.new(0, 0, 0), ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, f) }
    end
    local glowRadius, glowAlpha = 30, 0.5
    function Window:Glow(radius, transparency)
        glowRadius, glowAlpha = radius or glowRadius, transparency or glowAlpha
        local step = glowRadius / #layers
        for i, l in ipairs(layers) do
            local d = (i - 1) * step
            l[1].Position, l[1].Size = UDim2.fromOffset(-d, -d), UDim2.new(1, 2 * d, 1, 2 * d)
            l[2].Thickness = step
            l[2].Transparency = 1 - (1 - glowAlpha) * 0.5 * (1 - (i - 1) / #layers) ^ 2
        end
    end
    Window:Glow()

    local main = corner(box(root, UDim2.fromScale(1, 1), nil, "Background", { Active = true, ClipsDescendants = true }), 6)
    local content = box(main, UDim2.fromOffset(620, 450))
    local width, height = 620, 450
    local MIN_WIDTH, MIN_HEIGHT = 540, 360
    local grip = make("TextButton", { Size = UDim2.fromOffset(26, 26), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(1, -5, 1, -5), BackgroundTransparency = 1, ZIndex = 5 }, root)
    corner(box(grip, UDim2.fromOffset(7, 7), UDim2.fromOffset(12, 12), "Dim"), 4)
    connect(grip.InputBegan, function(i)
        if not isPress(i) then return end
        local from, startW, startH, pos = i.Position, width, height, root.Position
        closePopups()
        startDrag(i, function(p)
            local view = gui.AbsoluteSize
            width = math.floor(math.clamp(startW + (p.X - from.X) / uiScale,
                MIN_WIDTH, math.max(MIN_WIDTH, view.X / uiScale)))
            height = math.floor(math.clamp(startH + (p.Y - from.Y) / uiScale,
                MIN_HEIGHT, math.max(MIN_HEIGHT, view.Y / uiScale)))
            -- root is centre-anchored: shift by half the growth so the top left corner stays put
            root.Size = UDim2.fromOffset(width, height)
            content.Size = root.Size
            root.Position = UDim2.new(pos.X.Scale, pos.X.Offset + (width - startW) * uiScale / 2,
                pos.Y.Scale, pos.Y.Offset + (height - startH) * uiScale / 2)
        end)
    end)
    local side = corner(box(content, UDim2.new(0, 180, 1, 0), nil, "Sidebar"), 6)
    local brand = box(content, UDim2.fromOffset(180, 52), nil, nil, { Active = true })
    logo(brand, UDim2.fromOffset(24, 24), UDim2.fromOffset(17, 14))
    local first, rest = Config.Name:match("^(%S+)(.*)$")
    local title = label(brand, "", UDim2.fromOffset(125, 16), UDim2.fromOffset(50, 10), nil,
        { RichText = true, FontFace = Bold, TextSize = 14 })
    local function paintTitle() title.Text = '<font color="#' .. Theme.Accent:ToHex() .. '">' .. first .. "</font>" .. rest end
    paintTitle()
    label(brand, gameName, UDim2.fromOffset(125, 14), UDim2.fromOffset(50, 26), "Dim", { TextTruncate = Enum.TextTruncate.AtEnd })
    draggable(brand, root)

    local nav = box(side, UDim2.new(1, -20, 1, -56), UDim2.fromOffset(10, 54))
    list(nav, 4)
    local top = box(content, UDim2.new(1, -180, 0, 50), UDim2.fromOffset(180, 0), nil, { Active = true })
    draggable(top, root)
    draggable(side, root)
    local headIcons = {}
    for _, kind in ipairs({ "eye", "user", "folder" }) do
        headIcons[kind] = icon(top, kind, UDim2.fromOffset(14, 16), 18, "Accent")
    end
    local headName = label(top, "", UDim2.new(1, -230, 0, 16), UDim2.fromOffset(42, 10), nil,
        { TextTruncate = Enum.TextTruncate.AtEnd })
    local headDesc = label(top, "", UDim2.new(1, -230, 0, 14), UDim2.fromOffset(42, 26), "Dim",
        { TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd })
    local search = textbox(top, "Search... (Ctrl + K)", UDim2.fromOffset(134, 28), UDim2.new(1, -178, 0, 11))
    search:FindFirstChildOfClass("UIPadding").PaddingLeft = UDim.new(0, 26)
    icon(search, "search", UDim2.fromOffset(-19, 7), 13, "Dim")
    local folder = button(top, "", UDim2.fromOffset(28, 28), UDim2.new(1, -38, 0, 11), "Element")
    icon(folder, "folder", UDim2.fromOffset(7, 7), 15, "Dim")
    local body = box(content, UDim2.new(1, -180, 1, -50), UDim2.fromOffset(180, 50))

    local results = popupFrame(270, 4)

    local current, category, order = nil, nil, 0
    local function select(tab)
        closePopups()
        if current then
            current.page.Visible = false
            current.button.BackgroundTransparency = 1
            glide(current.text, "TextColor3", "Dim")
            current.icon:Set("Dim")
        end
        current = tab
        tab.page.Visible, tab.button.BackgroundTransparency = true, 0
        glide(tab.text, "TextColor3", "Text")
        tab.icon:Set("Accent")
        headName.Text, headDesc.Text = tab.name, tab.desc
        for kind, ic in pairs(headIcons) do ic.frame.Visible = kind == tab.head end
        fade(body)
    end

    function Window:Tab(o)
        if o.Category and o.Category ~= category then
            category, order = o.Category, order + 1
            label(nav, "  " .. category, UDim2.new(1, 0, 0, 22), nil, "Dim", { LayoutOrder = order })
        end
        order = order + 1
        local tab = { name = o.Name, desc = o.Description or "", kind = o.Icon or "eye" }
        tab.head = o.HeaderIcon or tab.kind
        tab.button = button(nav, "", UDim2.new(1, 0, 0, 32), nil, "Selected")
        tab.button.LayoutOrder, tab.button.BackgroundTransparency = order, 1
        tab.icon = icon(tab.button, tab.kind, UDim2.fromOffset(10, 9), 14, "Dim")
        tab.text = label(tab.button, o.Name, UDim2.new(1, -32, 1, 0), UDim2.fromOffset(32, 0), "Dim")
        tab.page = box(body, UDim2.fromScale(1, 1), nil, nil, { Visible = false })
        local bar = box(tab.page, UDim2.new(1, -30, 0, 28), UDim2.fromOffset(15, 0))
        list(bar, 6, Enum.FillDirection.Horizontal)
        connect(tab.button.Activated, function() select(tab) end)
        table.insert(Window.tabs, tab)
        if not current then select(tab) end

        local shown
        function tab:SubTab(name)
            local sub = { name = name }
            local b = button(bar, "", UDim2.fromOffset(#name * 7 + 38, 28), nil, "Selected")
            local mark = icon(b, tab.kind, UDim2.fromOffset(9, 8), 13, "Dim")
            local text = label(b, name, UDim2.new(1, -28, 1, 0), UDim2.fromOffset(28, 0), "Dim")
            local page = box(tab.page, UDim2.new(1, -30, 1, -48), UDim2.fromOffset(15, 38), nil, { Visible = false })
            local columns = {}
            local function column(side)
                if columns[side] then return columns[side] end
                local size = side == 0 and UDim2.fromScale(1, 1) or UDim2.new(0.5, -6, 1, 0)
                local c = make("ScrollingFrame", { Size = size, BackgroundTransparency = 1, ScrollBarThickness = 2,
                    Position = side == 2 and UDim2.new(0.5, 6, 0, 0) or UDim2.new(), CanvasSize = UDim2.new(),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarImageColor3 = "Accent" }, page)
                list(c, 12)
                connect(c:GetPropertyChangedSignal("CanvasPosition"), function() closePopups() end)
                columns[side] = c
                return c
            end
            local function show()
                closePopups()
                if shown then
                    shown.page.Visible, shown.button.BackgroundTransparency = false, 1
                    glide(shown.text, "TextColor3", "Dim")
                    shown.icon:Set("Dim")
                end
                shown = sub
                page.Visible, b.BackgroundTransparency = true, 0
                glide(text, "TextColor3", "Text")
                mark:Set("Accent")
                page.Position = UDim2.fromOffset(15, 48)
                tween(page, { Position = UDim2.fromOffset(15, 38) })
                fade(page)
            end
            sub.page, sub.button, sub.text, sub.icon = page, b, text, mark
            b.BackgroundTransparency = 1
            connect(b.Activated, show)
            if not shown then show() end

            function sub:Section(title, side)
                local col = column(side or 1)
                local f = corner(autoY(box(col, UDim2.new(1, -4, 0, 0), nil, "Section")))
                list(f, 0)
                local head = button(f, "", UDim2.new(1, 0, 0, 30), nil, "SectionTop")
                icon(head, tab.kind, UDim2.fromOffset(9, 9), 13, "Accent")
                label(head, title, UDim2.new(1, -50, 1, 0), UDim2.fromOffset(30, 0))
                local down = icon(head, "chevron", UDim2.new(1, -20, 0, 9), 12, "Dim")
                local up = icon(head, "up", UDim2.new(1, -20, 0, 9), 12, "Dim")
                up.frame.Visible = false
                local clip = autoY(box(f, UDim2.fromScale(1, 0), nil, nil, { ClipsDescendants = true }))
                local inner = autoY(box(clip, UDim2.fromScale(1, 0)))
                pad(inner, 9, 9); list(inner, 5)
                local expanded = true
                local function set(v)
                    if v == expanded then return end
                    expanded = v
                    closePopups()
                    down.frame.Visible, up.frame.Visible = v, not v
                    local full = inner.AbsoluteSize.Y / uiScale
                    clip.AutomaticSize = Enum.AutomaticSize.None
                    clip.Size = UDim2.new(1, 0, 0, v and 0 or full)
                    tween(clip, { Size = UDim2.new(1, 0, 0, v and full or 0) })
                    if v then
                        task.delay(Library.Speed, function()
                            if expanded then
                                clip.Size = UDim2.fromScale(1, 0)
                                clip.AutomaticSize = Enum.AutomaticSize.Y
                            end
                        end)
                    end
                end
                connect(head.Activated, function() set(not expanded) end)
                local g = group(inner, f)
                g.path = tab.name .. " > " .. sub.name .. " > " .. title
                g.reveal = function(row)
                    select(tab); show(); set(true)
                    task.delay(Library.Speed + 0.05, function()
                        col.CanvasPosition = Vector2.new(0,
                            math.max(0, col.CanvasPosition.Y + row.AbsolutePosition.Y - col.AbsolutePosition.Y - 40))
                        local l = row:FindFirstChildWhichIsA("TextLabel", true)
                        if l then
                            local before = l.TextColor3
                            l.TextColor3 = Theme.Accent
                            tween(l, { TextColor3 = before }, 1.5)
                        end
                    end)
                end
                return g
            end
            return sub
        end
        return tab
    end

    function Window:Popup(title, text, choices)
        closePopups()
        local dim = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 1, ZIndex = 10 }, content)
        tween(dim, { BackgroundTransparency = 0.35 })
        local d = corner(autoY(box(dim, UDim2.fromOffset(210, 0), UDim2.fromScale(0.5, 0.5), "Section",
            { AnchorPoint = Vector2.new(0.5, 0.5) })))
        pad(d, 10, 10); list(d, 7)
        local grow = make("UIScale", { Scale = 0.9 }, d)
        tween(grow, { Scale = 1 })
        label(d, title, UDim2.new(1, 0, 0, 16))
        autoY(label(d, text, UDim2.fromScale(1, 0), nil, "Dim", { TextWrapped = true, TextSize = 13 }))
        local r = box(d, UDim2.new(1, 0, 0, 28))
        for i, name in ipairs(choices) do
            button(r, name, UDim2.new(1 / #choices, -4, 1, 0), UDim2.fromScale((i - 1) / #choices, 0), nil,
                function()
                    tween(grow, { Scale = 0.9 })
                    tween(dim, { BackgroundTransparency = 1 })
                    task.delay(Library.Speed, function() dim:Destroy(); purge() end)
                end)
        end
    end

    local showing = true
    function Window:Show(v)
        if v == showing then return end
        showing = v
        grip.Visible = v
        stopDrag()
        closePopups()
        if v then
            root.Visible = true
            unroll(root, width, height)
        else
            unroll(root, width, 0)
            task.delay(Library.Speed * 1.5, function()
                if not showing then root.Visible = false end
            end)
        end
    end
    function Window:Toggle() Window:Show(not showing) end
    function Window:FocusSearch() Window:Show(true); search:CaptureFocus() end
    function Window:Select(tab) select(tab) end

    local entries = {}
    connect(search:GetPropertyChangedSignal("Text"), function()
        for _, e in ipairs(entries) do e:Destroy() end
        entries = {}
        purge()
        closePopups()
        local q = search.Text:lower()
        if q == "" then return end
        for _, item in ipairs(searchables) do
            if #entries < 10 and item.name:find(q, 1, true) then
                local e = button(results, "", UDim2.new(1, -16, 0, 19), UDim2.fromOffset(8, 4 + #entries * 19), nil, function()
                    closePopups()
                    search.Text = ""
                    item.reveal(item.row)
                end)
                e.BackgroundTransparency = 1
                label(e, item.path, UDim2.fromScale(1, 1), nil, "Dim", { TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd })
                table.insert(entries, e)
            end
        end
        if #entries > 0 then
            heights[results] = #entries * 19 + 8
            togglePopup(results, search)
        end
    end)

    -- first appearance: full size at once, contents fade in
    local cover = corner(make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme.Background, ZIndex = 30 }, main), 6)
    tween(cover, { BackgroundTransparency = 1 }, Library.Speed * 2)
    task.delay(Library.Speed * 2, function() cover:Destroy() end)
    Window.folder, Window.paintTitle = folder, paintTitle
    return Window
end

---------------------------------------------------------------- watermark, keybind list, target hud
local watermark = corner(box(gui, UDim2.fromOffset(0, 29), UDim2.fromOffset(17, 62), "Section",
    { AutomaticSize = Enum.AutomaticSize.X, Active = true }))
autoScale(watermark)
pad(watermark, 9, 0)
list(watermark, 8, Enum.FillDirection.Horizontal).VerticalAlignment = Enum.VerticalAlignment.Center
logo(watermark, UDim2.fromOffset(16, 16), UDim2.new()).LayoutOrder = 0
local function mark(text, color, order)
    return label(watermark, text, UDim2.fromOffset(0, 29), nil, color,
        { AutomaticSize = Enum.AutomaticSize.X, LayoutOrder = order, TextSize = 13 })
end
local brandMark = mark("", "Text", 1)
brandMark.RichText = true
local function paintWatermark()
    local first, rest = Config.Link:match("^(%S+)(.*)$")
    brandMark.Text = '<font color="#' .. Theme.Accent:ToHex() .. '">' .. (first or "") .. "</font>" .. (rest or "")
end
paintWatermark()
local marks = { Fps = mark("", "Text", 2), Ping = mark("", "Text", 3), Time = mark("", "Text", 4) }
draggable(watermark, watermark)

local binds = corner(autoY(box(gui, UDim2.fromOffset(160, 0), UDim2.new(0, 12, 0.45, 0), "Section", { Active = true })))
autoScale(binds)
pad(binds, 9, 6); list(binds, 2)
label(binds, "Keybinds", UDim2.new(1, 0, 0, 18))
local bindText = autoY(label(binds, "", UDim2.fromScale(1, 0), nil, "Dim", { TextSize = 13 }))
draggable(binds, binds)

function Library:TargetHud()
    local f = corner(box(gui, UDim2.fromOffset(225, 172), UDim2.new(0, 17, 1, -17), "Section", { Active = true, AnchorPoint = Vector2.new(0, 1) }))
    autoScale(f)
    draggable(f, f)
    local avatar = make("ImageLabel", { Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(9, 9),
        BackgroundColor3 = "Element" }, f)
    local name = label(f, "", UDim2.new(1, -60, 0, 16), UDim2.fromOffset(52, 8))
    local info = label(f, "", UDim2.new(1, -60, 0, 26), UDim2.fromOffset(52, 24), "Dim", { TextSize = 12 })
    local function bar(y, title)
        label(f, title, UDim2.fromOffset(100, 14), UDim2.fromOffset(9, y), "Dim", { TextSize = 12 })
        local value = label(f, "", UDim2.new(1, -18, 0, 14), UDim2.fromOffset(9, y), "Dim",
            { TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right })
        local track = corner(box(f, UDim2.new(1, -18, 0, 5), UDim2.fromOffset(9, y + 18), "Element"), 3)
        return value, corner(box(track, UDim2.fromScale(0, 1), nil, "Accent"), 3)
    end
    local hpText, hpFill = bar(54, "Health")
    local dmgText, dmgFill = bar(92, "Damage Ratio")
    local slots = {}
    for i = 1, 4 do
        local s = corner(make("ImageLabel", { Size = UDim2.fromOffset(33, 33), Position = UDim2.fromOffset(12 + (i - 1) * 55, 130),
            BackgroundColor3 = "Element" }, f))
        slots[i] = { s, make("UIStroke", { Color = "Accent", Enabled = false }, s) }
    end
    local data = { Name = "-", UserId = 0, Status = "Idle", Level = "?", Device = "?", Rank = "?",
        Health = 100, MaxHealth = 100, Dealt = 0, Taken = 0, Weapons = {}, Equipped = 1 }
    local hud, lastId = {}, nil
    function hud:Set(new)
        for k, v in pairs(new) do data[k] = v end
        name.Text = "Player: " .. data.Name
        info.Text = string.format("Status: %s   Level: %s\nDevice: %s   Rank: %s", data.Status, data.Level, data.Device, data.Rank)
        hpText.Text = data.Health == math.huge and "inf" or tostring(math.ceil(data.Health))
        -- god modes set health to math.huge, and huge / huge is NaN
        local ratio = data.Health >= data.MaxHealth and 1 or data.Health / math.max(1, data.MaxHealth)
        hpFill.Size = UDim2.fromScale(math.clamp(ratio, 0, 1), 1)
        dmgText.Text = data.Dealt .. " ▲ " .. data.Taken .. " ▼"
        local total = data.Dealt + data.Taken
        dmgFill.Size = UDim2.fromScale(total > 0 and data.Dealt / total or 0.5, 1)
        for i, s in ipairs(slots) do
            s[1].Image, s[2].Enabled = data.Weapons[i] or "", i == data.Equipped
        end
        if data.UserId > 0 and data.UserId ~= lastId then
            lastId = data.UserId
            avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. data.UserId .. "&w=150&h=150"
        end
    end
    function hud:Visible(v) f.Visible = v end
    -- show the local player and follow their Humanoid health
    function hud:TrackLocalPlayer(on)
        self.tracking = on ~= false
        if self.tracking then self:Set({ Name = LocalPlayer.Name, UserId = LocalPlayer.UserId }) end
    end
    Library.Hud = hud
    function hud:Data() return data end
    return hud
end

---------------------------------------------------------------- files
local hasFS = writefile and readfile and isfile and isfolder and makefolder and listfiles and delfile
if hasFS then
    for _, p in ipairs({ Config.Folder, Config.Folder .. "/configs", Config.Folder .. "/themes" }) do
        if not isfolder(p) then makefolder(p) end
    end
end
local function path(kind, name)
    name = tostring(name):gsub("[^%w _%-]", "")
    if name == "" then return nil end
    return Config.Folder .. "/" .. kind .. "/" .. name .. ".json"
end
local function encode(v)
    if typeof(v) == "Color3" then return { color = v:ToHex() } end
    if typeof(v) == "EnumItem" then return { enum = tostring(v.EnumType), name = v.Name } end
    return v
end
local function decode(v)
    if type(v) == "table" and type(v.color) == "string" then return Color3.fromHex(v.color) end
    if type(v) == "table" and type(v.name) == "string" then
        local kind = tostring(v.enum):find("UserInputType") and Enum.UserInputType or Enum.KeyCode
        return kind[v.name]
    end
    return v
end
local function save(kind, name, data)
    local p = hasFS and path(kind, name)
    if not p then return Library:Notify("Save failed", "Missing name or file functions") end
    local out = {}
    for k, v in pairs(data) do out[k] = encode(v) end
    local good, err = pcall(function() writefile(p, Http:JSONEncode(out)) end)
    Library:Notify(good and "Saved" or "Save failed", good and name or tostring(err))
end
local function load(kind, name, apply)
    local p = hasFS and path(kind, name)
    if not p or not isfile(p) then return Library:Notify("Load failed", "No such file") end
    local good, data = pcall(function() return Http:JSONDecode(readfile(p)) end)
    if not good or type(data) ~= "table" then return Library:Notify("Load failed", "Bad file") end
    for k, v in pairs(data) do
        local fine, err = pcall(apply, k, decode(v))
        if not fine then warn("[MarsHub] " .. k .. ": " .. tostring(err)) end
    end
    Library:Notify("Loaded", name)
end
local function files(kind)
    local out = {}
    if hasFS then
        for _, p in ipairs(listfiles(Config.Folder .. "/" .. kind)) do
            local n = p:match("([^/\\]+)%.json$")
            if n then table.insert(out, n) end
        end
    end
    return out
end
local function loadConfig(name)
    load("configs", name, function(k, v) if Library.Setters[k] then Library.Setters[k](v) end end)
end

-- name box, list and Save/Load/Delete/Refresh, shared by configs and themes
local function fileManager(g, kind, title, onSave, onLoad)
    local r = g:row(title, 95)
    label(r, title, UDim2.new(1, 0, 0, 16))
    local scroll = make("ScrollingFrame", { Size = UDim2.new(1, 0, 0, 72), Position = UDim2.fromOffset(0, 20),
        BackgroundColor3 = "Element", ScrollBarThickness = 2, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y }, r)
    pad(scroll, 8, 2); list(scroll, 0)
    local nameBox = g:Input({ Name = title .. " Name", Placeholder = "Name..." })
    local rows = {}
    local function refresh()
        for _, b in ipairs(rows) do b:Destroy() end
        rows = {}
        for _, n in ipairs(files(kind)) do
            local b = button(scroll, n, UDim2.new(1, 0, 0, 18), nil, nil, function() nameBox.Text = n end)
            b.BackgroundTransparency = 1
            table.insert(rows, b)
        end
    end
    g:Buttons({ Name = "Save", Callback = function() onSave(nameBox.Text); refresh() end },
        { Name = "Load", Callback = function() onLoad(nameBox.Text) end })
    g:Buttons({ Name = "Delete", Callback = function()
        local p = hasFS and path(kind, nameBox.Text)
        if p and isfile(p) then delfile(p) end
        refresh()
    end }, { Name = "Refresh", Callback = refresh })
    refresh()
    return nameBox
end

---------------------------------------------------------------- loader
function Library:Loader(gameName)
    local f = corner(box(gui, UDim2.fromOffset(295, 180), UDim2.fromScale(0.5, 0.5), "Section",
        { Active = true, ClipsDescendants = true, AnchorPoint = Vector2.new(0.5, 0.5) }), 5)
    autoScale(f)
    local head = corner(box(f, UDim2.new(1, 0, 0, 30), nil, "Background", { Active = true }), 5)
    box(head, UDim2.new(1, 0, 0, 5), UDim2.new(0, 0, 1, -5), "Background")
    draggable(head, f)
    logo(head, UDim2.fromOffset(16, 16), UDim2.fromOffset(9, 7))
    local first, rest = Config.Name:match("^(%S+)(.*)$")
    label(head, 'Loader - <font color="#' .. Theme.Accent:ToHex() .. '">' .. first .. "</font>" .. rest,
        UDim2.new(1, -60, 1, 0), UDim2.fromOffset(31, 0), nil, { RichText = true, FontFace = Bold })
    local result
    local function done(v) result = v end
    local x = button(head, "", UDim2.fromOffset(22, 22), UDim2.new(1, -26, 0, 4), nil, function() done(false) end)
    x.BackgroundTransparency = 1
    icon(x, "close", UDim2.fromOffset(5, 5), 12, "Dim")
    local field = corner(box(f, UDim2.fromOffset(277, 26), UDim2.fromOffset(9, 38), "Element"))
    icon(field, "key", UDim2.fromOffset(9, 7), 12, "Dim")
    local key = make("TextBox", { PlaceholderText = "Enter key...", PlaceholderColor3 = "Dim", ClearTextOnFocus = false,
        BackgroundTransparency = 1, Size = UDim2.new(1, -36, 1, 0), Position = UDim2.fromOffset(26, 0),
        TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true }, field)
    make("ImageLabel", { Size = UDim2.fromOffset(33, 33), Position = UDim2.fromOffset(10, 72),
        BackgroundColor3 = "Element", Image = "rbxthumb://type=GameIcon&id=" .. game.GameId .. "&w=150&h=150" }, f)
    label(f, "Game: " .. gameName, UDim2.new(1, -61, 0, 16), UDim2.fromOffset(52, 73), nil,
        { TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd })
    label(f, 'Status: <font color="#3ddc84">Supported</font>', UDim2.new(1, -61, 0, 16), UDim2.fromOffset(52, 89), "Dim",
        { RichText = true })
    local function link(url, what)
        if url == "" or not setclipboard then return Library:Notify(what, "Link is not configured or clipboard unavailable") end
        setclipboard(url)
        Library:Notify(what, "Copied to clipboard")
    end
    local function action(text, px, py, color, onClick)
        local b = button(f, "", UDim2.fromOffset(134, 25), UDim2.fromOffset(px, py), color, onClick)
        b.Text = text
        if color ~= "Accent" then actionStyle(b) end
    end
    action("Continue", 9, 113, "Accent", function()
        if not Config.CheckKey then return Library:Notify("Key system", "Config.CheckKey is not set") end
        local good, pass = pcall(Config.CheckKey, key.Text)
        if good and pass then done(true) else Library:Notify("Key system", "Key rejected") end
    end)
    action("Get Key", 152, 113, "Element", function() link(Config.KeyLink, "Get Key") end)
    action("Skip Key System", 9, 146, "Element", function() done(true) end)
    action("Join Discord", 152, 146, "Element", function() link(Config.Discord, "Discord") end)
    while result == nil and gui.Parent do task.wait() end
    closePopups()
    if result == true then
        unroll(f, 295, 2)
        task.wait(Library.Speed * 1.5 + 0.25)
    end
    f:Destroy()
    purge()
    return result == true
end

function Library:Unload()
    for _, c in ipairs(connections) do c:Disconnect() end
    connections = {}
    gui:Destroy()
end

---------------------------------------------------------------- startup
if getgenv then
    if getgenv().MarsHubUnload then pcall(getgenv().MarsHubUnload) end
    getgenv().MarsHubUnload = function() Library:Unload() end
end
watermark.Visible, binds.Visible = false, false
local menuKey = Enum.KeyCode.K

-- call once, after all your tabs: adds Settings, the phone button and loads the auto config
function Library:Finish(Window)
    Library.ActiveWindow = Window
    watermark.Visible = true
    local Set = Window:Tab({ Category = "Settings", Name = "Settings", Icon = "folder", Description = "Configs, menu options and theming" })
    local CT = Set:SubTab("Config")
    local C, M, T = CT:Section("Configs", 1), CT:Section("Menu", 2), CT:Section("Theming", 2)
    local auto = Config.Folder .. "/autoload.txt"
    local configName = fileManager(C, "configs", "Configs", function(n)
        local data = {}
        for k in pairs(Library.Setters) do data[k] = Library.Flags[k] end
        save("configs", n, data)
    end, loadConfig)

    M:Keypicker({ Name = "Menu Bind", Flag = "menu_key", Default = menuKey, Changed = function(k) menuKey = k or Enum.KeyCode.K end })
    M:Toggle({ Name = "Keybind List", Flag = "menu_binds", Callback = function(v) binds.Visible = v end })
    M:Toggle({ Name = "Watermark", Flag = "menu_wm", Default = true, Callback = function(v) watermark.Visible = v end })
    M:Dropdown({ Name = "Watermark Options", Flag = "menu_wmo", Values = { "Fps", "Ping", "Time" }, Multi = true,
        Default = { "Fps", "Ping", "Time" }, Callback = function(v)
            for k, l in pairs(marks) do l.Visible = table.find(v, k) ~= nil end
        end })
    M:Slider({ Name = "Tweening Speed", Flag = "menu_speed", Max = 1, Step = 0.01, Default = 0.2, Callback = function(v) Library.Speed = v end })
    M:Dropdown({ Name = "Notification Origin", Flag = "menu_origin", Default = "Top Left",
        Values = { "Top Left", "Top Center", "Top Right", "Bottom Left", "Bottom Center", "Bottom Right" },
        Callback = function(v) Library:SetOrigin(v) end })
    M:Slider({ Name = "Glow Radius", Flag = "glow_r", Max = 40, Default = 30, Suffix = "px", Callback = function(v) Window:Glow(v) end })
    M:Slider({ Name = "Glow Transparency", Flag = "glow_t", Max = 1, Step = 0.01, Default = 0.5, Callback = function(v) Window:Glow(nil, v) end })
    M:Buttons({ Name = "Test Notification", Callback = function() Library:Notify("Test", "This is a notification") end })
    M:Buttons({ Name = "Unload", Callback = function() Library:Unload() end })

    for _, key in ipairs({ "Accent", "Background", "Sidebar", "Selected", "Section", "SectionTop", "Element", "Text", "Dim", "Track", "Knob", "Handle" }) do
        T:Colorpicker({ Name = key, Flag = "theme_" .. key, Default = Theme[key], Callback = function(c)
            Library:SetTheme(key, c)
            if key == "Accent" then Window.paintTitle(); paintWatermark() end
        end })
    end
    fileManager(T, "themes", "Theme", function(n)
        local data = {}
        for k, v in pairs(Theme) do data[k] = v end
        save("themes", n, data)
    end, function(n)
        load("themes", n, function(k, v) if Theme[k] then Library.Setters["theme_" .. k](v) end end)
    end)

    C:Toggle({ Name = "Auto Load Config", Description = "Loads the named config on execute",
        Default = hasFS and isfile(auto) or false, Callback = function(v)
            if not hasFS then return end
            if v and path("configs", configName.Text) then writefile(auto, configName.Text)
            elseif not v and isfile(auto) then delfile(auto) end
        end })
    connect(Window.folder.Activated, function() Window:Select(Set) end)

    -- phones have no menu key: a floating logo button opens and closes the menu
    if UIS.TouchEnabled then
        local open = corner(box(gui, UDim2.fromOffset(52, 52), UDim2.new(1, -90, 0.45, 0), "Section", { Active = true }), 12)
        autoScale(open)
        make("UIStroke", { Color = "Accent", Thickness = 1.5 }, open)
        logo(open, UDim2.fromOffset(34, 34), UDim2.fromOffset(9, 9))
        draggable(open, open, function() Window:Toggle() end)
    end

    if hasFS and isfile(auto) then
        local n = readfile(auto)
        configName.Text = n
        loadConfig(n)
    end
end

---------------------------------------------------------------- input and per-frame updates
connect(UIS.InputEnded, function(i)
    for _, b in ipairs(Library.Keybinds) do
        if b.mode == "Hold" and b.press and b.state and (i.KeyCode == b.key or i.UserInputType == b.key) then
            b.state = false
            b.press(false, b.mode)
        end
    end
end)
connect(UIS.InputBegan, function(i)
    local key = i.KeyCode ~= Enum.KeyCode.Unknown and i.KeyCode or i.UserInputType
    if capture and i.UserInputType ~= Enum.UserInputType.Touch then
        local apply = capture
        capture = nil
        if key == Enum.KeyCode.Escape or key == Enum.KeyCode.Backspace then apply(nil) else apply(key) end
        return
    end
    if isPress(i) then
        while #popups > 0 do
            local p = popups[#popups]
            if inside(p.frame, i.Position) or inside(p.anchor, i.Position) then break end
            closePopups(#popups - 1)
        end
    end
    if UIS:GetFocusedTextBox() then return end
    if i.KeyCode == Enum.KeyCode.K and UIS:IsKeyDown(Enum.KeyCode.LeftControl) then
        task.defer(function() if Library.ActiveWindow then Library.ActiveWindow:FocusSearch() end end)
        return
    end
    if key == menuKey and Library.ActiveWindow then Library.ActiveWindow:Toggle() return end
    for _, b in ipairs(Library.Keybinds) do
        if b.press and b.key == key then
            b.state = true
            b.press(true, b.mode)
        end
    end
end)
connect(UIS.WindowFocusReleased, function()
    stopDrag()
    for _, b in ipairs(Library.Keybinds) do
        if b.mode == "Hold" and b.press and b.state then b.state = false; b.press(false, b.mode) end
    end
end)

local frames, elapsed = 0, 0
connect(RunService.RenderStepped, function(dt)
    frames, elapsed = frames + 1, elapsed + dt
    local hud = Library.Hud
    if hud and hud.tracking then
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local hp, maxHp = 0, hud:Data().MaxHealth
        if humanoid then hp, maxHp = humanoid.Health, humanoid.MaxHealth end
        if hp ~= hud:Data().Health or maxHp ~= hud:Data().MaxHealth then
            hud:Set({ Health = hp, MaxHealth = maxHp })
        end
    end
    if elapsed < 0.5 then return end
    marks.Fps.Text = math.floor(frames / elapsed + 0.5) .. " FPS"
    local good, ping = pcall(function() return Stats.Network.ServerStatsItem["Data Ping"]:GetValue() end)
    marks.Ping.Text = good and (math.floor(ping) .. " Ping") or "- Ping"
    marks.Time.Text = os.date("%A, %H:%M")
    frames, elapsed = 0, 0
    local lines = {}
    for _, b in ipairs(Library.Keybinds) do
        if b.key and b.get then
            table.insert(lines, "[" .. keyName(b.key) .. "] " .. b.name .. (b.get() and "  on" or "  off"))
        end
    end
    bindText.Text = table.concat(lines, "\n")
end)

return Library
