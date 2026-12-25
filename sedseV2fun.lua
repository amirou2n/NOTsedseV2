if type(getfenv) == "function" then
local _okEnv, _envTbl = pcall(getfenv)
if _okEnv and type(_envTbl) == "table" then
_G = _envTbl
end
end
if type(_OctABFilter) ~= "function" then
function _OctABFilter(char) return true end
end
if type(_OctBBAllowed) ~= "function" then
function _OctBBAllowed(char) return true end
end
if type(_OctBlockBreakFollowup) ~= "function" then
function _OctBlockBreakFollowup(target) end
end
if type(OctDashPunishAtEnd) ~= "function" then
function OctDashPunishAtEnd() end
end
local P, d
local M
local u
local A
local B
local h
local U
local Q
local _c2 = true
U = _c2
Q = U
_c2 = Q
local i = _c2
local En, Fn, _c100, _c101, _c111, _c125, _c143, _c159, _c55, _c65, _c91, _c97, _sp_34, _sp_36, _sp_38, _sp_40, _sp_42, _sp_44, _sp_46, _sp_48, _sp_50, _sp_52, _sp_54, _sp_58, _sp_74
local O
local p
local C
local f
local y
local _c19 = (function()
local uis = game:GetService("UserInputService") 
local tween_service = game:GetService("TweenService")
local http_service = game:GetService("HttpService")
local gui_service = game:GetService("GuiService")
local function get_ui_parent()
local success, parent = pcall(function() return gethui and gethui() end)
if success and parent then return parent end
success, parent = pcall(function() return game:GetService("CoreGui") end)
if success and parent then return parent end
return game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
end
local library = {
font = Font.new("rbxassetid://12187375716", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
}
library.__index = library
local connections = {}
local function track_connection(conn)
if conn then table.insert(connections, conn) end
return conn
end
function library:Unload()
for _, conn in ipairs(connections) do
if conn then conn:Disconnect() end
end
table.clear(connections)
local parent = get_ui_parent()
if parent:FindFirstChild("MonolithUI") then parent.MonolithUI:Destroy() end
if parent:FindFirstChild("MonolithNotifs") then parent.MonolithNotifs:Destroy() end
print("Monolith Library Unloaded Successfully")
end
local function global_cleanup()
local parent = get_ui_parent()
if parent:FindFirstChild("MonolithUI") then parent.MonolithUI:Destroy() end
if parent:FindFirstChild("MonolithNotifs") then parent.MonolithNotifs:Destroy() end
end
global_cleanup()
local dim2 = UDim2.new
local dim = UDim.new 
local rgb = Color3.fromRGB
local ui_parent = get_ui_parent()
local Theme = {
MainBG = rgb(15, 15, 15),
SidebarBG = rgb(18, 18, 18),
TopbarBG = rgb(18, 18, 18),
SectionBG = rgb(22, 22, 22),
ElementBG = rgb(30, 30, 30),
HoverBG = rgb(40, 40, 40),
Accent = rgb(100, 150, 255),
Text = rgb(240, 240, 240),
MutedText = rgb(150, 150, 150),
Outline = rgb(45, 45, 45)
}
function library:tween(obj, props, time) 
local t = tween_service:Create(obj, TweenInfo.new(time or 0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), props)
t:Play()
return t
end
function library:create(class, props)
local ins = Instance.new(class)
for k, v in pairs(props) do ins[k] = v end
return ins
end
function library:draggify(frame, drag_area)
local dragging, startPos, startInput
(drag_area or frame).InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if frame:GetAttribute("PositionLocked") then return end
dragging = true; startInput = input.Position; startPos = frame.Position
end
end)
track_connection(uis.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
if frame:GetAttribute("PositionLocked") then dragging = false return end
local delta = input.Position - startInput
frame.Position = dim2(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end))
track_connection(uis.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
end))
end
local notif_screen = library:create("ScreenGui", {Parent = ui_parent, Name = "MonolithNotifs"})
local notif_container = library:create("Frame", {
Parent = notif_screen, 
Size = dim2(0, 300, 1, 0), 
Position = dim2(1, -310, 0, 0), 
BackgroundTransparency = 1
})
library:create("UIListLayout", {
Parent = notif_container, 
Padding = dim(0, 10), 
VerticalAlignment = Enum.VerticalAlignment.Bottom, 
HorizontalAlignment = Enum.HorizontalAlignment.Right
})
library:create("UIPadding", {Parent = notif_container, PaddingBottom = dim(0, 20), PaddingRight = dim(0, 10)})
local Icons
task.spawn(function()
pcall(function()
Icons = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"))()
if Icons then Icons.SetIconsType("lucide") end
end)
end)
local function get_icon(iconName, color)
if not iconName then return nil end
local isAsset = iconName:match("^rbxassetid://") or iconName:match("^%d+$")
if isAsset then
local img = Instance.new("ImageLabel")
img.BackgroundTransparency = 1
img.Image = iconName:match("^%d+$") and "rbxassetid://"..iconName or iconName
img.ImageColor3 = color or Color3.fromRGB(255, 255, 255)
return img
end
local holder = Instance.new("Frame")
holder.BackgroundTransparency = 1
task.spawn(function()
local waited = 0
while not Icons and waited < 5 do task.wait(0.1); waited = waited + 0.1 end
if Icons then
local iconStr = iconName:gsub("^lucide:", "")
local ok, iconObj = pcall(function() return Icons.Image({ Icon = iconStr, Colors = {color or Color3.fromRGB(255, 255, 255)} }) end)
if ok and iconObj and iconObj.IconFrame then
iconObj.IconFrame.BackgroundTransparency = 1
iconObj.IconFrame.Size = UDim2.new(1, 0, 1, 0)
iconObj.IconFrame.Parent = holder
end
end
end)
return holder
end
local function color_icon(iconInstance, color)
if not iconInstance then return end
for _, v in pairs(iconInstance:GetDescendants()) do
if v:IsA("ImageLabel") then
tween_service:Create(v, TweenInfo.new(0.15), {ImageColor3 = color}):Play()
end
end
end
local function PremiumOverlay(parent)
local overlay = library:create("Frame", { Parent = parent, Size = dim2(1, 0, 1, 0), BackgroundColor3 = Theme.MainBG, BackgroundTransparency = 0.3, ZIndex = 10 })
library:create("UICorner", {Parent = overlay, CornerRadius = dim(0, 6)})
local lock = get_icon("lucide:lock", Theme.Accent)
if lock then lock.Parent = overlay; lock.AnchorPoint = Vector2.new(0.5, 0.5); lock.Position = dim2(0.5, 0, 0.5, 0); lock.Size = dim2(0, 16, 0, 16); lock.ZIndex = 11 end
library:create("TextButton", { Parent = overlay, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, Text = "", ZIndex = 12 })
end
local function BootSequence(windowFrame, windowName)
local main = library:create("Frame", {
Parent = windowFrame, Size = dim2(1, 0, 1, 0), BackgroundColor3 = rgb(0, 0, 0), 
ZIndex = 1000, BorderSizePixel = 0
})
local logo = library:create("TextLabel", {
Parent = main, Text = windowName, Position = dim2(0.5, 0, 0.4, 0), AnchorPoint = Vector2.new(0.5, 0.5),
Size = dim2(0, 200, 0, 50), BackgroundTransparency = 1, TextColor3 = Theme.Text,
FontFace = library.font, TextSize = 32, TextTransparency = 1, ZIndex = 1001
})
local barBg = library:create("Frame", {
Parent = main, Size = dim2(0, 200, 0, 4), Position = dim2(0.5, 0, 0.6, 0), AnchorPoint = Vector2.new(0.5, 0.5),
BackgroundColor3 = Theme.Outline, BorderSizePixel = 0, ZIndex = 1001
})
library:create("UICorner", {Parent = barBg})
local barFill = library:create("Frame", {
Parent = barBg, Size = dim2(0, 0, 1, 0), BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 1002
})
library:create("UICorner", {Parent = barFill})
local status = library:create("TextLabel", {
Parent = main, Text = "Initializing...", Position = dim2(0.5, 0, 0.65, 0), AnchorPoint = Vector2.new(0.5, 0.5),
Size = dim2(0, 200, 0, 20), BackgroundTransparency = 1, TextColor3 = Theme.MutedText,
FontFace = library.font, TextSize = 14, TextTransparency = 1, ZIndex = 1001
})
return coroutine.wrap(function()
library:tween(logo, {TextTransparency = 0}, 1)
task.wait(0.5)
library:tween(status, {TextTransparency = 0}, 0.5)
local steps = {"Loading Core...", "Fetching Assets...", "Applying Theme...", "Finalizing..."}
for i, step in ipairs(steps) do
status.Text = step
library:tween(barFill, {Size = dim2(i/ #steps, 0, 1, 0)}, 0.5)
task.wait(0.6)
end
library:tween(logo, {TextTransparency = 1}, 0.5)
library:tween(status, {TextTransparency = 1}, 0.5)
library:tween(barFill, {BackgroundTransparency = 1}, 0.3)
library:tween(barBg, {BackgroundTransparency = 1}, 0.3)
task.wait(0.5)
local fadeOut = library:tween(main, {BackgroundTransparency = 1}, 1)
fadeOut.Completed:Connect(function() main:Destroy() end)
task.wait(1)
end)
end
function library:window(props)
local win = { items = {}, tabs = {}, _toggleRegistry = {}, _elementRegistry = {}, _tabOrder = 0 }
function win:SetElementValue(name, value)
local el = self._elementRegistry[name]
if not el then return end
if el.set then el:set(value) elseif el.set_value then el:set_value(value) end
end
local screen = library:create("ScreenGui", {Parent = ui_parent, Name = "MonolithUI", ResetOnSpawn = false})
local main = library:create("Frame", {
Parent = screen, Size = dim2(0, 650, 0, 450), Position = dim2(0.5, -325, 0.5, -225),
BackgroundColor3 = Theme.MainBG, BorderSizePixel = 0
})
library:create("UICorner", {Parent = main, CornerRadius = dim(0, 8)})
library:create("UIStroke", {Parent = main, Color = Theme.Outline, Thickness = 1})
local window_bottom_glow = library:create("Frame", {
Parent = main, Size = dim2(1, 0, 0, 120), Position = dim2(0, 0, 1, 0), AnchorPoint = Vector2.new(0, 1),
BackgroundColor3 = Theme.Accent, BorderSizePixel = 0, ZIndex = 0
})
library:create("UICorner", {Parent = window_bottom_glow, CornerRadius = dim(0, 8)})
library:create("UIGradient", {
Parent = window_bottom_glow, Rotation = 90,
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),      
NumberSequenceKeypoint.new(1, 0.85)    
})
})
local topbar = library:create("Frame", { Parent = main, Size = dim2(1, 0, 0, 40), BackgroundColor3 = Theme.TopbarBG, BorderSizePixel = 0 })
library:create("UICorner", {Parent = topbar, CornerRadius = dim(0, 8)})
local topbar_filler = library:create("Frame", {Parent = topbar, Size = dim2(1, 0, 0, 10), Position = dim2(0, 0, 1, -10), BackgroundColor3 = Theme.TopbarBG, BorderSizePixel = 0}) 
library:create("Frame", {Parent = topbar, Size = dim2(1, 0, 0, 1), Position = dim2(0, 0, 1, 0), BackgroundColor3 = Theme.Outline, BorderSizePixel = 0}) 
library:draggify(main, topbar)
library:create("ImageLabel", {
Parent = topbar, 
Size = dim2(0, 100, 0, 24), 
Position = dim2(0, 10, 0.5, 0), 
AnchorPoint = Vector2.new(0, 0.5),
BackgroundTransparency = 1, 
Image = "rbxassetid://91663650023358",
ScaleType = Enum.ScaleType.Fit 
})
local devBadge = library:create("Frame", {
Parent = topbar,
Size = dim2(0, 64, 0, 18),
Position = dim2(0, 114, 0.5, 0),
AnchorPoint = Vector2.new(0, 0.5),
BackgroundColor3 = Theme.ElementBG,
BorderSizePixel = 0,
})
library:create("UICorner", {Parent = devBadge, CornerRadius = dim(0, 4)})
library:create("UIStroke", {Parent = devBadge, Color = Theme.Outline, Thickness = 1})
library:create("TextLabel", {
Parent = devBadge,
Size = dim2(1, 0, 1, 0),
BackgroundTransparency = 1,
Text = "dev build",
TextColor3 = Theme.Accent,
FontFace = library.font,
TextSize = 11,
TextXAlignment = Enum.TextXAlignment.Center,
TextYAlignment = Enum.TextYAlignment.Center,
})
local minBtn = library:create("TextButton", { Parent = topbar, Size = dim2(0, 30, 0, 24), Position = dim2(1, -70, 0.5, -12), BackgroundColor3 = Theme.TopbarBG, Text = "", AutoButtonColor = false })
library:create("UICorner", {Parent = minBtn, CornerRadius = dim(0, 4)})
local minIconObj = get_icon("lucide:minus", Theme.MutedText)
if minIconObj then minIconObj.Size = dim2(0, 14, 0, 14); minIconObj.Position = dim2(0.5, 0, 0.5, 0); minIconObj.AnchorPoint = Vector2.new(0.5, 0.5); minIconObj.Parent = minBtn end
local closeBtn = library:create("TextButton", { Parent = topbar, Size = dim2(0, 30, 0, 24), Position = dim2(1, -36, 0.5, -12), BackgroundColor3 = Theme.TopbarBG, Text = "", AutoButtonColor = false })
library:create("UICorner", {Parent = closeBtn, CornerRadius = dim(0, 4)})
local closeIconObj = get_icon("lucide:x", Theme.MutedText)
if closeIconObj then closeIconObj.Size = dim2(0, 14, 0, 14); closeIconObj.Position = dim2(0.5, 0, 0.5, 0); closeIconObj.AnchorPoint = Vector2.new(0.5, 0.5); closeIconObj.Parent = closeBtn end
minBtn.MouseEnter:Connect(function() library:tween(minBtn, {BackgroundColor3 = Theme.HoverBG}, 0.15); color_icon(minIconObj, Theme.Text) end)
minBtn.MouseLeave:Connect(function() library:tween(minBtn, {BackgroundColor3 = Theme.TopbarBG}, 0.15); color_icon(minIconObj, Theme.MutedText) end)
closeBtn.MouseEnter:Connect(function() library:tween(closeBtn, {BackgroundColor3 = rgb(200, 50, 50)}, 0.15); color_icon(closeIconObj, Theme.Text) end)
closeBtn.MouseLeave:Connect(function() library:tween(closeBtn, {BackgroundColor3 = Theme.TopbarBG}, 0.15); color_icon(closeIconObj, Theme.MutedText) end)
closeBtn.MouseButton1Click:Connect(function() screen:Destroy() end)
local sidebar = library:create("ScrollingFrame", { 
Parent = main, Position = dim2(0, 0, 0, 41), Size = dim2(0, 140, 1, -41), 
BackgroundColor3 = Theme.SidebarBG, BorderSizePixel = 0,
ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Outline,
CanvasSize = dim2(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ZIndex = 1
})
library:create("UIStroke", {
Parent = sidebar, Color = Theme.Outline, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border
})
local page_holder = library:create("Frame", { Parent = main, Position = dim2(0, 141, 0, 41), Size = dim2(1, -141, 1, -41), BackgroundTransparency = 1 })
library:create("UIListLayout", {Parent = sidebar, Padding = dim(0, 5), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder})
library:create("UIPadding", {Parent = sidebar, PaddingTop = dim(0, 10)})
local resizeHandle = library:create("TextButton", { Parent = main, Size = dim2(0, 20, 0, 20), Position = dim2(1, -20, 1, -20), BackgroundTransparency = 1, Text = "↘", TextColor3 = Theme.MutedText, TextSize = 14, FontFace = library.font, ZIndex = 100 })
local resizing, rStartPos, rStartSize
resizeHandle.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then resizing = true; rStartPos = input.Position; rStartSize = main.Size end end)
track_connection(uis.InputChanged:Connect(function(input) if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then local delta = input.Position - rStartPos; main.Size = dim2(0, math.max(450, rStartSize.X.Offset + delta.X), 0, math.max(300, rStartSize.Y.Offset + delta.Y)) end end))
track_connection(uis.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then resizing = false end end))
local isMinimized = false
local savedSize = main.Size
minBtn.MouseButton1Click:Connect(function()
isMinimized = not isMinimized
if isMinimized then
savedSize = main.Size; resizeHandle.Visible = false; sidebar.Visible = false; page_holder.Visible = false; topbar_filler.Visible = false; window_bottom_glow.Visible = false
library:tween(main, {Size = dim2(0, savedSize.X.Offset, 0, 40)}, 0.25)
else
topbar_filler.Visible = true
local t = library:tween(main, {Size = savedSize}, 0.25)
t.Completed:Connect(function() if not isMinimized then sidebar.Visible = true; page_holder.Visible = true; resizeHandle.Visible = true; window_bottom_glow.Visible = true end end)
end
end)
win.toggle_menu = function(a, b) 
local state = (type(a) == "boolean") and a or b; if state == nil then state = not main.Visible end; main.Visible = state
end
win.toggle_lock = function(state)
win._isLocked = (state == nil) and not win._isLocked or state
main:SetAttribute("PositionLocked", win._isLocked)
return win._isLocked
end
local toggleKey = Enum.KeyCode.RightControl
track_connection(uis.InputBegan:Connect(function(input, gpe)
if not gpe and input.KeyCode == toggleKey then win.toggle_menu() end
end))
function win:GetConfigData()
local data = {}
for key, el in pairs(self._elementRegistry) do
if not el.NoSave and type(el.get_value) == "function" then
local ok, v = pcall(function() return el:get_value() end)
if ok and v ~= nil then data[key] = v end
end
end
return data
end
function win:LoadConfigData(data)
if type(data) ~= "table" then return end
_G.IsLoadingConfig = true
local deferred = {}
for name, value in pairs(data) do
local el = self._elementRegistry[name] or self._legacyRegistry[name]
if el and type(el.set) == "function" then
if el._isColor then
pcall(function() el:set(value) end)
else
table.insert(deferred, {el = el, value = value, name = name})
end
end
end
for _, item in ipairs(deferred) do
local success, err = pcall(function() item.el:set(item.value) end)
if not success then
warn("[Config Error] '" .. tostring(item.name) .. "': " .. tostring(err))
end
if item.el.refresh then pcall(function() item.el:refresh() end) end
end
if self.RefreshMobileButtonStates then self:RefreshMobileButtonStates() end
task.spawn(function()
task.wait(0.2)
_G.IsLoadingConfig = false 
end)
end
if props.Loading then
local bootCoroutine = BootSequence(main, props.name or "Nebula UI")
bootCoroutine()
end
function win:Tab(props)
local tabColor = props.GlowColor or props.glowcolor or props.Color or props.color or Theme.Accent
local tab = { name = props.name or props.Name or "Tab" }
win._tabOrder = win._tabOrder + 1
win._legacyRegistry = win._legacyRegistry or {}
local function register_element(sec, name, api)
local secName = (sec and sec._name) or "Global"
local key = tab.name .. "::" .. secName .. "::" .. tostring(name)
api._configKey  = key
api._configName = name
win._elementRegistry[key] = api
if win._legacyRegistry[name] == nil then
win._legacyRegistry[name] = api
end
return key
end
local btn = library:create("TextButton", { Parent = sidebar, Size = dim2(1, -16, 0, 32), BackgroundColor3 = Theme.MainBG, Text = "", AutoButtonColor = false, LayoutOrder = props._layoutOrder or win._tabOrder })
library:create("UICorner", {Parent = btn, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = btn, Color = Theme.Outline, Thickness = 1})
local tIcon = get_icon(props.Icon or props.icon or "lucide:folder", Theme.MutedText)
if tIcon then tIcon.Size = dim2(0, 16, 0, 16); tIcon.Position = dim2(0, 10, 0.5, 0); tIcon.AnchorPoint = Vector2.new(0, 0.5); tIcon.Parent = btn end
local tOff = tIcon and 34 or 10
local tLabel = library:create("TextLabel", { Parent = btn, Text = tab.name, Size = dim2(1, -tOff, 1, 0), Position = dim2(0, tOff, 0, 0), BackgroundTransparency = 1, TextColor3 = Theme.MutedText, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13 })
local tab_glow = library:create("Frame", {
Parent = btn, Size = dim2(0.2, 0, 0, 2), Position = dim2(0.5, 0, 1, 0), AnchorPoint = Vector2.new(0.5, 1),
BackgroundColor3 = tabColor, BorderSizePixel = 0, BackgroundTransparency = 1, ZIndex = 2
})
local tab_grad = Instance.new("UIGradient")
tab_grad.Rotation = 0
tab_grad.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1), 
NumberSequenceKeypoint.new(0.5, 0), 
NumberSequenceKeypoint.new(1, 1)
})
tab_grad.Parent = tab_glow
local page = library:create("ScrollingFrame", { Parent = page_holder, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, ScrollBarThickness = 0, AutomaticCanvasSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = page, FillDirection = Enum.FillDirection.Horizontal, Padding = dim(0, 15), SortOrder = Enum.SortOrder.LayoutOrder})
library:create("UIPadding", {Parent = page, PaddingLeft = dim(0, 15), PaddingRight = dim(0, 15), PaddingTop = dim(0, 15), PaddingBottom = dim(0, 15)})
local left_col = library:create("Frame", { Parent = page, Size = dim2(0.5, -8, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = left_col, Padding = dim(0, 10)})
local right_col = library:create("Frame", { Parent = page, Size = dim2(0.5, -8, 0, 0), Position = dim2(0.5, 8, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = right_col, Padding = dim(0, 10)})
if #win.tabs == 0 and not props._noAutoSelect then
page.Visible = true; tLabel.TextColor3 = Theme.Text; btn.BackgroundColor3 = Theme.ElementBG; color_icon(tIcon, Theme.Text)
tab_glow.BackgroundTransparency = 0
tab_glow.Size = dim2(0.7, 0, 0, 2)
window_bottom_glow.BackgroundColor3 = tabColor
end
table.insert(win.tabs, {btn = btn, page = page, label = tLabel, icon = tIcon, glow = tab_glow, color = tabColor})
btn.MouseButton1Click:Connect(function()
for _, t in pairs(win.tabs) do 
t.page.Visible = false; t.label.TextColor3 = Theme.MutedText; color_icon(t.icon, Theme.MutedText)
library:tween(t.btn, {BackgroundColor3 = Theme.MainBG}, 0.15)
library:tween(t.glow, {BackgroundTransparency = 1, Size = dim2(0.2, 0, 0, 2)}, 0.15)
end
page.Visible = true; tLabel.TextColor3 = Theme.Text; color_icon(tIcon, Theme.Text)
library:tween(btn, {BackgroundColor3 = Theme.ElementBG}, 0.15)
library:tween(tab_glow, {BackgroundTransparency = 0, Size = dim2(0.7, 0, 0, 2)}, 0.15)
library:tween(window_bottom_glow, {BackgroundColor3 = tabColor}, 0.3)
end)
local section_api = {}
function section_api:Label(p)
local l = library:create("TextLabel", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 20), BackgroundTransparency = 1, Text = p.name or p.Name or "Label", TextColor3 = Theme.MutedText, FontFace = library.font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y })
return { instance = l, set = function(txt) l.Text = txt end }
end
function section_api:Button(p)
local b = library:create("TextButton", { 
Parent = p.Parent or self.elements, 
Size = dim2(1, 0, 0, 32), 
BackgroundColor3 = Theme.ElementBG, 
Text = "  " .. (p.name or p.Name or "Button"), 
TextColor3 = Theme.Text, 
TextXAlignment = Enum.TextXAlignment.Left, 
FontFace = library.font, 
TextSize = 13, 
AutoButtonColor = false 
})
library:create("UICorner", {Parent = b, CornerRadius = dim(0, 6)})
library:create("UIStroke", {Parent = b, Color = Theme.Outline, Thickness = 1})
local clickIcon = get_icon("lucide:mouse-pointer-click", Theme.MutedText)
if clickIcon then
clickIcon.Size = dim2(0, 16, 0, 16)
clickIcon.Position = dim2(1, -26, 0.5, 0)
clickIcon.AnchorPoint = Vector2.new(0, 0.5)
clickIcon.Parent = b
end
if p.Premium or p.premium then PremiumOverlay(b) end
b.MouseEnter:Connect(function() 
if clickIcon then color_icon(clickIcon, Theme.Text) end 
end)
b.MouseLeave:Connect(function() 
if clickIcon then color_icon(clickIcon, Theme.MutedText) end 
end)
b.MouseButton1Click:Connect(function() 
library:tween(b, {BackgroundColor3 = Theme.HoverBG}, 0.1)
task.wait(0.1)
library:tween(b, {BackgroundColor3 = Theme.ElementBG}, 0.1)
if p.Callback then p.Callback() end 
end)
return {}
end
function section_api:Toggle(p)
local tog = { enabled = p.default or false, NoSave = p.NoSave or p.nosave }
local boundKey = nil
local pickingBind = false
local sec = self 
local holder = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = holder, Padding = dim(0, 6)})
local btn = library:create("TextButton", { Parent = holder, Size = dim2(1, 0, 0, 32), BackgroundColor3 = Theme.ElementBG, Text = "  " .. (p.name or p.Name or "Toggle"), TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13, AutoButtonColor = false })
library:create("UICorner", {Parent = btn, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = btn, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(btn) end
local indicator = library:create("Frame", { Parent = btn, Size = dim2(0, 16, 0, 16), Position = dim2(1, -24, 0.5, -8), BackgroundColor3 = tog.enabled and Theme.Accent or Theme.MainBG })
library:create("UICorner", {Parent = indicator, CornerRadius = dim(0, 4)}); library:create("UIStroke", {Parent = indicator, Color = Theme.Outline, Thickness = 1})
local container = library:create("Frame", { Parent = holder, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, Visible = tog.enabled, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = container, Padding = dim(0, 6)}); library:create("UIPadding", {Parent = container, PaddingLeft = dim(0, 14)})
local bindBtn = library:create("TextButton", { Parent = btn, Size = dim2(0, 28, 0, 18), Position = dim2(1, -56, 0.5, -9), BackgroundColor3 = Theme.MainBG, Text = "—", TextColor3 = Theme.MutedText, FontFace = library.font, TextSize = 10, AutoButtonColor = false, ZIndex = 2 })
library:create("UICorner", {Parent = bindBtn, CornerRadius = dim(0, 4)}); library:create("UIStroke", {Parent = bindBtn, Color = Theme.Outline, Thickness = 1})
bindBtn.MouseButton1Click:Connect(function()
pickingBind = true
bindBtn.Text = "..."
bindBtn.TextColor3 = Theme.Accent
end)
track_connection(uis.InputBegan:Connect(function(input, gpe)
if pickingBind and input.UserInputType == Enum.UserInputType.Keyboard then
pickingBind = false
if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Escape then
boundKey = nil; bindBtn.Text = "—"; bindBtn.TextColor3 = Theme.MutedText
else
boundKey = input.KeyCode; bindBtn.Text = boundKey.Name; bindBtn.TextColor3 = Theme.Text
end
return
end
if not gpe and boundKey and input.KeyCode == boundKey then
tog:set(not tog.enabled)
end
end))
btn.MouseButton1Click:Connect(function() tog:set(not tog.enabled) end)
function tog:Slider(np) np = np or {}; np.Parent = container; return sec:Slider(np) end
function tog:Dropdown(np) np = np or {}; np.Parent = container; return sec:Dropdown(np) end
function tog:Colorpicker(np) np = np or {}; np.Parent = container; return sec:Colorpicker(np) end
function tog:Keybind(np) np = np or {}; np.Parent = container; return sec:Keybind(np) end
function tog:get_value()
return { State = self.enabled, Key = boundKey and boundKey.Name or nil }
end
function tog:set(val)
local finalState
local t = type(val)
if t == "boolean" then finalState = val
elseif t == "number" then finalState = val ~= 0
elseif t == "string" then
local l = val:lower()
finalState = (l == "true" or l == "1" or l == "on" or l == "yes")
elseif t == "table" then
if val.State ~= nil then finalState = val.State == true
elseif val.enabled ~= nil then finalState = val.enabled == true
elseif val.Value ~= nil then finalState = val.Value == true
else finalState = self.enabled end
if val.Key then
local s, k = pcall(function() return Enum.KeyCode[val.Key] end)
if s and k then
boundKey = k; bindBtn.Text = boundKey.Name; bindBtn.TextColor3 = Theme.Text
end
end
elseif val == nil then finalState = self.enabled
else finalState = val and true or false end
self.enabled = finalState
container.Visible = finalState
indicator.BackgroundColor3 = finalState and Theme.Accent or Theme.MainBG
library:tween(indicator, {BackgroundColor3 = finalState and Theme.Accent or Theme.MainBG}, 0.2)
if p.Callback then task.spawn(function() p.Callback(finalState) end) end
end
function tog:refresh()
container.Visible = self.enabled
indicator.BackgroundColor3 = self.enabled and Theme.Accent or Theme.MainBG
end
local elName = p.name or p.Name or "Toggle"
local key = register_element(self, elName, tog)
table.insert(win._toggleRegistry, { name = elName, key = key, api = tog })
if win.RefreshMobileList then win:RefreshMobileList() end
return tog
end
function section_api:Slider(p)
local min, max, default = p.min or 0, p.max or 100, p.default or p.min or 0
local decimals = p.decimals or 1; local current_val = default
local s = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 50), BackgroundColor3 = Theme.ElementBG })
library:create("UICorner", {Parent = s, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = s, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(s) end
local lbl = library:create("TextLabel", { Parent = s, Text = "  " .. (p.name or p.Name or "Slider"), Size = dim2(1, 0, 0, 25), BackgroundTransparency = 1, TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13 })
local val_box = library:create("TextBox", { Parent = s, Text = string.format("%."..decimals.."f", default), Size = dim2(0, 50, 0, 25), Position = dim2(1, -55, 0, 0), BackgroundTransparency = 1, TextColor3 = Theme.Accent, TextXAlignment = Enum.TextXAlignment.Right, FontFace = library.font, TextSize = 13, ClearTextOnFocus = false })
local bar_bg = library:create("Frame", { Parent = s, Size = dim2(1, -20, 0, 6), Position = dim2(0, 10, 0, 32), BackgroundColor3 = Theme.MainBG })
library:create("UICorner", {Parent = bar_bg, CornerRadius = dim(1, 0)})
local pct_default = math.clamp((default - min) / (max - min), 0, 1)
local fill = library:create("Frame", { Parent = bar_bg, Size = dim2(pct_default, 0, 1, 0), BackgroundColor3 = Theme.Accent })
library:create("UICorner", {Parent = fill, CornerRadius = dim(1, 0)})
local knob = library:create("Frame", { Parent = fill, Size = dim2(0, 14, 0, 14), Position = dim2(1, -7, 0.5, -7), BackgroundColor3 = Theme.Text })
library:create("UICorner", {Parent = knob, CornerRadius = dim(1, 0)})
local dragging = false
local function update_slider(input_x)
local pct = math.clamp((input_x - bar_bg.AbsolutePosition.X) / bar_bg.AbsoluteSize.X, 0, 1)
local value = min + ((max - min) * pct); current_val = value; fill.Size = dim2(pct, 0, 1, 0)
val_box.Text = string.format("%." .. decimals .. "f", value)
if p.Callback then p.Callback(value) end
end
val_box.FocusLost:Connect(function()
local num = tonumber(val_box.Text)
if num then num = math.clamp(num, min, max); current_val = num; fill.Size = dim2((num - min) / (max - min), 0, 1, 0); val_box.Text = string.format("%." .. decimals .. "f", num)
if p.Callback then p.Callback(num) end
else val_box.Text = string.format("%." .. decimals .. "f", current_val) end
end)
bar_bg.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true; update_slider(i.Position.X) end end)
knob.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true end end)
track_connection(uis.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end))
track_connection(uis.InputChanged:Connect(function(input) if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then update_slider(input.Position.X) end end))
local api = {
NoSave = p.NoSave or p.nosave,
get_value = function(self) return current_val end,
set = function(self, val)
val = math.clamp(tonumber(val) or min, min, max); current_val = val; fill.Size = dim2((val - min) / (max - min), 0, 1, 0); val_box.Text = string.format("%." .. decimals .. "f", val)
if p.Callback then task.spawn(function() p.Callback(val) end) end
end
}
register_element(self, p.name or p.Name or "Slider", api)
return api
end
function section_api:Textbox(p)
local bg = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 32), BackgroundColor3 = Theme.ElementBG })
library:create("UICorner", {Parent = bg, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = bg, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(bg) end
local box = library:create("TextBox", { Parent = bg, Size = dim2(1, -16, 1, 0), Position = dim2(0, 8, 0, 0), BackgroundTransparency = 1, Text = "", PlaceholderText = p.placeholder or p.Placeholder or (p.name or "Textbox"), TextColor3 = Theme.Text, PlaceholderColor3 = Theme.MutedText, FontFace = library.font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
box.FocusLost:Connect(function() if p.Callback then p.Callback(box.Text) end end)
local api = {
NoSave = p.NoSave or p.nosave,
get_value = function(self) return box.Text end,
set = function(self, text)
box.Text = tostring(text)
if p.Callback then task.spawn(function() p.Callback(box.Text) end) end
end
}
register_element(self, p.name or p.Name or "Textbox", api)
return api
end
function section_api:Dropdown(p)
local isMulti = p.multi or p.Multi
local selected = isMulti and (p.default or {}) or (p.default or (p.items and p.items[1]) or "None")
local open = false
local holder = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = holder, Padding = dim(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})
local function get_val_str() return isMulti and (#selected > 0 and table.concat(selected, ", ") or "None") or selected end
local btn = library:create("TextButton", { Parent = holder, LayoutOrder = 1, Size = dim2(1, 0, 0, 32), BackgroundColor3 = Theme.ElementBG, Text = "  " .. (p.Name or p.name or "Dropdown") .. " : " .. get_val_str(), TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13, AutoButtonColor=false })
library:create("UICorner", {Parent = btn, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = btn, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(btn) end
local container = library:create("Frame", { Parent = holder, LayoutOrder = 2, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, Visible = false, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = container, Padding = dim(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}); library:create("UIPadding", {Parent = container, PaddingLeft = dim(0, 8)})
local searchBox = library:create("TextBox", { Parent = container, LayoutOrder = 1, Size = dim2(1, 0, 0, 28), BackgroundColor3 = Theme.MainBG, TextColor3 = Theme.Text, PlaceholderText = "Search...", PlaceholderColor3 = Theme.MutedText, FontFace = library.font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, Text = "" })
library:create("UICorner", {Parent = searchBox, CornerRadius = dim(0, 4)}); library:create("UIPadding", {Parent = searchBox, PaddingLeft = dim(0, 8)})
local itemBtns = {}
local function updateItems()
for _, iBtn in pairs(itemBtns) do
local isSel = isMulti and table.find(selected, iBtn.name) or (selected == iBtn.name)
iBtn.btn.BackgroundColor3 = isSel and Theme.Accent or Theme.HoverBG; iBtn.btn.TextColor3 = isSel and Theme.MainBG or Theme.MutedText
end
btn.Text = "  " .. (p.Name or p.name or "Dropdown") .. " : " .. get_val_str()
end
btn.MouseButton1Click:Connect(function() open = not open; container.Visible = open end)
local function build_items(itemList)
for _, iBtn in pairs(itemBtns) do iBtn.btn:Destroy() end; itemBtns = {}
if not isMulti and not table.find(itemList, selected) then selected = itemList[1] or "None"; if p.Callback then p.Callback(selected) end end
for index, item in pairs(itemList or {}) do
local ibtn = library:create("TextButton", { Parent = container, LayoutOrder = index + 1, Size = dim2(1, 0, 0, 26), BackgroundColor3 = Theme.HoverBG, Text = "  " .. item, TextColor3 = Theme.MutedText, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 12, AutoButtonColor = false })
library:create("UICorner", {Parent = ibtn, CornerRadius = dim(0, 6)}); table.insert(itemBtns, {btn = ibtn, name = item})
ibtn.MouseButton1Click:Connect(function()
if isMulti then local idx = table.find(selected, item); if idx then table.remove(selected, idx) else table.insert(selected, item) end else selected = item; open = false; container.Visible = false end
updateItems(); if p.Callback then p.Callback(selected) end
end)
end
updateItems()
end
build_items(p.items or {})
searchBox:GetPropertyChangedSignal("Text"):Connect(function() local q = searchBox.Text:lower(); for _, iBtn in pairs(itemBtns) do iBtn.btn.Visible = (q == "" or iBtn.name:lower():find(q) ~= nil) end end)
local api = {
NoSave = p.NoSave or p.nosave,
get_value = function(self) return selected end,
set_items = function(self, new_items) build_items(new_items) end,
set = function(self, val)
selected = val; updateItems(); if p.Callback then task.spawn(function() p.Callback(selected) end) end
end,
}
register_element(self, p.Name or p.name or "Dropdown", api)
return api
end
function section_api:Colorpicker(p)
local open = false; local color = p.default or rgb(255, 0, 0); local h, s, v = color:ToHSV()
local holder = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = holder, Padding = dim(0, 4)})
local btn = library:create("TextButton", { Parent = holder, Size = dim2(1, 0, 0, 32), BackgroundColor3 = Theme.ElementBG, Text = "  " .. (p.Name or p.name or "Colorpicker"), TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13, AutoButtonColor=false })
library:create("UICorner", {Parent = btn, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = btn, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(btn) end
local disp = library:create("Frame", { Parent = btn, Size = dim2(0, 20, 0, 16), Position = dim2(1, -28, 0.5, -8), BackgroundColor3 = color })
library:create("UICorner", {Parent = disp, CornerRadius = dim(0, 4)})
local container = library:create("Frame", { Parent = holder, Size = dim2(1, 0, 0, 130), BackgroundTransparency = 1, Visible = false })
local wheelBg = library:create("Frame", {Parent = container, Size = dim2(1, 0, 1, 0), BackgroundColor3 = Theme.SectionBG})
library:create("UICorner", {Parent = wheelBg, CornerRadius = dim(0, 6)})
local wheel = library:create("ImageButton", { Parent = wheelBg, Size = dim2(0, 100, 0, 100), Position = dim2(0, 10, 0, 10), BackgroundTransparency = 1, Image = "rbxassetid://6020299385" })
local pickerDot = library:create("ImageLabel", { Parent = wheel, Size = dim2(0, 12, 0, 12), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = "rbxassetid://3678860011" })
local valSlider = library:create("TextButton", { Parent = wheelBg, Size = dim2(0, 15, 0, 100), Position = dim2(0, 120, 0, 10), BackgroundColor3 = rgb(255, 255, 255), Text = "", AutoButtonColor = false })
library:create("UICorner", {Parent = valSlider, CornerRadius = dim(0, 4)})
local valGrad = library:create("UIGradient", { Parent = valSlider, Rotation = 90, Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromHSV(h,s,1)), ColorSequenceKeypoint.new(1, rgb(0,0,0))} })
local valIndicator = library:create("Frame", { Parent = valSlider, Size = dim2(1, 4, 0, 4), Position = dim2(0.5, 0, 1-v, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Theme.Text, BorderSizePixel = 0 })
btn.MouseButton1Click:Connect(function() open = not open; container.Visible = open end)
local function update_color()
color = Color3.fromHSV(h, s, v); disp.BackgroundColor3 = color; valGrad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromHSV(h,s,1)), ColorSequenceKeypoint.new(1, rgb(0,0,0))}
if p.Callback then p.Callback(color) end
end
local angle = (h * math.pi * 2) - (math.pi / 2); pickerDot.Position = dim2(0.5 + math.cos(angle) * 0.5 * s, 0, 0.5 + math.sin(angle) * 0.5 * s, 0)
local draggingWheel, draggingVal = false, false; local inset = gui_service:GetGuiInset()
wheel.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then draggingWheel = true end end)
valSlider.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then draggingVal = true end end)
track_connection(uis.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then draggingWheel = false; draggingVal = false end end))
track_connection(uis.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
local mLoc = uis:GetMouseLocation(); local correctedMouse = Vector2.new(mLoc.X, mLoc.Y - inset.Y)
if draggingWheel then
local offset = correctedMouse - (wheel.AbsolutePosition + (wheel.AbsoluteSize / 2)); local rad = wheel.AbsoluteSize.X / 2
if offset.Magnitude > rad then offset = offset.Unit * rad end
pickerDot.Position = dim2(0.5 + (offset.X / wheel.AbsoluteSize.X), 0, 0.5 + (offset.Y / wheel.AbsoluteSize.Y), 0)
local angle = math.atan2(-offset.Y, offset.X); h = (angle / (math.pi * 2)) + 0.5; h = h % 1; s = offset.Magnitude / rad; update_color()
elseif draggingVal then
local clampedY = math.clamp(correctedMouse.Y - valSlider.AbsolutePosition.Y, 0, valSlider.AbsoluteSize.Y)
valIndicator.Position = dim2(0.5, 0, 0, clampedY); v = 1 - (clampedY / valSlider.AbsoluteSize.Y); update_color()
end
end
end))
local api = {
_isColor = true, NoSave = p.NoSave or p.nosave,
get_value = function(self) return {R = color.R, G = color.G, B = color.B} end,
set = function(self, new_color)
if type(new_color) == "table" then new_color = Color3.new(new_color.R, new_color.G, new_color.B) end
h, s, v = new_color:ToHSV(); update_color()
local angle = (h * math.pi * 2) - (math.pi / 2); pickerDot.Position = dim2(0.5 + math.cos(angle) * 0.5 * s, 0, 0.5 + math.sin(angle) * 0.5 * s, 0)
valIndicator.Position = dim2(0.5, 0, 0, (1-v) * (valSlider.AbsoluteSize.Y > 0 and valSlider.AbsoluteSize.Y or 100))
end
}
register_element(self, p.Name or p.name or "Colorpicker", api)
return api
end
function section_api:Keybind(p)
local key = p.default or Enum.KeyCode.Unknown
local btn = library:create("TextButton", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 32), BackgroundColor3 = Theme.ElementBG, Text = "  " .. (p.Name or p.name or "Keybind") .. " : [" .. key.Name .. "]", TextColor3 = Theme.Text, TextXAlignment = Enum.TextXAlignment.Left, FontFace = library.font, TextSize = 13, AutoButtonColor=false })
library:create("UICorner", {Parent = btn, CornerRadius = dim(0, 6)}); library:create("UIStroke", {Parent = btn, Color = Theme.Outline, Thickness = 1})
if p.Premium or p.premium then PremiumOverlay(btn) end
local picking = false
btn.MouseButton1Click:Connect(function() picking = true; btn.Text = "  " .. (p.Name or p.name or "Keybind") .. " : [...]" end)
track_connection(uis.InputBegan:Connect(function(input, gpe)
if picking and input.UserInputType == Enum.UserInputType.Keyboard then
picking = false; key = input.KeyCode; btn.Text = "  " .. (p.Name or p.name or "Keybind") .. " : [" .. key.Name .. "]"
if p.Callback then p.Callback(key) end
end
end))
local api = {
NoSave = p.NoSave or p.nosave,
get_value = function(self) return key.Name end,
set = function(self, new_key)
if type(new_key) == "string" then local s, k = pcall(function() return Enum.KeyCode[new_key] end); if s and k then key = k end
elseif typeof(new_key) == "EnumItem" then key = new_key end
btn.Text = "  " .. (p.Name or p.name or "Keybind") .. " : [" .. key.Name .. "]"
if p.Callback then task.spawn(function() p.Callback(key) end) end
end
}
register_element(self, p.Name or p.name or "Keybind", api)
return api
end
function section_api:Status(p)
local holder = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = holder, Padding = dim(0, 4)})
library:create("TextLabel", { Parent = holder, Text = "  " .. (p.Name or p.name or "Status"), Size = dim2(1, 0, 0, 20), BackgroundTransparency = 1, TextColor3 = Theme.Accent, FontFace = library.font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
local stat_api = {}
function stat_api:AddStatus(txt)
local lbl = library:create("TextLabel", { Parent = holder, Text = "  " .. txt, Size = dim2(1, 0, 0, 16), BackgroundTransparency = 1, TextColor3 = Theme.MutedText, FontFace = library.font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left })
return { set = function(self, newTxt) lbl.Text = "  " .. newTxt end }
end
return stat_api
end
function section_api:List(p)
local list_api = { items = {} }
local holder = library:create("Frame", { Parent = p.Parent or self.elements, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = holder, Padding = dim(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})
library:create("TextLabel", { Parent = holder, Text = "  " .. (p.Name or p.name or "List"), Size = dim2(1, 0, 0, 20), BackgroundTransparency = 1, TextColor3 = Theme.Accent, FontFace = library.font, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left })
function list_api:Add(name)
local itemBtn = library:create("Frame", { Parent = holder, Size = dim2(1, 0, 0, 28), BackgroundColor3 = Theme.ElementBG, LayoutOrder = #list_api.items })
library:create("UICorner", {Parent = itemBtn, CornerRadius = dim(0, 4)})
library:create("TextLabel", { Parent = itemBtn, Text = "  " .. name, Size = dim2(1, -40, 1, 0), BackgroundTransparency = 1, TextColor3 = Theme.Text, FontFace = library.font, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left })
table.insert(list_api.items, itemBtn)
local up = library:create("TextButton", {Parent = itemBtn, Size = dim2(0, 20, 1, 0), Position = dim2(1, -40, 0, 0), BackgroundTransparency = 1, Text = "▲", TextColor3 = Theme.MutedText})
local dn = library:create("TextButton", {Parent = itemBtn, Size = dim2(0, 20, 1, 0), Position = dim2(1, -20, 0, 0), BackgroundTransparency = 1, Text = "▼", TextColor3 = Theme.MutedText})
local function swap(dir)
local idx = table.find(list_api.items, itemBtn)
if idx and list_api.items[idx + dir] then
local other = list_api.items[idx + dir]; list_api.items[idx] = other; list_api.items[idx + dir] = itemBtn; itemBtn.LayoutOrder = idx + dir; other.LayoutOrder = idx
if p.Callback then local res = {}; for _, v in ipairs(list_api.items) do table.insert(res, v:FindFirstChildOfClass("TextLabel").Text:gsub("^%s+", "")) end; p.Callback(res) end
end
end
up.MouseButton1Click:Connect(function() swap(-1) end); dn.MouseButton1Click:Connect(function() swap(1) end)
return itemBtn
end
if p.items then for _, v in ipairs(p.items) do list_api:Add(v) end end
return list_api
end
function tab:Section(props)
local s = {}
s._name = props.name or props.Name or "Section" 
local parent_col = (string.lower(props.side or "left") == "right") and right_col or left_col
local wrapper = library:create("Frame", { Parent = parent_col, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", {Parent = wrapper, Padding = dim(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})
local header_frame = library:create("Frame", { Parent = wrapper, Size = dim2(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1 })
library:create("UIListLayout", { Parent = header_frame, FillDirection = Enum.FillDirection.Horizontal, Padding = dim(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, HorizontalAlignment = Enum.HorizontalAlignment.Center })
local s_icon = props.icon or props.Icon
if s_icon then
local icon_obj = get_icon(s_icon, Theme.Accent)
if icon_obj then icon_obj.Parent = header_frame; icon_obj.Size = dim2(0, 18, 0, 18) end
end
library:create("TextLabel", { Parent = header_frame, Text = props.name or props.Name or "Section", Size = dim2(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, TextColor3 = Theme.Accent, FontFace = library.font, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center })
s.elements = library:create("Frame", { Parent = wrapper, Size = dim2(1, 0, 0, 0), BackgroundColor3 = Theme.SectionBG, AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 2 })
library:create("UICorner", {Parent = s.elements, CornerRadius = dim(0, 8)})
library:create("UIStroke", {Parent = s.elements, Color = Theme.Outline, Thickness = 1})
library:create("UIListLayout", {Parent = s.elements, Padding = dim(0, 8)})
library:create("UIPadding", { Parent = s.elements, PaddingTop = dim(0, 10), PaddingBottom = dim(0, 10), PaddingLeft = dim(0, 10), PaddingRight = dim(0, 10) })
setmetatable(s, { __index = section_api })
return s
end
function tab:ViewportSection(props)
props = props or {}
local v = {}
v._name = props.name or props.Name or "Viewport"
local run_service = game:GetService("RunService")
local parent_col = (string.lower(props.side or "left") == "right") and right_col or left_col
local height = tonumber(props.height or props.Height or props.size or props.Size) or 160
if height < 40 then height = 40 end
local wrapper = library:create("Frame", { Parent = parent_col, Size = dim2(1, 0, 0, 0), BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y })
library:create("UIListLayout", { Parent = wrapper, Padding = dim(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
local show_header = (props.hide_title ~= true and props.HideTitle ~= true)
if show_header then
local header_frame = library:create("Frame", { Parent = wrapper, Size = dim2(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = 1 })
library:create("UIListLayout", { Parent = header_frame, FillDirection = Enum.FillDirection.Horizontal, Padding = dim(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center, HorizontalAlignment = Enum.HorizontalAlignment.Center })
local v_icon = props.icon or props.Icon
if v_icon then
local icon_obj = get_icon(v_icon, Theme.Accent)
if icon_obj then icon_obj.Parent = header_frame; icon_obj.Size = dim2(0, 18, 0, 18) end
end
library:create("TextLabel", { Parent = header_frame, Text = v._name, Size = dim2(0, 0, 1, 0), AutomaticSize = Enum.AutomaticSize.X, BackgroundTransparency = 1, TextColor3 = Theme.Accent, FontFace = library.font, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Center })
end
local holder = library:create("Frame", {
Parent = wrapper, Size = dim2(1, 0, 0, height), BackgroundColor3 = props.background or Theme.SectionBG,
LayoutOrder = 2, ClipsDescendants = true, BorderSizePixel = 0
})
library:create("UICorner", { Parent = holder, CornerRadius = dim(0, 8) })
library:create("UIStroke", { Parent = holder, Color = Theme.Outline, Thickness = 1 })
local vpf = library:create("ViewportFrame", {
Parent = holder,
Size = dim2(1, 0, 1, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
Ambient = props.ambient or props.Ambient or rgb(190, 190, 190),
LightColor = props.light_color or props.LightColor or rgb(255, 255, 255),
LightDirection = props.light_direction or props.LightDirection or Vector3.new(-1, -1, -1),
ZIndex = 2
})
local world = Instance.new("WorldModel")
world.Parent = vpf
local cam = Instance.new("Camera")
cam.FieldOfView = tonumber(props.fov or props.FOV or props.FieldOfView) or 70
cam.Parent = vpf
vpf.CurrentCamera = cam
local placeholder = library:create("TextLabel", {
Parent = holder, Size = dim2(1, -20, 1, 0), Position = dim2(0, 10, 0, 0), BackgroundTransparency = 1,
Text = props.placeholder or "No objects", TextColor3 = Theme.MutedText, FontFace = library.font,
TextSize = 12, TextWrapped = true, ZIndex = 3
})
local objects = {}
local orbit = {
yaw = math.rad(tonumber(props.yaw) or 35),
pitch = math.rad(tonumber(props.pitch) or 20),
dist = tonumber(props.distance or props.Distance) or 12,
center = props.center or Vector3.new(0, 0, 0)
}
local function apply_orbit()
local cp = math.cos(orbit.pitch)
local dir = Vector3.new(cp * math.sin(orbit.yaw), math.sin(orbit.pitch), cp * math.cos(orbit.yaw))
cam.CFrame = CFrame.new(orbit.center + dir * orbit.dist, orbit.center)
end
apply_orbit()
local function collect_parts(inst, out)
if inst:IsA("BasePart") then table.insert(out, inst) end
for _, d in ipairs(inst:GetDescendants()) do
if d:IsA("BasePart") then table.insert(out, d) end
end
end
local function compute_bounds()
local min_v, max_v
for _, obj in ipairs(objects) do
if typeof(obj) == "Instance" and obj.Parent then
local parts = {}
collect_parts(obj, parts)
for _, part in ipairs(parts) do
local pos, sz = part.Position, part.Size
local lo = pos - sz / 2
local hi = pos + sz / 2
if not min_v then
min_v, max_v = lo, hi
else
min_v = Vector3.new(math.min(min_v.X, lo.X), math.min(min_v.Y, lo.Y), math.min(min_v.Z, lo.Z))
max_v = Vector3.new(math.max(max_v.X, hi.X), math.max(max_v.Y, hi.Y), math.max(max_v.Z, hi.Z))
end
end
end
end
if not min_v then return nil end
return (min_v + max_v) / 2, (max_v - min_v)
end
local function refresh_placeholder()
placeholder.Visible = (#objects == 0)
end
function v:Focus(padding)
local center, size = compute_bounds()
if not center then return self end
local radius = math.max(size.Magnitude / 2, 0.5)
local half_fov = math.rad(cam.FieldOfView / 2)
orbit.center = center
orbit.dist = (radius / math.max(math.tan(half_fov), 0.01)) * (tonumber(padding) or 1.25)
apply_orbit()
return self
end
v.Fit = v.Focus
function v:Add(obj, opts)
opts = opts or {}
if typeof(obj) == "table" then
local added = {}
for _, o in ipairs(obj) do table.insert(added, self:Add(o, opts)) end
return added
end
if typeof(obj) ~= "Instance" then return nil end
local target = obj
local should_clone = opts.clone
if should_clone == nil then should_clone = (obj.Parent ~= nil) end
if should_clone then
local ok, copy = pcall(function()
obj.Archivable = true
return obj:Clone()
end)
if ok and copy then target = copy end
end
if opts.cframe and (target:IsA("BasePart") or target:IsA("Model")) then
pcall(function()
if target:IsA("Model") then target:PivotTo(opts.cframe) else target.CFrame = opts.cframe end
end)
end
target.Parent = world
table.insert(objects, target)
refresh_placeholder()
if props.auto_focus ~= false and opts.focus ~= false then self:Focus() end
return target
end
v.Insert = v.Add
v.AddObject = v.Add
function v:AddMany(list, opts)
return self:Add(list, opts)
end
function v:Remove(obj)
for i = #objects, 1, -1 do
if objects[i] == obj then
table.remove(objects, i)
pcall(function() obj:Destroy() end)
end
end
refresh_placeholder()
return self
end
function v:Clear()
for i = #objects, 1, -1 do
local o = objects[i]
objects[i] = nil
pcall(function() o:Destroy() end)
end
refresh_placeholder()
return self
end
function v:GetObjects() return objects end
function v:Count() return #objects end
function v:SetHeight(new_height, animate)
new_height = math.max(tonumber(new_height) or height, 40)
height = new_height
if animate then
library:tween(holder, { Size = dim2(1, 0, 0, new_height) }, 0.2)
else
holder.Size = dim2(1, 0, 0, new_height)
end
return self
end
v.set_height = v.SetHeight
function v:GetHeight() return height end
function v:SetCamera(cframe, fov)
if typeof(cframe) == "CFrame" then cam.CFrame = cframe end
if tonumber(fov) then cam.FieldOfView = tonumber(fov) end
return self
end
function v:GetCamera() return cam end
function v:SetDistance(d)
orbit.dist = math.max(tonumber(d) or orbit.dist, 0.1)
apply_orbit()
return self
end
function v:SetAngles(yaw_deg, pitch_deg)
if tonumber(yaw_deg) then orbit.yaw = math.rad(yaw_deg) end
if tonumber(pitch_deg) then orbit.pitch = math.clamp(math.rad(pitch_deg), -1.5, 1.5) end
apply_orbit()
return self
end
function v:SetVisible(state)
wrapper.Visible = state and true or false
return self
end
local spin_conn
function v:SetAutoRotate(enabled, speed)
speed = tonumber(speed) or 0.6
if spin_conn then spin_conn:Disconnect(); spin_conn = nil end
if enabled then
spin_conn = run_service.RenderStepped:Connect(function(dt)
orbit.yaw = orbit.yaw + speed * dt
apply_orbit()
end)
track_connection(spin_conn)
end
return self
end
if props.rotatable ~= false then
local dragging, last_pos = false, nil
vpf.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true; last_pos = input.Position
end
end)
track_connection(uis.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end))
track_connection(uis.InputChanged:Connect(function(input)
if dragging and last_pos and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - last_pos
last_pos = input.Position
orbit.yaw = orbit.yaw - delta.X * 0.01
orbit.pitch = math.clamp(orbit.pitch + delta.Y * 0.01, -1.4, 1.4)
apply_orbit()
end
end))
local hovering = false
vpf.MouseEnter:Connect(function() hovering = true end)
vpf.MouseLeave:Connect(function() hovering = false end)
track_connection(uis.InputChanged:Connect(function(input)
if hovering and input.UserInputType == Enum.UserInputType.MouseWheel then
orbit.dist = math.clamp(orbit.dist - input.Position.Z * (orbit.dist * 0.12), 0.5, 5000)
apply_orbit()
end
end))
end
function v:Destroy()
if spin_conn then pcall(function() spin_conn:Disconnect() end) end
self:Clear()
wrapper:Destroy()
end
v.instance = vpf
v.viewport = vpf
v.holder = holder
v.world = world
v.camera = cam
v.wrapper = wrapper
refresh_placeholder()
if props.auto_rotate or props.AutoRotate then v:SetAutoRotate(true, props.rotate_speed) end
if props.objects then v:Add(props.objects) end
return v
end
tab.Viewport = tab.ViewportSection
return tab
end
do
local function retint(old_color, new_color)
local epsilon = 0.008
local function matches(c)
return math.abs(c.R - old_color.R) < epsilon
and math.abs(c.G - old_color.G) < epsilon
and math.abs(c.B - old_color.B) < epsilon
end
for _, v in ipairs(screen:GetDescendants()) do
if v:IsA("GuiObject") and matches(v.BackgroundColor3) then
library:tween(v, { BackgroundColor3 = new_color }, 0.3)
end
if (v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox")) and matches(v.TextColor3) then
library:tween(v, { TextColor3 = new_color }, 0.3)
end
if v:IsA("UIStroke") and matches(v.Color) then
library:tween(v, { Color = new_color }, 0.3)
end
if (v:IsA("ImageLabel") or v:IsA("ImageButton")) and matches(v.ImageColor3) then
library:tween(v, { ImageColor3 = new_color }, 0.3)
end
end
end
local defaultTheme = {}
for k, v in pairs(Theme) do defaultTheme[k] = v end
local st = win:Tab({ name = "UI Settings", icon = "lucide:settings-2", _layoutOrder = 999999, _noAutoSelect = true })
local colorSection = st:Section({ name = "Colors", side = "left" })
colorSection:Colorpicker({
name = "Accent Color",
default = Theme.Accent,
Callback = function(color)
local old = Theme.Accent
Theme.Accent = color
retint(old, color)
end
})
colorSection:Colorpicker({
name = "Main Background",
default = Theme.MainBG,
Callback = function(color)
local old = Theme.MainBG
Theme.MainBG = color
retint(old, color)
end
})
colorSection:Colorpicker({
name = "Sidebar Color",
default = Theme.SidebarBG,
Callback = function(color)
local old = Theme.SidebarBG
Theme.SidebarBG = color
retint(old, color)
end
})
colorSection:Colorpicker({
name = "Element Color",
default = Theme.ElementBG,
Callback = function(color)
local old = Theme.ElementBG
Theme.ElementBG = color
retint(old, color)
end
})
colorSection:Colorpicker({
name = "Text Color",
default = Theme.Text,
Callback = function(color)
local old = Theme.Text
Theme.Text = color
retint(old, color)
end
})
local controlSection = st:Section({ name = "Controls", side = "right" })
controlSection:Keybind({
name = "Toggle Menu",
default = Enum.KeyCode.RightControl,
Callback = function(key)
toggleKey = key  
end
})
controlSection:Slider({
name = "UI Opacity",
min = 0,
max = 100,
default = 100,
decimals = 0,
Callback = function(val)
local t = 1 - (val / 100)
library:tween(main, { BackgroundTransparency = t }, 0.2)
end
})
local miscSection = st:Section({ name = "Miscellaneous", side = "right" })
miscSection:Button({
name = "Reset Colors to Default",
Callback = function()
for k, v in pairs(defaultTheme) do
local old = Theme[k]
if typeof(old) == "Color3" then
Theme[k] = v
retint(old, v)
end
end
library:create_notification({ name = "Theme reset to defaults.", duration = 3 })
end
})
miscSection:Button({
name = "Close Menu",
Callback = function()
win.toggle_menu(false)
end
})
local mobileSection = st:Section({ name = "Mobile", side = "left" })
local activeFloatingBtns = {}
local function createFloatingButton(toggleName, toggleApi)
local floatGui = library:create("ScreenGui", { Parent = ui_parent, Name = "MobileBtn_" .. toggleName, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
local floatBtn = library:create("TextButton", {
Parent = floatGui, Size = dim2(0, 52, 0, 52),
Position = dim2(0, 20, 0.5, -26 + (#activeFloatingBtns * 60)),
BackgroundColor3 = toggleApi.enabled and Theme.Accent or Theme.ElementBG,
Text = "", AutoButtonColor = false
})
library:create("UICorner", { Parent = floatBtn, CornerRadius = dim(1, 0) })
library:create("UIStroke", { Parent = floatBtn, Color = Theme.Outline, Thickness = 1.5 })
local abbrev = string.sub(toggleName, 1, 3):upper()
local floatLabel = library:create("TextLabel", {
Parent = floatBtn, Size = dim2(1, 0, 1, 0), BackgroundTransparency = 1,
Text = abbrev, TextColor3 = toggleApi.enabled and Theme.MainBG or Theme.Text,
FontFace = library.font, TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd
})
local dragging, dragStart, startPos = false, nil, nil
local hasMoved = false
floatBtn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true; hasMoved = false
dragStart = input.Position; startPos = floatBtn.Position
end
end)
track_connection(uis.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - dragStart
if delta.Magnitude > 4 then hasMoved = true end
floatBtn.Position = dim2(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end))
track_connection(uis.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
if dragging and not hasMoved then
toggleApi:set(not toggleApi.enabled)
library:tween(floatBtn, { BackgroundColor3 = toggleApi.enabled and Theme.Accent or Theme.ElementBG }, 0.15)
floatLabel.TextColor3 = toggleApi.enabled and Theme.MainBG or Theme.Text
end
dragging = false
end
end))
return {
gui = floatGui,
destroy = function() floatGui:Destroy() end,
sync = function()
floatBtn.BackgroundColor3 = toggleApi.enabled and Theme.Accent or Theme.ElementBG
floatLabel.TextColor3 = toggleApi.enabled and Theme.MainBG or Theme.Text
end
}
end
function win:RefreshMobileButtonStates()
for name, entry in pairs(activeFloatingBtns) do
if entry.sync then entry.sync() end
end
end
local function refreshMobileButtons(selectedNames)
for name, entry in pairs(activeFloatingBtns) do
if not table.find(selectedNames, name) then
entry.destroy()
activeFloatingBtns[name] = nil
end
end
for _, name in ipairs(selectedNames) do
if not activeFloatingBtns[name] then
for _, reg in ipairs(win._toggleRegistry) do
if reg.name == name then
activeFloatingBtns[name] = createFloatingButton(name, reg.api)
break
end
end
end
end
end
local mobileDropdown = mobileSection:Dropdown({
name = "Mobile Buttons",
multi = true,
items = {},
default = {},
Callback = function(selected) refreshMobileButtons(selected) end
})
function win:RefreshMobileList()
local names, seen = {}, {}
for _, reg in ipairs(win._toggleRegistry) do
local label = reg.name
if seen[label] then label = reg.key end 
seen[reg.name] = true
table.insert(names, label)
end
mobileDropdown:set_items(names)
end
end
return win
end
function library:create_notification(props)
local name = props.name or props.Name or "Notification"
local duration = props.duration or 4
local notif = library:create("Frame", {
Parent = notif_container,
Size = dim2(1, 0, 0, 40),
BackgroundColor3 = Theme.ElementBG,
BackgroundTransparency = 1
})
library:create("UICorner", {Parent = notif, CornerRadius = dim(0, 6)})
local stroke = library:create("UIStroke", {Parent = notif, Color = Theme.Outline, Thickness = 1, Transparency = 1})
local title = library:create("TextLabel", {
Parent = notif,
Size = dim2(1, -20, 1, 0),
Position = dim2(0, 10, 0, 0),
BackgroundTransparency = 1,
Text = name,
TextColor3 = Theme.Text,
FontFace = library.font,
TextSize = 13,
TextXAlignment = Enum.TextXAlignment.Left,
TextTransparency = 1
})
library:tween(notif, {BackgroundTransparency = 0}, 0.3)
library:tween(stroke, {Transparency = 0}, 0.3)
library:tween(title, {TextTransparency = 0}, 0.3)
task.delay(duration, function()
local fade = library:tween(notif, {BackgroundTransparency = 1}, 0.5)
library:tween(stroke, {Transparency = 1}, 0.5)
library:tween(title, {TextTransparency = 1}, 0.5)
fade.Completed:Connect(function()
notif:Destroy()
end)
end)
end
return library, library
end)()
local _c18 = nil
task.spawn(function()
pcall(function()
local i = loadstring
local e = game
i = (i(e:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua")))()
_c18 = i
if _c18 then
_c18.SetIconsType("lucide")
end
end)
end)
p = game
local _c20 = (p:GetService("UserInputService"))
f = game
local _c21 = (f:GetService("Players"))
M = game
local _c22 = (M:GetService("RunService"))
B = game
local _c23 = (B:GetService("ReplicatedStorage"))
u = game
local _c24 = (u:GetService("Workspace"))
A = game
local _c25 = (A:GetService("VirtualInputManager"))
h = game
local _c26 = (h:GetService("TweenService"))
local _c27 = _c21.LocalPlayer
local _c28 = _c24.CurrentCamera
O = _c27
local _c29 = (O:GetMouse())
y = _G
local o = "BlackFlashState"
local x = i
local l = BlackFlashState
local t = l
if not l then
t = {}
end
y[o] = t
BlackFlashState.Hooked = BlackFlashState.Hooked or false
BlackFlashState.Enabled = BlackFlashState.Enabled or false
BlackFlashState.IsSelfFiring = BlackFlashState.IsSelfFiring or false
y = BlackFlashState
x = x
o = "InputMode"
l = BlackFlashState.InputMode
t = l
if not l then
t = "Both"
end
y[o] = t
i = x
if BlackFlashState.AutoBFConn then
y = BlackFlashState.AutoBFConn
y:Disconnect()
BlackFlashState.AutoBFConn = nil
end
y = _G
o = "DashAssistState"
x = i
l = DashAssistState
t = l
if not l then
t = {}
end
y[o] = t
DashAssistState.Enabled = DashAssistState.Enabled or false
DashAssistState.BehindDistance = DashAssistState.BehindDistance or 5
DashAssistState.FlightDuration = DashAssistState.FlightDuration or 0.42
y = DashAssistState
x = x
o = "Keybind"
l = DashAssistState.Keybind
t = l
if not l then
t = Enum.KeyCode.J
end
y[o] = t
i = x
DashAssistState.CurveStrength = DashAssistState.CurveStrength or 10
DashAssistState.ArchHeight = DashAssistState.ArchHeight or 3
DashAssistState.LockDuration = DashAssistState.LockDuration or 0.35
DashAssistState.CameraLock = DashAssistState.CameraLock or false
DashAssistState.OnlyIfFacing = DashAssistState.OnlyIfFacing or false
DashAssistState.DetectionRange = DashAssistState.DetectionRange or 60
if DashAssistState.KeybindConn then
y = DashAssistState.KeybindConn
y:Disconnect()
DashAssistState.KeybindConn = nil
end
y = _G
o = "BlockBreakState"
x = i
l = BlockBreakState
t = l
if not l then
t = {}
end
y[o] = t
BlockBreakState.Enabled = BlockBreakState.Enabled or false
BlockBreakState.LockBehind = BlockBreakState.LockBehind or false
BlockBreakState.Distance = BlockBreakState.Distance or 15
BlockBreakState.CurveStrength = BlockBreakState.CurveStrength or 8
BlockBreakState.Duration = BlockBreakState.Duration or 0.35
BlockBreakState.Radius = BlockBreakState.Radius or 4.5
BlockBreakState.IsDashing = false
y = BlockBreakState
o = "Connections"
x = x
l = BlockBreakState.Connections
t = l
if not l then
t = {}
end
y[o] = t
i = x
P = {ipairs(BlockBreakState.Connections)}
x = P[3]
t = P[2]
o = P[1]
while true do
x, l = o(t, x)
if not x then
break
end
if l then
l:Disconnect()
end
end
BlockBreakState.Connections = {}
if BlockBreakState.DashConn then
y = BlockBreakState.DashConn
y:Disconnect()
BlockBreakState.DashConn = nil
end
y = _G
x = i
o = "AutoBlockState"
l = AutoBlockState
t = l
if not l then
t = {}
end
y[o] = t
AutoBlockState.Enabled = AutoBlockState.Enabled or false
AutoBlockState.IsOnCooldown = AutoBlockState.IsOnCooldown or false
y = AutoBlockState
x = x
o = "Connections"
l = AutoBlockState.Connections
t = l
if not l then
t = {}
end
y[o] = t
i = x
AutoBlockState.GlobalBlockCount = 0
AutoBlockState.ActiveBlockingTracks = {}
P = {ipairs(AutoBlockState.Connections)}
t = P[2]
o = P[1]
x = P[3]
while true do
x, l = o(t, x)
if not x then
break
end
if l then
l:Disconnect()
end
end
AutoBlockState.Connections = {}
y = _G
o = "LockState"
x = i
l = LockState
t = l
if not l then
t = {}
end
y[o] = t
LockState.Enabled = LockState.Enabled or false
LockState.LastTargetSearch = LockState.LastTargetSearch or 0
LockState.WasLockedBody = LockState.WasLockedBody or false
y = _G
o = "TeleportState"
x = x
l = TeleportState
t = l
if not l then
t = {}
end
y[o] = t
TeleportState.IsTeleporting = false
y = TeleportState
x = x
o = "UserSavedLocations"
l = TeleportState.UserSavedLocations
t = l
if not l then
t = {}
end
y[o] = t
y = TeleportState
o = "SelectedUserLocation"
x = x
l = TeleportState.SelectedUserLocation
t = l
if not l then
t = ""
end
y[o] = t
y = _G
x = x
o = "GrabberState"
l = GrabberState
t = l
if not l then
t = {}
end
y[o] = t
y = GrabberState
x = x
o = "SelectedGrabItem"
l = GrabberState.SelectedGrabItem
t = l
if not l then
t = ""
end
y[o] = t
y = _G
o = "ESPState"
x = x
l = ESPState
t = l
if not l then
t = {}
end
y[o] = t
ESPState.ChamsEnabled = ESPState.ChamsEnabled or false
ESPState.NameEnabled = ESPState.NameEnabled or false
ESPState.CharacterEnabled = ESPState.CharacterEnabled or false
y = ESPState
x = x
o = "Objects"
l = ESPState.Objects
t = l
if not l then
t = {}
end
y[o] = t
i = x
P = {pairs(ESPState.Objects)}
t = P[2]
x = P[3]
o = P[1]
while true do
x, l = o(t, x)
if not x then
break
end
local _c171 = l
if _c171.Highlight then
pcall(function()
local i = _c171.Highlight
i:Destroy()
end)
end
if _c171.Billboard then
pcall(function()
local i = _c171.Billboard
i:Destroy()
end)
end
end
ESPState.Objects = {}
if ESPState.UpdateLoop then
y = ESPState.UpdateLoop
y:Disconnect()
ESPState.UpdateLoop = nil
end
y = _G
x = i
o = "SpecialsState"
l = SpecialsState
t = l
if not l then
t = {}
end
i = x
y[o] = t
SpecialsState.NanamiRatio = SpecialsState.NanamiRatio or false
SpecialsState.NaoyaDashActive = SpecialsState.NaoyaDashActive or false
SpecialsState.HiguQTE = SpecialsState.HiguQTE or false
if SpecialsState.AutoRatioConn then
y = SpecialsState.AutoRatioConn
y:Disconnect()
SpecialsState.AutoRatioConn = nil
end
if SpecialsState.AutoQTEConn then
y = SpecialsState.AutoQTEConn
y:Disconnect()
SpecialsState.AutoQTEConn = nil
end
SpecialsState.NaoyaDashActive = false
if BlackFlashState.InputConn then
y = BlackFlashState.InputConn
y:Disconnect()
BlackFlashState.InputConn = nil
end
if BlackFlashState.DashConn then
y = BlackFlashState.DashConn
y:Disconnect()
BlackFlashState.DashConn = nil
end
if LockState.RenderConn then
y = LockState.RenderConn
y:Disconnect()
LockState.RenderConn = nil
end
SpecialsState.GarudaRebound = SpecialsState.GarudaRebound or false
SpecialsState.GarudaDelay = SpecialsState.GarudaDelay or 1
SpecialsState.AutoDoorHakari = SpecialsState.AutoDoorHakari or false
SpecialsState.FeverCrusher = SpecialsState.FeverCrusher or false
SpecialsState.AutoBodyRepel = SpecialsState.AutoBodyRepel or false
SpecialsState.AutoWCS = SpecialsState.AutoWCS or false
SpecialsState.AutoReversalRedTP = SpecialsState.AutoReversalRedTP or false
SpecialsState.NueFly = SpecialsState.NueFly or false
SpecialsState.AutoRedMax = SpecialsState.AutoRedMax or false
y = SpecialsState
o = "ActiveAnimConnections"
x = i
l = SpecialsState.ActiveAnimConnections
t = l
if not l then
t = {}
end
i = x
y[o] = t
SpecialsState.AutoDomain = SpecialsState.AutoDomain or false
if SpecialsState.AutoDomainConn then
y = SpecialsState.AutoDomainConn
y:Disconnect()
SpecialsState.AutoDomainConn = nil
end
y = _G
x = i
o = "MiscState"
l = MiscState
t = l
if not l then
t = {}
end
y[o] = t
y = MiscState
x = x
o = "OriginalTick"
l = MiscState.OriginalTick
t = l
if not l then
t = tick
end
y[o] = t
MiscState.InfiniteDashActive = false
MiscState.ExtraEmotesActive = false
MiscState.MobileButtonsLocked = MiscState.MobileButtonsLocked or false
MiscState.IsInvisible = false
MiscState.InvisibleFakeTorso = nil
MiscState.InvisibleTrack = nil
MiscState.IsFlying = false
MiscState.FlightSpeed = 50
MiscState.NoclipDomain = false
MiscState.InfiniteParkour = false
y = MiscState
o = "Connections"
x = x
l = MiscState.Connections
t = l
if not l then
t = {}
end
y[o] = t
i = x
P = {ipairs(MiscState.Connections)}
t = P[2]
x = P[3]
o = P[1]
while true do
x, l = o(t, x)
if not x then
break
end
if l then
l:Disconnect()
end
end
MiscState.Connections = {}
y = MiscState
o = "Flight"
x = i
l = MiscState.Flight
t = l
if not l then
t = {}
end
i = x
y[o] = t
MiscState.Flight.IsFlying = false
MiscState.Flight.BaseSpeed = 150
MiscState.Flight.SprintSpeed = 300
MiscState.Flight.Keybind = Enum.KeyCode.X
MiscState.Flight.BaseFOV = 70
MiscState.Flight.MaxFOV = 120
if MiscState.Flight.CFLoop then
y = MiscState.Flight.CFLoop
y:Disconnect()
MiscState.Flight.CFLoop = nil
end
if MiscState.Flight.InputConn then
y = MiscState.Flight.InputConn
y:Disconnect()
MiscState.Flight.InputConn = nil
end
if MiscState.Flight.WindSound then
pcall(function()
local i = MiscState.Flight.WindSound
i:Destroy()
end)
MiscState.Flight.WindSound = nil
end
pcall(function()
_c24.CurrentCamera.FieldOfView = MiscState.Flight.BaseFOV
end)
ESPState.ItemsEnabled = ESPState.ItemsEnabled or false
y = ESPState
x = i
o = "ItemObjects"
l = ESPState.ItemObjects
t = l
if not l then
t = {}
end
y[o] = t
y = _G
x = x
o = "AltFarmState"
l = AltFarmState
t = l
if not l then
t = {}
end
y[o] = t
y = AltFarmState
x = x
o = "farmtargetname"
l = AltFarmState.farmtargetname
t = l
if not l then
t = ""
end
y[o] = t
AltFarmState.farmalive = true
AltFarmState.ismainfarming = AltFarmState.ismainfarming or false
AltFarmState.isaltfarming = AltFarmState.isaltfarming or false
AltFarmState.hitboxoriginal = nil
y = AltFarmState
x = x
o = "Connections"
l = AltFarmState.Connections
t = l
if not l then
t = {}
end
y[o] = t
y = AltFarmState
o = "Threads"
x = x
l = AltFarmState.Threads
t = l
if not l then
t = {}
end
y[o] = t
i = x
P = {pairs(AltFarmState.Connections)}
t = P[2]
o = P[1]
x = P[3]
while true do
x, l = o(t, x)
if not x then
break
end
local _c170 = l
if _c170 then
pcall(function()
_c170:Disconnect()
end)
end
end
AltFarmState.Connections = {}
P = {pairs(AltFarmState.Threads)}
x = P[3]
o = P[1]
t = P[2]
while true do
x, l = o(t, x)
if not x then
break
end
local _c169 = l
if _c169 then
pcall(function()
task.cancel(_c169)
end)
end
end
AltFarmState.Threads = {}
;(function()
local w = {ipairs(SpecialsState.ActiveAnimConnections)}
local L = w[1]
local D = w[3]
local e = w[2]
local p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
local _c184 = J
local f = _c184
local C = f
if f then
C = typeof(_c184) == "RBXScriptConnection"
end
if C then
pcall(function()
_c184:Disconnect()
end)
end
end
SpecialsState.ActiveAnimConnections = {}
end)()
SpecialsState.HeianSukunaBF = SpecialsState.HeianSukunaBF or false
SpecialsState.CleaveDelay = SpecialsState.CleaveDelay or 0.2
SpecialsState.MahitoBF = SpecialsState.MahitoBF or false
SpecialsState.TodoBF = SpecialsState.TodoBF or false
SpecialsState.YutaBF = SpecialsState.YutaBF or false
o = _G
l = i
t = "CharState"
P = CharState
x = P
if not P then
x = {}
end
o[t] = x
CharState.SilentAnim = CharState.SilentAnim or false
CharState.AntiRagdoll = CharState.AntiRagdoll or false
CharState.HitboxExpander = CharState.HitboxExpander or false
CharState.HitboxSize = CharState.HitboxSize or 15
CharState.KnockbackMulti = CharState.KnockbackMulti or false
CharState.KnockbackForce = CharState.KnockbackForce or 40
CharState.AntiStun = CharState.AntiStun or false
o = CharState
l = l
t = "AntiStunTarget"
P = CharState.AntiStunTarget
x = P
if not P then
x = "All"
end
o[t] = x
CharState.HitboxHooked = CharState.HitboxHooked or false
o = CharState
l = l
t = "Connections"
P = CharState.Connections
x = P
if not P then
x = {}
end
i = l
o[t] = x
d = {ipairs(CharState.Connections)}
x = d[2]
l = d[3]
t = d[1]
while true do
l, P = t(x, l)
if not l then
break
end
if P then
P:Disconnect()
end
end
CharState.Connections = {}
o = _G
t = "OPKillsState"
l = i
P = OPKillsState
x = P
if not P then
x = {}
end
i = l
o[t] = x
OPKillsState.IsGojoLooping = false
OPKillsState.IsBypassRunning = false
t = "run"
x = "chase"
l = "down"
P = "fall"
d = "ragdoll"
local v = "idle"
local qn = "walk"
local sn = "jump"
local Zn = "dash"
local Gn = "climb"
local Xn = "getup"
local cn = "land"
_c30 = {t, x, l, P, d, v, qn, sn, Zn, Gn, Xn, cn, "sprint", "movement", "turn", "halt", "hover", "sleep", "emote", "spawn", "dance", "wave", "sit", "block"}
x = "116432619539029"
P = "17324258817"
v = "127851700400958"
sn = "16705392699"
Gn = "137654778575373"
cn = "137865634124104"
local an = "72548435296350"
local Nn = "725484352963"
local pn = "84547415708554"
local bn = "110978068388232"
local Yn = "104749346956269"
local zn = "124901309160375"
local mn = "89092734635186"
local gn = "110146909061402"
local kn = "105376952884290"
local Jn = "123414935051274"
local Cn = "108636011034323"
local un = "132653290201368"
local An = "121984128639453"
local On = "101617544363219"
local rn = "75736902190737"
local Un = "118861398234801"
local Rn = "132725601768618"
local Sn = "77200218033775"
local tn = "82541714192027"
local ln = "72063002791216"
local dn = "79619765411660"
local vn = "81112033595734"
local Z0 = "81630213087988"
local q0 = "105077924973072"
local G0 = "95295463826732"
local c0 = "124862357369335"
local a0 = "115234621584704"
local N0 = "84039122607068"
local p0 = "127171275866632"
local b0 = "100446064103831"
local Y0 = "94720627091769"
_sp_1 = "111720035828971"
_sp_3 = "89652378115594"
_sp_5 = "124340599144108"
_sp_7 = "71186534081075"
_sp_9 = "129132347098646"
_sp_11 = "129678103897608"
_sp_13 = "134777193523837"
_sp_15 = "79538775132859"
_sp_17 = "85783365130041"
_sp_19 = "84827960380871"
_sp_21 = "72933571933445"
_sp_23 = "103013818601982"
_sp_25 = "97868312130612"
_sp_27 = "94588892125071"
_sp_29 = "140588454098230"
_sp_31 = "138826758216894"
_sp_33 = "105287938257399"
_sp_35 = "96185406489877"
_sp_37 = "75337033003776"
_sp_39 = "138489871864252"
_sp_41 = "119042572747325"
_sp_43 = "71784337627181"
_sp_45 = "125120382787311"
_sp_47 = "96327114254575"
_sp_49 = "107029561762376"
_sp_51 = "117831239064143"
_sp_53 = "133936641185614"
_sp_55 = "122573730331631"
_sp_57 = "82400997593751"
_sp_59 = "118634493886688"
_sp_61 = "132855702748568"
_sp_63 = "99205259396653"
_sp_65 = "108027796023968"
_sp_67 = "85068785050521"
_sp_69 = "79086910454958"
IsLoadingConfig = false
SpoofedUserId = SpoofedUserId or nil
SpoofedState = SpoofedState or { SelectedSaved = nil }
LifeConns = LifeConns or {}
BackgroundGCLoop = BackgroundGCLoop or nil
CharAddedHooked = CharAddedHooked or false
CharAddedMaster = CharAddedMaster or { Connected = true, Disconnect = function() end }
AutoCounterState = AutoCounterState or {}
AutoCounterState.Enabled = AutoCounterState.Enabled or false
AutoCounterState.OnlyLocked = AutoCounterState.OnlyLocked or false
AutoCounterState.OnlySelected = AutoCounterState.OnlySelected or false
AutoCounterState.SelectedPlayer = AutoCounterState.SelectedPlayer or ""
AutoCounterState.OnlyAhead = AutoCounterState.OnlyAhead or false
AutoCounterState.AheadAngle = AutoCounterState.AheadAngle or 75
AutoCounterState.Distance = AutoCounterState.Distance or 20
AutoCounterState.IsBlocking = false
AutoCounterState.LastCounter = 0
AutoLoadState = AutoLoadState or {}
AutoLoadState.ConfigName = AutoLoadState.ConfigName or ""
AutoLoadState.Enabled = AutoLoadState.Enabled or false
StandToggles = StandToggles or {}
StandToggles.Attach = StandToggles.Attach or false
StandToggles.Abuse = StandToggles.Abuse or false
StandToggles.Aura = StandToggles.Aura or false
StandToggles.AutoSoda = StandToggles.AutoSoda or false
SedseHub = SedseHub or {}
SedseHub.Binds = SedseHub.Binds or {}
SedseHub.Conns = SedseHub.Conns or {}
SedseHub.Threads = SedseHub.Threads or {}
if not SedseHub.bind then
function SedseHub.bind(conn)
table.insert(SedseHub.Conns, conn)
return conn
end
function SedseHub.unbind(conn)
if not conn then return end
pcall(function() conn:Disconnect() end)
for i = #SedseHub.Conns, 1, -1 do
if SedseHub.Conns[i] == conn then table.remove(SedseHub.Conns, i) end
end
end
function SedseHub.track(fn)
local t = task.spawn(fn)
table.insert(SedseHub.Threads, t)
return t
end
function SedseHub.trackThread(t)
table.insert(SedseHub.Threads, t)
return t
end
function SedseHub.Teardown()
for _, c in ipairs(SedseHub.Conns) do pcall(function() c:Disconnect() end) end
for _, t in ipairs(SedseHub.Threads) do pcall(function() task.cancel(t) end) end
SedseHub.Conns = {}
SedseHub.Threads = {}
SedseHub.Binds = {}
end
end
TargetState = TargetState or {}
TargetState.SelectedPlayer = TargetState.SelectedPlayer or ""
TargetState.OffsetX = TargetState.OffsetX or 0
TargetState.OffsetY = TargetState.OffsetY or 0
TargetState.OffsetZ = TargetState.OffsetZ or 5
TargetState.OrbitRadius = TargetState.OrbitRadius or 6
TargetState.OrbitHeight = TargetState.OrbitHeight or 0
TargetState.OrbitSpeed = TargetState.OrbitSpeed or 2
TargetState.AvoidBehind = TargetState.AvoidBehind or 5.5
TargetState.Smoothing = TargetState.Smoothing or 0
TargetState.AutoAttachRange = TargetState.AutoAttachRange or 30
TargetState.PredictStrength = TargetState.PredictStrength or 0.12
TargetState.AutoAttach = TargetState.AutoAttach or false
TargetState.Attached = TargetState.Attached or false
TargetState.Orbit = TargetState.Orbit or false
TargetState.AvoidAttacks = TargetState.AvoidAttacks or false
TargetState.ESP = TargetState.ESP or false
TargetState.Spectate = TargetState.Spectate or false
TargetState.Predict = TargetState.Predict or false
TargetState.IncludeNPCs = TargetState.IncludeNPCs or false
TargetState.Keybind = TargetState.Keybind or Enum.KeyCode.Unknown
TargetState.CurrentAngle = TargetState.CurrentAngle or 0
TargetState.CachedTarget = nil
TargetState.CachedTargetRoot = nil
TargetState.CachedParts = nil
TargetState.CachedPartsChar = nil
TargetState.CollisionsOff = false
TargetState.SavedCollisions = TargetState.SavedCollisions or {}
TargetState.PreviewTarget = nil
TargetState.PreviewOwner = nil
TargetState.PreviewTargetDummy = nil
TargetState.PreviewUserDummy = nil
TargetState.PreviewQueued = true
TargetState.PreviewRebuild = true
TargetState.AttachPending = false
TargetState.ACChecking = false
TargetState.AvoidUntil = 0
TargetState.AvoidTrackConn = nil
TargetState.AvoidAnimName = nil
TargetState.NextAutoAttach = 0
TargetState.LastTargetLookup = 0
TargetState.LastSeen = 0
TargetState.TargetESP = nil
TargetState.AnimConn = nil
TargetState.StatusConn = nil
TargetState.CharConn = nil
TargetState.PlayerListConns = TargetState.PlayerListConns or {}
TargetState.InputConn = TargetState.InputConn or nil
TargetState.OriginalCFrame = nil
AutoBlockState = AutoBlockState or {}
AutoBlockState.EnemyAnimConnections = AutoBlockState.EnemyAnimConnections or {}
AutoBlockState.BlockOnlyLocked = AutoBlockState.BlockOnlyLocked or false
AutoBlockState.BlockOnlyAhead = AutoBlockState.BlockOnlyAhead or false
AutoBlockState.AheadAngle = AutoBlockState.AheadAngle or 75
AutoBlockState.BlockSelected = AutoBlockState.BlockSelected or false
AutoBlockState.SelectedPlayer = AutoBlockState.SelectedPlayer or ""
AutoBlockState.DetectionDistance = AutoBlockState.DetectionDistance or 50
BlackFlashState = BlackFlashState or {}
BlackFlashState.LastFiredTick = BlackFlashState.LastFiredTick or 0
BlackFlashState.TIME_WINDOW = BlackFlashState.TIME_WINDOW or 2
BlockBreakState = BlockBreakState or {}
BlockBreakState.AutoM1 = BlockBreakState.AutoM1 or false
BlockBreakState.AutoPunishAngle = BlockBreakState.AutoPunishAngle or 45
BlockBreakState.AutoPunishDistance = BlockBreakState.AutoPunishDistance or 15
BlockBreakState.AutoPunishEnabled = BlockBreakState.AutoPunishEnabled or false
BlockBreakState.BlockOnlyLocked = BlockBreakState.BlockOnlyLocked or false
BlockBreakState.CooldownEnabled = BlockBreakState.CooldownEnabled or false
BlockBreakState.CooldownTime = BlockBreakState.CooldownTime or 3
BlockBreakState.Duration = BlockBreakState.Duration or 0.35
BlockBreakState.IsSelfFiring = false
BlockBreakState.LastDashTick = BlockBreakState.LastDashTick or 0
CharState = CharState or {}
CharState.AntiStunMode = CharState.AntiStunMode or "Legit"
CharState.DashMultiplierEnabled = CharState.DashMultiplierEnabled or false
CharState.DashMultiplierValue = CharState.DashMultiplierValue or 5
CharState._LastDashAttr = nil
CharState._LastKbAttr = nil
DashAssistState = DashAssistState or {}
DashAssistState.PunishDelay = DashAssistState.PunishDelay or 0.15
DashAssistState.PunishEnabled = DashAssistState.PunishEnabled or false
LockState = LockState or {}
LockState.ESPGui = LockState.ESPGui or nil
LockState.MobileButtonEnabled = LockState.MobileButtonEnabled or false
LockState.ZoomConn = LockState.ZoomConn or nil
LockState.ZoomDistance = LockState.ZoomDistance or 10
LockState._BaseFov = LockState._BaseFov or nil
SpecialsState = SpecialsState or {}
SpecialsState.TodoAutoPerfectClap = SpecialsState.TodoAutoPerfectClap or false
SpecialsState.TodoBringTarget = SpecialsState.TodoBringTarget or ""
SpecialsState.TodoIsRunning = SpecialsState.TodoIsRunning or false
SpecialsState.TodoLastAnimTime = SpecialsState.TodoLastAnimTime or 0
SpecialsState.AutoRedMax = SpecialsState.AutoRedMax or false
SpecialsState.AutoReversalRedTP = SpecialsState.AutoReversalRedTP or false
SpecialsState.NueFly = SpecialsState.NueFly or false
MiscState = MiscState or {}
MiscState.MobileButtonsLocked = MiscState.MobileButtonsLocked or false
MiscState.OriginalTick = MiscState.OriginalTick or tick()
MiscState.IsFlying = MiscState.IsFlying or false
MiscState.FlightSpeed = MiscState.FlightSpeed or 50
MiscStateFlight = MiscStateFlight or {}
MiscStateFlight.IsFlying = MiscStateFlight.IsFlying or false
MiscStateFlight.BaseSpeed = tonumber(MiscStateFlight.BaseSpeed) or 150
MiscStateFlight.SprintSpeed = tonumber(MiscStateFlight.SprintSpeed) or 300
MiscStateFlight.MaxFOV = tonumber(MiscStateFlight.MaxFOV) or 120
MiscStateFlight.BaseFOV = tonumber(MiscStateFlight.BaseFOV) or 70
MiscStateFlight.Keybind = MiscStateFlight.Keybind or Enum.KeyCode.X
if type(MiscStateFlight.Keybind) == "string" then
MiscStateFlight.Keybind = Enum.KeyCode[MiscStateFlight.Keybind] or Enum.KeyCode.X
end
MiscStateFlight.Trails = MiscStateFlight.Trails or {}
MiscStateFlight.Particles = MiscStateFlight.Particles or {}
MiscState.Flight = MiscStateFlight
GrabberState = GrabberState or {}
GrabberState.SelectedGrabItem = GrabberState.SelectedGrabItem or ""
TeleportState = TeleportState or {}
TeleportState.IsTeleporting = false
BFSettings = BFSettings or {}
BFSettings.DashEasingStyle = BFSettings.DashEasingStyle or "Cubic"
if BFSettings.CameraLockEnabled == nil then BFSettings.CameraLockEnabled = true end
BFSettings.DashEasingDirection = BFSettings.DashEasingDirection or "Out"
BFSettings.Keybind = BFSettings.Keybind or Enum.KeyCode.E
if type(BFSettings.Keybind) == "string" then
BFSettings.Keybind = Enum.KeyCode[BFSettings.Keybind] or Enum.KeyCode.E
end
BFSettings.FireDelay = tonumber(BFSettings.FireDelay) or 0.2
BFSettings.DashDuration = tonumber(BFSettings.DashDuration or BFSettings.Duration) or 0.35
BFSettings.LockTime = tonumber(BFSettings.LockTime) or 0.1
BFSettings.DashDistance = tonumber(BFSettings.DashDistance or BFSettings.Range) or 15
BFSettings.Range = BFSettings.DashDistance
BFSettings.Radius = tonumber(BFSettings.Radius) or 5
BFSettings.CurveStrength = tonumber(BFSettings.CurveStrength) or 12
BFSettings.Duration = BFSettings.DashDuration
BFSettings._PrevCamType = nil
ABSettings = ABSettings or {}
if ABSettings.MaxDistance == nil then ABSettings.MaxDistance = 50 end
if ABSettings.MinDistance == nil then ABSettings.MinDistance = 3.65 end
if ABSettings.AheadThreshold == nil then ABSettings.AheadThreshold = 0.25 end
if ABSettings.BlockDuration == nil then ABSettings.BlockDuration = 0.5 end
if ABSettings.CooldownTime == nil then ABSettings.CooldownTime = 0.001 end
if ABSettings.MoveBlockEnabled == nil then ABSettings.MoveBlockEnabled = false end
if ABSettings.MoveDetectionRange == nil then ABSettings.MoveDetectionRange = 12 end
if ABSettings.FacingAngleThreshold == nil then ABSettings.FacingAngleThreshold = 0.7 end
if ABSettings.BlockWhileAttacking == nil then ABSettings.BlockWhileAttacking = false end
if ABSettings.ProjectileBlockEnabled == nil then ABSettings.ProjectileBlockEnabled = false end
if ABSettings.ProjectileRange == nil then ABSettings.ProjectileRange = 25 end
if ABSettings.ProjectileFacingCheck == nil then ABSettings.ProjectileFacingCheck = true end
if ABSettings.ProjectileFacingThreshold == nil then ABSettings.ProjectileFacingThreshold = 0.5 end
ABSettings.Enabled = ABSettings.Enabled or false
LockSettings = LockSettings or {}
if LockSettings.Method == nil then LockSettings.Method = "Camera" end
if LockSettings.TargetMode == nil then LockSettings.TargetMode = "Closest" end
if LockSettings.TargetPart == nil then LockSettings.TargetPart = "HumanoidRootPart" end
if LockSettings.SideOffset == nil then LockSettings.SideOffset = 1.75 end
if LockSettings.Smoothness == nil then LockSettings.Smoothness = 0 end
if LockSettings.Sticky == nil then LockSettings.Sticky = false end
if LockSettings.ESPEnabled == nil then LockSettings.ESPEnabled = false end
FPSSpoofState = FPSSpoofState or { Enabled = false, Min = 60, Max = 120 }
KillsSpoofState = KillsSpoofState or { Enabled = false, DesiredKills = 0 }
FFlagState = FFlagState or {}
FFlagState.Mode = FFlagState.Mode or "Json"
FFlagState.FlagName = FFlagState.FlagName or ""
FFlagState.FlagData = FFlagState.FlagData or ""
FFlagState.SavedFlags = FFlagState.SavedFlags or {}
FFlagState.SelectedSaved = FFlagState.SelectedSaved or "None"
FFlagState.GlobalFlags = FFlagState.GlobalFlags or { "None" }
FFlagState.GlobalFlagsData = FFlagState.GlobalFlagsData or {}
FFlagState.SelectedGlobal = FFlagState.SelectedGlobal or "None"
AutoKillState = AutoKillState or {}
AutoKillState.ExcludeDomains = AutoKillState.ExcludeDomains or false
AutoKillState.ExcludePlayersToggle = AutoKillState.ExcludePlayersToggle or false
AutoKillState.ExcludedPlayers = AutoKillState.ExcludedPlayers or {}
AutoKillState.GojoMode = AutoKillState.GojoMode or "Teleport to low hp player first"
AutoKillState.GojoStayTime = tonumber(AutoKillState.GojoStayTime) or 0.05
AutoKillState.IsGojo02Active = AutoKillState.IsGojo02Active or false
AutoKillState.acActive = AutoKillState.acActive or false
AutoKillState.tpActive = AutoKillState.tpActive or false
OPKillsState = OPKillsState or {}
OPKillsState.IsGojoLooping = OPKillsState.IsGojoLooping or false
OPKillsState.IsBypassRunning = OPKillsState.IsBypassRunning or false
_c31 = {[x] = true, [P] = true, [v] = true, [sn] = true, [Gn] = true, [cn] = true, [an] = true, [Nn] = true, [pn] = true, [bn] = true, [Yn] = true, [zn] = true, [mn] = true, [gn] = true, [kn] = true, [Jn] = true, [Cn] = true, [un] = true, [An] = true, [On] = true, [rn] = true, [Un] = true, [Rn] = true, [Sn] = true, [tn] = true, [ln] = true, [dn] = true, [vn] = true, [Z0] = true, [q0] = true, [G0] = true, [c0] = true, [a0] = true, [N0] = true, [p0] = true, [b0] = true, [Y0] = true, [_sp_1] = true, [_sp_3] = true, [_sp_5] = true, [_sp_7] = true, [_sp_9] = true, [_sp_11] = true, [_sp_13] = true, [_sp_15] = true, [_sp_17] = true, [_sp_19] = true, [_sp_21] = true, [_sp_23] = true, [_sp_25] = true, [_sp_27] = true, [_sp_29] = true, [_sp_31] = true, [_sp_33] = true, [_sp_35] = true, [_sp_37] = true, [_sp_39] = true, [_sp_41] = true, [_sp_43] = true, [_sp_45] = true, [_sp_47] = true, [_sp_49] = true, [_sp_51] = true, [_sp_53] = true, [_sp_55] = true, [_sp_57] = true, [_sp_59] = true, [_sp_61] = true, [_sp_63] = true, [_sp_65] = true, [_sp_67] = true, [_sp_69] = true, ["107825127494342"] = true, ["97504088532041"] = true, ["106474043944206"] = true, ["91990544700842"] = true, ["79271374075726"] = true, ["139833047658617"] = true, ["125689391910002"] = true, ["84080901810314"] = true, ["140597320237985"] = true, ["99451940496871"] = true, ["130284226842903"] = true}
_c32 = function()
local e = _c27.Character
local L = not e
if e then
L = not e.PrimaryPart
end
if L then
return nil
else
local J, M, f
local D = nil
local p = 50
local i = workspace
local w = (i:FindFirstChild("Characters"))
if w then
local h
i = ipairs
M = {i(w:GetChildren())}
L = M[1]
J = M[2]
local C = M[3]
f = L
while true do
local B
C, B = f(J, C)
if not C then
break
end
local A = B:IsA("Model")
local u = A
if A then
h = i
A = B ~= e
if B ~= e then
A = (B:FindFirstChild("HumanoidRootPart"))
end
u = A
i = h
end
if u then
u = (e.PrimaryPart.Position - B.HumanoidRootPart.Position)["Magnitude"]
i = u < p
if i then
i = u
D = B
p = u
end
end
end
end
J = D
if not D then
f = workspace
M = f:WaitForChild("Characters")
J = (M:WaitForChild("Dummy"))
end
return unpack({J}, 1, ({J})["n"])
end
end
_c33 = function(_pa1)
local _c185 = _pa1
local i = _c185
local L = i:WaitForChild("Humanoid", 10)
local D = L
if not L then
return
else
i = D:WaitForChild("Animator", 10)
local p = i
i = not i
if i then
return
else
i = p.AnimationPlayed
table.insert(SpecialsState.ActiveAnimConnections, (i:Connect(function(_pa1)
local e = _pa1
local w = _pa1.Animation
local D = w
if w then
D = e.Animation.AnimationId
end
local L = D
if not D then
L = ""
end
D = L
local p = SpecialsState.GarudaRebound
L = p
if p then
L = D == "rbxassetid://115097960689033"
end
if L then
task.spawn(function()
local _c186 = (_c32())
local L = _c185:WaitForChild("Moveset")
local _c187 = (L:WaitForChild("Garuda Rebound"))
if SpecialsState.GarudaDelay > 0 then
task.wait(SpecialsState.GarudaDelay)
end
pcall(function()
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
L = (e:FindFirstChild("GarudaReboundService"))
end
local D = L
if D then
i = D.RE.Activated
i:FireServer(_c187, _c186)
i = D.RE.Deactivated
i:FireServer(_c187, _c186)
end
end)
end)
end
p = SpecialsState.AutoDoorHakari
L = p
if p then
L = D == "rbxassetid://82541714192027"
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local D
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
local w = e:FindFirstChild("ShutterDoorService")
D = w
if w then
w = e.ShutterDoorService.RE
D = (w:FindFirstChild("Activated"))
end
L = D
end
D = L
if D then
local p = _c185:WaitForChild("Moveset")
p = {p:WaitForChild("Shutter Doors")}
D:FireServer(unpack(p))
D:FireServer(unpack(p))
end
end)
end)
end
p = SpecialsState.FeverCrusher
L = p
if p then
L = D == "rbxassetid://108123475959041"
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local D
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
local w = e:FindFirstChild("ShutterDoorService")
D = w
if w then
w = e.ShutterDoorService.RE
D = (w:FindFirstChild("Activated"))
end
L = D
end
D = L
if D then
local p = _c185:WaitForChild("Moveset")
p = {p:WaitForChild("Shutter Doors")}
D:FireServer(unpack(p))
D:FireServer(unpack(p))
end
end)
end)
end
p = SpecialsState.AutoBodyRepel
L = p
if p then
local J = D == "rbxassetid://108319980293313"
p = J
if not J then
p = D == "rbxassetid://72475960800126"
end
L = p
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local D
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
local w = e:FindFirstChild("FocusStrikeService")
D = w
if w then
w = e.FocusStrikeService.RE
D = (w:FindFirstChild("Activated"))
end
L = D
end
D = L
if D then
local p = _c185:WaitForChild("Moveset")
p = {p:WaitForChild("Focus Strike")}
D:FireServer(unpack(p))
end
end)
end)
end
p = SpecialsState.AutoWCS
L = p
if p then
L = D == "rbxassetid://131506102901134"
end
if L then
task.spawn(function()
pcall(function()
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
if e then
local D = e:FindFirstChild("RushService")
L = D
if D then
D = e.RushService.RE
L = (D:FindFirstChild("Activated"))
end
D = L
local p = e:FindFirstChild("FlameArrowService")
L = p
if p then
p = e.FlameArrowService.RE
L = (p:FindFirstChild("Activated"))
end
p = L
local w = e:FindFirstChild("ItadoriService")
L = w
if w then
w = e.ItadoriService.RE
L = (w:FindFirstChild("RightActivated"))
end
w = L
local J = (_c185:WaitForChild("Moveset"))
if D then
D:FireServer(J:WaitForChild("Rush"))
end
task.wait(0.05)
if p then
p:FireServer(J:WaitForChild("Open"))
end
task.wait(1.1)
if w then
local f = 8
local M = 1
local B = false
local C = 0
while true do
C = C + M
if not (B and C >= f or not B and C <= f) then
break
end
w:FireServer()
task.wait(0.05)
end
end
end
end)
end)
end
p = SpecialsState.AutoReversalRedTP
L = p
if p then
L = D == "rbxassetid://100962226150441"
end
if L then
task.spawn(function()
task.wait(0.35)
pcall(function()
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
L = i:FindFirstChild("Services")
local e = L
L = L
if e then
L = (e:FindFirstChild("LimitlessService"))
end
local D = L
if D then
i = D.RE.RightActivated
i:FireServer()
end
end)
end)
end
p = SpecialsState.NueFly
L = p
if p then
L = D == "rbxassetid://125432109876543"
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
L = (e:FindFirstChild("MegumiService"))
end
local D = L
if D then
i = D.RE.Activated
local w = _c185:WaitForChild("Moveset")
i:FireServer(w:WaitForChild("Nue"))
end
end)
end)
end
p = SpecialsState.AutoRedMax
L = p
if p then
L = D == "rbxassetid://112345678901234"
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local L = _c23:FindFirstChild("Knit")
local i = L:FindFirstChild("Knit")
local e = (i:FindFirstChild("Services"))
L = e
if e then
L = (e:FindFirstChild("RedService"))
end
local D = L
if D then
i = D.RE.Activated
local w = _c185:WaitForChild("Moveset")
i:FireServer(w:WaitForChild("Reversal Red MAX"))
end
end)
end)
end
p = SpecialsState.HeianSukunaBF
L = p
if p then
L = (string.find(D, "110906451704074"))
end
if L then
task.spawn(function()
if SpecialsState.CleaveDelay > 0 then
task.wait(SpecialsState.CleaveDelay)
end
pcall(function()
local D, p
local L = _c23:WaitForChild("Knit", 3)
local i = L:WaitForChild("Knit", 3)
L = i:WaitForChild("Services", 3)
local e = L
L = L
if e then
D = e:WaitForChild("CleaveRushService", 3)
p = D:WaitForChild("RE", 3)
L = (p:WaitForChild("Activated", 3))
end
D = L
L = _c185:WaitForChild("Moveset", 3)
i = L:WaitForChild("Cleave Rush", 3)
L = D
p = i
if D then
L = p
end
if L then
D:FireServer(p)
end
end)
end)
end
p = SpecialsState.MahitoBF
L = p
if p then
L = (string.find(D, "72475960800126"))
end
if L then
task.spawn(function()
task.wait(0.2)
pcall(function()
local D, p
local L = _c23:WaitForChild("Knit", 3)
local i = L:WaitForChild("Knit", 3)
L = i:WaitForChild("Services", 3)
local e = L
local _bc1 = L
L = L
if _bc1 then
D = e:WaitForChild("FocusStrikeService", 3)
p = D:WaitForChild("RE", 3)
L = (p:WaitForChild("Activated", 3))
end
D = L
L = _c185:WaitForChild("Moveset", 3)
p = (L:WaitForChild("Focus Strike", 3))
L = D
if D then
L = p
end
if L then
D:FireServer(p)
end
end)
end)
end
p = SpecialsState.TodoBF
L = p
if p then
L = (string.find(D, "111720035828971"))
end
if L then
task.spawn(function()
pcall(function()
local L = _c23:WaitForChild("Knit", 3)
local i = L:WaitForChild("Knit", 3)
local e = (i:WaitForChild("Services", 3))
if not e then
return
else
task.wait(0.75)
i = e:WaitForChild("TodoService", 3)
local D = (i:WaitForChild("RE", 3))
if D then
i = D:WaitForChild("RightActivated", 3)
i:FireServer()
end
task.wait(0.3)
local p = (_c185:WaitForChild("Moveset", 3))
L = p
if p then
L = (p:WaitForChild("Brute Force", 3))
end
local w = L
i = e:WaitForChild("BruteForceService", 3)
local J = (i:WaitForChild("RE", 3))
L = L
if w then
L = J
end
if L then
i = J:WaitForChild("Activated", 3)
i:FireServer(w)
end
task.wait(0.75)
local C = _c21.LocalPlayer.Character
L = C
if C then
L = (C:FindFirstChild("Moveset"))
end
local f = L
L = L
if f then
L = (f:FindFirstChild("Brute Force"))
end
local M = L
L = L
if M then
L = J
end
if L then
i = J:WaitForChild("Activated", 3)
i:FireServer(M)
end
return
end
end)
end)
end
p = SpecialsState.YutaBF
L = p
if p then
L = (string.find(D, "89582140026963"))
end
if L then
task.spawn(function()
task.wait(0.3)
pcall(function()
local D, p
local L = _c23:WaitForChild("Knit", 3)
local i = L:WaitForChild("Knit", 3)
L = i:WaitForChild("Services", 3)
local e = L
L = L
if e then
D = e:WaitForChild("ResoluteSwingService", 3)
p = D:WaitForChild("RE", 3)
L = (p:WaitForChild("Activated", 3))
end
D = L
L = _c185:WaitForChild("Moveset", 3)
i = L:WaitForChild("Resolute Slash", 3)
L = D
p = i
if D then
L = p
end
if L then
local C = _c185.PrimaryPart
local w = C
if C then
w = _c185.PrimaryPart.Position
end
L = w
if not w then
L = Vector3.zero
end
D:FireServer(unpack({p, {false, _c32(), L, Vector3.zero}}))
end
end)
end)
end
end)))
return
end
end
end
_c34 = BFSettings
_c35 = ABSettings
_c36 = LockSettings
_c38 = nil
_c39 = nil
_c41 = nil
_c40 = nil
_c37 = nil
_c43 = nil
_c42 = nil
task.spawn(function()
pcall(function()
local L = _c23:WaitForChild("Knit")
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("DivergentFistService")
L = i:WaitForChild("RE")
_c38 = (L:WaitForChild("Activated"))
BlackFlashState.RemotePath = _c38
end)
pcall(function()
local L = _c23:WaitForChild("Knit")
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("BlockService")
L = i:WaitForChild("RE")
_c39 = (L:WaitForChild("Activated"))
_c41 = (L:WaitForChild("Deactivated"))
end)
pcall(function()
local L = _c23:WaitForChild("Knit")
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("MovementService")
L = i:WaitForChild("RE")
_c37 = (L:WaitForChild("Dash"))
end)
pcall(function()
local L = _c23:WaitForChild("Knit")
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("JoinService")
L = i:WaitForChild("RE")
_c43 = (L:WaitForChild("Change"))
end)
pcall(function()
local L = _c23:WaitForChild("Knit")
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("SecondWindService")
local e = (i:WaitForChild("RE"))
_c42 = (e:WaitForChild("Activated"))
end)
pcall(function()
_c40 = (_c24:WaitForChild("Effects"))
end)
end)
_c44 = function()
local e = {}
local D = (_c24:FindFirstChild("Characters"))
if D then
local A, O, Q, V, h, i, r
local C = {ipairs(D:GetChildren())}
local J = C[1]
local w = C[3]
local p = C[2]
while true do
local f
w, f = J(p, w)
if not w then
break
end
local B = f:IsA("Model")
local M = B
if B then
M = (f:FindFirstChildOfClass("Humanoid"))
end
if M then
M = _c21:GetPlayerFromCharacter(f)
i = table.insert
A = "Model"
h = "Player"
r = i
O = "Name"
Q = M
if M then
Q = M.DisplayName
end
V = Q
if not Q then
V = f.Name
end
r(e, {[A] = f, [h] = M, [O] = V})
end
end
end
return e
end
local en = ESPState
Nn = "UpdateLoop"
local Dn = _c22.Heartbeat
en[Nn] = (Dn:Connect(function()
local A, B, C, J, M, O, U, V, f, h, i, r, u
local w = {ipairs((_c44()))}
local L = w[1]
local D = w[2]
local p = w[3]
w = L
while true do
p, C = w(D, p)
if not p then
break
end
f = C.Model
M = C.Player
B = C.Name
A = f:FindFirstChild("HumanoidRootPart")
u = A
if not A then
O = f:FindFirstChild("Torso")
A = O
if not O then
A = (f:FindFirstChild("UpperTorso"))
end
u = A
end
if not ESPState.Objects[f] then
ESPState.Objects[f] = {}
end
h = f
A = ESPState.Objects[f]
if f then
h = u
end
if h then
if ESPState.ChamsEnabled then
O = not A.Highlight
h = O
if not O then
h = A.Highlight.Parent ~= f
end
if h then
if A.Highlight then
i = A.Highlight
i:Destroy()
end
h = Instance.new("Highlight")
h.FillColor = (Color3.fromRGB(255, 50, 50))
h.OutlineColor = (Color3.fromRGB(255, 255, 255))
h.FillTransparency = 0.5
h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
h.Parent = f
A.Highlight = h
end
A.Highlight.Enabled = true
elseif A.Highlight then
A.Highlight.Enabled = false
end
O = ESPState.NameEnabled
h = O
if not O then
h = ESPState.CharacterEnabled
end
if h then
O = not A.Billboard
h = O
if not O then
h = A.Billboard.Parent ~= u
end
if h then
if A.Billboard then
i = A.Billboard
i:Destroy()
end
h = Instance.new("BillboardGui")
h.Size = (UDim2.new(0, 200, 0, 50))
h.StudsOffset = (Vector3.new(0, 3.5, 0))
h.AlwaysOnTop = true
O = Instance.new("UIListLayout")
O.Parent = h
O.HorizontalAlignment = Enum.HorizontalAlignment.Center
O.VerticalAlignment = Enum.VerticalAlignment.Bottom
V = Instance.new("TextLabel")
V.Name = "NameLabel"
V.Size = (UDim2.new(1, 0, 0, 15))
V.BackgroundTransparency = 1
V.TextColor3 = (Color3.fromRGB(255, 255, 255))
V.TextStrokeTransparency = 0
V.TextSize = 14
V.Font = Enum.Font.GothamBold
V.Parent = h
r = Instance.new("TextLabel")
r.Name = "CharLabel"
r.Size = (UDim2.new(1, 0, 0, 15))
r.BackgroundTransparency = 1
r.TextColor3 = (Color3.fromRGB(180, 200, 255))
r.TextStrokeTransparency = 0
r.TextSize = 12
r.Font = Enum.Font.GothamMedium
r.Parent = h
h.Parent = u
A.Billboard = h
end
A.Billboard.Enabled = true
i = A.Billboard
h = i:FindFirstChild("NameLabel")
i = A.Billboard
O = i:FindFirstChild("CharLabel")
if h then
h.Visible = ESPState.NameEnabled
h.Text = B
end
if O then
O.Visible = ESPState.CharacterEnabled
r = f:GetAttribute("Moveset")
V = r
if not r then
U = M
if M then
U = (M:GetAttribute("Moveset"))
end
r = U
if not U then
r = "Unknown"
end
V = r
end
O.Text = "[" .. tostring(V) .. "]"
end
elseif A.Billboard then
A.Billboard.Enabled = false
end
end
end
D = _c24:FindFirstChild("Items")
if D then
if ESPState.ItemsEnabled then
f = {ipairs(D:GetChildren())}
w = f[2]
J = f[3]
p = f[1]
while true do
J, f = p(w, J)
if not J then
break
end
if not ESPState.ItemObjects[f] then
ESPState.ItemObjects[f] = {}
M = Instance.new("Highlight")
M.FillColor = (Color3.fromRGB(255, 255, 0))
M.OutlineColor = (Color3.fromRGB(255, 255, 255))
M.FillTransparency = 0.5
M.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
M.Parent = f
ESPState.ItemObjects[f].Highlight = M
h = f:IsA("BasePart")
u = h
if h then
u = f
end
B = u
if not u then
B = (f:FindFirstChildWhichIsA("BasePart", true))
end
if B then
u = Instance.new("BillboardGui")
u.Size = (UDim2.new(0, 200, 0, 50))
u.StudsOffset = (Vector3.new(0, 1.5, 0))
u.AlwaysOnTop = true
A = Instance.new("TextLabel")
A.Size = (UDim2.new(1, 0, 1, 0))
A.BackgroundTransparency = 1
A.TextColor3 = (Color3.fromRGB(255, 255, 0))
A.TextStrokeTransparency = 0
A.Font = Enum.Font.GothamBold
A.TextScaled = true
A.Text = f.Name
A.Parent = u
u.Parent = B
ESPState.ItemObjects[f].Billboard = u
end
end
end
else
f = {pairs(ESPState.ItemObjects)}
p = f[1]
w = f[2]
J = f[3]
while true do
J, f = p(w, J)
if not J then
break
end
C = J
if f.Highlight then
i = f.Highlight
i:Destroy()
end
if f.Billboard then
i = f.Billboard
i:Destroy()
end
ESPState.ItemObjects[C] = nil
end
end
end
f = {pairs(ESPState.ItemObjects)}
w = f[2]
p = f[1]
J = f[3]
while true do
J, f = p(w, J)
if not J then
break
end
C = J
M = not J
if J then
M = not C.Parent
end
if M then
if f.Highlight then
i = f.Highlight
i:Destroy()
end
if f.Billboard then
i = f.Billboard
i:Destroy()
end
ESPState.ItemObjects[C] = nil
end
end
f = {pairs(ESPState.Objects)}
J = f[3]
p = f[1]
w = f[2]
while true do
J, f = p(w, J)
if not J then
break
end
C = J
M = not J
if J then
M = not C.Parent
end
if M then
if f.Highlight then
i = f.Highlight
i:Destroy()
end
if f.Billboard then
i = f.Billboard
i:Destroy()
end
ESPState.Objects[C] = nil
end
end
end))
_c45 = function(_pa1)
local e = _pa1
if not _pa1 then
return nil
else
local D = e:FindFirstChild("HumanoidRootPart")
local L = D
if not D then
local w = e:FindFirstChild("Torso")
D = w
if not w then
D = (e:FindFirstChild("UpperTorso"))
end
L = D
end
return L
end
end
Nn = _c24
_c46 = (Nn:WaitForChild("Characters", 5))
Yn = function(_pa1, _pa2)
local p = _pa1.CFrame.LookVector
return p:Dot((_pa2.Position - _pa1.Position)["Unit"]) < -0.3
end
local Kn = function(_pa1, _pa2, X)
local e = _pa1
local D = _pa2
local L = X
if not X then
L = _c34.Radius or 5
end
return Vector3.new(e.Position.X, D, e.Position.Z) - (Vector3.new(e.CFrame.LookVector.X, 0, e.CFrame.LookVector.Z)).Unit * L
end
_c47 = function(_pa1)
local e = _pa1
local D = _c27.Character
local p = (_c45(D))
if not p then
return nil
else
local A, B, M, O, Q, r, u
local L = e
local w = nil
if not e then
L = _c34.DashDistance or _c34.Range or 15
end
local J = L
w = w
local C = p.Position
local f = _c46
if _c46 then
f = (_c46:GetChildren())
end
L = f
if not f then
L = {}
end
f = L
L = #L
if L == 0 then
M = (_c21:GetPlayers())
u = #M
A = 1
local h = false
B = 0
while true do
B = B + A
if not (h and B >= u or not h and B <= u) then
break
end
O = B
if M[B].Character then
table.insert(f, M[O].Character)
end
end
end
B = #f
u = 1
A = false
M = 0
while true do
M = M + u
if not (A and M >= B or not A and M <= B) then
break
end
local i = f[M]
O = i
local V = type(i) == "userdata"
L = V
if V then
Q = O:IsA("Model")
V = Q
if Q then
V = O ~= D
end
L = V
end
if L then
V = (_c45(O))
if V then
r = (C - V.Position)["Magnitude"]
if r < J then
i = O:FindFirstChildOfClass("Humanoid")
Q = i
L = i
if Q then
L = Q.Health > 0
end
if L then
J = r
w = O
end
end
end
end
end
return w
end
end
_c48 = function()
if not BlackFlashState.RemotePath then
return
else
local D
local i = _c27.Character
local e = i
local L = i
if i then
local w = e:FindFirstChild("Moveset")
D = w
if w then
w = e.Moveset
D = (w:FindFirstChild("Divergent Fist"))
end
L = D
end
D = L
if D then
BlackFlashState.IsSelfFiring = true
i = BlackFlashState.RemotePath
i:FireServer(D)
BlackFlashState.IsSelfFiring = false
end
return
end
end
;(function()
if BlackFlashState.AutoBFConn then
local i = BlackFlashState.AutoBFConn
i:Disconnect()
BlackFlashState.AutoBFConn = nil
end
task.spawn(function()
local L = _c23:WaitForChild("Knit", 5)
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
local e = L
if not L then
return
else
local _c188 = (e:WaitForChild("DivergentFistService", 5))
if not _c188 then
return
else
i = _c188
L = i:WaitForChild("RE")
local p = (L:WaitForChild("Effects"))
i = BlackFlashState
L = "AutoBFConn"
local w = p.OnClientEvent
i[L] = (w:Connect(function(...)
local T = {...}
local e = {select(1, (unpack or table.unpack)(T))}
if not BlackFlashState.Enabled then
return
else
local D = {(unpack or table.unpack)(e)}
local p = D[1] == "CurseBuild"
local L = p
if p then
L = D[2] == _c27.Character
end
if L then
task.spawn(function()
task.wait((OctBFCurseDelay and OctBFCurseDelay() or 0.035))
local e = _c27.Character
local L = e
if e then
L = (e:FindFirstChild("Moveset"))
end
local D = L
L = L
if D then
L = (D:FindFirstChild("Divergent Fist"))
end
local _c189 = L
if _c189 then
BlackFlashState.IsSelfFiring = true
local J = 4
local C = 1
local f = false
local w = 0
while true do
w = w + C
if not (f and w >= J or not f and w <= J) then
break
end
pcall(function()
local i = _c188.RE.Activated
i:FireServer(_c189)
end)
task.wait(0.015)
end
BlackFlashState.IsSelfFiring = false
end
end)
end
return
end
end))
return
end
end
end)
end)()
_c49 = function(_pa1)
local styleName = tostring(_c34.DashEasingStyle or "Cubic")
local dirName = tostring(_c34.DashEasingDirection or "Out")
local style = Enum.EasingStyle[styleName] or Enum.EasingStyle.Cubic
local dir = Enum.EasingDirection[dirName] or Enum.EasingDirection.Out
local ok, v = pcall(function()
return _c26:GetValue(_pa1, style, dir)
end)
if ok and type(v) == "number" then
return v
end
return 1 - (1 - _pa1) * (1 - _pa1) * (1 - _pa1)
end
_c50 = Yn
_c51 = Kn
local _BFUnlock = function(hum)
local function restoreCam()
if _c28 and (BFSettings._PrevCamType ~= nil or BFSettings._PrevCamCF ~= nil) then
local t = BFSettings._PrevCamType
local cf = BFSettings._PrevCamCF
local subj = BFSettings._PrevCamSubject
BFSettings._PrevCamType = nil
BFSettings._PrevCamCF = nil
BFSettings._PrevCamSubject = nil
pcall(function()
if subj and subj.Parent then _c28.CameraSubject = subj end
if t then _c28.CameraType = t end
if cf then _c28.CFrame = cf end
end)
end
end
local t = tonumber(_c34.LockTime) or 0
if t > 0 then
task.delay(t, function()
if hum and hum.Parent then hum.AutoRotate = true end
restoreCam()
end)
else
if hum and hum.Parent then hum.AutoRotate = true end
restoreCam()
end
end
_c52 = function(_pa1)
local e = _pa1
if not BlackFlashState.Enabled then
return
else
local M
local D = (_c47())
local p = _c27.Character
local _c190 = (_c45(p))
local L = p
if p then
L = (p:FindFirstChildOfClass("Humanoid"))
end
local _c191 = L
L = not D
if D then
M = not _c190
local C = M
if not M then
C = not _c191
end
L = C
end
if L then
return
else
local _c192 = (_c45(D))
if not _c192 then
return
else
local i
M = _c34
local f = (_c50(_c192, _c190))
local u = _c190
M = (M.Radius or 5) + 2.5
local B = (u.Position - _c192.Position)["Magnitude"]
if BlackFlashState.DashConn then
i = BlackFlashState.DashConn
i:Disconnect()
BlackFlashState.DashConn = nil
end
L = f
if f then
L = B <= M
end
if L then
if not e then
_c48()
end
return
else
local I
if not e then
_c48()
end
task.wait((tonumber(_c34.FireDelay) or 0.2) + (OctBFPingOffset and OctBFPingOffset() or 0))
local _c193 = (os.clock())
local _c194 = tonumber(_c34.DashDuration or _c34.Duration) or 0.35
local _c195 = _c190.Position
local _c196 = _c192.Position
local _c197 = _c192.Position.Y
local U = _c192
local R
local Q = function(_pa1)
local D = (Vector3.new(_c192.CFrame.RightVector.X, 0, _c192.CFrame.RightVector.Z)).Unit
local p = Vector3.new(_c195.X, 0, _c195.Z) - Vector3.new(_pa1.X, 0, _pa1.Z)
return Vector3.new(_pa1.X, (_c195.Y + _c197) / 2, _pa1.Z) + D * ((_c34.CurveStrength or 12) * (p:Dot(D) >= 0 and 1 or -1))
end
local r = (_c51(_c192, _c197, _c34.Radius or 5))
U = (Q(U.Position))
if _c34.CameraLockEnabled and _c28 and BFSettings._PrevCamType == nil then
BFSettings._PrevCamType = _c28.CameraType
BFSettings._PrevCamCF = _c28.CFrame
BFSettings._PrevCamSubject = _c28.CameraSubject
end
_c191.AutoRotate = false
R = _c195
local _c199 = _c195.X
local _c200 = _c195.Y
local _c198 = R.Z
local _c201 = U.X
local _c202 = U.Y
local _c203 = U.Z
local _c205 = r.X
local _c206 = r.Y
local _c204 = r.Z
if f then
i = BlackFlashState
L = "DashConn"
I = _c22.Heartbeat
i[L] = (I:Connect(function()
_c190.AssemblyLinearVelocity = Vector3.zero
_c190.AssemblyAngularVelocity = Vector3.zero
local e = (math.clamp((os.clock() - _c193) / _c194, 0, 1))
if _c34.CameraLockEnabled and _c28 then
pcall(function()
_c28.CameraType = Enum.CameraType.Scriptable
local _camPos = _c28.CFrame.Position
if _c192 and _c192.Parent then
_c28.CFrame = CFrame.new(_camPos, _c192.Position)
end
end)
end
local L = e >= 1
if e < 1 then
L = not _c192.Parent
end
if L then
local i = BlackFlashState.DashConn
i:Disconnect()
BlackFlashState.DashConn = nil
_BFUnlock(_c191)
return
else
local D = (_c49(e))
_c190.CFrame = (CFrame.new(Vector3.new(_c199 + (_c205 - _c199) * D, _c200 + (_c206 - _c200) * D, _c198 + (_c204 - _c198) * D), Vector3.new(_c192.Position.X, _c206, _c192.Position.Z)))
return
end
end))
else
i = BlackFlashState
L = "DashConn"
I = _c22.Heartbeat
i[L] = (I:Connect(function()
_c190.AssemblyLinearVelocity = Vector3.zero
_c190.AssemblyAngularVelocity = Vector3.zero
local e = (math.clamp((os.clock() - _c193) / _c194, 0, 1))
if _c34.CameraLockEnabled and _c28 then
pcall(function()
_c28.CameraType = Enum.CameraType.Scriptable
local _camPos = _c28.CFrame.Position
if _c192 and _c192.Parent then
_c28.CFrame = CFrame.new(_camPos, _c192.Position)
end
end)
end
_c196 = (_c196:Lerp(_c192.Position, 0.2))
local D = e >= 1
if e < 1 then
D = not _c192.Parent
end
if D then
local i = BlackFlashState.DashConn
i:Disconnect()
BlackFlashState.DashConn = nil
_BFUnlock(_c191)
_c190.CFrame = (CFrame.new(Vector3.new(_c205, _c206, _c204), Vector3.new(_c196.X, _c196.Y, _c196.Z)))
return
else
D = _c49(e)
_c190.CFrame = (CFrame.new(Vector3.new((1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - (1 - D) * (1 - D))) * _c199 + 2 * (1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - D) * (1 - D)) * (_c201 * (1 - D) + _c205 * D) + (1 - (1 - D) * (1 - D)) * (1 - (1 - D) * (1 - D)) * _c205, (1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - (1 - D) * (1 - D))) * _c200 + 2 * (1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - D) * (1 - D)) * (_c202 * (1 - D) + _c206 * D) + (1 - (1 - D) * (1 - D)) * (1 - (1 - D) * (1 - D)) * _c206, (1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - (1 - D) * (1 - D))) * _c198 + 2 * (1 - (1 - (1 - D) * (1 - D))) * (1 - (1 - D) * (1 - D)) * (_c203 * (1 - D) + _c204 * D) + (1 - (1 - D) * (1 - D)) * (1 - (1 - D) * (1 - D)) * _c204), Vector3.new(_c196.X, _c196.Y, _c196.Z)))
return
end
end))
end
return
end
end
end
end
end
BlackFlashState.StartDash = _c52
zn = BlackFlashState
local Wn = "InputConn"
mn = _c20.InputBegan
zn[Wn] = (mn:Connect(function(_pa1, _pa2)
local e = _pa1
local L = not _pa2
if not _pa2 then
L = e.UserInputType == Enum.UserInputType.Keyboard
end
if L then
local p = e.KeyCode == _c34.Keybind
L = p
if p then
L = BlackFlashState.Enabled
end
if L then
L = BlackFlashState.InputMode == "Both" or BlackFlashState.InputMode == "Keybind"
if L then
_c52(false)
end
end
end
end))
_c53 = function(_pa1)
local J
local e = _pa1
local D = "Sedse_BF_Mobile"
local C = pcall(function()
local L = game
return L:GetService("CoreGui").Name
end)
local p = C
if C then
J = game
p = (J:GetService("CoreGui"))
end
local L = p
if not p then
L = (_c27:WaitForChild("PlayerGui"))
end
p = L
local w = (L:FindFirstChild(D))
if w then
w:Destroy()
end
if e then
J = (Instance.new("ScreenGui"))
J.Name = D
J.ResetOnSpawn = false
J.Parent = p
local _c207 = (Instance.new("TextButton"))
_c207.Size = (UDim2.new(0, 55, 0, 55))
_c207.Position = (UDim2.new(0.85, 0, 0.4, 0))
_c207.BackgroundColor3 = (Color3.fromRGB(20, 20, 20))
_c207.BackgroundTransparency = 0.4
_c207.TextColor3 = (Color3.fromRGB(255, 255, 255))
_c207.Font = Enum.Font.GothamBold
_c207.TextSize = 12
_c207.Text = "BF\nDash"
_c207.Parent = J
local f = (Instance.new("UICorner"))
f.CornerRadius = (UDim.new(1, 0))
f.Parent = _c207
local M = (Instance.new("UIStroke"))
M.Color = (Color3.fromRGB(100, 100, 255))
M.Thickness = 2
M.Parent = _c207
local _c209 = nil
local _c208 = nil
local _c210 = nil
local i = _c207.InputBegan
i:Connect(function(_pa1)
local e = _pa1
local D = _pa1.UserInputType == Enum.UserInputType.MouseButton1
local L = D
if not D then
L = e.UserInputType == Enum.UserInputType.Touch
end
if L then
_c209 = true
_c208 = e.Position
_c210 = _c207.Position
end
end)
i = _c207.InputEnded
i:Connect(function(_pa1)
local e = _pa1
local D = _pa1.UserInputType == Enum.UserInputType.MouseButton1
local L = D
if not D then
L = e.UserInputType == Enum.UserInputType.Touch
end
if L then
_c209 = false
end
end)
i = _c20.InputChanged
i:Connect(function(_pa1)
local e = _pa1
local D = _pa1.UserInputType == Enum.UserInputType.MouseMovement
local L = D
if not D then
L = e.UserInputType == Enum.UserInputType.Touch
end
if L then
if _c209 then
D = e.Position - _c208
_c207.Position = (UDim2.new(_c210.X.Scale, _c210.X.Offset + D.X, _c210.Y.Scale, _c210.Y.Offset + D.Y))
end
end
end)
i = _c207.MouseButton1Click
i:Connect(function()
if BlackFlashState.Enabled then
local L = BlackFlashState.InputMode == "Both" or BlackFlashState.InputMode == "Keybind"
if L then
if BlackFlashState.StartDash then
BlackFlashState.StartDash(false)
end
end
end
end)
end
end
if not BlackFlashState.Hooked then
BlackFlashState.Hooked = true
En = type(getrawmetatable) == "function"
Wn = En
if En then
Fn = type(setreadonly) == "function"
En = Fn
if Fn then
En = type(getnamecallmethod) == "function"
end
Wn = En
end
if Wn then
mn = getrawmetatable(game)
gn = OriginalNamecall
Wn = gn
if not gn then
Wn = mn.__namecall
end
if not OriginalNamecall then
OriginalNamecall = Wn
end
Fn = OriginalNewindex
En = Fn
if not Fn then
En = mn.__newindex
end
if not OriginalNewindex then
OriginalNewindex = En
end
setreadonly(mn, false)
mn.__namecall = (newcclosure(function(...)
local T = {...}
local e = T[1]
local D = {select(2, (unpack or table.unpack)(T))}
if getnamecallmethod() == "FireServer" then
local w = e == BlackFlashState.RemotePath
local L = w
if not w then
local C = e.Name == "Activated"
w = C
if C then
local M = e.Parent
C = M
if M then
local u = e.Parent.Name == "RE"
M = u
if u then
local h = e.Parent.Parent
u = h
if h then
u = e.Parent.Parent.Name == "DivergentFistService"
end
M = u
end
C = M
end
w = C
end
L = w
end
if L then
local _c285 = BlackFlashState
local J = _c285.Enabled
L = J
if J then
L = not _c285.IsSelfFiring
end
if L then
L = _c285.InputMode == "Both" or _c285.InputMode == "Auto" or _c285.InputMode == "Divergent Fist"
if L then
task.spawn(function()
if _c285.StartDash then
_c285.StartDash(true)
end
end)
end
end
end
end
return OriginalNamecall(e, (unpack or table.unpack)(D))
end))
mn.__newindex = (newcclosure(function(_pa1, _pa2, X)
local p = X
local D = _pa2
local e = _pa1
local w = FPSSpoofState
local L = w
if w then
local C = FPSSpoofState.Enabled
w = C
if C then
w = D == "Text"
end
L = w
end
if L then
if e.Name == "FPS" then
w = e.Parent
L = w
if w then
L = w.Name == "Main"
end
if L then
p = tostring((math.random(math.min(FPSSpoofState.Min, FPSSpoofState.Max), (math.max(FPSSpoofState.Min, FPSSpoofState.Max))))) .. " FPS"
end
end
end
return OriginalNewindex(e, D, p)
end))
setreadonly(mn, true)
else
warn("Executor does not support metatable hooking.")
end
end
mn = "rbxassetid://84359513001979"
gn = "rbxassetid://79436586236026"
kn = "rbxassetid://102285403332509"
Jn = "rbxassetid://104137631480391"
Cn = "rbxassetid://114913455544468"
un = "rbxassetid://84602523265622"
An = "rbxassetid://102085681670810"
On = "rbxassetid://115446267797335"
rn = "rbxassetid://133447840605824"
Un = "rbxassetid://113963875117859"
Rn = "rbxassetid://106282708121342"
Sn = "rbxassetid://101681158700275"
tn = "rbxassetid://114985590391235"
ln = "rbxassetid://108449614447004"
dn = "rbxassetid://122170399962557"
vn = "rbxassetid://117638619792450"
Z0 = "rbxassetid://111083699259354"
q0 = "rbxassetid://88849926869776"
G0 = "rbxassetid://89537672683114"
c0 = "rbxassetid://109598602517674"
a0 = "rbxassetid://116910683335467"
N0 = "rbxassetid://105077924973072"
p0 = "rbxassetid://121322029260156"
b0 = "rbxassetid://105961366724096"
Y0 = "rbxassetid://86519781516542"
_sp_1 = "rbxassetid://123591522021548"
_sp_3 = "rbxassetid://124726819047447"
_sp_5 = "rbxassetid://92045676155777"
_sp_7 = "rbxassetid://75985296743258"
_sp_9 = "rbxassetid://128247404669136"
_sp_11 = "rbxassetid://93880529089759"
_sp_13 = "rbxassetid://131033861605339"
_sp_15 = "rbxassetid://118433412162663"
_sp_17 = "rbxassetid://110425977429691"
_sp_19 = "rbxassetid://135686778593679"
_sp_21 = "rbxassetid://92796867394473"
_sp_23 = "rbxassetid://81426568444338"
_sp_25 = "rbxassetid://97901397284754"
_sp_27 = "rbxassetid://131909724908049"
_sp_29 = "rbxassetid://72575786212990"
_sp_31 = "rbxassetid://119248903710146"
_sp_33 = "rbxassetid://123168328205349"
_sp_35 = "rbxassetid://97504088532041"
_sp_37 = "rbxassetid://107825127494342"
_sp_39 = "rbxassetid://91990544700842"
_sp_41 = "rbxassetid://106474043944206"
_sp_43 = "rbxassetid://90981055255583"
_sp_45 = "rbxassetid://95002584969527"
_sp_47 = "rbxassetid://114648729358082"
_sp_49 = "rbxassetid://115220151812065"
_sp_51 = "rbxassetid://72211631197834"
_sp_53 = "rbxassetid://140487289646129"
_sp_55 = "rbxassetid://75961842881209"
_sp_57 = "rbxassetid://75425383606016"
_sp_59 = "rbxassetid://133936641185614"
_sp_61 = "rbxassetid://122573730331631"
_sp_63 = "rbxassetid://82400997593751"
_sp_65 = "rbxassetid://118634493886688"
_sp_67 = "rbxassetid://139280948741186"
_sp_69 = "rbxassetid://109340494549365"
_sp_71 = "rbxassetid://98577624776161"
_sp_73 = "rbxassetid://117831239064143"
_sp_75 = "rbxassetid://96327114254575"
_sp_77 = "rbxassetid://107029561762376"
_sp_79 = "rbxassetid://127851700400958"
_sp_81 = "rbxassetid://99205259396653"
_sp_83 = "rbxassetid://108027796023968"
_sp_85 = "rbxassetid://79086910454958"
_sp_87 = "rbxassetid://85068785050521"
_sp_89 = "rbxassetid://81630213087988"
_sp_91 = "rbxassetid://124862357369335"
_sp_93 = "rbxassetid://95295463826732"
_sp_95 = "rbxassetid://105376952884290"
_sp_97 = "rbxassetid://108636011034323"
_sp_99 = "rbxassetid://123414935051274"
_sp_101 = "rbxassetid://110146909061402"
_sp_103 = "rbxassetid://72548435296350"
_sp_105 = "rbxassetid://84547415708554"
_sp_107 = "rbxassetid://139833047658617"
_sp_109 = "rbxassetid://79271374075726"
_sp_111 = "rbxassetid://84080901810314"
_sp_113 = "rbxassetid://125689391910002"
_sp_115 = "rbxassetid://108376755316792"
_sp_117 = "rbxassetid://77284264481284"
_sp_119 = "rbxassetid://74580112757879"
_sp_121 = "rbxassetid://101107501526373"
_sp_123 = "rbxassetid://77583711129628"
_sp_125 = "rbxassetid://108708446862011"
_sp_127 = "rbxassetid://101283990868172"
_sp_129 = "rbxassetid://94588892125071"
_sp_131 = "rbxassetid://97868312130612"
_sp_133 = "rbxassetid://140588454098230"
_sp_135 = "rbxassetid://138826758216894"
_sp_137 = "rbxassetid://75337033003776"
_sp_139 = "rbxassetid://138489871864252"
_sp_141 = "rbxassetid://96185406489877"
_sp_143 = "rbxassetid://105287938257399"
_sp_145 = "rbxassetid://109718372214725"
_sp_147 = "rbxassetid://121800365664070"
_sp_149 = "rbxassetid://96513213736303"
_sp_151 = "rbxassetid://79037514387169"
_sp_153 = "rbxassetid://109432265703187"
_sp_155 = "rbxassetid://137919635923292"
_sp_157 = "rbxassetid://135256592475167"
_sp_159 = "rbxassetid://121403322067812"
_sp_161 = "rbxassetid://133240987753043"
_sp_163 = "rbxassetid://130806585141471"
_sp_165 = "rbxassetid://131967150738931"
_sp_167 = "rbxassetid://84442064935420"
_sp_169 = "rbxassetid://131279921755936"
_sp_171 = "rbxassetid://100474683542881"
_sp_173 = "rbxassetid://97215638330770"
_sp_175 = "rbxassetid://104087365067491"
_sp_177 = "rbxassetid://123236749567737"
_sp_179 = "rbxassetid://74550814125588"
_sp_181 = "rbxassetid://114375152692460"
_sp_183 = "rbxassetid://105878146832347"
_sp_185 = "rbxassetid://80504019426174"
_sp_187 = "rbxassetid://100835844904897"
_sp_189 = "rbxassetid://101862938993177"
_sp_191 = "rbxassetid://100919783371339"
_sp_193 = "rbxassetid://98783064085844"
_sp_195 = "rbxassetid://85148168523745"
_sp_197 = "rbxassetid://108686045412945"
_sp_199 = "rbxassetid://79718433989469"
_sp_201 = "rbxassetid://126277739156443"
_sp_203 = "rbxassetid://99710481887795"
_sp_205 = "rbxassetid://122655618588472"
_c54 = {[mn] = true, [gn] = true, [kn] = true, [Jn] = true, [Cn] = true, [un] = true, [An] = true, [On] = true, [rn] = true, [Un] = true, [Rn] = true, [Sn] = true, [tn] = true, [ln] = true, [dn] = true, [vn] = true, [Z0] = true, [q0] = true, [G0] = true, [c0] = true, [a0] = true, [N0] = true, [p0] = true, [b0] = true, [Y0] = true, [_sp_1] = true, [_sp_3] = true, [_sp_5] = true, [_sp_7] = true, [_sp_9] = true, [_sp_11] = true, [_sp_13] = true, [_sp_15] = true, [_sp_17] = true, [_sp_19] = true, [_sp_21] = true, [_sp_23] = true, [_sp_25] = true, [_sp_27] = true, [_sp_29] = true, [_sp_31] = true, [_sp_33] = true, [_sp_35] = true, [_sp_37] = true, [_sp_39] = true, [_sp_41] = true, [_sp_43] = true, [_sp_45] = true, [_sp_47] = true, [_sp_49] = true, [_sp_51] = true, [_sp_53] = true, [_sp_55] = true, [_sp_57] = true, [_sp_59] = true, [_sp_61] = true, [_sp_63] = true, [_sp_65] = true, [_sp_67] = true, [_sp_69] = true, [_sp_71] = true, [_sp_73] = true, [_sp_75] = true, [_sp_77] = true, [_sp_79] = true, [_sp_81] = true, [_sp_83] = true, [_sp_85] = true, [_sp_87] = true, [_sp_89] = true, [_sp_91] = true, [_sp_93] = true, [_sp_95] = true, [_sp_97] = true, [_sp_99] = true, [_sp_101] = true, [_sp_103] = true, [_sp_105] = true, [_sp_107] = true, [_sp_109] = true, [_sp_111] = true, [_sp_113] = true, [_sp_115] = true, [_sp_117] = true, [_sp_119] = true, [_sp_121] = true, [_sp_123] = true, [_sp_125] = true, [_sp_127] = true, [_sp_129] = true, [_sp_131] = true, [_sp_133] = true, [_sp_135] = true, [_sp_137] = true, [_sp_139] = true, [_sp_141] = true, [_sp_143] = true, [_sp_145] = true, [_sp_147] = true, [_sp_149] = true, [_sp_151] = true, [_sp_153] = true, [_sp_155] = true, [_sp_157] = true, [_sp_159] = true, [_sp_161] = true, [_sp_163] = true, [_sp_165] = true, [_sp_167] = true, [_sp_169] = true, [_sp_171] = true, [_sp_173] = true, [_sp_175] = true, [_sp_177] = true, [_sp_179] = true, [_sp_181] = true, [_sp_183] = true, [_sp_185] = true, [_sp_187] = true, [_sp_189] = true, [_sp_191] = true, [_sp_193] = true, [_sp_195] = true, [_sp_197] = true, [_sp_199] = true, [_sp_201] = true, [_sp_203] = true, [_sp_205] = true, ["rbxassetid://98365018553171"] = true, ["rbxassetid://80150988150906"] = true, ["rbxassetid://86918383671100"] = true, ["rbxassetid://85887300265206"] = true, ["rbxassetid://79568627671998"] = true, ["rbxassetid://105870773841535"] = true, ["rbxassetid://130659585624615"] = true, ["rbxassetid://138626478088332"] = true, ["rbxassetid://125120382787311"] = true, ["rbxassetid://119042572747325"] = true, ["rbxassetid://71784337627181"] = true}
En = "rbxassetid://73110085912073"
Fn = "rbxassetid://120133391090244"
local jn = "rbxassetid://99032134144831"
gn = function()
local e = _c27.Character
local D = (_c45(e))
if not D then
return nil
else
local A, B, I, M, R, U, V, f, i, o, r, t, x, y
local p = nil
local w = BlockBreakState.Distance
local L = _c24:FindFirstChild("Characters")
local J = L
local C = L
if J then
C = (J:GetChildren())
end
L = C
if not C then
L = {}
end
C = L
L = #L
if L == 0 then
B = {ipairs(_c21:GetPlayers())}
L = B[1]
M = B[3]
f = B[2]
B = L
while true do
M, A = B(f, M)
if not M then
break
end
if A.Character then
table.insert(C, A.Character)
end
end
end
local u = {ipairs(C)}
M = u[2]
B = u[3]
f = u[1]
while true do
B, A = f(M, B)
if not B then
break
end
local O = A:IsA("Model")
local h = O
if O then
h = A ~= e
end
if h then
h = _c45(A)
V = h
O = (A:FindFirstChildOfClass("Humanoid"))
if h then
r = O
if O then
r = O.Health > 0
end
V = r
end
if V then
V = (D.Position - h.Position)["Magnitude"]
if V <= w then
r = (h.Position - D.Position)["Unit"]
i = D.CFrame.LookVector
i = i:Dot(r) > 0.3
if i then
U = (O:FindFirstChild("Animator"))
if U then
o = {ipairs(U:GetPlayingAnimationTracks())}
I = o[1]
y = o[3]
R = o[2]
while true do
y, o = I(R, y)
if not y then
break
end
x = o.Animation
t = x
if x then
t = o.Animation.AnimationId
end
if _c55[t] then
w = V
p = A
break
end
end
end
end
end
end
end
end
return p
end
end
_c55 = {[En] = true, [Fn] = true, [jn] = true, ["rbxassetid://102071756827440"] = true, ["rbxassetid://128038120051282"] = true, ["rbxassetid://70645355675941"] = true, ["rbxassetid://125397194852745"] = true, ["rbxassetid://118069379726477"] = true, ["rbxassetid://106012061894372"] = true, ["rbxassetid://101865783312435"] = true, ["rbxassetid://133526727435276"] = true, ["rbxassetid://75237089031145"] = true, ["rbxassetid://104566923474227"] = true, ["rbxassetid://112519964343154"] = true}
_c56 = gn
_c57 = function(_pa1)
local e = _pa1
if BlockBreakState.IsDashing then
return
else
local _c211 = _c27.Character
local _c212 = (_c45(_c211))
local w = _c211
local L = w
if w then
w = _c211
L = (w:FindFirstChildOfClass("Humanoid"))
end
local _c213 = L
local _c214 = (_c45(e))
local f = _c212
L = f
if f then
local B = _c213
f = B
if B then
f = _c214
end
L = f
end
if not L then
return
else
if _OctBBAllowed and not _OctBBAllowed(e) then
return
end
local i
BlockBreakState.IsDashing = true
BlockBreakState.LastDashTick = tick()
if BlockBreakState.DashConn then
i = BlockBreakState.DashConn
i:Disconnect()
end
local _c215 = (tick())
local _c216 = (Vector3.new(_c212.Position.X, 0, _c212.Position.Z))
local _c217 = (_c51(_c214, _c212.Position.Y, BlockBreakState.Radius))
_c217 = (Vector3.new(_c217.X, 0, _c217.Z))
local _c218 = ((function(_pa1)
local D = (Vector3.new(_c214.CFrame.RightVector.X, 0, _c214.CFrame.RightVector.Z)).Unit
local p = Vector3.new(_c212.Position.X, 0, _c212.Position.Z) - Vector3.new(_pa1.X, 0, _pa1.Z)
return Vector3.new(_pa1.X, 0, _pa1.Z) + D * (BlockBreakState.CurveStrength * (p:Dot(D) >= 0 and 1 or -1))
end)(_c214.Position))
_c213.AutoRotate = false
local A = Instance.new("Sound")
A.SoundId = "rbxassetid://3929467229"
A.Parent = _c212
A:Play()
i = game
local h = i:GetService("Debris")
h:AddItem(A, 2)
local _c219 = nil
pcall(function()
local D = game
local e = (D:GetService("ReplicatedStorage")).Utils.Misc.SmokeTrail
_c219 = (e:Clone())
_c219.CFrame = _c212.CFrame * CFrame.new(0, -2.5, 0)
D = Instance.new("WeldConstraint")
D.Part0 = _c212
D.Part1 = _c219
D.Parent = _c219
_c219.Parent = _c211
end)
i = BlockBreakState
local O = "DashConn"
local V = _c22.Heartbeat
i[O] = (V:Connect(function()
local e = (math.clamp((tick() - _c215) / BlockBreakState.Duration, 0, 1))
local D = (_c49(e))
local L = e >= 1
if e < 1 then
L = not _c214.Parent
end
if L then
local i = BlockBreakState.DashConn
i:Disconnect()
BlockBreakState.IsDashing = false
if _c219 then
_c219:Destroy()
end
if BlockBreakState.LockBehind then
local _c221 = tick() + 0.35
local _c220 = nil
i = _c22.Heartbeat
_c220 = (i:Connect(function()
local e = tick() >= _c221
local L = e
if not e then
local p = not _c214.Parent
e = p
if not p then
e = _c213.Health <= 0
end
L = e
end
if L then
_c220:Disconnect()
_c213.AutoRotate = true
else
_c212.CFrame = (CFrame.lookAt(_c212.Position, Vector3.new(_c214.Position.X, _c212.Position.Y, _c214.Position.Z)))
end
end))
table.insert(BlockBreakState.Connections, _c220)
else
_c213.AutoRotate = true
end
if _OctBlockBreakFollowup then _OctBlockBreakFollowup(_c214) end
return
else
local p = Vector3.new(_c218.X * (1 - D) + _c217.X * D, 0, _c218.Z * (1 - D) + _c217.Z * D)
local C = Vector3.new((1 - (1 - (1 - D) ^ 2)) * (1 - (1 - (1 - D) ^ 2)) * _c216.X + 2 * (1 - (1 - (1 - D) ^ 2)) * (1 - (1 - D) ^ 2) * p.X + (1 - (1 - D) ^ 2) * (1 - (1 - D) ^ 2) * _c217.X, _c212.Position.Y, (1 - (1 - (1 - D) ^ 2)) * (1 - (1 - (1 - D) ^ 2)) * _c216.Z + 2 * (1 - (1 - (1 - D) ^ 2)) * (1 - (1 - D) ^ 2) * p.Z + (1 - (1 - D) ^ 2) * (1 - (1 - D) ^ 2) * _c217.Z)
if BlockBreakState.LockBehind then
_c212.CFrame = (CFrame.new(C, Vector3.new(_c214.Position.X, C.Y, _c214.Position.Z)))
else
_c212.CFrame = CFrame.new(C) * (_c212.CFrame - _c212.CFrame.Position)
end
return
end
end))
return
end
end
end
_c58 = function(_pa1)
local D = (_pa1:WaitForChild("Humanoid", 10))
if not D then
return
else
local p = (D:WaitForChild("Animator", 10))
if not p then
return
else
local w = function(_pa1)
local e = _pa1
local D = not BlockBreakState.Enabled
local L = D
if not D then
L = BlockBreakState.IsDashing
end
if L then
return
else
local w = e.Animation
D = w
if w then
D = e.Animation.AnimationId
end
L = D
if not D then
L = ""
end
if _c54[L] then
local p = (_c56())
if p then
_c57(p)
end
end
return
end
end
local i = p.AnimationPlayed
w = (i:Connect(w))
table.insert(BlockBreakState.Connections, w)
return
end
end
end
_c59 = function(_pa1, _pa2, X, c)
return (1 - _pa1) ^ 2 * _pa2 + 2 * (1 - _pa1) * _pa1 * X + _pa1 ^ 2 * c
end
_c60 = (Instance.new("Animation"))
_c60.AnimationId = "rbxassetid://75203303352791"
_c61 = (Instance.new("Animation"))
_c61.AnimationId = "rbxassetid://117223862448096"
_c62 = function(_pa1)
local e = _pa1
local D = _c27.Character
if DashAssistState.PunishEnabled and DashAssistState.Enabled then
task.delay((tonumber(DashAssistState.FlightDuration) or 0.42) + (tonumber(DashAssistState.PunishDelay) or 0.15), function()
pcall(OctDashPunishAtEnd)
end)
end
if not D then
return
else
local _c222 = (D:FindFirstChild("HumanoidRootPart"))
local _c223 = (D:FindFirstChildOfClass("Humanoid"))
local J = not _c222
local L = J
if not J then
L = not _c223
end
if L then
return
else
local A, B, I, M, O, Q, R, U, V, _c225, _c226, _c227, _c228, _c229, _c230, f, h, i, r, u
J = (_c47(DashAssistState.DetectionRange))
L = J
if J then
L = (J:FindFirstChild("HumanoidRootPart"))
end
local _c224 = L
if not _c224 then
return
elseif DashAssistState.OnlyIfFacing then
f = (_c222.Position - _c224.Position)["Unit"]
i = _c224.CFrame.LookVector
i = i:Dot(f) < -0.1
if i then
return
else
_c222.Anchored = true
_c223.AutoRotate = false
_c222.AssemblyLinearVelocity = Vector3.zero
i = pairs
B = _c222
B = {i(B:GetChildren())}
M = B[3]
L = B[1]
f = B[2]
B = L
while true do
M, A = B(f, M)
if not M then
break
end
O = A:IsA("BodyVelocity")
h = O
if not O then
V = i
r = A:IsA("LinearVelocity")
O = r
if not r then
U = A:IsA("AlignPosition")
r = U
if not U then
R = A:IsA("VectorForce")
U = R
if not R then
U = (A:IsA("BodyPosition"))
end
r = U
end
O = r
end
h = O
i = V
end
if h then
i = A:Destroy()
end
end
i = _c223
f = i:FindFirstChildOfClass("Animator")
_c225 = nil
if f then
i = pairs
O = {i(f:GetPlayingAnimationTracks())}
A = O[3]
B = O[1]
u = O[2]
while true do
A, O = B(u, A)
if not A then
break
end
r = O.Animation
V = r
if r then
Q = i
U = O.Animation.AnimationId
I = U:match("117223862448096")
r = I
if not I then
U = O.Animation.AnimationId
r = (U:match("75203303352791"))
end
V = r
i = Q
end
if V then
i = O:Stop(0)
end
end
h = e == "Left"
u = h
if h then
u = _c60
end
B = u
if not u then
B = _c61
end
_c225 = (f:LoadAnimation(B))
_c225.Priority = Enum.AnimationPriority.Action4
u = _c225
u:Play(0.05, 1, 1 / DashAssistState.FlightDuration)
end
_c226 = _c222.Position
_c227 = e == "Left" and -1 or 1
_c228 = (Instance.new("NumberValue"))
_c228.Value = 0
_c229 = "SedseFakeDash_" .. tostring(tick())
V = _c26:Create(_c228, TweenInfo.new(DashAssistState.FlightDuration, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {["Value"] = 1})
_c230 = _c28.CameraType
h = _c22
h:BindToRenderStep(_c229, 20000, function()
local e, p
local L = not _c224
if _c224 then
p = not _c224.Parent
e = p
if not p then
e = not _c222
end
L = e
end
if L then
_c22:UnbindFromRenderStep(_c229)
if _c222 then
_c222.Anchored = false
end
if _c223 then
_c223.AutoRotate = true
end
if _c225 then
_c225:Stop()
end
if DashAssistState.CameraLock then
_c28.CameraType = _c230
end
return
else
_c222.Anchored = true
_c223.AutoRotate = false
_c222.AssemblyLinearVelocity = Vector3.zero
e = _c228.Value
local D = _c224.Position
p = _c224.CFrame.LookVector
local w = (Vector3.new(p.X, 0, p.Z))
if w.Magnitude > 0.001 then
w = w.Unit
else
w = (Vector3.new(0, 0, -1))
end
local C = _c224.CFrame.RightVector
local f = Vector3.new(C.X, 0, C.Z)
if f.Magnitude > 0.001 then
f = f.Unit
else
f = (Vector3.new(1, 0, 0))
end
local M = D + w * -DashAssistState.BehindDistance
local O = _c59(e, _c226, (_c226 + M) / 2 + f * (DashAssistState.CurveStrength * _c227) + Vector3.new(0, DashAssistState.ArchHeight, 0), M)
local V = Vector3.new(D.X, O.Y, D.Z)
if (V - O)["Magnitude"] > 0.1 then
_c222.CFrame = (CFrame.lookAt(O, V))
else
_c222.CFrame = (CFrame.new(O))
end
if DashAssistState.CameraLock then
_c28.CameraType = Enum.CameraType.Scriptable
local Q = CFrame.lookAt(_c222.Position - (D - _c222.Position)["Unit"] * 11 + Vector3.new(0, 4.5, 0), D)
local U = "CFrame"
local I = _c28.CFrame
_c28[U] = (I:Lerp(Q, 0.35))
end
return
end
end)
V:Play()
U = function()
local i = _c22
i:UnbindFromRenderStep(_c229)
_c228:Destroy()
if _c225 then
_c225:Stop(0.1)
end
if DashAssistState.CameraLock then
_c28.CameraType = _c230
end
local _c231 = (tick())
local _c232 = "SedseDashLock_" .. tostring(_c231)
i = _c22
i:BindToRenderStep(_c232, 20000, function()
local e = tick() - _c231 > DashAssistState.LockDuration
local L = e
if not e then
e = not _c224
if _c224 then
local J = not _c224.Parent
local p = J
if not J then
p = not _c222
end
e = p
end
L = e
end
if L then
_c22:UnbindFromRenderStep(_c232)
if _c222 then
_c222.Anchored = false
_c222.AssemblyLinearVelocity = Vector3.zero
end
if _c223 then
_c223.AutoRotate = true
end
else
_c222.Anchored = true
if _c223 then
_c223.AutoRotate = false
end
_c222.AssemblyLinearVelocity = Vector3.zero
e = _c222.Position
local D = (Vector3.new(_c224.Position.X, e.Y, _c224.Position.Z))
if (D - e)["Magnitude"] > 0.1 then
_c222.CFrame = (CFrame.lookAt(e, D))
end
end
end)
end
h = V.Completed
h:Connect(U)
return
end
else
_c222.Anchored = true
_c223.AutoRotate = false
_c222.AssemblyLinearVelocity = Vector3.zero
i = pairs
B = _c222
B = {i(B:GetChildren())}
M = B[3]
L = B[1]
f = B[2]
B = L
while true do
M, A = B(f, M)
if not M then
break
end
O = A:IsA("BodyVelocity")
h = O
if not O then
V = i
r = A:IsA("LinearVelocity")
O = r
if not r then
U = A:IsA("AlignPosition")
r = U
if not U then
R = A:IsA("VectorForce")
U = R
if not R then
U = (A:IsA("BodyPosition"))
end
r = U
end
O = r
end
h = O
i = V
end
if h then
i = A:Destroy()
end
end
i = _c223
f = i:FindFirstChildOfClass("Animator")
_c225 = nil
if f then
i = pairs
O = {i(f:GetPlayingAnimationTracks())}
A = O[3]
B = O[1]
u = O[2]
while true do
A, O = B(u, A)
if not A then
break
end
r = O.Animation
V = r
if r then
Q = i
U = O.Animation.AnimationId
I = U:match("117223862448096")
r = I
if not I then
U = O.Animation.AnimationId
r = (U:match("75203303352791"))
end
V = r
i = Q
end
if V then
i = O:Stop(0)
end
end
h = e == "Left"
u = h
if h then
u = _c60
end
B = u
if not u then
B = _c61
end
_c225 = (f:LoadAnimation(B))
_c225.Priority = Enum.AnimationPriority.Action4
u = _c225
u:Play(0.05, 1, 1 / DashAssistState.FlightDuration)
end
_c226 = _c222.Position
_c227 = e == "Left" and -1 or 1
_c228 = (Instance.new("NumberValue"))
_c228.Value = 0
_c229 = "SedseFakeDash_" .. tostring(tick())
V = _c26:Create(_c228, TweenInfo.new(DashAssistState.FlightDuration, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {["Value"] = 1})
_c230 = _c28.CameraType
h = _c22
h:BindToRenderStep(_c229, 20000, function()
local e, p
local L = not _c224
if _c224 then
p = not _c224.Parent
e = p
if not p then
e = not _c222
end
L = e
end
if L then
_c22:UnbindFromRenderStep(_c229)
if _c222 then
_c222.Anchored = false
end
if _c223 then
_c223.AutoRotate = true
end
if _c225 then
_c225:Stop()
end
if DashAssistState.CameraLock then
_c28.CameraType = _c230
end
return
else
_c222.Anchored = true
_c223.AutoRotate = false
_c222.AssemblyLinearVelocity = Vector3.zero
e = _c228.Value
local D = _c224.Position
p = _c224.CFrame.LookVector
local w = (Vector3.new(p.X, 0, p.Z))
if w.Magnitude > 0.001 then
w = w.Unit
else
w = (Vector3.new(0, 0, -1))
end
local C = _c224.CFrame.RightVector
local f = Vector3.new(C.X, 0, C.Z)
if f.Magnitude > 0.001 then
f = f.Unit
else
f = (Vector3.new(1, 0, 0))
end
local M = D + w * -DashAssistState.BehindDistance
local O = _c59(e, _c226, (_c226 + M) / 2 + f * (DashAssistState.CurveStrength * _c227) + Vector3.new(0, DashAssistState.ArchHeight, 0), M)
local V = Vector3.new(D.X, O.Y, D.Z)
if (V - O)["Magnitude"] > 0.1 then
_c222.CFrame = (CFrame.lookAt(O, V))
else
_c222.CFrame = (CFrame.new(O))
end
if DashAssistState.CameraLock then
_c28.CameraType = Enum.CameraType.Scriptable
local Q = CFrame.lookAt(_c222.Position - (D - _c222.Position)["Unit"] * 11 + Vector3.new(0, 4.5, 0), D)
local U = "CFrame"
local I = _c28.CFrame
_c28[U] = (I:Lerp(Q, 0.35))
end
return
end
end)
V:Play()
U = function()
local i = _c22
i:UnbindFromRenderStep(_c229)
_c228:Destroy()
if _c225 then
_c225:Stop(0.1)
end
if DashAssistState.CameraLock then
_c28.CameraType = _c230
end
local _c231 = (tick())
local _c232 = "SedseDashLock_" .. tostring(_c231)
i = _c22
i:BindToRenderStep(_c232, 20000, function()
local e = tick() - _c231 > DashAssistState.LockDuration
local L = e
if not e then
e = not _c224
if _c224 then
local J = not _c224.Parent
local p = J
if not J then
p = not _c222
end
e = p
end
L = e
end
if L then
_c22:UnbindFromRenderStep(_c232)
if _c222 then
_c222.Anchored = false
_c222.AssemblyLinearVelocity = Vector3.zero
end
if _c223 then
_c223.AutoRotate = true
end
else
_c222.Anchored = true
if _c223 then
_c223.AutoRotate = false
end
_c222.AssemblyLinearVelocity = Vector3.zero
e = _c222.Position
local D = (Vector3.new(_c224.Position.X, e.Y, _c224.Position.Z))
if (D - e)["Magnitude"] > 0.1 then
_c222.CFrame = (CFrame.lookAt(e, D))
end
end
end)
end
h = V.Completed
h:Connect(U)
return
end
end
end
end
Cn = DashAssistState
local Mn = "KeybindConn"
un = _c20.InputBegan
local hn = un:Connect(function(_pa1, _pa2)
local e = _pa1
if _pa2 then
return
elseif not DashAssistState.Enabled then
return
else
if e.KeyCode == DashAssistState.Keybind then
local _c233 = "Right"
local w = _c27.Character
local L = w
if w then
L = (w:FindFirstChildOfClass("Humanoid"))
end
local J = L
L = L
if J then
L = J.MoveDirection.Magnitude > 0
end
if L then
local C = workspace.CurrentCamera.CFrame.RightVector * Vector3.new(1, 0, 1)
if C.Magnitude > 0 then
C = C.Unit
local f = J.MoveDirection
if f:Dot(C) < -0.2 then
_c233 = "Left"
end
end
end
task.spawn(function()
_c62(_c233)
end)
end
return
end
end)
un = function()
AutoBlockState.GlobalBlockCount = (math.max(0, AutoBlockState.GlobalBlockCount - 1))
if AutoBlockState.GlobalBlockCount == 0 then
if _c41 then
pcall(function()
_c41:FireServer()
end)
end
end
end
Cn[Mn] = hn
_c64 = function()
if AutoBlockState.GlobalBlockCount == 0 then
if _c39 then
pcall(function()
_c39:FireServer()
end)
end
end
AutoBlockState.GlobalBlockCount = AutoBlockState.GlobalBlockCount + 1
end
hn = function()
local e = not AutoBlockState.Enabled
local L = e
if not e then
L = AutoBlockState.IsOnCooldown
end
if L then
return
else
L = not _c39
if _c39 then
L = not _c41
end
if L then
return
else
AutoBlockState.IsOnCooldown = true
task.spawn(function()
_c64()
task.wait(_c35.BlockDuration)
_c65()
task.wait(_c35.CooldownTime)
AutoBlockState.IsOnCooldown = false
end)
return
end
end
end
_c65 = un
_c66 = hn
_c63 = {}
_c67 = function(_pa1)
local _c234 = _pa1
local D = not _c234
local L = D
if not D then
local w = _c234.Name ~= "CombatTrail"
D = w
if not w then
local J = _c234
D = not J:IsA("BasePart")
end
L = D
end
if L then
return
else
table.insert(_c63, _c234)
local i = _c234.Destroying
i:Connect(function()
local w = {ipairs(_c63)}
local p = w[1]
local e = w[2]
local D = w[3]
while true do
local J
D, J = p(e, D)
if not D then
break
end
w = D
if J == _c234 then
table.remove(_c63, w)
break
end
end
end)
return
end
end
local Bn = function()
local e = not AutoBlockState.Enabled
local L = e
if not e then
L = AutoBlockState.IsOnCooldown
end
if L then
return
else
e = _c27.Character
L = e
if e then
L = (e:FindFirstChild("HumanoidRootPart"))
end
local D = L
if not L then
return
else
local A, B, M, u
local C = {ipairs(_c63)}
local w = C[3]
local J = C[1]
local p = C[2]
while true do
local f
w, f = J(p, w)
if not w then
break
end
if f.Parent then
M = f.Position - D.Position
B = M.Magnitude
A = B <= _c35.MaxDistance
u = A
if A then
u = B > _c35.MinDistance
end
if u then
u = D.CFrame.LookVector
if u:Dot(M.Unit) >= _c35.AheadThreshold then
_c66()
break
end
end
end
end
return
end
end
end
task.spawn(function()
while not _c40 do
task.wait(0.5)
end
local p = {ipairs(_c40:GetChildren())}
local e = p[2]
local D = p[3]
p = p[1]
while true do
local J
D, J = p(e, D)
if not D then
break
end
_c67(J)
end
local i = table.insert
D = AutoBlockState.Connections
p = _c40.ChildAdded
i(D, p:Connect(_c67))
end)
On = table.insert
rn = AutoBlockState.Connections
local In = _c22.Heartbeat
On(rn, In:Connect(Bn))
_c68 = function()
local e = _c27.Character
if not e then
return false
else
local i = e:FindFirstChildOfClass("Humanoid")
local D = i
i = not i
if i then
return false
else
local A, O, V, h
local C = {pairs(D:GetPlayingAnimationTracks())}
local w = C[3]
local J = C[1]
local p = C[2]
while true do
local f
w, f = J(p, w)
if not w then
break
end
local B = f.IsPlaying
local M = B
if B then
M = f.Animation
end
if M then
M = string.lower(f.Animation.Name)
B = false
h = #_c30
O = 1
V = false
A = 0
while true do
A = A + O
if not (V and A >= h or not V and A <= h) then
break
end
if string.find(M, _c30[A]) then
B = true
break
end
end
if not B then
return true
end
end
end
return false
end
end
end
_c69 = function()
local e = _c27.Character
if not e then
return true
elseif e:GetAttribute("Dead") then
return true
else
local D = (e:GetAttribute("Ragdoll"))
local L = D
if D then
L = D > 0
end
if L then
return true
else
return false
end
end
end
_c70 = function(_pa1)
local D = (_pa1:FindFirstChild("HumanoidRootPart"))
if not D then
return false
else
local p = (D:FindFirstChild("Feint"))
if p then
local i = p:FindFirstChild("Ring")
local w = i
local L = i
if w then
L = (w:IsA("ParticleEmitter"))
end
if L then
local M = {ipairs(w.Color.Keypoints)}
L = M[1]
local C = M[3]
local f = L
local J = M[2]
while true do
local B
C, B = f(J, C)
if not C then
break
end
i = B.Value
local u = i
local V = math.abs(i.R - i.G)
local A = V < 0.05
if V < 0.05 then
A = math.abs(u.G - u.B) < 0.05
end
if A then
return true
end
end
return false
else
return false
end
else
return false
end
end
end
_c71 = function(_pa1, _pa2)
local p = _pa1.CFrame.LookVector
return p:Dot((_pa2.Position - _pa1.Position)["Unit"]) >= _c35.ProjectileFacingThreshold
end
_c72 = function(_pa1, _pa2)
local e = _pa1
local _c236 = _pa2
if not _c35.ProjectileBlockEnabled then
return
end
if _OctABFilter and not _OctABFilter(e) then
return
end
if false then
return
else
local p = not _c236
local L = p
if not p then
L = not _c236.Animation
end
if L then
return
else
local w = (string.match(tostring(_c236.Animation.AnimationId), "%d+"))
L = not w
if w then
L = not _c31[w]
end
if L then
return
elseif _c21:GetPlayerFromCharacter(e) == _c27 then
return
elseif _c69() then
return
else
local C = _c27.Character
if not C then
return
else
local M
local f = (C:FindFirstChild("HumanoidRootPart"))
L = not f
M = (e:FindFirstChild("HumanoidRootPart"))
if f then
L = not M
end
if L then
return
elseif (f.Position - M.Position)["Magnitude"] > _c35.ProjectileRange then
return
else
local u = _c35.ProjectileFacingCheck
L = u
if u then
L = not _c71(M, f)
end
if L then
return
elseif AutoBlockState.ActiveBlockingTracks[_c236] then
return
else
AutoBlockState.ActiveBlockingTracks[_c236] = true
_c64()
local i = _c236.Stopped
table.insert(AutoBlockState.Connections, (i:Once(function()
if AutoBlockState.ActiveBlockingTracks[_c236] then
AutoBlockState.ActiveBlockingTracks[_c236] = nil
_c65()
end
end)))
task.delay(5, function()
if AutoBlockState.ActiveBlockingTracks[_c236] then
AutoBlockState.ActiveBlockingTracks[_c236] = nil
_c65()
end
end)
return
end
end
end
end
end
end
end
_c73 = function(_pa1, _pa2)
local _c235 = _pa2
local e = _pa1
if not _c35.MoveBlockEnabled then
return
end
if _OctABFilter and not _OctABFilter(e) then
return
end
if false then
return
else
local p = not _c235
local L = p
if not p then
L = not _c235.Animation
end
if L then
return
else
local w = (string.lower(_c235.Animation.Name))
local J = (string.match(_c235.Animation.AnimationId, "%d+"))
L = J
if J then
L = _c31[J]
end
if L then
return
else
local f = #_c30
local M = 1
local B = false
local C = 0
while true do
C = C + M
if not (B and C >= f or not B and C <= f) then
break
end
if string.find(w, _c30[C]) then
return
end
end
if _c21:GetPlayerFromCharacter(e) == _c27 then
return
else
f = not _c35.BlockWhileAttacking
L = f
if f then
L = (_c68())
end
if L then
return
elseif _c69() then
return
elseif e:GetAttribute("Dead") then
return
else
local i = e:GetAttribute("Ragdoll")
f = i
L = i
if f then
L = f > 0
end
if L then
return
else
M = _c27.Character
if not M then
return
else
B = (M:FindFirstChild("HumanoidRootPart"))
L = not B
local u = (e:FindFirstChild("HumanoidRootPart"))
if B then
L = not u
end
if L then
return
elseif (B.Position - u.Position)["Magnitude"] > _c35.MoveDetectionRange then
return
else
local h = u.CFrame.LookVector
if h:Dot((B.Position - u.Position)["Unit"]) < _c35.FacingAngleThreshold then
return
elseif _c70(e) then
return
elseif AutoBlockState.ActiveBlockingTracks[_c235] then
return
else
AutoBlockState.ActiveBlockingTracks[_c235] = true
_c64()
i = _c235.Stopped
table.insert(AutoBlockState.Connections, (i:Once(function()
if AutoBlockState.ActiveBlockingTracks[_c235] then
AutoBlockState.ActiveBlockingTracks[_c235] = nil
_c65()
end
end)))
task.delay(5, function()
if AutoBlockState.ActiveBlockingTracks[_c235] then
AutoBlockState.ActiveBlockingTracks[_c235] = nil
_c65()
end
end)
return
end
end
end
end
end
end
end
end
end
end
_c74 = function(_pa1)
local _c237 = _pa1
if not _c237 then
return
elseif _c21:GetPlayerFromCharacter(_c237) == _c27 then
return
else
local i = _c237
local p = (i:WaitForChild("Humanoid", 5))
if p then
local w = (p:WaitForChild("Animator", 5))
if w then
i = w.AnimationPlayed
table.insert(AutoBlockState.Connections, (i:Connect(function(_pa1)
_c73(_c237, _pa1)
_c72(_c237, _pa1)
end)))
end
end
return
end
end
tn = function()
_c22:UnbindFromRenderStep("SedseTargetLock")
end
task.spawn(function()
local e = (_c24:WaitForChild("Characters", 10))
if e then
local J = {pairs(e:GetChildren())}
local D = J[2]
local p = J[3]
local w = J[1]
while true do
local C
p, C = w(D, p)
if not p then
break
end
_c74(C)
end
local i = table.insert
p = AutoBlockState.Connections
w = e.ChildAdded
i(p, w:Connect(function(_pa1)
task.wait(0.5)
_c74(_pa1)
end))
end
end)
_c75 = function()
if tick() - LockState.LastTargetSearch < 0.5 then
return nil
else
LockState.LastTargetSearch = (tick())
local e = _c27.Character
if not e then
return nil
else
local i = e:FindFirstChild("HumanoidRootPart")
local D = i
i = not i
if i then
return nil
else
local A, B, M, Q, R, U, V, f, r
local p = nil
local w = math.huge
local L = _c24:FindFirstChild("Characters")
local J = L
local C = L
if L then
C = (J:GetChildren())
end
L = C
if not C then
L = {}
end
C = L
L = #L
if L == 0 then
B = {ipairs(_c21:GetPlayers())}
f = B[2]
L = B[1]
M = B[3]
B = L
while true do
M, A = B(f, M)
if not M then
break
end
if A.Character then
table.insert(C, A.Character)
end
end
end
local u = {ipairs(C)}
M = u[2]
B = u[3]
f = u[1]
while true do
B, A = f(M, B)
if not B then
break
end
local O = A:IsA("Model")
local h = O
if O then
h = A ~= e
end
if h then
h = (A:FindFirstChildOfClass("Humanoid"))
V = A:FindFirstChild("HumanoidRootPart")
O = V
if not V then
O = (A:FindFirstChild("Torso"))
end
V = h
if h then
U = h.Health > 0
r = U
if U then
r = O
end
V = r
end
if V then
if _c36.TargetMode == "Closest" then
V = (D.Position - O.Position)["Magnitude"]
if V < w then
w = V
p = A
end
else
R = {_c28:WorldToViewportPoint(O.Position)}
Q = R[1]
if R[2] then
V = (Vector2.new(_c29.X, _c29.Y) - Vector2.new(Q.X, Q.Y))["Magnitude"]
if V < w then
w = V
p = A
end
end
end
end
end
end
return p
end
end
end
end
pcall(tn)
if LockState.RenderConn then
Sn = LockState.RenderConn
Sn:Disconnect()
LockState.RenderConn = nil
end
Sn = LockState
local on = "RenderConn"
tn = _c22.RenderStepped
Sn[on] = (tn:Connect(function(_pa1)
local i
local e = _pa1
local D = _c27.Character
local L = D
if D then
L = (D:FindFirstChildOfClass("Humanoid"))
end
local p = L
L = D
if D then
L = (D:FindFirstChild("HumanoidRootPart"))
end
local w = L
if not LockState.Enabled then
LockState.CurrentLockTarget = nil
if LockState.WasLockedBody then
if p then
p.AutoRotate = true
end
if LockState.LockBodyGyro then
i = LockState.LockBodyGyro
i:Destroy()
LockState.LockBodyGyro = nil
end
LockState.WasLockedBody = false
end
return
else
local f
local J = _c36.Sticky
L = J
if J then
L = LockState.CurrentLockTarget
end
if L then
i = LockState.CurrentLockTarget
J = (i:FindFirstChildOfClass("Humanoid"))
f = LockState.CurrentLockTarget.Parent
L = f
if f then
f = J
if J then
f = J.Health > 0
end
L = f
end
if not L then
LockState.CurrentLockTarget = nil
end
end
if not LockState.CurrentLockTarget then
LockState.CurrentLockTarget = (_c75())
end
J = not LockState.CurrentLockTarget
L = J
if not J then
J = not w
if w then
J = not p
end
L = J
end
if L then
return
else
J = LockState.CurrentLockTarget
local C = J:FindFirstChild(_c36.TargetPart)
L = C
if not C then
J = LockState.CurrentLockTarget
L = (J:FindFirstChild("HumanoidRootPart"))
end
J = L
if not L then
return
else
if _c36.Method == "Camera" then
if LockState.WasLockedBody then
p.AutoRotate = true
if LockState.LockBodyGyro then
i = LockState.LockBodyGyro
i:Destroy()
LockState.LockBodyGyro = nil
end
LockState.WasLockedBody = false
end
f = (CFrame.lookAt(_c28.CFrame.Position, J.Position + _c28.CFrame.RightVector * _c36.SideOffset))
if _c36.Smoothness <= 0 then
_c28.CFrame = f
else
local B = 1 - math.exp(-(30 / _c36.Smoothness) * e)
L = "CFrame"
local u = _c28.CFrame
_c28[L] = (u:Lerp(f, B))
end
else
p.AutoRotate = false
LockState.WasLockedBody = true
C = not LockState.LockBodyGyro
L = C
if not C then
L = LockState.LockBodyGyro.Parent ~= w
end
if L then
if LockState.LockBodyGyro then
i = LockState.LockBodyGyro
i:Destroy()
end
LockState.LockBodyGyro = (Instance.new("BodyGyro"))
LockState.LockBodyGyro.MaxTorque = (Vector3.new(0, 400000, 0))
LockState.LockBodyGyro.P = 50000
LockState.LockBodyGyro.D = 500
LockState.LockBodyGyro.Parent = w
end
LockState.LockBodyGyro.CFrame = (CFrame.lookAt(w.Position, Vector3.new(J.Position.X, w.Position.Y, J.Position.Z)))
end
return
end
end
end
end))
_c77 = {}
_c76 = {}
local Pn = function(_pa1)
local e = _pa1
if _c77[_pa1] then
local i = _c77[e]
i:Destroy()
_c77[e] = nil
end
end
LockState.MobileButtonEnabled = LockState.MobileButtonEnabled or false
_c78 = function(_pa1, _pa2, X)
local C, i
local e = _pa1
local p = X
local D = _pa2
if _c77[_pa1] then
i = _c77[e]
i:Destroy()
_c77[e] = nil
end
local f = pcall(function()
local L = game
return L:GetService("CoreGui").Name
end)
local w = f
if f then
C = game
w = (C:GetService("CoreGui"))
end
local L = w
if not w then
L = (_c27:WaitForChild("PlayerGui"))
end
local J = (Instance.new("ScreenGui"))
J.Name = "Sedse_" .. e
J.ResetOnSpawn = false
J.Parent = L
C = (Instance.new("ImageButton"))
C.Name = e
C.Size = (UDim2.new(0, 60, 0, 60))
C.Position = (UDim2.new(0.5, 296, 0.5, -76))
C.BackgroundColor3 = (Color3.fromRGB(0, 0, 0))
C.BackgroundTransparency = 0.5
C.AutoButtonColor = true
C.Parent = J
f = (Instance.new("UICorner"))
f.CornerRadius = (UDim.new(1, 0))
f.Parent = C
local M = "rbxassetid://13123864147"
L = _c18
if _c18 then
L = _c18.GetIcon
end
if L then
M = (_c18.GetIcon(D))
end
local B = Instance.new("ImageLabel")
B.Name = "Icon"
B.Size = (UDim2.new(0.55, 0, 0.55, 0))
B.Position = (UDim2.new(0.225, 0, 0.225, 0))
B.BackgroundTransparency = 1
B.Image = M
B.ScaleType = Enum.ScaleType.Fit
B.Parent = C
i = C.MouseButton1Click
table.insert(_c76, (i:Connect(p)))
_c77[e] = J
end
_c79 = Pn
dn = "Under the Map"
vn = Vector3.new(-20.23, -61.53, -146.34)
local Hn = "Unlicensed Studios"
Z0 = Vector3.new(196.86, 23.58, -37.27)
local s0 = "Towers"
q0 = Vector3.new(25.35, 183.08, 110.77)
local i0 = "Train Button"
G0 = Vector3.new(182.21, -9.33, 562.54)
local T0 = "Bowling"
c0 = Vector3.new(267.6, -59.89, -255.06)
local X0 = "Restaurant"
a0 = Vector3.new(-43.24, 23.63, -83.07)
local L0 = "Storage House"
N0 = Vector3.new(195.69, 23.58, 151.44)
local e0 = "Sewers 1"
p0 = Vector3.new(-148.14, -31.48, -127.22)
local D0 = "Train Station"
b0 = Vector3.new(185.27, -9.69, -97.17)
local w0 = "Sewers 2"
Y0 = Vector3.new(60.84, -10.58, 167.47)
local n0 = "Shenanigans Mall"
_sp_1 = Vector3.new(155.66, -26.38, -254.85)
local K0 = "Rhythm Game"
_sp_3 = Vector3.new(12.23, -30.21, -315.03)
_sp_2 = "Piano"
_sp_5 = Vector3.new(-86.38, 26.65, -252.48)
_sp_4 = "Convenience Store"
_sp_7 = Vector3.new(-247.51, 26.96, -116.64)
_c80 = {[dn] = vn, [Hn] = Z0, [s0] = q0, [i0] = G0, [T0] = c0, [X0] = a0, [L0] = N0, [e0] = p0, [D0] = b0, [w0] = Y0, [n0] = _sp_1, [K0] = _sp_3, [_sp_2] = _sp_5, [_sp_4] = _sp_7, ["Court"] = Vector3.new(124.48, 23.78, -247.06), ["Graveyard"] = Vector3.new(228.55, 23.68, -130.48), ["Train Station Exit"] = Vector3.new(1.52, 24.72, 396.06), ["Tze's"] = Vector3.new(-55.3, 23.62, 245.42), ["Jail"] = Vector3.new(-243.84, 23.58, 126.97)}
_c81 = function(cf)
if OctGlideTo then task.spawn(function() OctGlideTo(cf, 200) end) end
end
_c82 = function()
local e = {}
local D = (_c24:FindFirstChild("Items"))
if D then
local C = {ipairs(D:GetChildren())}
local p = C[2]
local J = C[1]
local w = C[3]
while true do
local f
w, f = J(p, w)
if not w then
break
end
table.insert(e, f.Name)
end
end
table.sort(e)
return unpack({e}, 1, ({e})["n"])
end
_c83 = function()
local i
if GrabberState.SelectedGrabItem == "" then
i = _c19
i:create_notification({["name"] = "Select an item first!", ["duration"] = 2})
return
else
local e = (_c24:FindFirstChild("Items"))
local L = e
if e then
L = (e:FindFirstChild(GrabberState.SelectedGrabItem))
end
local D = L
if not L then
i = _c19
i:create_notification({["name"] = "Item no longer exists!", ["duration"] = 2})
return
else
local _c245 = (D:FindFirstChildWhichIsA("ProximityPrompt", true))
if not _c245 then
i = _c19
i:create_notification({["name"] = "Item has no ProximityPrompt!", ["duration"] = 2})
return
else
local J
local _c246 = _c245.Parent
local C = _c246
L = C
if C then
C = _c246
L = (C:IsA("BasePart"))
end
if not L then
local f = D:IsA("BasePart")
J = f
if f then
J = D
end
L = J
if not J then
L = (D:FindFirstChildWhichIsA("BasePart", true))
end
_c246 = L
end
if not _c246 then
return
else
i = _c27.Character
J = i
C = i
if i then
C = (J:FindFirstChild("HumanoidRootPart"))
end
local _c247 = C
C = J
if J then
C = (J:FindFirstChildOfClass("Humanoid"))
end
local _c248 = C
local u = _c247
C = u
if u then
C = _c248
end
if not C then
return
else
i = _c19
i:create_notification({["name"] = "Flicker-Grabbing Item...", ["duration"] = 2})
task.spawn(function()
local J, i
local e = _c246.CFrame
local D = tick() + 1.2
while true do
local p = tick() < D
local L = p
if p then
J = _c245.Enabled
p = J
if J then
p = _c245.Parent
end
L = p
end
if L then
p = _c247.CFrame
_c248.CameraOffset = (e:ToObjectSpace(CFrame.new(p.Position))).Position
_c247.CFrame = e
i = _c22.RenderStepped
i:Wait()
if fireproximityprompt then
fireproximityprompt(_c245)
end
_c247.CFrame = p
_c248.CameraOffset = (p:ToObjectSpace(CFrame.new(p.Position))).Position
task.wait()
end
_c19:create_notification({["name"] = "Grab sequence complete!", ["duration"] = 2})
return
end
end)
return
end
end
end
end
end
end
_c84 = function()
local e = {}
local w = {pairs(_c21:GetPlayers())}
local p = w[3]
local D = w[2]
w = w[1]
while true do
local C
p, C = w(D, p)
if not p then
break
end
if C ~= _c27 then
table.insert(e, C.Name)
end
end
return e
end
_c85 = function(_pa1, _pa2)
local D = _pa2
local _c251 = _pa1
if AltFarmState.Connections[_c251] then
pcall(function()
local i = AltFarmState.Connections[_c251]
i:Disconnect()
end)
end
AltFarmState.Connections[_c251] = D
return D
end
_c86 = function(_pa1, _pa2)
local _c238 = _pa1
local D = _pa2
if AltFarmState.Threads[_c238] then
pcall(function()
task.cancel(AltFarmState.Threads[_c238])
end)
end
AltFarmState.Threads[_c238] = D
return D
end
_c87 = function(_pa1)
local e = _pa1
local w = {pcall(function()
return require(_c27.PlayerScripts.Controllers.Combat.HitboxController)
end)}
local p = w[1]
local D = w[2]
if not p then
return
else
if e then
if not AltFarmState.hitboxoriginal then
AltFarmState.hitboxoriginal = D.SphereHitbox
D.SphereHitbox = function(_pa1, _pa2, X)
return AltFarmState.hitboxoriginal(_pa1, _pa2, X, 60)
end
end
elseif AltFarmState.hitboxoriginal then
D.SphereHitbox = AltFarmState.hitboxoriginal
AltFarmState.hitboxoriginal = nil
end
return
end
end
_c88 = function(_pa1, _pa2, X, c)
local w = c
local e = _pa1
local p = X
local D = _pa2
if not AltFarmState.farmalive then
return
else
local L = e
if e then
L = D
end
if not L then
return
else
local B
local J = (e:FindFirstChild("HumanoidRootPart"))
local C = (D:FindFirstChild("HumanoidRootPart"))
local f = (D:FindFirstChild("Humanoid"))
L = J
if J then
B = C
if C then
local A = f
if f then
A = f.Health > 0
end
B = A
end
L = B
end
if not L then
return
else
local M = (Vector3.new(math.random(-10, 10) / 100, 0, math.random(-10, 10) / 100))
if w then
B = (CFrame.lookAt((J.CFrame * p)["Position"] + M, J.Position))
else
B = J.CFrame * p + M
end
D:PivotTo(B)
C.AssemblyLinearVelocity = Vector3.zero
C.AssemblyAngularVelocity = Vector3.zero
return
end
end
end
end
_c89 = function()
local e = workspace.Characters
local D = e:FindFirstChild(_c27.Name)
local L = D
if not D then
L = _c27.Character
end
e = L
if not L then
return
else
D = (e:GetAttribute("Moveset"))
if not D then
return
else
local _c244 = D .. "Service"
local C = {pcall(function()
local e = _c23.Knit.Knit.Services
return (e:FindFirstChild(_c244)).RE.Activated
end)}
local w = C[2]
local J = C[1]
L = J
if J then
L = w
end
if L then
w:FireServer(false)
end
return
end
end
end
_c90 = function(_pa1)
local _c240 = _pa1
local D = not _c240
local L = D
if not D then
L = not AltFarmState.farmalive
end
if L then
return
else
task.delay(0.1, function()
local i = _c240
local L = i:FindFirstChild("Moveset")
local e = L
L = L
if e then
L = (e:FindFirstChild("Resolute Slash"))
end
local _c241 = L
local _c242 = (_c23:FindFirstChild("Knit"))
local w = _c241
L = w
if w then
L = _c242
end
if L then
pcall(function()
local i = _c242.Knit.Services.ResoluteSlashService.RE.Activated
i:FireServer(_c241, _c240)
end)
end
end)
return
end
end
a0 = function(_pa1)
_c91()
if not _pa1 then
return
else
AltFarmState.ismainfarming = true
AltFarmState.farmalive = true
_c87(true)
local D = "FarmCharAdded"
local p = _c27.CharacterAdded
_c85(D, p:Connect(function(_pa1)
local e = _pa1
if not AltFarmState.ismainfarming then
return
else
AltFarmState.farmalive = false
e:WaitForChild("HumanoidRootPart", 5)
task.wait(1.5)
AltFarmState.farmalive = true
return
end
end))
_c86("MainLoop", task.spawn(function()
while AltFarmState.ismainfarming do
pcall(_c89)
task.wait(0.12)
end
end))
return
end
end
_c91 = function()
local i
AltFarmState.ismainfarming = false
AltFarmState.isaltfarming = false
_c87(false)
if AltFarmState.Connections.FarmTP then
i = AltFarmState.Connections.FarmTP
i:Disconnect()
end
if AltFarmState.Connections.FarmCharAdded then
i = AltFarmState.Connections.FarmCharAdded
i:Disconnect()
end
if AltFarmState.Threads.MainLoop then
task.cancel(AltFarmState.Threads.MainLoop)
end
if AltFarmState.Threads.AltLoop then
task.cancel(AltFarmState.Threads.AltLoop)
end
end
_c92 = a0
_c93 = function(_pa1)
_c91()
if not _pa1 then
return
elseif AltFarmState.farmtargetname == "" then
_c19:create_notification({["name"] = "Select an Attacker first!", ["duration"] = 2})
return
else
AltFarmState.isaltfarming = true
AltFarmState.farmalive = true
local _c256 = (CFrame.new(0, 0, -2.5))
local p = "FarmTP"
local w = _c22.Heartbeat
_c85(p, w:Connect(function()
if not AltFarmState.isaltfarming then
return
else
local _c257 = (_c21:FindFirstChild(AltFarmState.farmtargetname))
local D = _c257
local L = D
if D then
L = _c257.Character
end
if L then
pcall(function()
_c88(_c257.Character, _c27.Character, _c256, true)
end)
end
return
end
end))
_c86("AltLoop", task.spawn(function()
while AltFarmState.isaltfarming do
local e = AltFarmState.farmalive
local L = e
if e then
L = _c27.Character
end
if L then
pcall(function()
if replicatesignal then
replicatesignal(_c27.Kill)
end
end)
end
task.wait(1)
end
end))
if _c27.Character then
_c90(_c27.Character)
end
p = "FarmCharAdded"
w = _c27.CharacterAdded
_c85(p, w:Connect(function(_pa1)
local e = _pa1
if not AltFarmState.isaltfarming then
return
else
AltFarmState.farmalive = false
e:WaitForChild("HumanoidRootPart", 5)
task.wait(1.5)
AltFarmState.farmalive = true
_c90(e)
return
end
end))
return
end
end
_c94 = function(_pa1)
local i
local e = _pa1
SpecialsState.NanamiRatio = _pa1
if SpecialsState.AutoRatioConn then
i = SpecialsState.AutoRatioConn
i:Disconnect()
SpecialsState.AutoRatioConn = nil
end
if e then
local L = _c23:WaitForChild("Knit")
i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("NanamiService")
L = i:WaitForChild("RE")
local D = (L:WaitForChild("Effects"))
L = _c23:WaitForChild("Knit")
i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("NanamiService")
L = i:WaitForChild("RE")
local _c243 = (L:WaitForChild("RightActivated"))
i = SpecialsState
L = "AutoRatioConn"
local w = D.OnClientEvent
i[L] = (w:Connect(function(...)
local T = {...}
local D = {select(1, (unpack or table.unpack)(T))}
local p = D[1] == "SpawnRatio"
local L = p
if p then
L = D[2] == _c27
end
if L then
local w = D[6] * 0.6 - _c27:GetNetworkPing()
if w > 0 then
task.wait(w)
end
pcall(function()
_c243:FireServer()
end)
end
end))
end
end
_c95 = function(_pa1)
if OctToggleNaoyaDash then return OctToggleNaoyaDash(_pa1) end
end
_c96 = function(_pa1)
local i
local e = _pa1
SpecialsState.HiguQTE = _pa1
if SpecialsState.AutoQTEConn then
i = SpecialsState.AutoQTEConn
i:Disconnect()
SpecialsState.AutoQTEConn = nil
end
if e then
local _c259 = 0
local _c258 = 0
i = SpecialsState
local L = "AutoQTEConn"
local w = _c22.Heartbeat
i[L] = (w:Connect(function()
if tick() - _c258 < 0.1 then
return
else
_c258 = (tick())
local e = _c27:FindFirstChild("PlayerGui")
if not e then
return
else
local D = (e:FindFirstChild("QTE"))
if D then
local p = (D:FindFirstChild("QTE_PC"))
local w = p
if p then
w = (p:IsA("TextLabel"))
end
if w then
w = string.match(string.upper(p.Text), "[A-Z]")
local J = w
if w then
J = tick() - _c259 > 0.2
end
if J then
_c259 = (tick())
local _c260 = Enum.KeyCode[w]
if _c260 then
task.spawn(function()
_c25:SendKeyEvent(true, _c260, false, game)
task.wait(0.03)
_c25:SendKeyEvent(false, _c260, false, game)
end)
end
end
end
end
return
end
end
end))
end
end
b0 = function(_pa1)
local i
local e = _pa1
SpecialsState.AutoDomain = _pa1
if SpecialsState.AutoDomainConn then
i = SpecialsState.AutoDomainConn
i:Disconnect()
SpecialsState.AutoDomainConn = nil
end
if e then
local _c261 = false
local _c262 = 0
i = SpecialsState
local L = "AutoDomainConn"
local w = _c22.Heartbeat
i[L] = (w:Connect(function()
if tick() - _c262 < 0.2 then
return
else
_c262 = (tick())
local e = _c27:FindFirstChild("PlayerGui")
if not e then
return
else
local i = e:FindFirstChild("Choose")
local D = i
i = not i
if i then
_c261 = false
return
else
local p = D:FindFirstChild("Timer")
local w = not p
if p then
w = p.Text ~= "1"
end
if w then
return
elseif _c261 then
return
else
w = workspace
local J = w:FindFirstChild("Domains")
if not J then
return
else
w = J:FindFirstChild("Domain")
if not w then
return
elseif w:GetAttribute("UI2") == true then
return
else
local u
local f = nil
local M = -1
local B = false
local V = {pairs({["Confess"] = w:GetAttribute("ConfessCount") or 0, ["Denial"] = w:GetAttribute("DenialCount") or 0, ["Silence"] = w:GetAttribute("SilenceCount") or 0})}
local h = V[2]
local A = V[1]
local O = V[3]
while true do
O, V = A(h, O)
if not O then
break
end
u = O
if V > M then
M = V
B = false
f = u
elseif V == M then
B = true
end
end
u = not B
if not B then
u = f
end
if u then
u = D:FindFirstChild(f)
if u then
_c97(u)
_c261 = true
end
end
return
end
end
end
end
end
end
end))
end
end
_c97 = function(_pa1)
local _c252 = _pa1
if type(getconnections) ~= "function" then
warn("Your executor does not support getconnections.")
return
else
pcall(function()
local p = {ipairs(getconnections(_c252.MouseButton1Down))}
local e = p[2]
local L = p[1]
local D = p[3]
p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
local _c253 = J
pcall(function()
_c253:Fire()
end)
end
end)
pcall(function()
local p = {ipairs(getconnections(_c252.Activated))}
local D = p[3]
local L = p[1]
local e = p[2]
p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
local _c254 = J
pcall(function()
_c254:Fire()
end)
end
end)
pcall(function()
local p = {ipairs(getconnections(_c252.MouseButton1Click))}
local L = p[1]
local e = p[2]
local D = p[3]
p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
local _c255 = J
pcall(function()
_c255:Fire()
end)
end
end)
return
end
end
_c98 = b0
if not CharState.HitboxHooked then
CharState.HitboxHooked = true
pcall(function()
local e = (require(_c27.PlayerScripts.Controllers.Combat.HitboxController))
local _c263 = e.SphereHitbox
if _c263 then
e.SphereHitbox = function(...)
local T = {...}
local D = T[2]
local e = T[1]
local p = T[3]
local J = {select(5, (unpack or table.unpack)(T))}
local w = T[4]
local M = CharState.HitboxExpander
local C = M
if M then
C = CharState.HitboxSize
end
M = w
C = C or 1
if w then
M = w * C
end
local L = M
if not M then
L = w
end
return _c263(e, D, p, L, (unpack or table.unpack)(J))
end
end
end)
end
b0 = function(_pa1)
local _c264 = _pa1
if not _c264 then
return
else
local i = table.insert
local D = CharState.Connections
local p = _c264
local w = p:GetAttributeChangedSignal("Ragdoll")
i(D, w:Connect(function()
local e = CharState.AntiRagdoll
local L = e
if e then
L = _c264:GetAttribute("Ragdoll") == 1
end
if L then
_c264:SetAttribute("Ragdoll", 0)
end
end))
i = _c264
D = (i:WaitForChild("Info", 5))
if D then
i = table.insert
p = CharState.Connections
w = D.ChildAdded
i(p, w:Connect(function(_pa1)
local _c266 = _pa1
if CharState.AntiStun then
local D = _c266.Name == "Stun"
local p = _c266.Name == "Knockback"
local C = CharState.AntiStunTarget == "All"
local w = C
if C then
C = D
if not D then
C = p
end
w = C
end
local L = w
if not w then
local M = CharState.AntiStunTarget == "Stun Only"
C = M
if M then
C = D
end
w = C
if not C then
M = CharState.AntiStunTarget == "Knockback Only"
C = M
if M then
C = p
end
w = C
end
L = w
end
if L then
task.defer(function()
_c266:Destroy()
end)
end
end
end))
end
i = _c264
p = (i:WaitForChild("Humanoid", 5))
if p then
w = (p:WaitForChild("Animator", 5))
if w then
local L = "FallAnim"
local C = "Animation1"
local M = "Animation2"
local u = "WalkAnim"
local h = "JumpAnim"
local V = "RunAnim"
local _c265 = {[L] = true, [C] = true, [M] = true, [u] = true, [h] = true, [V] = true, ["idle"] = true, ["walk"] = true, ["walkL"] = true, ["walkR"] = true, ["sprint"] = true, ["jump"] = true, ["fall"] = true, ["climb"] = true, ["sit"] = true, ["Land"] = true, ["Roll"] = true}
i = table.insert
C = CharState.Connections
local f = w.AnimationPlayed
i(C, f:Connect(function(_pa1)
local e = _pa1
if CharState.SilentAnim then
if _c265[e.Name] then
e.Priority = Enum.AnimationPriority.Action2
else
local D = e.Name == "ToolNoneAnim"
local L = D
if D then
local w = e.Animation
D = w
if w then
D = e.Animation.AnimationId ~= "rbxassetid://123456789"
end
L = D
end
if L then
e.Priority = Enum.AnimationPriority.Action3
end
end
end
end))
end
end
return
end
end
if _c27.Character then
b0(_c27.Character)
end
n0 = table.insert
K0 = CharState.Connections
_sp_1 = _c27.CharacterAdded
n0(K0, _sp_1:Connect(b0))
n0 = _G
Y0 = "AutoKillState"
_sp_2 = AutoKillState
K0 = _sp_2
if not _sp_2 then
K0 = {}
end
n0[Y0] = K0
AutoKillState.acActive = false
_sp_10 = function()
local e = Vector3.zero
if _c20:IsKeyDown(Enum.KeyCode.Space) then
e += Vector3.new(0, 1, 0)
end
if _c20:IsKeyDown(Enum.KeyCode.LeftControl) then
e -= Vector3.new(0, 1, 0)
end
return e
end
AutoKillState.tpActive = false
_c99 = nil
_sp_11 = function(_pa1)
local C, D, J, p, w
local e = _pa1
if MiscState.Flight.Trails then
J = {ipairs(MiscState.Flight.Trails)}
w = J[1]
D = J[2]
p = J[3]
while true do
p, C = w(D, p)
if not p then
break
end
local _c268 = C
pcall(function()
_c268:Destroy()
end)
end
end
if MiscState.Flight.Particles then
C = {ipairs(MiscState.Flight.Particles)}
D = C[1]
p = C[2]
w = C[3]
while true do
w, C = D(p, w)
if not w then
break
end
local _c267 = C
pcall(function()
_c267:Destroy()
end)
end
end
MiscState.Flight.Trails = {}
MiscState.Flight.Particles = {}
D = (e:WaitForChild("HumanoidRootPart", 2))
if not D then
return
else
local M, f
w = e:FindFirstChild("LeftHand")
p = w
if not w then
C = e:FindFirstChild("Left Arm")
w = C
if not C then
w = D
end
p = w
end
J = e:FindFirstChild("RightHand")
w = J
if not J then
f = e:FindFirstChild("Right Arm")
J = f
if not f then
J = D
end
w = J
end
C = e:FindFirstChild("UpperTorso")
J = C
if not C then
M = e:FindFirstChild("Torso")
C = M
if not M then
C = D
end
J = C
end
local u = {ipairs({p, w})}
f = u[2]
C = u[1]
M = u[3]
while true do
M, u = C(f, M)
if not M then
break
end
local A = Instance.new("Attachment")
A.Position = (Vector3.new(0, 0.3, 0))
A.Parent = u
local h = Instance.new("Attachment")
h.Position = (Vector3.new(0, -0.3, 0))
h.Parent = u
local O = Instance.new("Trail")
O.Attachment0 = A
O.Attachment1 = h
O.Lifetime = 0.25
O.Texture = "rbxassetid://242635930"
O.LightEmission = 0.8
O.Color = (ColorSequence.new(Color3.fromRGB(240, 245, 255)))
O.Transparency = (NumberSequence.new({NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(1, 1)}))
O.Enabled = false
O.Parent = u
table.insert(MiscState.Flight.Trails, O)
end
C = Instance.new("ParticleEmitter")
C.Texture = "rbxassetid://252064101"
C.LightEmission = 0.6
C.Color = (ColorSequence.new(Color3.fromRGB(230, 240, 255)))
C.Rate = 0
C.Lifetime = (NumberRange.new(0.15, 0.3))
C.Speed = (NumberRange.new(15, 30))
C.EmissionDirection = Enum.NormalId.Back
C.Size = (NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.2, 0.8), NumberSequenceKeypoint.new(1, 1.5)}))
C.Transparency = (NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.15, 0.4), NumberSequenceKeypoint.new(0.85, 0.4), NumberSequenceKeypoint.new(1, 1)}))
C.Orientation = Enum.ParticleOrientation.VelocityParallel
C.SpreadAngle = (Vector2.new(15, 15))
C.Parent = J
table.insert(MiscState.Flight.Particles, C)
return
end
end
task.spawn(function()
pcall(function()
local L = _c23:WaitForChild("Knit", 5)
local i = L:WaitForChild("Knit")
L = i:WaitForChild("Services")
i = L:WaitForChild("JoinService")
L = i:WaitForChild("RE")
_c99 = (L:WaitForChild("Reset"))
end)
end)
_sp_1 = function(_pa1)
local e = _pa1
if not _c101 then
return
else
local _c269
local p = function()
_c101:set(_c269)
end
_c269 = "Status: " .. e
p = (pcall(p))
if not p then
pcall(function()
local e = typeof(_c101) == "Instance"
local L = e
if e then
L = (_c101:IsA("TextLabel"))
end
if L then
_c101.Text = _c269
elseif type(_c101) == "table" then
if _c101.instance then
_c101.instance.Text = _c269
end
if _c101.label then
_c101.label.Text = _c269
end
if _c101.Title then
_c101.Title.Text = _c269
end
end
end)
end
return
end
end
_c101 = nil
_c102 = _sp_1
_sp_5 = function(_pa1)
local e = _pa1
local D = (_c100())
local L = not D
if D then
L = not e
end
if L then
return true
else
return (D.Position - e.Position)["Magnitude"] < 8
end
end
_c100 = function()
local i = _c27.Character
local e = i
local L = i
if i then
L = (e:FindFirstChild("HumanoidRootPart"))
end
local D = L
local p = L
if D then
p = D.CFrame
end
return p or nil
end
_c104 = _sp_5
_c105 = function()
pcall(function()
if _c99 then
_c99:FireServer()
end
end)
end
_c106 = function(_pa1)
local C
local e = _pa1
local D = _c27.Name
local p = workspace
local w = p:FindFirstChild("Characters")
local L = w
if not w then
p = workspace
L = (p:WaitForChild("Characters", 5))
end
p = L
while true do
L = p
if not p then
L = workspace
end
local i = L:FindFirstChild(D)
local J = i
L = i
if J then
C = J ~= e
if J ~= e then
C = (J:FindFirstChild("HumanoidRootPart"))
end
L = C
end
if not L then
task.wait(0.1)
end
if _c27.Character ~= J then
task.wait(0.1)
end
task.wait(0.5)
return
end
end
_c107 = function(_pa1)
if OctACBypass then return OctACBypass(_pa1) end
end
_c108 = function(_pa1)
AutoKillState.tpActive = _pa1
if not _pa1 then
return
else
task.spawn(function()
local A, B, C, M, f, i, u
while AutoKillState.tpActive do
local w = {ipairs((_c21:GetPlayers()))}
local p = w[3]
local D = w[2]
w = w[1]
while true do
p, C = w(D, p)
if not p then
break
end
if not AutoKillState.tpActive then
break
elseif C ~= _c27 then
f = _c27.Character
M = C.Character
B = f
if f then
B = M
end
if B then
i = f:FindFirstChild("HumanoidRootPart")
B = i
A = i
u = (M:FindFirstChild("HumanoidRootPart"))
if B then
A = u
end
if A then
B.CFrame = u.CFrame * CFrame.new(0, 0, 3)
end
end
task.wait(0.05)
end
end
task.wait(0.1)
end
end)
return
end
end
_c109 = _sp_10
_c110 = _sp_11
_c103 = nil
_c111 = function(_pa1)
local e = _pa1
MiscState.Flight.IsFlying = _pa1
local D = _c27.Character
if not D then
return
else
local B
local _c270 = (D:FindFirstChildOfClass("Humanoid"))
local _c271 = (D:FindFirstChild("HumanoidRootPart"))
local J = _c270
local L = J
if J then
J = _c270
L = (J:FindFirstChildOfClass("Animator"))
end
J = L
local f = _c270
L = f
if f then
B = _c271
f = B
if B then
f = J
end
L = f
end
if not L then
return
else
local M, i, u
if e then
_c110(D)
_c270.PlatformStand = true
local _c274 = (Instance.new("BodyGyro"))
_c274.P = 90000
_c274.MaxTorque = (Vector3.new(9000000000, 9000000000, 9000000000))
_c274.CFrame = _c271.CFrame
_c274.Parent = _c271
MiscState.Flight.BodyGyro = _c274
local _c275 = (Instance.new("BodyVelocity"))
_c275.Velocity = Vector3.zero
_c275.MaxForce = (Vector3.new(9000000000, 9000000000, 9000000000))
_c275.Parent = _c271
MiscState.Flight.BodyVelocity = _c275
M = (Instance.new("Animation"))
M.AnimationId = "rbxassetid://107554693613496"
B = (Instance.new("Animation"))
B.AnimationId = "rbxassetid://104566923474227"
MiscState.Flight.MoveTrack = (J:LoadAnimation(M))
MiscState.Flight.IdleTrack = (J:LoadAnimation(B))
MiscState.Flight.MoveTrack.Priority = Enum.AnimationPriority.Action4
MiscState.Flight.IdleTrack.Priority = Enum.AnimationPriority.Action4
if not MiscState.Flight.WindSound then
u = (Instance.new("Sound"))
u.SoundId = "rbxassetid://3308152153"
u.Looped = true
u.Volume = 0
i = "Parent"
L = game
u[i] = (L:GetService("SoundService"))
MiscState.Flight.WindSound = u
end
MiscState.Flight.WindSound.Volume = 2
MiscState.Flight.WindSound.PlaybackSpeed = 0.8
i = MiscState.Flight.WindSound
i:Play()
if MiscState.Flight.CFLoop then
i = MiscState.Flight.CFLoop
i:Disconnect()
end
i = MiscState.Flight
L = "CFLoop"
u = _c22.Heartbeat
i[L] = (u:Connect(function(_pa1)
local w
local e = _pa1
local D = not MiscState.Flight.IsFlying
local L = D
if not D then
D = not _c271
if _c271 then
local C = not _c271.Parent
w = C
if not C then
C = not _c270
if _c270 then
C = _c270.Health <= 0
end
w = C
end
D = w
end
L = D
end
if L then
if _c103 then
_c103:set(false)
else
_c111(false)
end
return
else
local H, P, Tn, l, o, t, x
D = _c28.CFrame
local p = Vector3.zero
w = false
local i = _c20
if _c20.IsKeyDown(i, Enum.KeyCode.W) then
i = D.LookVector
w = true
p += i
end
if _c20:IsKeyDown(Enum.KeyCode.S) then
p -= D.LookVector
w = true
end
if _c20:IsKeyDown(Enum.KeyCode.A) then
p -= D.RightVector
w = true
end
if _c20:IsKeyDown(Enum.KeyCode.D) then
p += D.RightVector
w = true
end
if _c20:IsKeyDown(Enum.KeyCode.Space) then
w = true
p += Vector3.new(0, 1, 0)
end
if _c20:IsKeyDown(Enum.KeyCode.LeftControl) then
p -= Vector3.new(0, 1, 0)
w = true
end
local Q = i
local r = not w
if not w then
r = _c270.MoveDirection.Magnitude > 0
end
i = Q
if r then
w = true
p = _c270.MoveDirection + _c109()
end
if p.Magnitude > 0 then
p = p.Unit
end
local R = _c20:IsKeyDown(Enum.KeyCode.LeftShift)
local y = i
local S = R
if R then
S = MiscState.Flight.SprintSpeed
end
local I = S
if not S then
I = MiscState.Flight.BaseSpeed
end
i = y
_c275.Velocity = p * I
if w then
_c274.CFrame = (CFrame.lookAt(_c271.Position, _c271.Position + D.LookVector))
else
S = "CFrame"
o = _c274.CFrame
_c274[S] = (o:Lerp(CFrame.lookAt(_c271.Position, _c271.Position + D.LookVector), 0.1))
end
if w then
if not MiscState.Flight.MoveTrack.IsPlaying then
y = MiscState.Flight.MoveTrack
y:Play()
end
y = MiscState.Flight.MoveTrack
y:AdjustSpeed(0)
MiscState.Flight.MoveTrack.TimePosition = 0.5
if MiscState.Flight.IdleTrack.IsPlaying then
y = MiscState.Flight.IdleTrack
y:Stop()
end
else
if not MiscState.Flight.IdleTrack.IsPlaying then
y = MiscState.Flight.IdleTrack
y:Play()
MiscState.Flight.IdleTrack.Looped = true
end
if MiscState.Flight.MoveTrack.IsPlaying then
y = MiscState.Flight.MoveTrack
y:Stop()
end
end
if MiscState.Flight.Trails then
l = {ipairs(MiscState.Flight.Trails)}
t = l[3]
o = l[2]
S = l[1]
while true do
t, x = S(o, t)
if not t then
break
end
if w then
x.Enabled = true
x.Lifetime = R and 0.45 or 0.25
l = "Transparency"
Tn = i
H = R
if R then
H = (NumberSequence.new(0.2, 1))
end
P = H
if not H then
P = (NumberSequence.new(0.45, 1))
end
i = Tn
x[l] = P
else
x.Enabled = false
end
end
end
if MiscState.Flight.Particles then
l = {ipairs(MiscState.Flight.Particles)}
o = l[2]
S = l[1]
t = l[3]
while true do
t, x = S(o, t)
if not t then
break
end
if w then
x.Rate = R and 150 or 40
l = "Speed"
Tn = i
H = R
if R then
H = (NumberRange.new(50, 90))
end
P = H
if not H then
P = (NumberRange.new(15, 30))
end
i = Tn
x[l] = P
else
x.Rate = 6
x.Speed = (NumberRange.new(2, 6))
end
end
end
y = MiscState.Flight.BaseFOV
if w then
y = MiscState.Flight.BaseFOV + (R and 1 or 0.3) * (MiscState.Flight.MaxFOV - MiscState.Flight.BaseFOV)
end
_c28.FieldOfView = _c28.FieldOfView + (y - _c28.FieldOfView) * math.clamp(10 * e, 0, 1)
S = 2
t = 0.8
if w then
if R then
S = 5
t = 1.3
else
S = 3
t = 1
end
end
if MiscState.Flight.WindSound then
MiscState.Flight.WindSound.Volume = MiscState.Flight.WindSound.Volume + (S - MiscState.Flight.WindSound.Volume) * math.clamp(5 * e, 0, 1)
MiscState.Flight.WindSound.PlaybackSpeed = MiscState.Flight.WindSound.PlaybackSpeed + (t - MiscState.Flight.WindSound.PlaybackSpeed) * math.clamp(5 * e, 0, 1)
end
return
end
end))
else
local C
if MiscState.Flight.CFLoop then
i = MiscState.Flight.CFLoop
i:Disconnect()
MiscState.Flight.CFLoop = nil
end
if _c270 then
_c270.PlatformStand = false
end
if MiscState.Flight.BodyVelocity then
i = MiscState.Flight.BodyVelocity
i:Destroy()
MiscState.Flight.BodyVelocity = nil
end
if MiscState.Flight.BodyGyro then
i = MiscState.Flight.BodyGyro
i:Destroy()
MiscState.Flight.BodyGyro = nil
end
if MiscState.Flight.MoveTrack then
i = MiscState.Flight.MoveTrack
i:Stop()
end
if MiscState.Flight.IdleTrack then
i = MiscState.Flight.IdleTrack
i:Stop()
end
if MiscState.Flight.WindSound then
i = MiscState.Flight.WindSound
i:Stop()
end
if MiscState.Flight.Trails then
B = {ipairs(MiscState.Flight.Trails)}
C = B[2]
f = B[3]
M = B[1]
while true do
f, u = M(C, f)
if not f then
break
end
local _c273 = u
pcall(function()
_c273.Enabled = false
end)
end
end
if MiscState.Flight.Particles then
u = {ipairs(MiscState.Flight.Particles)}
C = u[1]
f = u[2]
M = u[3]
while true do
M, u = C(f, M)
if not M then
break
end
local _c272 = u
pcall(function()
_c272.Rate = 0
_c272:Clear()
end)
end
end
_c28.FieldOfView = MiscState.Flight.BaseFOV
end
return
end
end
end
if not MiscState.Flight.InputConn then
_sp_13 = MiscState.Flight
local _sp_14 = "InputConn"
_sp_15 = _c20.InputBegan
_sp_13[_sp_14] = (_sp_15:Connect(function(_pa1, _pa2)
local e = _pa1
if _pa2 then
return
else
if e.KeyCode == MiscState.Flight.Keybind then
local p = not MiscState.Flight.IsFlying
if _c103 then
_c103:set(p)
else
_c111(p)
end
end
return
end
end))
end
_c112 = {}
_sp_17 = function(_pa1)
if OctToggleExtraEmotes then return OctToggleExtraEmotes(_pa1) end
end
_c112.Connections = {}
_c112.toggle = function(_pa1, _pa2)
if OctSetInvisible then return OctSetInvisible(_pa1 == true, _pa2) end
end
_sp_13 = function()
if OctForceReset then return OctForceReset() end
end
_c113 = function(_pa1)
if OctToggleInfiniteDash then return OctToggleInfiniteDash(_pa1) end
end
_c114 = _sp_17
_sp_17 = _G
_sp_18 = "StandToggles"
_sp_21 = StandToggles
_sp_19 = _sp_21
if not _sp_21 then
_sp_19 = {}
end
_sp_17[_sp_18] = _sp_19
_sp_17 = _G
_sp_18 = "StandState"
_sp_21 = StandState
_sp_19 = _sp_21
if not _sp_21 then
local _sp_22 = "MainTarget"
local _sp_24 = "UtilTarget"
local _sp_26 = "MainTargetName"
local _sp_28 = "UtilTargetName"
local _sp_30 = "OriginalMasterName"
local _sp_32 = "CurrentMasterName"
_sp_34 = "IntendedState"
_sp_35 = "Idle"
_sp_36 = "IsAttaching"
_sp_38 = "IsAbusing"
_sp_40 = "IsAuraActive"
_sp_42 = "AutoSoda"
_sp_44 = "IsGettingSoda"
_sp_46 = "ScriptDisabledSoda"
_sp_48 = "IsMonitoringSound"
_sp_50 = "IsPerformingAction"
_sp_52 = "IsSpectatingMain"
_sp_54 = "IsSpectatingUtil"
local _sp_56 = "MainESPEnabled"
_sp_58 = "UtilESPEnabled"
_sp_19 = {[_sp_22] = nil, [_sp_24] = nil, [_sp_26] = nil, [_sp_28] = nil, [_sp_30] = nil, [_sp_32] = nil, [_sp_34] = _sp_35, [_sp_36] = false, [_sp_38] = false, [_sp_40] = false, [_sp_42] = false, [_sp_44] = false, [_sp_46] = false, [_sp_48] = false, [_sp_50] = false, [_sp_52] = false, [_sp_54] = false, [_sp_56] = false, [_sp_58] = false, ["RiseSpeed"] = 50, ["OriginalCameraOcclusion"] = _c27.DevCameraOcclusionMode, ["AuraCurrentEnemy"] = nil, ["AnimTrack"] = nil, ["Threads"] = {}, ["Conns"] = {}, ["MainESP"] = Instance.new("Highlight"), ["UtilESP"] = Instance.new("Highlight")}
end
_sp_17[_sp_18] = _sp_19
_sp_33 = function()
if StandState.IsGettingSoda then
return
else
local e = _c27.Character
local L = e
if e then
L = (e:FindFirstChild("Humanoid"))
end
local D = L
local p = not L
L = not L
if not p then
L = D.Health >= 30
end
if L then
return
else
local A, B, C, M, O, Q, V, f, h, i, u
StandState.IsGettingSoda = true
StandState.IsPerformingAction = true
p = (e:FindFirstChild("HumanoidRootPart"))
local w = (CFrame.new(247.931198, 23.0549088, 593.589783))
local J = StandState.AutoSoda
L = J
if J then
J = p
if p then
f = D
if D then
f = D.Health > 0
end
J = f
end
L = J
end
if L then
J = false
f = 10
M = 1
B = false
C = 0
while true do
C = C + M
if not (B and C >= f or not B and C <= f) then
break
end
L = not p
if p then
L = not p.Parent
end
if L then
break
else
p.CFrame = w
task.wait(0.3)
if (p.Position - w.Position)["Magnitude"] < 10 then
J = true
break
end
end
end
if not J then
StandState.IsPerformingAction = false
StandState.IsGettingSoda = false
return
else
local I, R, S, U, o, r, t, y
i = workspace
C = (i:WaitForChild("Items", 3))
local _c286 = nil
M = nil
u = 5
A = 1
h = false
B = 0
while true do
B = B + A
if not (h and B >= u or not h and B <= u) then
break
end
V = not StandState.AutoSoda
L = V
if not V then
V = not p
if p then
V = not p.Parent
end
L = V
end
if L then
break
else
p.CFrame = w
pcall(function()
local i = _c23.Knit.Knit.Services.ShopService.RE.PurchaseSoda
i:FireServer()
end)
V = (tick())
while tick() - V < 5 do
if C then
I = {ipairs(C:GetChildren())}
Q = I[3]
L = I[1]
r = I[2]
U = L
while true do
Q, R = U(r, Q)
if not Q then
break
end
if string.find(R.Name, "Soda") then
t = R:IsA("BasePart")
S = t
if t then
S = R
end
y = S
if not S then
y = (R:FindFirstChildWhichIsA("BasePart", true))
end
S = (R:FindFirstChildWhichIsA("ProximityPrompt", true))
o = y
if y then
t = S
if S then
t = (y.Position - w.Position)["Magnitude"] < 30
end
o = t
end
if o then
_c286 = S
M = y
break
end
end
end
end
if M then
break
else
task.wait(0.2)
end
end
if M then
break
end
end
end
B = M
if M then
B = _c286
end
if B then
p.CFrame = (CFrame.new(M.Position))
task.wait(0.3)
pcall(function()
_c286.HoldDuration = 0
if fireproximityprompt then
fireproximityprompt(_c286)
end
end)
task.wait(0.5)
pcall(function()
local i = _c23.Knit.Knit.Services.ItemService.RE.M1
i:FireServer(false)
end)
task.wait(5)
end
StandState.ScriptDisabledSoda = true
u = StandToggles
B = u
if u then
B = StandToggles.AutoSoda
end
if B then
i = StandToggles.AutoSoda
i:set(false)
else
StandState.AutoSoda = false
end
task.spawn(function()
task.wait(5)
if StandState.ScriptDisabledSoda then
StandState.ScriptDisabledSoda = false
local e = StandToggles
local L = e
if e then
L = StandToggles.AutoSoda
end
if L then
local i = StandToggles.AutoSoda
i:set(true)
else
StandState.AutoSoda = true
end
end
end)
J = _c27.Character
C = J
if J then
C = (J:FindFirstChild("HumanoidRootPart"))
end
M = StandState.MainTarget
f = M
if M then
f = C
end
if f then
i = StandState.MainTarget
f = i:FindFirstChild("HumanoidRootPart")
if f then
u = 5
A = 1
h = false
B = 0
while true do
B = B + A
if not (h and B >= u or not h and B <= u) then
break
end
O = not C
if C then
Q = not C.Parent
V = Q
if not Q then
V = not f.Parent
end
O = V
end
if O then
break
else
C.CFrame = (CFrame.new(f.Position))
task.wait(0.2)
if (C.Position - f.Position)["Magnitude"] < 20 then
break
end
end
end
end
end
StandState.IsPerformingAction = false
StandState.IsGettingSoda = false
return
end
else
J = _c27.Character
C = J
if J then
C = (J:FindFirstChild("HumanoidRootPart"))
end
M = StandState.MainTarget
f = M
if M then
f = C
end
if f then
i = StandState.MainTarget
f = i:FindFirstChild("HumanoidRootPart")
if f then
u = 5
A = 1
h = false
B = 0
while true do
B = B + A
if not (h and B >= u or not h and B <= u) then
break
end
O = not C
if C then
Q = not C.Parent
V = Q
if not Q then
V = not f.Parent
end
O = V
end
if O then
break
else
C.CFrame = (CFrame.new(f.Position))
task.wait(0.2)
if (C.Position - f.Position)["Magnitude"] < 20 then
break
end
end
end
end
end
StandState.IsPerformingAction = false
StandState.IsGettingSoda = false
return
end
end
end
end
StandState.MainESP.Name = "MainESP"
StandState.MainESP.FillTransparency = 0.8
StandState.MainESP.FillColor = (Color3.fromRGB(0, 255, 255))
StandState.MainESP.OutlineColor = (Color3.fromRGB(0, 255, 255))
StandState.MainESP.Enabled = StandState.MainESPEnabled
pcall(function()
local i = StandState.MainESP
local L = "Parent"
local e = game
i[L] = (e:GetService("CoreGui"))
end)
StandState.UtilESP.Name = "UtilESP"
StandState.UtilESP.FillTransparency = 0.8
StandState.UtilESP.FillColor = (Color3.fromRGB(255, 50, 50))
StandState.UtilESP.OutlineColor = (Color3.fromRGB(255, 50, 50))
StandState.UtilESP.Enabled = StandState.UtilESPEnabled
_sp_25 = function()
local p = workspace
local w = p:FindFirstChild("Characters")
local e = w
if w then
p = workspace.Characters
e = (p:FindFirstChild(_c27.Name))
end
local L = e
if not e then
L = _c27.Character
end
e = L
if not L then
return
else
local i = e:GetAttribute("Moveset")
local D = i
i = not i
if i then
return
else
local _c287 = D .. "Service"
local C = {pcall(function()
local e = _c23.Knit.Knit.Services
return (e:FindFirstChild(_c287)).RE.Activated
end)}
local J = C[1]
w = C[2]
L = J
if J then
L = w
end
if L then
w:FireServer(false)
end
return
end
end
end
pcall(function()
local i = StandState.UtilESP
local L = "Parent"
local e = game
i[L] = (e:GetService("CoreGui"))
end)
StandState.CurrentLifeChar = nil
StandState.IsACVerified = nil
StandState.IsCheckingAC = false
_c115 = function(_pa1, _pa2, X)
local _c288 = _pa1
local _c289 = _pa2
local _c290 = X
local _c291 = _c27.Character
local J = not _c291
local L = J
if not J then
local C = _c291
L = not C:FindFirstChild("HumanoidRootPart")
end
if L then
return
else
local i
if StandState.CurrentLifeChar ~= _c291 then
StandState.CurrentLifeChar = _c291
StandState.IsACVerified = nil
end
if StandState.IsACVerified == true then
task.spawn(_c290)
return
elseif StandState.IsACVerified == false then
i = _c19
i:create_notification({["name"] = "AC Check Failed! Reset character to try again.", ["duration"] = 3})
if _c289 then
pcall(function()
_c289:set(false)
end)
end
return
elseif StandState.IsCheckingAC then
i = _c19
i:create_notification({["name"] = "Currently verifying AC...", ["duration"] = 2})
if _c289 then
pcall(function()
_c289:set(false)
end)
end
return
else
if OctStandACVerify then
OctStandACVerify(_c291, _c290, _c289, _c288)
end
return
end
end
end
_c116 = function(_pa1)
local e = _pa1
local i = workspace
local L = i:FindFirstChild("Characters")
local D = L
local _bc1 = L
L = L
if _bc1 then
L = (D:FindFirstChild(e))
end
if L then
return D[e]
else
local w = _c21:FindFirstChild(e)
L = w
if w then
L = _c21[e].Character
end
return L
end
end
_c117 = function(_pa1)
local e = _pa1
local L = not _pa1
if _pa1 then
L = e == ""
end
if L then
return nil
else
local f
e = (string.lower(e))
local J = {ipairs(_c21:GetPlayers())}
local w = J[3]
local p = J[2]
local D = J[1]
while true do
local C
w, C = D(p, w)
if not w then
break
end
local M = string.sub(string.lower(C.Name), 1, #e) == e
f = M
if not M then
f = string.sub(string.lower(C.DisplayName), 1, #e) == e
end
if f then
if C.Character then
return C.Character
end
end
end
local i = workspace
D = i:FindFirstChild("Characters")
if D then
f = {ipairs(D:GetChildren())}
J = f[3]
w = f[2]
p = f[1]
while true do
J, f = p(w, J)
if not J then
break
end
if string.sub(string.lower(f.Name), 1, #e) == e then
return f
end
end
return nil
else
return nil
end
end
end
_c118 = function()
local p
local e = StandState.IsSpectatingMain
local L = e
if e then
p = StandState.MainTarget
e = p
if p then
p = StandState.MainTarget
e = (p:FindFirstChild("Humanoid"))
end
L = e
end
if L then
_c28.CameraSubject = StandState.MainTarget.Humanoid
else
e = StandState.IsSpectatingUtil
L = e
if e then
p = StandState.UtilTarget
e = p
if p then
p = StandState.UtilTarget
e = (p:FindFirstChild("Humanoid"))
end
L = e
end
if L then
_c28.CameraSubject = StandState.UtilTarget.Humanoid
else
e = MiscState.IsInvisible
L = e
if e then
L = MiscState.InvisibleFakeTorso
end
if L then
_c28.CameraSubject = MiscState.InvisibleFakeTorso
else
e = _c27.Character
L = e
if e then
e = _c27.Character
L = (e:FindFirstChild("Humanoid"))
end
if L then
_c28.CameraSubject = _c27.Character.Humanoid
end
end
end
end
end
_c119 = function()
local e = {}
local i = ipairs
local w = workspace
w = {i(w:GetDescendants())}
local D = w[2]
local L = w[1]
local p = w[3]
w = L
while true do
local C
p, C = w(D, p)
if not p then
break
end
local M = C:IsA("Model")
local f = M
if M then
f = C ~= _c27.Character
end
if f then
M = C:FindFirstChild("Humanoid")
f = M
if M then
f = (C:FindFirstChild("HumanoidRootPart"))
end
if f then
table.insert(e, C.Name)
end
end
end
table.sort(e)
return unpack({e}, 1, ({e})["n"])
end
_c120 = function(_pa1)
local D = (_c116(_pa1))
if D then
StandState.MainTarget = D
StandState.MainTargetName = D.Name
StandState.OriginalMasterName = D.Name
StandState.CurrentMasterName = D.Name
StandState.MainESP.Adornee = D
_c118()
end
end
_c121 = function(_pa1)
local D = (_c116(_pa1))
if D then
StandState.UtilTarget = D
StandState.UtilTargetName = D.Name
StandState.UtilESP.Adornee = D
_c118()
end
end
_c122 = _sp_25
_c123 = function()
local i
StandState.IsAttaching = false
StandState.IsAbusing = false
StandState.IsAuraActive = false
StandState.IsPerformingAction = false
StandState.AuraCurrentEnemy = nil
if StandState.Conns.Render then
i = StandState.Conns.Render
i:Disconnect()
StandState.Conns.Render = nil
end
if StandState.Conns.Noclip then
i = StandState.Conns.Noclip
i:Disconnect()
StandState.Conns.Noclip = nil
end
if StandState.Threads.AbuseM1 then
task.cancel(StandState.Threads.AbuseM1)
StandState.Threads.AbuseM1 = nil
end
if StandState.Threads.Aura then
task.cancel(StandState.Threads.Aura)
StandState.Threads.Aura = nil
end
if StandState.AnimTrack then
i = StandState.AnimTrack
i:Stop()
StandState.AnimTrack = nil
end
if StandState.IdleTrack then
i = StandState.IdleTrack
i:Stop()
StandState.IdleTrack = nil
end
if StandState.MoveTrack then
i = StandState.MoveTrack
i:Stop()
StandState.MoveTrack = nil
end
local e = _c27.Character
if e then
local D = (e:FindFirstChild("Humanoid"))
local p = (e:FindFirstChild("HumanoidRootPart"))
local f = {ipairs(e:GetDescendants())}
local L = f[1]
local J = f[3]
local C = L
local w = f[2]
while true do
local M
J, M = C(w, J)
if not J then
break
end
if M:IsA("BasePart") then
M.CanCollide = true
end
end
if p then
p.Anchored = false
end
if D then
D.PlatformStand = false
end
end
_c118()
_c27.DevCameraOcclusionMode = StandState.OriginalCameraOcclusion
end
_c124 = function(_pa1, _pa2, X)
local _c295 = _pa1
local _c296 = _pa2
local _c294 = X
local i = _c295
local _c297 = (i:FindFirstChild("HumanoidRootPart"))
if not _c297 then
return nil
else
local _c298 = nil
local _c299 = _c296
local f = function(_pa1)
local e = _pa1
local L = _pa1 ~= _c295
if _pa1 ~= _c295 then
L = e ~= _c27.Character
end
if L then
local w
local D = (e:FindFirstChild("HumanoidRootPart"))
L = D
local p = (e:FindFirstChild("Humanoid"))
if D then
w = p
if p then
w = p.Health > 0
end
L = w
end
if L then
w = D.Position - _c297.Position
local J = w.Magnitude
if J <= _c296 then
local i = _c297.CFrame.LookVector
if math.deg(math.acos((i:Dot(w.Unit)))) <= _c294 then
if J < _c299 then
_c299 = J
_c298 = e
end
end
end
end
end
end
local u = {ipairs(_c21:GetPlayers())}
local B = u[3]
local M = u[2]
u = u[1]
while true do
local h
B, h = u(M, B)
if not B then
break
end
if h.Character then
f(h.Character)
end
end
i = workspace
M = i:FindFirstChild("Characters")
if M then
local O = {ipairs(M:GetChildren())}
B = O[1]
u = O[2]
local A = O[3]
while true do
A, O = B(u, A)
if not A then
break
end
if O:IsA("Model") then
f(O)
end
end
end
return _c298
end
end
_sp_29 = function(_pa1, _pa2)
local e = _pa1
local _c307 = _pa2
local p = (_c124(_c307, 100, 60))
if not p then
return
else
local I, Q, R, S, U, _c311, t, y
StandState.IsPerformingAction = true
local _c308 = _c27.Character.HumanoidRootPart
local _c309 = p.HumanoidRootPart
_c308.Anchored = true
local f = _c309.Position + _c309.CFrame.LookVector * 3.5
local B = (_c26:Create(_c308, TweenInfo.new((_c308.Position - f)["Magnitude"] / 200, Enum.EasingStyle.Linear), {["CFrame"] = CFrame.lookAt(f, _c309.Position)}))
B:Play()
local i = B.Completed
i:Wait()
i = _c22.RenderStepped
local u = (i:Connect(function()
local L = not _c309
if _c309 then
L = not _c309.Parent
end
if L then
return
else
_c308.CFrame = (CFrame.lookAt(_c309.Position + _c309.CFrame.LookVector * 3.5, _c309.Position))
return
end
end))
local A = {["1"] = Enum.KeyCode.One, ["2"] = Enum.KeyCode.Two, ["3"] = Enum.KeyCode.Three, ["4"] = Enum.KeyCode.Four}
i = _c27.Character.Humanoid
local _c310 = nil
local V = function(_pa1)
_c310 = _pa1
end
i = ((i:FindFirstChildOfClass("Animator"))).AnimationPlayed
V = (i:Connect(V))
_c25:SendKeyEvent(true, A[e], false, game)
task.wait(0.05)
_c25:SendKeyEvent(false, A[e], false, game)
i = 0
local r = 0
while true do
local L = r < 1
if r < 1 then
L = not _c310
end
if L then
Q = task.wait(0.1)
i = r + Q
r = r + Q
end
V:Disconnect()
if _c310 then
_c311 = false
L = _c310.Stopped
U = L:Connect(function()
_c311 = true
end)
I = 0
while true do
y = not _c311
L = y
R = i
if y then
L = I < 5
end
i = R
if L then
I = I + task.wait(0.1)
end
if U then
U:Disconnect()
end
if u then
u:Disconnect()
end
Q = _c307
U = Q:FindFirstChild("HumanoidRootPart")
if U then
y = U.Position + (U.CFrame.RightVector * 2.5 - U.CFrame.LookVector * 2.5)
t = _c26:Create(_c308, TweenInfo.new((_c308.Position - y)["Magnitude"] / 200, Enum.EasingStyle.Linear), {["CFrame"] = CFrame.lookAt(y, U.Position)})
t:Play()
S = t.Completed
S:Wait()
end
_c308.Anchored = false
StandState.IsPerformingAction = false
R = StandState.IntendedState == "Attached"
Q = R
if R then
Q = not StandState.IsAttaching
end
if Q then
StandState.IsAttaching = true
task.spawn(function()
_c125(_c307)
end)
end
return
end
else
task.wait(1.5)
end
if u then
u:Disconnect()
end
Q = _c307
U = Q:FindFirstChild("HumanoidRootPart")
if U then
y = U.Position + (U.CFrame.RightVector * 2.5 - U.CFrame.LookVector * 2.5)
t = _c26:Create(_c308, TweenInfo.new((_c308.Position - y)["Magnitude"] / 200, Enum.EasingStyle.Linear), {["CFrame"] = CFrame.lookAt(y, U.Position)})
t:Play()
S = t.Completed
S:Wait()
end
_c308.Anchored = false
StandState.IsPerformingAction = false
R = StandState.IntendedState == "Attached"
Q = R
if R then
Q = not StandState.IsAttaching
end
if Q then
StandState.IsAttaching = true
task.spawn(function()
_c125(_c307)
end)
end
return
end
end
end
_c125 = function(_pa1)
local H, I, P, R, S, U, _c305, _c306, v, y
local _c300 = _pa1
local D = _c27.Character
local L = D
if not D then
D = _c27.CharacterAdded
L = (D:Wait())
end
local _c301 = L
local i = _c301
local _c302 = (i:WaitForChild("HumanoidRootPart"))
i = _c300
local _c303 = (i:WaitForChild("HumanoidRootPart"))
i = _c301
local J = (i:WaitForChild("Humanoid"))
StandState.OriginalCameraOcclusion = _c27.DevCameraOcclusionMode
_c27.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
J.PlatformStand = true
i = StandState.Conns
L = "Noclip"
local C = _c22.Stepped
i[L] = (C:Connect(function()
if not StandState.IsAttaching then
return
else
local p = {ipairs(_c301:GetDescendants())}
local e = p[2]
local L = p[1]
local D = p[3]
p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
if J:IsA("BasePart") then
J.CanCollide = false
end
end
return
end
end))
i = J:FindFirstChildOfClass("Animator")
C = i
i = not i
if i then
L = Instance.new("Animator")
C = L
L.Parent = J
end
local f = Instance.new("Animation")
f.AnimationId = "rbxassetid://89028642789375"
StandState.IdleTrack = (C:LoadAnimation(f))
StandState.IdleTrack.Priority = Enum.AnimationPriority.Action4
local M = Instance.new("Animation")
M.AnimationId = "rbxassetid://129715807085749"
StandState.MoveTrack = (C:LoadAnimation(M))
StandState.MoveTrack.Priority = Enum.AnimationPriority.Action4
i = StandState.MoveTrack
i:Play()
task.wait(0.05)
i = StandState.MoveTrack
i:AdjustSpeed(0)
StandState.MoveTrack.TimePosition = 0.58
i = math.max
local h = math.clamp(25 / i(StandState.RiseSpeed or 50, 10), 0.2, 5)
local A = 0
local _c304 = (RaycastParams.new())
_c304.FilterType = Enum.RaycastFilterType.Exclude
_c304.FilterDescendantsInstances = {_c301, _c300}
while true do
local r = i
local Q = StandState.IsAttaching
local V = Q
if Q then
V = A < h
end
i = r
if V then
Q = not _c300
r = i
V = Q
if not Q then
I = not _c303
Q = I
if not I then
Q = not _c303.Parent
end
V = Q
end
i = r
if V then
else
P = _c22.Heartbeat
P = A + P:Wait()
A = P
v = _c303
r = 1 - math.pow(1 - math.clamp(P / h, 0, 1), 3)
R = _c303.Position + (v.CFrame.RightVector * 2.5 - _c303.CFrame.LookVector * 2.5)
y = _c303.Position.Y - 3
H = workspace
S = (H:Raycast(_c303.Position, Vector3.new(0, -15, 0), _c304))
if S then
y = S.Position.Y
end
_c302.CFrame = CFrame.new((Vector3.new(R.X, y - 20 + (y + 5 - (y - 20)) * r, R.Z))) * _c303.CFrame.Rotation
end
end
if not StandState.IsAttaching then
return
else
_c118()
if StandState.Conns.Noclip then
V = StandState.Conns.Noclip
V:Disconnect()
StandState.Conns.Noclip = nil
end
I = _c301
I = {ipairs(I:GetDescendants())}
r = I[1]
Q = I[2]
U = I[3]
while true do
U, I = r(Q, U)
if not U then
break
end
if I:IsA("BasePart") then
I.CanCollide = true
end
end
V = StandState.MoveTrack
V:Stop()
V = StandState.IdleTrack
V:Play()
task.wait(0.05)
V = StandState.IdleTrack
V:AdjustSpeed(0)
StandState.IdleTrack.TimePosition = 0.7
_c305 = false
_c306 = nil
V = _c22.RenderStepped
_c306 = (V:Connect(function()
if not StandState.IsAttaching then
if _c306 then
_c306:Disconnect()
end
return
elseif StandState.IsPerformingAction then
return
else
local e, p
local L = not _c300
if _c300 then
p = not _c300.Parent
e = p
if not p then
p = not _c303
if _c303 then
p = not _c303.Parent
end
e = p
end
L = e
end
if L then
return
else
local B, u, w
_c302.AssemblyLinearVelocity = Vector3.zero
_c302.AssemblyAngularVelocity = Vector3.zero
e = false
L = _c300:FindFirstChild("Humanoid")
local D = L
local _bc2 = L
L = L
if _bc2 then
L = D.MoveDirection.Magnitude > 0
end
if L then
e = true
end
L = e
if e then
L = not _c305
end
if L then
_c305 = true
p = StandState.IdleTrack
p:Stop()
p = StandState.MoveTrack
p:Play()
p = StandState.MoveTrack
p:AdjustSpeed(0)
StandState.MoveTrack.TimePosition = 3.55
else
p = not e
if not e then
p = _c305
end
if p then
_c305 = false
w = StandState.MoveTrack
w:Stop()
w = StandState.IdleTrack
w:Play()
w = StandState.IdleTrack
w:AdjustSpeed(0)
StandState.IdleTrack.TimePosition = 0.7
end
end
if StandState.IsAuraActive then
local C = StandState.AuraCurrentEnemy
w = C
if C then
C = StandState.AuraCurrentEnemy
w = (C:FindFirstChild("HumanoidRootPart"))
end
if w then
w = StandState.AuraCurrentEnemy.HumanoidRootPart
_c302.CFrame = (CFrame.lookAt(w.Position + Vector3.new(0, -5, 0), w.Position))
else
C = tick() * 3
B = _c303.Position + Vector3.new(math.cos(C) * 7, 0, math.sin(C) * 7)
u = _c303.Position.Y - 3
local A = workspace
local h = A:Raycast(B, Vector3.new(0, -15, 0), _c304)
if h then
u = h.Position.Y
end
_c302.CFrame = (CFrame.lookAt(Vector3.new(B.X, u + 5 + math.sin(tick() * 1.5) * 0.6, B.Z), _c303.Position))
end
else
local f = _c303.Position + (_c303.CFrame.RightVector * 2.5 - _c303.CFrame.LookVector * 2.5)
local M = _c303.Position.Y - 3
B = workspace
u = B:Raycast(_c303.Position, Vector3.new(0, -15, 0), _c304)
if u then
M = u.Position.Y
end
_c302.CFrame = CFrame.new((Vector3.new(f.X, M + 5 + math.sin(tick() * 1.5) * 0.6, f.Z))) * _c303.CFrame.Rotation
end
return
end
end
end))
StandState.Conns.Render = _c306
return
end
end
end
_c126 = _sp_29
_c127 = function(_pa1, _pa2)
local w
local e = _pa1
local _c315 = _pa2
local i = _c315
local L = i:FindFirstChild("HumanoidRootPart")
local p = L
local _bc1 = not L
L = not L
if not _bc1 then
w = not e
if e then
w = not e:FindFirstChild("HumanoidRootPart")
end
L = w
end
if L then
return
else
w = _c27.Character
if not w then
return
else
local _c316 = (w:GetAttribute("Moveset"))
L = "Itadori"
local C = {["Service"] = "CursedStrikesService", ["MoveName"] = "Cursed Strikes", ["Delay"] = 0.55}
local f = "Gojo"
local M = {["Service"] = "RapidPunchesService", ["MoveName"] = "Rapid Punches", ["Delay"] = 0.55}
local B = "Choso"
local u = {["Service"] = "BloodEdgeService", ["MoveName"] = "Blood Edge", ["Delay"] = 0.55}
local A = "Todo"
local _c317 = ({[L] = C, [f] = M, [B] = u, [A] = {["Service"] = "SwiftKickService", ["MoveName"] = "Swift Kick", ["Delay"] = 1.5}, ["Mechamaru"] = {["Service"] = "BoostOnService", ["MoveName"] = "Boost On", ["Delay"] = 0.55}, ["Kurourushi"] = {["Service"] = "ChokeholdService", ["MoveName"] = "Chokehold", ["Delay"] = 0.55}, ["Yuta"] = {["Service"] = "SecondWindService", ["MoveName"] = "Second Wind", ["Delay"] = 0.55}})[_c316]
if not _c317 then
_c19:create_notification({["name"] = "Bring failed: '" .. tostring(_c316) .. "' is not supported!", ["duration"] = 3})
return
else
i = w:FindFirstChild("Moveset")
M = i
L = i
if i then
L = (M:FindFirstChild(_c317.MoveName))
end
local _c318 = L
if not _c318 then
_c19:create_notification({["name"] = "Move '" .. _c317.MoveName .. "' is currently on cooldown or missing!", ["duration"] = 3})
return
else
local _c319 = (w:FindFirstChild("HumanoidRootPart"))
if not _c319 then
return
else
StandState.IsPerformingAction = true
_c319.Anchored = true
local _c320 = e.HumanoidRootPart
i = _c22.RenderStepped
local h = (i:Connect(function()
local L = not _c320
if _c320 then
L = not _c320.Parent
end
if L then
return
else
_c319.CFrame = (CFrame.lookAt((_c320.CFrame * CFrame.new(0, 0, 1))["Position"], _c320.Position))
return
end
end))
task.wait(0.1)
pcall(function()
local e = _c23.Knit.Knit.Services[_c317.Service].RE.Activated
if _c316 == "Yuta" then
e:FireServer(_c318, nil)
else
e:FireServer(_c318)
end
end)
task.wait(_c317.Delay)
if h then
h:Disconnect()
end
local O = (RaycastParams.new())
O.FilterType = Enum.RaycastFilterType.Exclude
local V = {w, _c315}
if e.Parent then
table.insert(V, e.Parent)
end
O.FilterDescendantsInstances = V
local r = p.Position
local Q = (Vector3.new(0, 8, 0))
local U = 8
i = workspace
local I = (i:Raycast(r, Q, O))
if I then
U = (math.max(0, I.Position.Y - r.Y - 3.5))
end
local R = r + Vector3.new(0, U, 0)
_c319.CFrame = (CFrame.lookAt(R, R + p.CFrame.LookVector))
task.wait(0.5)
local t = p.Position + (p.CFrame.RightVector * 2.5 - p.CFrame.LookVector * 2.5)
local l = _c26:Create(_c319, TweenInfo.new((_c319.Position - t)["Magnitude"] / 200, Enum.EasingStyle.Linear), {["CFrame"] = CFrame.lookAt(t, p.Position)})
l:Play()
i = l.Completed
i:Wait()
_c319.Anchored = false
StandState.IsPerformingAction = false
local Tn = StandState.IntendedState == "Attached"
local P = Tn
if Tn then
P = not StandState.IsAttaching
end
if P then
StandState.IsAttaching = true
task.spawn(function()
_c125(_c315)
end)
end
return
end
end
end
end
end
end
_c128 = function()
StandState.Threads.Aura = (task.spawn(function()
local A, C, J, M, O, Q, R, U, V, _c312, _c313, _c314, f, h, i, r, u, w
while true do
local e = StandState.IsAuraActive
local L = e
if e then
L = StandState.IsAttaching
end
if L then
e = StandState.MainTarget
L = e
if e then
e = StandState.MainTarget
L = (e:FindFirstChild("HumanoidRootPart"))
end
_c312 = L
if not _c312 then
task.wait(0.1)
else
_c313 = {}
_c314 = 30
w = function(_pa1)
local e = _pa1
local D = _pa1 ~= StandState.MainTarget
local L = D
if D then
L = e ~= _c27.Character
end
if L then
D = (e:FindFirstChild("HumanoidRootPart"))
local p = (e:FindFirstChild("Humanoid"))
L = D
if D then
local w = p
if p then
w = p.Health > 0
end
L = w
end
if L then
if (D.Position - _c312.Position)["Magnitude"] <= _c314 then
table.insert(_c313, e)
end
end
end
end
M = {ipairs(_c21:GetPlayers())}
C = M[2]
f = M[3]
M = M[1]
while true do
f, u = M(C, f)
if not f then
break
end
if u.Character then
w(u.Character)
end
end
i = workspace
J = (i:FindFirstChild("Characters"))
if J then
u = {ipairs(J:GetChildren())}
M = u[3]
C = u[1]
f = u[2]
while true do
M, u = C(f, M)
if not M then
break
end
if u:IsA("Model") then
w(u)
end
end
end
if #_c313 > 0 then
u = {ipairs(_c313)}
C = u[1]
f = u[2]
M = u[3]
while true do
M, u = C(f, M)
if not M then
break
end
h = not StandState.IsAuraActive
A = h
if not h then
A = not StandState.IsAttaching
end
if A then
break
else
A = u
if u then
A = (u:FindFirstChild("HumanoidRootPart"))
end
if A then
StandState.AuraCurrentEnemy = u
task.wait(0.1)
O = 3
V = 1
r = false
h = 0
while true do
h = h + V
if not (r and h >= O or not r and h <= O) then
break
end
U = not StandState.IsAuraActive
Q = U
if not U then
R = not StandState.IsAttaching
U = R
if not R then
U = not u:FindFirstChild("HumanoidRootPart")
end
Q = U
end
if Q then
break
else
_c122()
task.wait(0.2)
end
end
end
end
end
StandState.AuraCurrentEnemy = nil
task.wait(0.2)
else
task.wait(0.1)
end
end
end
return
end
end))
end
_c129 = function(_pa1)
local _c321 = _pa1
local D = _c27.Character
local L = D
if not D then
D = _c27.CharacterAdded
L = (D:Wait())
end
local _c322 = L
local i = _c322
local _c323 = (i:WaitForChild("HumanoidRootPart"))
i = _c321
local _c324 = (i:WaitForChild("HumanoidRootPart"))
i = _c322
local J = (i:WaitForChild("Humanoid"))
StandState.OriginalCameraOcclusion = _c27.DevCameraOcclusionMode
_c27.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Invisicam
J.PlatformStand = true
i = StandState.Conns
L = "Noclip"
local C = _c22.Stepped
i[L] = (C:Connect(function()
if not StandState.IsAbusing then
return
else
local p = {ipairs(_c322:GetDescendants())}
local D = p[3]
local L = p[1]
local e = p[2]
p = L
while true do
local J
D, J = p(e, D)
if not D then
break
end
if J:IsA("BasePart") then
J.CanCollide = false
end
end
return
end
end))
_c323.CFrame = (CFrame.lookAt(_c324.Position + Vector3.new(0, -5, 0), _c324.Position))
_c118()
StandState.Threads.AbuseM1 = (task.spawn(function()
while StandState.IsAbusing do
_c122()
task.wait(0.1)
end
end))
local _c325 = nil
i = _c22.RenderStepped
_c325 = (i:Connect(function()
if not StandState.IsAbusing then
if _c325 then
_c325:Disconnect()
end
return
else
local L = not _c321
if _c321 then
local p = not _c321.Parent
local e = p
if not p then
p = not _c324
if _c324 then
p = not _c324.Parent
end
e = p
end
L = e
end
if L then
return
else
_c323.AssemblyLinearVelocity = Vector3.zero
_c323.AssemblyAngularVelocity = Vector3.zero
_c323.CFrame = (CFrame.lookAt(_c324.Position + Vector3.new(0, -5, 0), _c324.Position))
return
end
end
end))
StandState.Conns.Render = _c325
end
_c130 = _sp_33
if StandState.Threads.AutoSoda then
task.cancel(StandState.Threads.AutoSoda)
end
StandState.Threads.AutoSoda = (task.spawn(function()
local D, J, _bc2, i, p
while task.wait(1) do
local e = StandState.AutoSoda
local L = e
if e then
L = not StandState.IsGettingSoda
end
if L then
i = _c27.Character
e = i
L = i
if e then
L = (e:FindFirstChild("Humanoid"))
end
D = L
_bc2 = L
L = L
if _bc2 then
J = D.Health > 0
p = J
if J then
p = D.Health < 30
end
L = p
end
if L then
task.spawn(_c130)
end
end
end
end))
_sp_34 = "rbxassetid://83421804187475"
_sp_35 = "summon"
_c131 = {[_sp_34] = _sp_35, ["rbxassetid://130066562156553"] = "1", ["rbxassetid://129765136259554"] = "2", ["rbxassetid://18956314488"] = "3", ["rbxassetid://120433297149723"] = "4", ["rbxassetid://72270862303024"] = "bring", ["rbxassetid://117890102723144"] = "abuse"}
_c132 = function(_pa1)
local C, L, i
local e = _pa1
local D = nil
local _c328 = nil
local w = function(_pa1)
local _c329 = _pa1
if _c328 then
_c328:Disconnect()
end
local i = _c329.ChildAdded
_c328 = (i:Connect(function(_pa1)
local e = _pa1
local D = _pa1:IsA("Sound")
local L = D
if D then
L = e.Name == "Death"
end
if L then
local _c330 = _c131[e.SoundId]
if not _c330 then
return
else
local i, p
if _c330 == "summon" then
p = StandState.IntendedState ~= "Attached"
L = p
if p then
L = StandState.IntendedState ~= "Abusing"
end
if L then
if StandToggles.Attach then
i = StandToggles.Attach
i:set(true)
end
_c19:create_notification({["name"] = "Stand auto-summoned via sound!", ["duration"] = 2})
end
else
p = _c330 == "1"
L = p
if not p then
local J = _c330 == "2"
p = J
if not J then
local f = _c330 == "3"
J = f
if not f then
J = _c330 == "4"
end
p = J
end
L = p
end
if L then
p = StandState.IsAttaching
L = p
if p then
L = not StandState.IsPerformingAction
end
if L then
_c115("Sound Move", nil, function()
task.spawn(function()
_c126(_c330, _c329.Parent)
end)
end)
end
elseif _c330 == "bring" then
p = StandState.IsAttaching
L = p
if p then
L = not StandState.IsPerformingAction
end
if L then
local _c331 = (_c124(_c329.Parent, 100, 60))
if _c331 then
_c115("Sound Bring", nil, function()
task.spawn(function()
_c127(_c331, _c329.Parent)
end)
end)
end
end
elseif _c330 == "abuse" then
p = (_c124(_c329.Parent, 100, 60))
if p then
_c121(p.Name)
if StandToggles.Abuse then
i = StandToggles.Abuse
i:set(true)
end
_c19:create_notification({["name"] = "Stand abuse mode auto-triggered!", ["duration"] = 2})
end
end
end
return
end
else
return
end
end))
end
while StandState.IsMonitoringSound do
local J = (_c116(e))
if J then
i = J:FindFirstChild("HumanoidRootPart")
C = i
L = i
if C then
L = C ~= D
end
if L then
D = C
w(C)
end
end
task.wait(1)
end
if _c328 then
L = _c328
L:Disconnect()
end
end
_c133 = function(_pa1, _pa2)
local e = _pa1
local p = (string.lower(_pa2))
if string.sub(p, 1, 3) ~= ".s " then
return
else
local i
local w = (string.split(p, " "))
local J = w[2]
local _c326 = w[3]
local f = StandState.OriginalMasterName
local L = f
if f then
L = string.lower(e.Name) == string.lower(StandState.OriginalMasterName)
end
f = L
local M = StandState.CurrentMasterName
L = M
if M then
L = string.lower(e.Name) == string.lower(StandState.CurrentMasterName)
end
M = L
local B = J == "retrieve"
L = B
if B then
L = f
end
if L then
if _c116(StandState.OriginalMasterName) then
_c120(StandState.OriginalMasterName)
if StandToggles.Attach then
i = StandToggles.Attach
i:set(true)
end
end
return
elseif not M then
return
else
B = J == "bring"
L = B
if B then
L = _c326
end
if L then
local _c327 = (_c117(_c326))
local u = _c327
L = u
if u then
L = StandState.MainTarget
end
if L then
_c121(_c327.Name)
_c115("Chat Bring", nil, function()
task.spawn(function()
_c127(_c327, StandState.MainTarget)
end)
end)
end
else
B = J == "abuse"
L = B
if B then
L = _c326
end
if L then
B = (_c117(_c326))
if B then
_c121(B.Name)
if StandToggles.Abuse then
i = StandToggles.Abuse
i:set(true)
end
end
elseif J == "aura" then
if StandState.IsAttaching then
if StandToggles.Aura then
i = StandToggles.Aura
i:set(not StandState.IsAuraActive)
end
end
else
B = J == "givestand"
L = B
if B then
L = _c326
end
if L then
B = (_c117(_c326))
if B then
StandState.CurrentMasterName = B.Name
_c120(B.Name)
if StandToggles.Attach then
i = StandToggles.Attach
i:set(true)
end
end
else
B = J == "move"
L = B
if B then
L = _c326
end
if L then
local A = _c326 == "1"
B = A
if not A then
local O = _c326 == "2"
A = O
if not O then
local r = _c326 == "3"
O = r
if not r then
O = _c326 == "4"
end
A = O
end
B = A
end
L = B
if B then
L = StandState.IsAttaching
end
if L then
_c115("Chat Move", nil, function()
task.spawn(function()
_c126(_c326, StandState.MainTarget)
end)
end)
end
elseif J == "unsummon" then
if StandToggles.Attach then
i = StandToggles.Attach
i:set(false)
end
if StandToggles.Abuse then
i = StandToggles.Abuse
i:set(false)
end
if StandToggles.Aura then
i = StandToggles.Aura
i:set(false)
end
elseif J == "summon" then
if StandState.MainTarget then
if StandToggles.Attach then
i = StandToggles.Attach
i:set(true)
end
end
end
end
end
end
return
end
end
end
_sp_36 = function(_pa1)
local _c332 = _pa1
local i = _c332.Chatted
i:Connect(function(_pa1)
_c133(_c332, _pa1)
end)
end
_sp_41 = _c21
_sp_41 = {ipairs(_sp_41:GetPlayers())}
_sp_39 = _sp_41[2]
_sp_38 = _sp_41[1]
_sp_40 = _sp_41[3]
while true do
_sp_40, _sp_41 = _sp_38(_sp_39, _sp_40)
if not _sp_40 then
break
end
_sp_36(_sp_41)
end
_sp_37 = _c21.PlayerAdded
_sp_37:Connect(_sp_36)
StandState.Threads.Persistence = (task.spawn(function()
local A, B, C, D, L, M, _c333, _c334, e, f, i, u, w
while task.wait(0.5) do
if StandState.MainTargetName then
i = StandState.MainTarget
e = i
L = not i
if i then
w = not e.Parent
D = w
if not w then
f = e:FindFirstChild("HumanoidRootPart")
w = not f
if f then
M = e:FindFirstChild("Humanoid")
C = M
if M then
C = e.Humanoid.Health <= 0
end
w = C
end
D = w
end
L = D
end
if L then
_c333 = (_c116(StandState.MainTargetName))
w = _c333
L = w
if w then
C = _c333 ~= e
w = C
if C then
M = _c333
B = M:FindFirstChild("HumanoidRootPart")
C = B
if B then
u = _c333
A = u:FindFirstChild("Humanoid")
M = A
if A then
M = _c333.Humanoid.Health > 0
end
C = M
end
w = C
end
L = w
end
if L then
_c120(_c333.Name)
w = StandState.IntendedState == "Attached"
L = w
if not w then
L = StandState.IntendedState == "Aura"
end
if L then
_c123()
task.wait(0.1)
StandState.IsAttaching = true
if StandState.IntendedState == "Aura" then
StandState.IsAuraActive = true
_c128()
end
task.spawn(function()
_c125(_c333)
end)
end
end
end
end
if StandState.UtilTargetName then
i = StandState.UtilTarget
e = i
L = not i
if i then
w = not e.Parent
D = w
if not w then
C = not e:FindFirstChild("HumanoidRootPart")
w = C
if not C then
M = e:FindFirstChild("Humanoid")
C = M
if M then
C = e.Humanoid.Health <= 0
end
w = C
end
D = w
end
L = D
end
if L then
_c334 = (_c116(StandState.UtilTargetName))
w = _c334
L = w
if w then
C = _c334 ~= e
w = C
if C then
M = _c334
B = M:FindFirstChild("HumanoidRootPart")
C = B
if B then
u = _c334
A = u:FindFirstChild("Humanoid")
M = A
if A then
M = _c334.Humanoid.Health > 0
end
C = M
end
w = C
end
L = w
end
if L then
_c121(_c334.Name)
if StandState.IntendedState == "Abusing" then
_c123()
task.wait(0.1)
StandState.IsAbusing = true
task.spawn(function()
_c129(_c334)
end)
end
end
end
end
i = _c27.Character
e = i
L = i
if i then
L = (e:FindFirstChild("HumanoidRootPart"))
end
D = L
local p = StandState.Conns.Render
L = p
if p then
p = D
if D then
p = not StandState.IsPerformingAction
end
L = p
end
if L then
p = StandState.IntendedState == "Attached"
L = p
if not p then
L = StandState.IntendedState == "Aura"
end
if L then
p = StandState.MainTarget
L = p
if p then
p = StandState.MainTarget
L = (p:FindFirstChild("HumanoidRootPart"))
end
if L then
if (D.Position - StandState.MainTarget.HumanoidRootPart.Position)["Magnitude"] > 50 then
_c123()
task.wait(0.1)
StandState.IsAttaching = true
if StandState.IntendedState == "Aura" then
StandState.IsAuraActive = true
_c128()
end
task.spawn(function()
_c125(StandState.MainTarget)
end)
end
end
elseif StandState.IntendedState == "Abusing" then
p = StandState.UtilTarget
L = p
if p then
p = StandState.UtilTarget
L = (p:FindFirstChild("HumanoidRootPart"))
end
if L then
if (D.Position - StandState.UtilTarget.HumanoidRootPart.Position)["Magnitude"] > 50 then
_c123()
task.wait(0.1)
StandState.IsAbusing = true
task.spawn(function()
_c129(StandState.UtilTarget)
end)
end
end
end
end
end
end))
_G._c19, _G._c20, _G._c21, _G._c22, _G._c23, _G._c24, _G._c25, _G._c26, _G._c27, _G._c28, _G._c29 = _c19, _c20, _c21, _c22, _c23, _c24, _c25, _c26, _c27, _c28, _c29
_G.En, _G.Fn, _G._c100, _G._c101, _G._c111, _G._c125, _G._c143, _G._c159, _G._c55, _G._c65, _G._c91, _G._c97 = En, Fn, _c100, _c101, _c111, _c125, _c143, _c159, _c55, _c65, _c91, _c97
_G._sp_34, _G._sp_36, _G._sp_38, _G._sp_40, _G._sp_42, _G._sp_44, _G._sp_46, _G._sp_48, _G._sp_50, _G._sp_52, _G._sp_54, _G._sp_58, _G._sp_74 = _sp_34, _sp_36, _sp_38, _sp_40, _sp_42, _sp_44, _sp_46, _sp_48, _sp_50, _sp_52, _sp_54, _sp_58, _sp_74
local function _sedseInflate(raw)
local pos, bitbuf, bitcnt = 3, 0, 0
local function rb(n)
while bitcnt < n do bitbuf = bitbuf + (string.byte(raw, pos) or 0) * 2 ^ bitcnt; pos = pos + 1; bitcnt = bitcnt + 8 end
local m = 2 ^ n
local v = bitbuf % m
bitbuf = math.floor(bitbuf / m)
bitcnt = bitcnt - n
return v
end
local out, olen = {}, 0
local function emit(b) olen = olen + 1; out[olen] = string.char(b) end
local function build(lens, n)
local count = {}
for i = 0, 15 do count[i] = 0 end
for i = 0, n - 1 do local l = lens[i] or 0; if l > 0 then count[l] = count[l] + 1 end end
local nextc, code = {}, 0
count[0] = 0
for bits = 1, 15 do code = (code + count[bits - 1]) * 2; nextc[bits] = code end
local tbl = {}
for sym = 0, n - 1 do
local l = lens[sym] or 0
if l > 0 then local c = nextc[l]; nextc[l] = c + 1; tbl[l] = tbl[l] or {}; tbl[l][c] = sym end
end
return tbl
end
local function dec(tbl)
local code = 0
for len = 1, 15 do
code = code * 2 + rb(1)
local row = tbl[len]
if row then local sym = row[code]; if sym ~= nil then return sym end end
end
error("bad huffman code")
end
local lb = {3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258}
local le = {0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0}
local db = {1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577}
local de = {0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13}
local final = false
while not final do
final = rb(1) == 1
local bt = rb(2)
if bt == 0 then
local rem = bitcnt % 8
if rem > 0 then bitbuf = math.floor(bitbuf / 2 ^ rem); bitcnt = bitcnt - rem end
local len = rb(8) + rb(8) * 256
rb(16)
for _ = 1, len do emit(rb(8)) end
else
local lt, dt
if bt == 1 then
local ll, dl = {}, {}
for i = 0, 143 do ll[i] = 8 end
for i = 144, 255 do ll[i] = 9 end
for i = 256, 279 do ll[i] = 7 end
for i = 280, 287 do ll[i] = 8 end
for i = 0, 31 do dl[i] = 5 end
lt, dt = build(ll, 288), build(dl, 32)
elseif bt == 2 then
local hlit, hdist, hclen = rb(5) + 257, rb(5) + 1, rb(4) + 4
local order = {16,17,18,0,8,7,9,6,10,5,11,4,12,3,13,2,14,1,15}
local cl = {}
for i = 1, hclen do cl[order[i]] = rb(3) end
local clt = build(cl, 19)
local lens, i = {}, 0
while i < hlit + hdist do
local sym = dec(clt)
if sym < 16 then lens[i] = sym; i = i + 1
elseif sym == 16 then local prev = lens[i - 1] or 0; local rep = 3 + rb(2); for _ = 1, rep do lens[i] = prev; i = i + 1 end
elseif sym == 17 then local rep = 3 + rb(3); for _ = 1, rep do lens[i] = 0; i = i + 1 end
else local rep = 11 + rb(7); for _ = 1, rep do lens[i] = 0; i = i + 1 end end
end
local ll, dl = {}, {}
for j = 0, hlit - 1 do ll[j] = lens[j] or 0 end
for j = 0, hdist - 1 do dl[j] = lens[hlit + j] or 0 end
lt, dt = build(ll, hlit), build(dl, hdist)
else error("bad block") end
while true do
local sym = dec(lt)
if sym < 256 then emit(sym)
elseif sym == 256 then break
else
local li = sym - 256
local len = lb[li] + rb(le[li])
local di = dec(dt) + 1
local dist = db[di] + rb(de[di])
for _ = 1, len do emit(string.byte(out[olen - dist + 1])) end
end
end
end
end
return table.concat(out)
end
local function _sedseB64(s)
local alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local map = {}
for i = 1, #alpha do map[string.byte(alpha, i)] = i - 1 end
local out, acc, bits = {}, 0, 0
for i = 1, #s do
local b = string.byte(s, i)
if b == 61 then break end
local v = map[b]
if v then
acc = acc * 64 + v
bits = bits + 6
if bits >= 8 then bits = bits - 8; local p = 2 ^ bits; out[#out + 1] = string.char(math.floor(acc / p) % 256); acc = acc % p end
end
end
return table.concat(out)
end
local _sedseBlobs = {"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"}
for _si = 1, #_sedseBlobs do
pcall(function()
local src = _sedseInflate(_sedseB64(_sedseBlobs[_si]))
local fn = loadstring(src)
if fn then
if type(setfenv) == "function" then pcall(setfenv, fn, _G) end
fn()
end
end)
end
_c134 = {}
_c135 = nil
OctEl = {}
_OctSec = {}
OctLabels = {}
OctHandlers = {}
OctText = { locName = "", avatar = "" }
OctSelectedLocation = "Bowling"
OctConfigName = ""
OctSelectedConfig = ""
OctViewport = nil
OctCurrentTabName = ""
OctCurrentTabObj = nil
OctWindow = nil
Oct._lastRenderErr = nil
OctSlugMap = {}
function OctKey(tab, sec, name)
return tostring(tab) .. "::" .. tostring(sec) .. "::" .. tostring(name)
end
function OctOn(key, value)
local h = OctHandlers[key]
if not h then return end
local ok, err = pcall(h, value)
if not ok then
warn("[Sedse] handler error [" .. tostring(key) .. "]: " .. tostring(err))
end
end
function OctSet(key, value)
local el = OctEl[key]
if not el or not el.set then return false end
local ok, err = pcall(function() el:set(value) end)
if not ok then
warn("[Sedse] set error [" .. tostring(key) .. "]: " .. tostring(err))
return false
end
return true
end
function OctSetItems(key, items)
local el = OctEl[key]
if not el or not el.set_items then return false end
if type(items) ~= "table" then items = { "None" } end
local ok, err = pcall(function() el:set_items(items) end)
if not ok then
warn("[Sedse] set_items error [" .. tostring(key) .. "]: " .. tostring(err))
return false
end
return true
end
function OctGetToggleState(key)
local el = OctEl[key]
if not el then return nil end
local ok, val = pcall(function() return el:get_value() end)
if not ok then return nil end
if type(val) == "table" then return val.State == true end
return val == true
end
function OctUI_Init()
_c135 = _c19:window({ name = "Sedse JJS", Loading = true, Icon = "lucide:flame" })
OctWindow = _c135
_c134.win = _c135
_c134.window = _c135
end
function OctUI_Tab(name, icon)
OctCurrentTabName = name
OctCurrentTabObj = _c135:Tab({ name = name, icon = icon })
_c134[tostring(name):lower():gsub("[^%w]", "")] = OctCurrentTabObj
return OctCurrentTabObj
end
function OctUI_Section(tab, name, side, icon)
local props = { name = name, side = side or "left" }
if icon and icon ~= "" then props.icon = icon end
local s = OctCurrentTabObj:Section(props)
_OctSec[tostring(tab) .. "::" .. tostring(name)] = s
return s
end
function OctUI_Viewport(tab, name, side, height, distance, auto_rotate, rotate_speed)
local props = {
name = name, side = side or "right", height = height or 160,
distance = distance or 12, auto_rotate = auto_rotate and true or false,
rotate_speed = rotate_speed or 0,
}
local v = OctCurrentTabObj:ViewportSection(props)
_OctSec[tostring(tab) .. "::" .. tostring(name)] = v
OctViewport = v
Oct.preview = v
_c134.viewport = v
return v
end
function OctUI_GetSection(tab, sec)
local s = _OctSec[tostring(tab) .. "::" .. tostring(sec)]
if not s then
warn("[Sedse] missing section " .. tostring(tab) .. "::" .. tostring(sec))
end
return s
end
function OctUI_Toggle(tab, sec, name, default)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local api = s:Toggle({
name = name, default = default and true or false,
Callback = function(v) OctOn(key, v) end,
})
OctEl[key] = api
return api
end
function OctUI_Dropdown(tab, sec, name, items, default, multi)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local props = { name = name, items = items or {}, multi = multi and true or false }
if default ~= nil then props.default = default end
props.Callback = function(v) OctOn(key, v) end
local api = s:Dropdown(props)
OctEl[key] = api
return api
end
function OctUI_Slider(tab, sec, name, min, max, default, decimals)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local api = s:Slider({
name = name, min = min, max = max, default = default, decimals = decimals or 0,
Callback = function(v) OctOn(key, v) end,
})
OctEl[key] = api
return api
end
function OctUI_Keybind(tab, sec, name, default)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local api = s:Keybind({
name = name, default = default,
Callback = function(v) OctOn(key, v) end,
})
OctEl[key] = api
return api
end
function OctUI_Textbox(tab, sec, name, placeholder)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local api = s:Textbox({
name = name, Placeholder = placeholder or "",
Callback = function(v) OctOn(key, v) end,
})
OctEl[key] = api
return api
end
function OctUI_Button(tab, sec, name)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
s:Button({
name = name,
Callback = function() OctOn(key) end,
})
OctEl[key] = { key = key }
return OctEl[key]
end
function OctUI_Label(tab, sec, name)
local key = OctKey(tab, sec, name)
local s = OctUI_GetSection(tab, sec)
local api = s:Label({ name = name })
OctLabels[key] = api
OctEl[key] = api
return api
end
OctHttp = game:GetService("HttpService")
OctConfigFolder = "SedseJJS_Configs"
OctFlagsFile = "SedseJJS_SavedFlags.json"
OctAutoLoadFile = "SedseJJS_AutoLoad.json"
OctKillsConn = nil
OctAvatarLoading = false
function OctToKeyCode(v)
if v == nil then return nil end
if type(v) == "string" then
local ok, k = pcall(function() return Enum.KeyCode[v] end)
if ok then return k end
return nil
end
local ok, isEnum = pcall(function() return typeof(v) == "EnumItem" end)
if ok and isEnum then return v end
if type(v) == "table" and v.Name then
local ok2, k2 = pcall(function() return Enum.KeyCode[v.Name] end)
if ok2 then return k2 end
end
return nil
end
function OctKeyName(v)
if v == nil then return "Unknown" end
local ok, isEnum = pcall(function() return typeof(v) == "EnumItem" end)
if ok and isEnum then return v.Name end
if type(v) == "table" and v.Name then return tostring(v.Name) end
if type(v) == "string" then return v end
return "Unknown"
end
function OctFsAvailable()
return type(writefile) == "function" and type(readfile) == "function"
and type(isfile) == "function" and type(listfiles) == "function"
end
function OctEnsureConfigFolder()
if type(isfolder) == "function" and type(makefolder) == "function" then
local ok, exists = pcall(isfolder, OctConfigFolder)
if (not ok) or (not exists) then
pcall(makefolder, OctConfigFolder)
end
end
end
function OctConfigsList()
local out = {}
if not OctFsAvailable() then return out end
OctEnsureConfigFolder()
pcall(function()
local okFolder, exists = pcall(isfolder, OctConfigFolder)
if not okFolder or not exists then return end
for _, path in ipairs(listfiles(OctConfigFolder)) do
local name = string.match(tostring(path), "([^/\\]+)%.json$")
if name then table.insert(out, name) end
end
end)
table.sort(out)
return out
end
function OctRefreshConfigs()
local list = OctConfigsList()
local items = { "None" }
for _, n in ipairs(list) do table.insert(items, n) end
OctSetItems("Config::Config Manager::Saved Configs", items)
OctSetItems("Config::Auto Load::Auto Load Config", items)
end
function OctBuildConfigTable()
local t = {}
t.MiscStateFlight = {
BaseSpeed = tonumber(MiscStateFlight.BaseSpeed) or 150,
IsFlying = MiscStateFlight.IsFlying == true,
Keybind = OctKeyName(MiscStateFlight.Keybind),
SprintSpeed = tonumber(MiscStateFlight.SprintSpeed) or 300,
MaxFOV = tonumber(MiscStateFlight.MaxFOV) or 120,
}
t.LockSettings = {
TargetPart = _c36.TargetPart or "HumanoidRootPart",
Method = _c36.Method or "Camera",
ESPEnabled = _c36.ESPEnabled == true,
SideOffset = tonumber(_c36.SideOffset) or 1.75,
Sticky = _c36.Sticky == true,
Smoothness = tonumber(_c36.Smoothness) or 0,
TargetMode = _c36.TargetMode or "Closest",
}
t.MiscState = {
IsInvisible = MiscState.IsInvisible == true,
InfiniteDashActive = MiscState.InfiniteDashActive == true,
NoclipDomain = MiscState.NoclipDomain == true,
InfiniteParkour = MiscState.InfiniteParkour == true,
ExtraEmotesActive = MiscState.ExtraEmotesActive == true,
}
t.BlockBreakState = {
Enabled = BlockBreakState.Enabled == true,
Radius = tonumber(BlockBreakState.Radius) or 4.5,
CurveStrength = tonumber(BlockBreakState.CurveStrength) or 8,
LockBehind = BlockBreakState.LockBehind == true,
Duration = tonumber(BlockBreakState.Duration) or 0.35,
Distance = tonumber(BlockBreakState.Distance) or 15,
CooldownEnabled = BlockBreakState.CooldownEnabled == true,
CooldownTime = tonumber(BlockBreakState.CooldownTime) or 3,
BlockOnlyLocked = BlockBreakState.BlockOnlyLocked == true,
AutoM1 = BlockBreakState.AutoM1 == true,
AutoPunishEnabled = BlockBreakState.AutoPunishEnabled == true,
AutoPunishDistance = tonumber(BlockBreakState.AutoPunishDistance) or 15,
AutoPunishAngle = tonumber(BlockBreakState.AutoPunishAngle) or 45,
}
t.DashAssistState = {
Enabled = DashAssistState.Enabled == true,
CameraLock = DashAssistState.CameraLock == true,
BehindDistance = tonumber(DashAssistState.BehindDistance) or 5,
CurveStrength = tonumber(DashAssistState.CurveStrength) or 10,
FlightDuration = tonumber(DashAssistState.FlightDuration) or 0.42,
DetectionRange = tonumber(DashAssistState.DetectionRange) or 60,
Keybind = OctKeyName(DashAssistState.Keybind),
LockDuration = tonumber(DashAssistState.LockDuration) or 0.35,
ArchHeight = tonumber(DashAssistState.ArchHeight) or 3,
OnlyIfFacing = DashAssistState.OnlyIfFacing == true,
PunishEnabled = DashAssistState.PunishEnabled == true,
PunishDelay = tonumber(DashAssistState.PunishDelay) or 0.15,
}
t.BFSettings = {
DashEasingStyle = _c34.DashEasingStyle or "Cubic",
CameraLockEnabled = _c34.CameraLockEnabled == true,
DashEasingDirection = _c34.DashEasingDirection or "Out",
Keybind = OctKeyName(_c34.Keybind),
FireDelay = tonumber(_c34.FireDelay) or 0.2,
DashDuration = tonumber(_c34.DashDuration or _c34.Duration) or 0.35,
LockTime = tonumber(_c34.LockTime) or 0.1,
DashDistance = tonumber(_c34.DashDistance or _c34.Range) or 15,
}
t.AutoBlockState = {
Enabled = AutoBlockState.Enabled == true,
BlockOnlyLocked = AutoBlockState.BlockOnlyLocked == true,
BlockOnlyAhead = AutoBlockState.BlockOnlyAhead == true,
AheadAngle = tonumber(AutoBlockState.AheadAngle) or 75,
BlockSelected = AutoBlockState.BlockSelected == true,
SelectedPlayer = AutoBlockState.SelectedPlayer or "",
DetectionDistance = tonumber(AutoBlockState.DetectionDistance) or 50,
}
t.BlackFlashState = {
Enabled = BlackFlashState.Enabled == true,
InputMode = BlackFlashState.InputMode or "Both",
}
t.CharState = {
HitboxExpander = CharState.HitboxExpander == true,
KnockbackForce = tonumber(CharState.KnockbackForce) or 40,
KnockbackMulti = CharState.KnockbackMulti == true,
AntiStun = CharState.AntiStun == true,
HitboxSize = tonumber(CharState.HitboxSize) or 15,
AntiStunTarget = CharState.AntiStunTarget or "All",
SilentAnim = CharState.SilentAnim == true,
AntiRagdoll = CharState.AntiRagdoll == true,
AntiStunMode = CharState.AntiStunMode or "Legit",
DashMultiplierEnabled = CharState.DashMultiplierEnabled == true,
DashMultiplierValue = tonumber(CharState.DashMultiplierValue) or 5,
}
t.SpecialsState = {
TodoAutoPerfectClap = SpecialsState.TodoAutoPerfectClap == true,
YutaBF = SpecialsState.YutaBF == true,
AutoWCS = SpecialsState.AutoWCS == true,
GarudaDelay = tonumber(SpecialsState.GarudaDelay) or 1,
TodoBF = SpecialsState.TodoBF == true,
NaoyaDashActive = SpecialsState.NaoyaDashActive == true,
AutoDomain = SpecialsState.AutoDomain == true,
AutoBodyRepel = SpecialsState.AutoBodyRepel == true,
NanamiRatio = SpecialsState.NanamiRatio == true,
GarudaRebound = SpecialsState.GarudaRebound == true,
MahitoBF = SpecialsState.MahitoBF == true,
HiguQTE = SpecialsState.HiguQTE == true,
HeianSukunaBF = SpecialsState.HeianSukunaBF == true,
FeverCrusher = SpecialsState.FeverCrusher == true,
CleaveDelay = tonumber(SpecialsState.CleaveDelay) or 0.2,
AutoDoorHakari = SpecialsState.AutoDoorHakari == true,
}
t.ESPState = {
NameEnabled = ESPState.NameEnabled == true,
ChamsEnabled = ESPState.ChamsEnabled == true,
ItemsEnabled = ESPState.ItemsEnabled == true,
CharacterEnabled = ESPState.CharacterEnabled == true,
}
t.ABSettings = {
MoveBlockEnabled = _c35.MoveBlockEnabled == true,
MoveDetectionRange = tonumber(_c35.MoveDetectionRange) or 12,
ProjectileRange = tonumber(_c35.ProjectileRange) or 25,
ProjectileBlockEnabled = _c35.ProjectileBlockEnabled == true,
BlockDuration = tonumber(_c35.BlockDuration) or 0.5,
MinDistance = tonumber(_c35.MinDistance) or 3.65,
MaxDistance = tonumber(_c35.MaxDistance) or 50,
ProjectileFacingThreshold = tonumber(_c35.ProjectileFacingThreshold) or 0.5,
BlockWhileAttacking = _c35.BlockWhileAttacking == true,
ProjectileFacingCheck = _c35.ProjectileFacingCheck == true,
FacingAngleThreshold = tonumber(_c35.FacingAngleThreshold) or 0.7,
CooldownTime = tonumber(_c35.CooldownTime) or 0.001,
AheadThreshold = tonumber(_c35.AheadThreshold) or 0.25,
}
t.LockState = {
Enabled = LockState.Enabled == true,
MobileButtonEnabled = LockState.MobileButtonEnabled == true,
}
t.AutoCounterState = {
Enabled = AutoCounterState.Enabled == true,
OnlyLocked = AutoCounterState.OnlyLocked == true,
OnlySelected = AutoCounterState.OnlySelected == true,
SelectedPlayer = AutoCounterState.SelectedPlayer or "",
OnlyAhead = AutoCounterState.OnlyAhead == true,
AheadAngle = tonumber(AutoCounterState.AheadAngle) or 75,
Distance = tonumber(AutoCounterState.Distance) or 20,
}
t.TargetState = {
SelectedPlayer = TargetState.SelectedPlayer or "",
OffsetX = tonumber(TargetState.OffsetX) or 0,
OffsetY = tonumber(TargetState.OffsetY) or 0,
OffsetZ = tonumber(TargetState.OffsetZ) or 5,
OrbitSpeed = tonumber(TargetState.OrbitSpeed) or 2,
OrbitRadius = tonumber(TargetState.OrbitRadius) or 6,
OrbitHeight = tonumber(TargetState.OrbitHeight) or 0,
Smoothing = tonumber(TargetState.Smoothing) or 0,
AutoAttachRange = tonumber(TargetState.AutoAttachRange) or 30,
AvoidBehind = tonumber(TargetState.AvoidBehind) or 5.5,
PredictStrength = tonumber(TargetState.PredictStrength) or 0.12,
Predict = TargetState.Predict == true,
IncludeNPCs = TargetState.IncludeNPCs == true,
AvoidAttacks = TargetState.AvoidAttacks == true,
Orbit = TargetState.Orbit == true,
ESP = TargetState.ESP == true,
Spectate = TargetState.Spectate == true,
AutoAttach = TargetState.AutoAttach == true,
Keybind = OctKeyName(TargetState.Keybind),
}
t.AutoKillState = {
ExcludeDomains = AutoKillState.ExcludeDomains == true,
ExcludePlayersToggle = AutoKillState.ExcludePlayersToggle == true,
ExcludedPlayers = AutoKillState.ExcludedPlayers or {},
GojoMode = AutoKillState.GojoMode or "Teleport to low hp player first",
GojoStayTime = tonumber(AutoKillState.GojoStayTime) or 0.05,
}
return t
end
function OctApplyToUI(key, value)
if value == nil then return end
OctSet(key, value)
end
function OctApplyConfig(data)
if type(data) ~= "table" then return end
IsLoadingConfig = true
_G.IsLoadingConfig = true
local ok, err = pcall(function()
local d = data
if type(d.BFSettings) == "table" then
local b = d.BFSettings
if b.DashEasingStyle then BFSettings.DashEasingStyle = b.DashEasingStyle end
if b.CameraLockEnabled ~= nil then BFSettings.CameraLockEnabled = b.CameraLockEnabled == true end
if b.DashEasingDirection then BFSettings.DashEasingDirection = b.DashEasingDirection end
if b.Keybind then local k = OctToKeyCode(b.Keybind); if k then BFSettings.Keybind = k end end
BFSettings.FireDelay = tonumber(b.FireDelay) or BFSettings.FireDelay
BFSettings.DashDuration = tonumber(b.DashDuration or b.Duration) or BFSettings.DashDuration
BFSettings.LockTime = tonumber(b.LockTime) or BFSettings.LockTime
BFSettings.DashDistance = tonumber(b.DashDistance or b.Range) or BFSettings.DashDistance
BFSettings.Range = BFSettings.DashDistance
BFSettings.Duration = BFSettings.DashDuration
BFSettings.Radius = tonumber(b.Radius) or BFSettings.Radius
BFSettings.CurveStrength = tonumber(b.CurveStrength) or BFSettings.CurveStrength
OctApplyToUI("Blackflash::Black Flash Chain::Lock camera during dash", BFSettings.CameraLockEnabled)
OctApplyToUI("Blackflash::config::max distance", BFSettings.DashDistance)
OctApplyToUI("Blackflash::config::bf fire delay", BFSettings.FireDelay)
OctApplyToUI("Blackflash::config::Dash duration", BFSettings.DashDuration)
OctApplyToUI("Blackflash::config::lock time after dash", BFSettings.LockTime)
OctApplyToUI("Blackflash::config::Easing style", BFSettings.DashEasingStyle)
OctApplyToUI("Blackflash::config::Easing direction", BFSettings.DashEasingDirection)
OctApplyToUI("Blackflash::Black Flash Chain::Manual dash keybind", BFSettings.Keybind)
end
if type(d.BlackFlashState) == "table" then
if d.BlackFlashState.Enabled ~= nil then BlackFlashState.Enabled = d.BlackFlashState.Enabled == true end
if d.BlackFlashState.InputMode then BlackFlashState.InputMode = d.BlackFlashState.InputMode end
OctApplyToUI("Blackflash::Black Flash Chain::Enable blackflash chain", BlackFlashState.Enabled)
OctApplyToUI("Blackflash::Black Flash Chain::Input Mode", BlackFlashState.InputMode)
end
if type(d.AutoBlockState) == "table" then
local a = d.AutoBlockState
if a.Enabled ~= nil then AutoBlockState.Enabled = a.Enabled == true end
if a.BlockOnlyLocked ~= nil then AutoBlockState.BlockOnlyLocked = a.BlockOnlyLocked == true end
if a.BlockOnlyAhead ~= nil then AutoBlockState.BlockOnlyAhead = a.BlockOnlyAhead == true end
if a.AheadAngle ~= nil then AutoBlockState.AheadAngle = tonumber(a.AheadAngle) or 75 end
if a.BlockSelected ~= nil then AutoBlockState.BlockSelected = a.BlockSelected == true end
if a.SelectedPlayer ~= nil then AutoBlockState.SelectedPlayer = a.SelectedPlayer end
if a.DetectionDistance ~= nil then AutoBlockState.DetectionDistance = tonumber(a.DetectionDistance) or 50 end
_c35.Enabled = AutoBlockState.Enabled
OctApplyToUI("Auto Block::Auto Block V2::Enable Auto Block", AutoBlockState.Enabled)
OctApplyToUI("Auto Block::Auto Block V2::Block Only Locked Target", AutoBlockState.BlockOnlyLocked)
OctApplyToUI("Auto Block::Auto Block V2::Block Only Ahead", AutoBlockState.BlockOnlyAhead)
OctApplyToUI("Auto Block::Auto Block V2::Block Ahead Angle (Degrees)", AutoBlockState.AheadAngle)
OctApplyToUI("Auto Block::Auto Block V2::Block Selected Player", AutoBlockState.BlockSelected)
OctApplyToUI("Auto Block::Auto Block V2::Detection Distance", AutoBlockState.DetectionDistance)
end
if type(d.ABSettings) == "table" then
local a = d.ABSettings
for _, k in ipairs({ "MoveBlockEnabled", "MoveDetectionRange", "ProjectileRange", "ProjectileBlockEnabled",
"BlockDuration", "MinDistance", "MaxDistance", "ProjectileFacingThreshold", "BlockWhileAttacking",
"ProjectileFacingCheck", "FacingAngleThreshold", "CooldownTime", "AheadThreshold" }) do
if a[k] ~= nil then _c35[k] = a[k] end
end
if tonumber(_c35.MaxDistance) then
AutoBlockState.DetectionDistance = tonumber(_c35.MaxDistance)
OctApplyToUI("Auto Block::Auto Block V2::Detection Distance", _c35.MaxDistance)
end
if tonumber(_c35.AheadThreshold) then
local ang = math.deg(math.acos(math.clamp(tonumber(_c35.AheadThreshold) or 0.25, -1, 1)))
AutoBlockState.AheadAngle = ang
OctApplyToUI("Auto Block::Auto Block V2::Block Ahead Angle (Degrees)", ang)
end
if d.AutoBlockState == nil and (a.Enabled ~= nil or a.MoveBlockEnabled ~= nil or a.ProjectileBlockEnabled ~= nil) then
local en = (a.Enabled == true) or (a.MoveBlockEnabled == true) or (a.ProjectileBlockEnabled == true)
AutoBlockState.Enabled = en
OctApplyToUI("Auto Block::Auto Block V2::Enable Auto Block", en)
end
end
if type(d.LockSettings) == "table" then
local l = d.LockSettings
for _, k in ipairs({ "TargetPart", "Method", "TargetMode", "SideOffset", "Smoothness", "Sticky", "ESPEnabled" }) do
if l[k] ~= nil then _c36[k] = l[k] end
end
if l.ZoomDistance ~= nil then LockState.ZoomDistance = tonumber(l.ZoomDistance) or 10 end
OctApplyToUI("Lock::Target Lock::Lock ESP", _c36.ESPEnabled == true)
OctApplyToUI("Lock::Target Lock::Sticky Target (Until Dead)", _c36.Sticky == true)
OctApplyToUI("Lock::Target Lock::Method", _c36.Method)
OctApplyToUI("Lock::Target Lock::Target Mode", _c36.TargetMode)
OctApplyToUI("Lock::Target Lock::Target Part", _c36.TargetPart)
OctApplyToUI("Lock::Target Lock::Smoothness", _c36.Smoothness)
OctApplyToUI("Lock::Target Lock::Camera Side Offset", _c36.SideOffset)
end
if type(d.LockState) == "table" then
if d.LockState.Enabled ~= nil then LockState.Enabled = d.LockState.Enabled == true end
if d.LockState.MobileButtonEnabled ~= nil then LockState.MobileButtonEnabled = d.LockState.MobileButtonEnabled == true end
OctApplyToUI("Lock::Target Lock::Enable Lock", LockState.Enabled)
OctApplyToUI("Lock::Target Lock::Mobile Lock Button", LockState.MobileButtonEnabled)
end
if type(d.BlockBreakState) == "table" then
local b = d.BlockBreakState
for _, k in ipairs({ "Enabled", "Radius", "CurveStrength", "LockBehind", "Duration", "Distance", "CooldownEnabled",
"CooldownTime", "BlockOnlyLocked", "AutoM1", "AutoPunishEnabled", "AutoPunishDistance", "AutoPunishAngle" }) do
if b[k] ~= nil then BlockBreakState[k] = b[k] end
end
OctApplyToUI("Block Break::Block Break::Enable Block Break", BlockBreakState.Enabled == true)
OctApplyToUI("Block Break::Block Break::Lock Behind Enemy", BlockBreakState.LockBehind == true)
OctApplyToUI("Block Break::Block Break::Block Break Cooldown", BlockBreakState.CooldownEnabled == true)
OctApplyToUI("Block Break::Block Break::Block Break Only Locked Target", BlockBreakState.BlockOnlyLocked == true)
OctApplyToUI("Block Break::Block Break::do 2 m1", BlockBreakState.AutoM1 == true)
OctApplyToUI("Block Break::Config::Cooldown Time (s)", tonumber(BlockBreakState.CooldownTime) or 3)
OctApplyToUI("Block Break::Config::BB Detection Distance", tonumber(BlockBreakState.Distance) or 15)
OctApplyToUI("Block Break::Config::Behind Radius", tonumber(BlockBreakState.Radius) or 4.5)
OctApplyToUI("Block Break::Config::Dash Duration (s)", tonumber(BlockBreakState.Duration) or 0.35)
OctApplyToUI("Block Break::Config::BB Curve Strength", tonumber(BlockBreakState.CurveStrength) or 8)
OctApplyToUI("Block Break::Auto Punish::Enable Auto Punish", BlockBreakState.AutoPunishEnabled == true)
OctApplyToUI("Block Break::Auto Punish::Punish Distance", tonumber(BlockBreakState.AutoPunishDistance) or 15)
OctApplyToUI("Block Break::Auto Punish::Punish Angle (Degrees)", tonumber(BlockBreakState.AutoPunishAngle) or 45)
end
if type(d.DashAssistState) == "table" then
local a = d.DashAssistState
for _, k in ipairs({ "Enabled", "CameraLock", "BehindDistance", "CurveStrength", "FlightDuration", "DetectionRange",
"LockDuration", "ArchHeight", "OnlyIfFacing", "PunishEnabled", "PunishDelay" }) do
if a[k] ~= nil then DashAssistState[k] = a[k] end
end
if a.Keybind ~= nil then local k = OctToKeyCode(a.Keybind); if k then DashAssistState.Keybind = k end end
OctApplyToUI("Dash Assist::Side Dash Assist::Enable Side Dash Assist", DashAssistState.Enabled == true)
OctApplyToUI("Dash Assist::Side Dash Assist::Lock Camera On Enemy", DashAssistState.CameraLock == true)
OctApplyToUI("Dash Assist::Side Dash Assist::Dash Only If Facing Front", DashAssistState.OnlyIfFacing == true)
OctApplyToUI("Dash Assist::Side Dash Assist::Punish After Dash (Auto M1)", DashAssistState.PunishEnabled == true)
OctApplyToUI("Dash Assist::Side Dash Assist::Dash Keybind", DashAssistState.Keybind)
OctApplyToUI("Dash Assist::Side Dash Assist::Detection Range", tonumber(DashAssistState.DetectionRange) or 60)
OctApplyToUI("Dash Assist::Side Dash Assist::Behind Distance", tonumber(DashAssistState.BehindDistance) or 5)
OctApplyToUI("Dash Assist::Side Dash Assist::Flight Duration", tonumber(DashAssistState.FlightDuration) or 0.42)
OctApplyToUI("Dash Assist::Settings::Curve Strength", tonumber(DashAssistState.CurveStrength) or 10)
OctApplyToUI("Dash Assist::Settings::Arch Height", tonumber(DashAssistState.ArchHeight) or 3)
OctApplyToUI("Dash Assist::Settings::Punish Delay", tonumber(DashAssistState.PunishDelay) or 0.15)
OctApplyToUI("Dash Assist::Settings::Lock Duration", tonumber(DashAssistState.LockDuration) or 0.35)
end
if type(d.CharState) == "table" then
local c = d.CharState
for _, k in ipairs({ "SilentAnim", "AntiRagdoll", "HitboxExpander", "HitboxSize", "KnockbackMulti",
"KnockbackForce", "AntiStun", "AntiStunTarget", "AntiStunMode", "DashMultiplierEnabled", "DashMultiplierValue" }) do
if c[k] ~= nil then CharState[k] = c[k] end
end
OctApplyToUI("Character::Modifiers::Silent Animations", CharState.SilentAnim == true)
OctApplyToUI("Character::Modifiers::Anti-Ragdoll", CharState.AntiRagdoll == true)
OctApplyToUI("Character::Modifiers::Hitbox Expander", CharState.HitboxExpander == true)
OctApplyToUI("Character::Modifiers::Hitbox Size", tonumber(CharState.HitboxSize) or 15)
OctApplyToUI("Character::Modifiers::Enable Dash Multiplier", CharState.DashMultiplierEnabled == true)
OctApplyToUI("Character::Modifiers::Dash Multiplier Value", tonumber(CharState.DashMultiplierValue) or 5)
OctApplyToUI("Character::Modifiers::Knockback Multiplier", CharState.KnockbackMulti == true)
OctApplyToUI("Character::Modifiers::Knockback Force", tostring(tonumber(CharState.KnockbackForce) or 40))
OctApplyToUI("Character::Modifiers::Anti-Stun Target", CharState.AntiStunTarget or "All")
OctApplyToUI("Character::Modifiers::Anti-Stun Mode", CharState.AntiStunMode or "Legit")
OctApplyToUI("Character::Modifiers::Anti-Stun / Knockback", CharState.AntiStun == true)
end
if type(d.SpecialsState) == "table" then
local s = d.SpecialsState
for _, k in ipairs({ "TodoAutoPerfectClap", "YutaBF", "AutoWCS", "GarudaDelay", "TodoBF", "NaoyaDashActive",
"AutoDomain", "AutoBodyRepel", "NanamiRatio", "GarudaRebound", "MahitoBF", "HiguQTE", "HeianSukunaBF",
"FeverCrusher", "CleaveDelay", "AutoDoorHakari", "TodoBringTarget" }) do
if s[k] ~= nil then SpecialsState[k] = s[k] end
end
OctApplyToUI("Character Specials::Nanami::Auto Ratio", SpecialsState.NanamiRatio == true)
OctApplyToUI("Character Specials::Todo::Auto Perfect Clap", SpecialsState.TodoAutoPerfectClap == true)
if type(SpecialsState.TodoBringTarget) == "string" then
OctApplyToUI("Character Specials::Todo::Todo Bring Target", SpecialsState.TodoBringTarget)
end
OctApplyToUI("Character Specials::Yuki::Garuda Rebound", SpecialsState.GarudaRebound == true)
OctApplyToUI("Character Specials::Yuki::Garuda Delay", tonumber(SpecialsState.GarudaDelay) or 1)
OctApplyToUI("Character Specials::Yuji::Auto WCS", SpecialsState.AutoWCS == true)
OctApplyToUI("Character Specials::Naoya::Naoya Infinite Front Dash", SpecialsState.NaoyaDashActive == true)
OctApplyToUI("Character Specials::Higuruma::Auto QTE (Final Judgement)", SpecialsState.HiguQTE == true)
OctApplyToUI("Character Specials::Higuruma::Auto Vote (Domain)", SpecialsState.AutoDomain == true)
OctApplyToUI("Character Specials::Hakari::Auto Door - Hakari", SpecialsState.AutoDoorHakari == true)
OctApplyToUI("Character Specials::Hakari::Fever Crusher", SpecialsState.FeverCrusher == true)
OctApplyToUI("Character Specials::Mahito::Auto Body Repel", SpecialsState.AutoBodyRepel == true)
OctApplyToUI("Character Specials::Auto Blackflashes::Heian Sukuna Blackflash", SpecialsState.HeianSukunaBF == true)
OctApplyToUI("Character Specials::Auto Blackflashes::Heian Cleave Delay", tonumber(SpecialsState.CleaveDelay) or 0.2)
OctApplyToUI("Character Specials::Auto Blackflashes::Mahito Blackflash", SpecialsState.MahitoBF == true)
OctApplyToUI("Character Specials::Auto Blackflashes::Todo Blackflash", SpecialsState.TodoBF == true)
OctApplyToUI("Character Specials::Auto Blackflashes::Yuta Blackflash", SpecialsState.YutaBF == true)
end
if type(d.ESPState) == "table" then
local e = d.ESPState
for _, k in ipairs({ "NameEnabled", "ChamsEnabled", "ItemsEnabled", "CharacterEnabled" }) do
if e[k] ~= nil then ESPState[k] = e[k] end
end
OctApplyToUI("Visuals::ESP Controls::Player Chams", ESPState.ChamsEnabled == true)
OctApplyToUI("Visuals::ESP Controls::Player Name ESP", ESPState.NameEnabled == true)
OctApplyToUI("Visuals::ESP Controls::Character ESP", ESPState.CharacterEnabled == true)
OctApplyToUI("Visuals::Items::Item ESP", ESPState.ItemsEnabled == true)
end
if type(d.MiscState) == "table" then
local m = d.MiscState
for _, k in ipairs({ "IsInvisible", "NoclipDomain", "InfiniteParkour", "InfiniteDashActive", "ExtraEmotesActive" }) do
if m[k] ~= nil then MiscState[k] = m[k] end
end
OctApplyToUI("Misc::Misc::Invisible", MiscState.IsInvisible == true)
OctApplyToUI("Misc::Misc::Infinite Dash", MiscState.InfiniteDashActive == true)
OctApplyToUI("Misc::Misc::Unlock Extra Emote Slot", MiscState.ExtraEmotesActive == true)
OctApplyToUI("Misc::Misc::Noclip Domain", MiscState.NoclipDomain == true)
OctApplyToUI("Misc::Misc::Infinite Parkour", MiscState.InfiniteParkour == true)
end
if type(d.MiscStateFlight) == "table" then
local f = d.MiscStateFlight
if f.BaseSpeed ~= nil then MiscStateFlight.BaseSpeed = tonumber(f.BaseSpeed) or 150 end
if f.SprintSpeed ~= nil then MiscStateFlight.SprintSpeed = tonumber(f.SprintSpeed) or 300 end
if f.MaxFOV ~= nil then MiscStateFlight.MaxFOV = tonumber(f.MaxFOV) or 120 end
if f.Keybind ~= nil then local k = OctToKeyCode(f.Keybind); if k then MiscStateFlight.Keybind = k end end
OctApplyToUI("Misc::Movement::Base Speed", MiscStateFlight.BaseSpeed)
OctApplyToUI("Misc::Movement::Boost Speed (Shift)", MiscStateFlight.SprintSpeed)
OctApplyToUI("Misc::Movement::Max FOV", MiscStateFlight.MaxFOV)
OctApplyToUI("Misc::Movement::Flight Keybind", MiscStateFlight.Keybind)
if f.IsFlying ~= nil then
local want = f.IsFlying == true
if want ~= (MiscStateFlight.IsFlying == true) then
OctApplyToUI("Misc::Movement::Flight", want)
end
end
end
if type(d.AutoCounterState) == "table" then
local a = d.AutoCounterState
if a.Enabled ~= nil then AutoCounterState.Enabled = a.Enabled == true end
if a.OnlyLocked ~= nil then AutoCounterState.OnlyLocked = a.OnlyLocked == true end
if a.OnlySelected ~= nil then AutoCounterState.OnlySelected = a.OnlySelected == true end
if a.SelectedPlayer ~= nil then AutoCounterState.SelectedPlayer = a.SelectedPlayer end
if a.OnlyAhead ~= nil then AutoCounterState.OnlyAhead = a.OnlyAhead == true end
if a.AheadAngle ~= nil then AutoCounterState.AheadAngle = tonumber(a.AheadAngle) or 75 end
if a.Distance ~= nil then AutoCounterState.Distance = tonumber(a.Distance) or 20 end
OctApplyToUI("Auto Block::Auto Counter::Enable Auto Counter", AutoCounterState.Enabled == true)
OctApplyToUI("Auto Block::Auto Counter::Counter Only Locked Target", AutoCounterState.OnlyLocked == true)
OctApplyToUI("Auto Block::Auto Counter::Counter Only Selected Player", AutoCounterState.OnlySelected == true)
OctApplyToUI("Auto Block::Auto Counter::Counter Only Ahead", AutoCounterState.OnlyAhead == true)
OctApplyToUI("Auto Block::Auto Counter::Ahead Angle (Degrees)", AutoCounterState.AheadAngle)
OctApplyToUI("Auto Block::Auto Counter::Counter Distance", AutoCounterState.Distance)
end
if type(d.TargetState) == "table" then
local t = d.TargetState
for _, k in ipairs({ "SelectedPlayer", "OffsetX", "OffsetY", "OffsetZ", "OrbitSpeed", "OrbitRadius", "OrbitHeight",
"Smoothing", "AutoAttachRange", "AvoidBehind", "PredictStrength", "Predict", "IncludeNPCs", "AvoidAttacks",
"Orbit", "ESP", "Spectate", "AutoAttach" }) do
if t[k] ~= nil then TargetState[k] = t[k] end
end
if t.Keybind ~= nil then local k = OctToKeyCode(t.Keybind); if k then TargetState.Keybind = k end end
if type(t.SelectedPlayer) == "string" and t.SelectedPlayer ~= "" then
TargetState.SelectedPlayer = t.SelectedPlayer
OctApplyToUI("Target::Target Controls::Select Target", t.SelectedPlayer)
end
OctApplyToUI("Target::Target Controls::Orbit", TargetState.Orbit == true)
OctApplyToUI("Target::Target Controls::Auto Attach When Near", TargetState.AutoAttach == true)
OctApplyToUI("Target::Target Controls::Auto Attach Range", tonumber(TargetState.AutoAttachRange) or 30)
OctApplyToUI("Target::Target Controls::Avoid Attacks While Orbiting", TargetState.AvoidAttacks == true)
OctApplyToUI("Target::Target Controls::Avoid Distance (behind target)", tonumber(TargetState.AvoidBehind) or 5.5)
OctApplyToUI("Target::Target Controls::Toggle Attach Keybind", TargetState.Keybind)
OctApplyToUI("Target::Orbit::Orbit Speed", tonumber(TargetState.OrbitSpeed) or 2)
OctApplyToUI("Target::Orbit::Orbit Radius", tonumber(TargetState.OrbitRadius) or 6)
OctApplyToUI("Target::Orbit::Orbit Height", tonumber(TargetState.OrbitHeight) or 0)
OctApplyToUI("Target::Attachment Offsets::Offset X (Side)", tonumber(TargetState.OffsetX) or 0)
OctApplyToUI("Target::Attachment Offsets::Offset Y (Height)", tonumber(TargetState.OffsetY) or 0)
OctApplyToUI("Target::Attachment Offsets::Offset Z (Distance)", tonumber(TargetState.OffsetZ) or 5)
OctApplyToUI("Target::Attachment Offsets::Smoothing (0 = snap)", tonumber(TargetState.Smoothing) or 0)
OctApplyToUI("Target::Attachment Offsets::Prediction", TargetState.Predict == true)
OctApplyToUI("Target::Attachment Offsets::Prediction Strength", tonumber(TargetState.PredictStrength) or 0.12)
OctApplyToUI("Target::Visuals::Target ESP", TargetState.ESP == true)
OctApplyToUI("Target::Visuals::Spectate Target", TargetState.Spectate == true)
OctApplyToUI("Target::Visuals::Include Dummies?", TargetState.IncludeNPCs == true)
OctTargetUpdateStatus()
OctPreviewQueue()
end
if type(d.AutoKillState) == "table" then
local a = d.AutoKillState
if a.ExcludeDomains ~= nil then AutoKillState.ExcludeDomains = a.ExcludeDomains == true end
if a.ExcludePlayersToggle ~= nil then AutoKillState.ExcludePlayersToggle = a.ExcludePlayersToggle == true end
if type(a.ExcludedPlayers) == "table" then AutoKillState.ExcludedPlayers = a.ExcludedPlayers end
if a.GojoMode ~= nil then AutoKillState.GojoMode = a.GojoMode end
if a.GojoStayTime ~= nil then AutoKillState.GojoStayTime = tonumber(a.GojoStayTime) or 0.05 end
OctApplyToUI("Kill All::Gojo 0.2 Ultimate::Exclude Domains", AutoKillState.ExcludeDomains == true)
OctApplyToUI("Kill All::Gojo 0.2 Ultimate::Exclude Players", AutoKillState.ExcludePlayersToggle == true)
OctApplyToUI("Kill All::Gojo 0.2 Ultimate::Modes", AutoKillState.GojoMode)
OctApplyToUI("Kill All::Gojo 0.2 Ultimate::TP Stay Time", AutoKillState.GojoStayTime)
end
end)
if not ok then warn("[Sedse] OctApplyConfig: " .. tostring(err)) end
task.delay(0.35, function()
IsLoadingConfig = false
_G.IsLoadingConfig = false
end)
end
function OctSaveConfig()
local name = OctConfigName
if OctIsNone(name) then name = OctSelectedConfig end
if OctIsNone(name) then
OctNotify("Please enter a name or select a config!", 2)
return
end
if not OctFsAvailable() then
OctNotify("Executor does not support file writing!", 2)
return
end
OctEnsureConfigFolder()
local ok, encoded = pcall(function()
return OctHttp:JSONEncode(OctBuildConfigTable())
end)
if not ok then
OctNotify("Error saving config!", 2)
return
end
local ok2, err = pcall(function()
writefile(OctConfigFolder .. "/" .. name .. ".json", encoded)
end)
if ok2 then
OctSelectedConfig = name
OctRefreshConfigs()
OctNotify("Saved config: " .. name, 2)
else
warn("[Sedse] save config: " .. tostring(err))
OctNotify("Error saving config!", 2)
end
end
function OctLoadConfigByName(name, silent)
if OctIsNone(name) then
if not silent then OctNotify("Select a config to load!", 2) end
return false
end
if not OctFsAvailable() then
if not silent then OctNotify("Executor does not support file reading!", 2) end
return false
end
local path = OctConfigFolder .. "/" .. name .. ".json"
local exists = false
pcall(function() exists = isfile(path) end)
if not exists then
if not silent then OctNotify("File not found!", 2) end
return false
end
local ok, data = pcall(function()
return OctHttp:JSONDecode(readfile(path))
end)
if ok and type(data) == "table" then
OctApplyConfig(data)
if not silent then
task.delay(0.4, function() OctNotify("Successfully applied config: " .. name, 3) end)
end
return true
else
if not silent then OctNotify("Error loading config!", 2) end
return false
end
end
function OctLoadConfig()
OctLoadConfigByName(OctSelectedConfig, false)
end
function OctDeleteConfig()
local name = OctSelectedConfig
if OctIsNone(name) then
OctNotify("Select a config to delete!", 2)
return
end
if not OctFsAvailable() then
OctNotify("Executor does not support file management!", 2)
return
end
local path = OctConfigFolder .. "/" .. name .. ".json"
local ok = pcall(function()
if isfile(path) then
delfile(path)
return true
end
return false
end)
if ok then
OctSelectedConfig = ""
OctRefreshConfigs()
OctNotify("Deleted config: " .. name, 2)
end
end
function OctSaveAutoLoadFile()
if not OctFsAvailable() then return end
pcall(function()
writefile(OctAutoLoadFile, OctHttp:JSONEncode({
Enabled = AutoLoadState.Enabled == true,
ConfigName = AutoLoadState.ConfigName or "",
}))
end)
end
function OctSyncAutoLoad()
OctSaveAutoLoadFile()
end
function OctLoadAutoLoad()
if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
local exists = false
pcall(function() exists = isfile(OctAutoLoadFile) end)
if not exists then return end
local ok, data = pcall(function()
return OctHttp:JSONDecode(readfile(OctAutoLoadFile))
end)
if ok and type(data) == "table" then
AutoLoadState.Enabled = data.Enabled == true
AutoLoadState.ConfigName = tostring(data.ConfigName or "")
end
end
function OctRunAutoLoad()
if not AutoLoadState.Enabled or OctIsNone(AutoLoadState.ConfigName) then return end
task.spawn(function()
task.wait(0.5)
OctLoadConfigByName(AutoLoadState.ConfigName, true)
end)
end
function OctApplyAvatar()
local input = OctText.avatar
if OctIsNone(input) then
OctNotify("please enter a username or id", 2)
return
end
local uid = OctResolveUserId(input)
if not uid then
OctNotify("user not found", 2)
return
end
OctNotify("loading avatar...", 2)
SpoofedUserId = uid
local ok, res = pcall(function()
return _sp_54(uid)
end)
if ok and res then
OctNotify("avatar applied successfully", 2)
else
SpoofedState.SelectedSaved = nil
OctNotify("failed to load avatar", 2)
end
end
function OctFindKillsValue()
local ls = _c27:FindFirstChild("leaderstats")
if not ls then return nil end
local k = ls:FindFirstChild("Kills")
if k and (k:IsA("NumberValue") or k:IsA("IntValue")) then return k end
local hidden = ls:FindFirstChild("Hidden")
if hidden then
local hk = hidden:FindFirstChild("Kills")
if hk and (hk:IsA("NumberValue") or hk:IsA("IntValue")) then return hk end
end
return nil
end
function OctToggleKillsSpoof(v)
KillsSpoofState.Enabled = v
if OctKillsConn then
pcall(function() OctKillsConn:Disconnect() end)
OctKillsConn = nil
end
if v then
OctKillsConn = _c22.Heartbeat:Connect(function()
if not KillsSpoofState.Enabled then
if OctKillsConn then pcall(function() OctKillsConn:Disconnect() end); OctKillsConn = nil end
return
end
local kv = OctFindKillsValue()
if kv then pcall(function() kv.Value = KillsSpoofState.DesiredKills end) end
end)
end
end
function OctToggleFPSSpoof(v)
FPSSpoofState.Enabled = v and true or false
if FPSSpoofState.Conn then
pcall(function() FPSSpoofState.Conn:Disconnect() end)
FPSSpoofState.Conn = nil
end
if not FPSSpoofState.Enabled then return end
local function writeFPS()
local lo = math.floor(tonumber(FPSSpoofState.Min) or 60)
local hi = math.floor(tonumber(FPSSpoofState.Max) or 120)
if hi < lo then lo, hi = hi, lo end
local val = math.random(lo, hi)
local gui = _c27:FindFirstChild("PlayerGui")
local main = gui and gui:FindFirstChild("Main")
local fps = main and main:FindFirstChild("FPS")
if fps and fps:IsA("TextLabel") then
pcall(function() fps.Text = "FPS: " .. tostring(val) end)
end
end
writeFPS()
FPSSpoofState.LastWrite = 0
FPSSpoofState.Conn = _c22.RenderStepped:Connect(function()
if not FPSSpoofState.Enabled then return end
local now = tick()
if now - (FPSSpoofState.LastWrite or 0) >= 0.15 then
FPSSpoofState.LastWrite = now
writeFPS()
end
end)
end
function OctTeleportSelected()
local cf = _c80 and _c80[OctSelectedLocation]
if cf then
_c81(cf)
else
OctNotify("Invalid location!", 2)
end
end
function OctRefreshSavedLocations()
local names = { "None" }
for k in pairs(TeleportState.UserSavedLocations or {}) do table.insert(names, k) end
table.sort(names, function(a, b)
if a == "None" then return true end
if b == "None" then return false end
return a < b
end)
OctSetItems("Teleports::Save Location::Saved Locations", names)
end
function OctSaveLocation()
local char = OctMyChar()
local root = char and char:FindFirstChild("HumanoidRootPart")
if not root then
OctNotify("Character not found!", 2)
return
end
local name = OctText.locName
if OctIsNone(name) then name = "Loc_" .. tostring(math.random(1000, 9999)) end
TeleportState.UserSavedLocations = TeleportState.UserSavedLocations or {}
TeleportState.UserSavedLocations[name] = root.CFrame
TeleportState.SelectedUserLocation = name
OctRefreshSavedLocations()
OctNotify("Saved " .. name, 2)
end
function OctGoSavedLocation()
local cf = TeleportState.UserSavedLocations and TeleportState.UserSavedLocations[TeleportState.SelectedUserLocation]
if cf then
_c81(cf)
OctNotify("Teleported to " .. tostring(TeleportState.SelectedUserLocation), 2)
else
OctNotify("Select a saved location first!", 2)
end
end
function OctCallTrain()
local map = _c24:FindFirstChild("Map")
local dest = map and map:FindFirstChild("Destructible")
local w = dest and dest:FindFirstChild("StationControl")
if not w and dest then
local model = dest:FindFirstChild("Model")
w = model and model:FindFirstChild("StationControl")
end
local f = w and w:FindFirstChild("ButtonTrain")
local btn = f and f:FindFirstChild("Button")
if not btn then
OctNotify("Train button not found!", 2)
return
end
local prompt = btn:FindFirstChildOfClass("ProximityPrompt")
if not prompt then
OctNotify("Train ProximityPrompt not found!", 2)
return
end
local char = OctMyChar()
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not root or not hum then return end
OctNotify("Calling Train...", 2)
task.spawn(function()
local oldCF = char:GetPivot()
local btnCF = btn.CFrame
local oldHold = prompt.HoldDuration
local oldAutoRotate = hum.AutoRotate
pcall(function()
prompt.HoldDuration = 0
char:PivotTo(btnCF)
hum.AutoRotate = false
task.wait(0.08)
if type(prompt.InputHoldBegin) == "function" and type(prompt.InputHoldEnd) == "function" then
prompt:InputHoldBegin()
task.wait(0.08)
prompt:InputHoldEnd()
elseif type(fireproximityprompt) == "function" then
pcall(fireproximityprompt, prompt)
end
task.wait(0.25)
char:PivotTo(oldCF)
hum.AutoRotate = oldAutoRotate
prompt.HoldDuration = oldHold
end)
OctNotify("Train Spawned!", 2)
end)
end
function OctOldLadder()
local map = _c24:FindFirstChild("Map")
local dest = map and map:FindFirstChild("Destructible")
local ladders = dest and dest:FindFirstChild("Ladders")
if not ladders then
OctNotify("Ladders path not found in workspace!", 3)
return
end
local color = Color3.fromRGB(136, 160, 173)
local step = 2
local lanes = {}
for _, lad in ipairs(ladders:GetChildren()) do
if lad:IsA("Model") or lad:IsA("Folder") then
local minX, maxX = math.huge, -math.huge
local minY, maxY = math.huge, -math.huge
local minZ, maxZ = math.huge, -math.huge
local found = false
for _, p in ipairs(lad:GetDescendants()) do
if p:IsA("BasePart") then
found = true
local pos = p.Position
if pos.X < minX then minX = pos.X end
if pos.X > maxX then maxX = pos.X end
if pos.Y < minY then minY = pos.Y end
if pos.Y > maxY then maxY = pos.Y end
if pos.Z < minZ then minZ = pos.Z end
if pos.Z > maxZ then maxZ = pos.Z end
end
end
if found and maxY - minY > 4 then
lanes[#lanes + 1] = {
X = (minX + maxX) / 2,
Z = (minZ + maxZ) / 2,
StartY = maxY,
EndY = minY,
}
end
end
end
if #lanes == 0 then
OctNotify("No live ladders found to rebuild!", 3)
return
end
for _, c in ipairs(ladders:GetChildren()) do pcall(function() c:Destroy() end) end
local made = 0
for _, lane in ipairs(lanes) do
local y = lane.StartY
while y > lane.EndY do
local part = Instance.new("Part")
part.Name = "GeneratedLadderStep"
part.Size = Vector3.new(4, 0.5, 0.5)
part.Anchored = true
part.CanCollide = true
part.Color = color
part.Material = Enum.Material.SmoothPlastic
part.CFrame = CFrame.new(lane.X, y, lane.Z, -1, 0, 0, 0, 1, 0, 0, 0, -1)
part.Parent = ladders
made = made + 1
y = y - step
end
end
OctNotify("Old Ladders Generated! (" .. #lanes .. " ladders, " .. made .. " steps)", 2)
end
function OctToggleNoclipDomain(v)
MiscState.NoclipDomain = v
if v then
local c = _c22.RenderStepped:Connect(function()
if not MiscState.NoclipDomain then return end
local domains = _c24:FindFirstChild("Domains")
local d = domains and domains:FindFirstChild("Domain")
if d and d:IsA("BasePart") then d.CanCollide = false end
end)
table.insert(MiscState.Connections, c)
end
end
function OctToggleInfiniteParkour(v)
MiscState.InfiniteParkour = v and true or false
if MiscState.OctParkourConn then
pcall(function() MiscState.OctParkourConn:Disconnect() end)
MiscState.OctParkourConn = nil
end
if not MiscState.InfiniteParkour then return end
local list = {}
local map = _c24:FindFirstChild("Map")
local terrain = _c24:FindFirstChild("Terrain")
if map then table.insert(list, map) end
if terrain then table.insert(list, terrain) end
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Include
params.FilterDescendantsInstances = list
local lastBounce = 0
MiscState.OctParkourConn = _c22.Heartbeat:Connect(function()
if not MiscState.InfiniteParkour then return end
local char = OctMyChar()
local root = char and char:FindFirstChild("HumanoidRootPart")
local hum = char and char:FindFirstChildOfClass("Humanoid")
if not (char and root and hum and hum.Health > 0) then return end
if hum.FloorMaterial ~= Enum.Material.Air then return end
if tick() - lastBounce < 0.22 then return end
local md = hum.MoveDirection
if md.Magnitude < 0.15 then return end
local dir = Vector3.new(md.X, 0, md.Z)
if dir.Magnitude < 0.05 then return end
dir = dir.Unit
local hit = _c24:Raycast(root.Position, dir * 4.5, params)
if hit then
lastBounce = tick()
local vel = root.AssemblyLinearVelocity
pcall(function()
root.AssemblyLinearVelocity = Vector3.new(vel.X + dir.X * 10, 38, vel.Z + dir.Z * 10)
hum:ChangeState(Enum.HumanoidStateType.Jumping)
end)
end
end)
OctNotify("Infinite Parkour Enabled", 2)
end
function OctStandAttach(v)
if v then
_c115("Attach", StandToggles.Attach, function()
if StandToggles.Abuse and StandState.IsAbusing then
pcall(function() StandToggles.Abuse:set(false) end)
end
local e = StandState.MainTarget
if e and e.Parent then
StandState.IntendedState = "Attached"
_c123()
StandState.IsAttaching = true
task.spawn(function()
_c125(StandState.MainTarget)
end)
else
OctNotify("Invalid Target Selected!", 2)
task.defer(function()
if StandToggles.Attach then pcall(function() StandToggles.Attach:set(false) end) end
end)
end
end)
else
StandState.IntendedState = "Idle"
_c123()
if StandToggles.Aura and StandState.IsAuraActive then
pcall(function() StandToggles.Aura:set(false) end)
end
end
end
function OctSetFFlag(key, val)
if type(setfflag) ~= "function" then return false end
local k = tostring(key)
k = k:gsub("^DFFlag", ""):gsub("^FFlag", ""):gsub("^DFInt", ""):gsub("^FInt", ""):gsub("^DFString", ""):gsub("^FString", "")
pcall(function() setfflag(k, tostring(val)) end)
return true
end
function OctApplyFFlagData(raw)
if type(setfflag) ~= "function" then
OctNotify("Your executor does not support setfflag!", 3)
return
end
local ok, decoded = pcall(function()
return OctHttp:JSONDecode(raw)
end)
if not ok or type(decoded) ~= "table" then
OctNotify("Invalid JSON FFlag Data!", 3)
return
end
for k, v in pairs(decoded) do
OctSetFFlag(k, v)
end
OctNotify("FFlags Applied Successfully!", 2)
end
function OctSaveFlagsFile()
if type(writefile) ~= "function" then return end
pcall(function()
writefile(OctFlagsFile, OctHttp:JSONEncode(FFlagState.SavedFlags))
end)
end
function OctLoadFlagsFile()
if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
local exists = false
pcall(function() exists = isfile(OctFlagsFile) end)
if not exists then return end
local ok, data = pcall(function()
return OctHttp:JSONDecode(readfile(OctFlagsFile))
end)
if ok and type(data) == "table" then FFlagState.SavedFlags = data end
end
function OctRefreshSavedFlags()
local items = { "None" }
local names = {}
for k in pairs(FFlagState.SavedFlags or {}) do table.insert(names, k) end
table.sort(names)
for _, n in ipairs(names) do table.insert(items, n) end
OctSetItems("FFlags::Saved FFlags::Select Saved", items)
end
function OctExecuteFlag()
if FFlagState.Mode == "Json" then
OctApplyFFlagData(FFlagState.FlagData)
elseif FFlagState.Mode == "RAW/URL" then
local ok, body = pcall(function() return game:HttpGet(FFlagState.FlagData) end)
if ok then
OctApplyFFlagData(body)
else
OctNotify("Failed to fetch URL data", 3)
end
end
end
function OctExecuteSavedFlag()
local entry = FFlagState.SavedFlags and FFlagState.SavedFlags[FFlagState.SelectedSaved]
if not entry then
OctNotify("Select a saved flag first!", 2)
return
end
if entry.Type == "Json" then
OctApplyFFlagData(entry.Data)
elseif entry.Type == "RAW/URL" then
local ok, body = pcall(function() return game:HttpGet(entry.Data) end)
if ok then
OctApplyFFlagData(body)
else
OctNotify("Failed to fetch saved URL", 3)
end
end
end
function OctFetchGlobalFlags()
task.spawn(function()
local ok, body = pcall(function()
return game:HttpGet("https://api.github.com/repos/Zuriyx/Global-fflags/contents/")
end)
if not ok then return end
local ok2, data = pcall(function()
return OctHttp:JSONDecode(body)
end)
if not ok2 or type(data) ~= "table" then return end
FFlagState.GlobalFlags = { "None" }
FFlagState.GlobalFlagsData = {}
for _, entry in ipairs(data) do
if type(entry) == "table" and entry.type == "file" and type(entry.name) == "string" then
if entry.name:sub(-5) == ".json" or entry.name:sub(-4) == ".txt" then
local clean = entry.name:gsub("%.json$", ""):gsub("%.txt$", "")
table.insert(FFlagState.GlobalFlags, clean)
FFlagState.GlobalFlagsData[clean] = entry.download_url
end
end
end
OctSetItems("FFlags::Global Repositories::Repository Flags", FFlagState.GlobalFlags)
end)
end
function OctExecuteGlobalFlag()
local url = FFlagState.GlobalFlagsData and FFlagState.GlobalFlagsData[FFlagState.SelectedGlobal]
if not url then
OctNotify("Select a global flag first!", 2)
return
end
local ok, body = pcall(function() return game:HttpGet(url) end)
if ok then
OctApplyFFlagData(body)
else
OctNotify("Failed to fetch global flag!", 3)
end
end
function OctResolveUserId(input)
if tonumber(input) then return tonumber(input) end
local ok, id = pcall(function()
return _c21:GetUserIdFromNameAsync(tostring(input))
end)
if ok then return id end
return nil
end
_sp_54 = function(_pa1)
local _c341 = _pa1
if not _c341 then
return false
else
local w = {pcall(function()
local e = (_c21:GetCharacterAppearanceAsync(_c341))
if not e then
return
else
local D = _c27.Character
if not D then
return
else
local A, B, M, O, Q, U, V, h, r, u
local C = D.GetChildren
local i = ipairs
C = {i(C(D))}
local w = C[3]
local p = C[2]
local J = C[1]
while true do
local f
w, f = J(p, w)
if not w then
break
end
B = f:IsA("Accessory")
M = B
if not B then
u = i
A = f:IsA("Shirt")
B = A
if not A then
O = f:IsA("Pants")
A = O
if not O then
r = f:IsA("ShirtGraphic")
O = r
if not r then
U = f:IsA("BodyColors")
r = U
if not U then
r = (f:IsA("CharacterMesh"))
end
O = r
end
A = O
end
B = A
end
M = B
i = u
end
if M then
i = f:Destroy()
end
end
p = (D:FindFirstChild("Head"))
if p then
J = p:FindFirstChild("face")
w = J
if not J then
w = (p:FindFirstChildOfClass("Decal"))
end
if w then
w.Texture = "rbxassetid://14407411"
end
end
M = {ipairs(e:GetChildren())}
J = M[2]
w = M[1]
C = M[3]
while true do
C, M = w(J, C)
if not C then
break
end
if M:IsA("Accessory") then
_c143(D, M)
else
u = M:IsA("Shirt")
B = u
if not u then
h = M:IsA("Pants")
u = h
if not h then
V = M:IsA("ShirtGraphic")
h = V
if not V then
Q = M:IsA("BodyColors")
V = Q
if not Q then
V = (M:IsA("CharacterMesh"))
end
h = V
end
u = h
end
B = u
end
if B then
M.Parent = D
elseif M:IsA("Decal") then
if p then
u = p:FindFirstChild("face")
B = u
if not u then
B = (p:FindFirstChildOfClass("Decal"))
end
if not B then
B = (Instance.new("Decal"))
B.Name = "face"
B.Parent = p
end
B.Texture = M.Texture
end
end
end
end
return
end
end
end)}
return w[1], w[2]
end
end
_c143 = function(_pa1, _pa2)
local e = _pa1
local D = _pa2
local i = _pa2:FindFirstChild("Handle")
local p = i
local L = not i
if i then
L = not p:IsA("BasePart")
end
if L then
return
else
local B, M
local f = {ipairs(p:GetChildren())}
L = f[1]
local w = f[2]
local J = f[3]
local C = L
while true do
J, M = C(w, J)
if not J then
break
end
local u = M:IsA("Weld")
B = u
if not u then
B = (M:IsA("WeldConstraint"))
end
if B then
M:Destroy()
end
end
w = (p:FindFirstChildOfClass("Attachment"))
J = nil
C = nil
if w then
local O, h
local A = {ipairs(e:GetChildren())}
M = A[2]
f = A[1]
B = A[3]
while true do
B, A = f(M, B)
if not B then
break
end
if A:IsA("BasePart") then
i = A:FindFirstChild(w.Name)
h = i
O = i
if i then
O = (h:IsA("Attachment"))
end
if O then
C = A
J = h
break
end
end
end
end
if not C then
C = (e:FindFirstChild("Head"))
end
p.Anchored = false
p.CanCollide = false
if C then
B = Instance.new("Weld")
B.Name = "AccessoryWeld"
B.Part0 = p
B.Part1 = C
M = w
if w then
M = J
end
if M then
B.C0 = w.CFrame
B.C1 = J.CFrame
else
B.C0 = (CFrame.new(0, 0.5, 0))
end
B.Parent = p
end
D.Parent = e
return
end
end
function OctCreateMobileMenu()
local touchOnly = _c20.TouchEnabled and not _c20.KeyboardEnabled
if not touchOnly then return end
local ok, parent = pcall(function()
return game:GetService("CoreGui")
end)
if not ok or not parent then parent = _c27:FindFirstChild("PlayerGui") end
if not parent then return end
local old = parent:FindFirstChild("Sedse_Mobile_Menu_Controls")
if old then old:Destroy() end
pcall(function()
local gui = Instance.new("ScreenGui")
gui.Name = "Sedse_Mobile_Menu_Controls"
gui.ResetOnSpawn = false
gui.Parent = parent
local holder = Instance.new("Frame")
holder.Size = UDim2.new(0, 110, 0, 35)
holder.Position = UDim2.new(0, 10, 0, 50)
holder.BackgroundTransparency = 1
holder.Active = true
holder.Parent = gui
local btn = Instance.new("TextButton")
btn.Size = UDim2.new(1, 0, 1, 0)
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.TextSize = 15
btn.Text = "Toggle Menu"
btn.Parent = holder
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 6)
corner.Parent = btn
local dragging, dragged = false, false
local startPos, startFrame = nil, nil
btn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragged = false
startPos = input.Position
startFrame = holder.Position
end
end)
btn.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
task.delay(0.1, function() dragged = false end)
end
end)
_c20.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local delta = input.Position - startPos
if delta.Magnitude > 4 then dragged = true end
holder.Position = UDim2.new(startFrame.X.Scale, startFrame.X.Offset + delta.X, startFrame.Y.Scale, startFrame.Y.Offset + delta.Y)
end
end)
btn.MouseButton1Click:Connect(function()
if dragged then return end
if _c135 and _c135.toggle_menu then pcall(function() _c135:toggle_menu() end) end
end)
end)
end
function OctRefreshAllLists()
OctSetItems("Auto Block::Auto Block V2::Select Player to Block", OctPlayerNames(false))
OctSetItems("Auto Block::Auto Counter::Select Player to Counter", OctPlayerNames(false))
OctSetItems("Kill All::Gojo 0.2 Ultimate::Exclude Players List", OctPlayerNames(false))
OctSetItems("Target::Target Controls::Select Target", OctPlayerNames(TargetState.IncludeNPCs))
OctSetItems("Stand::Main Target::Select Target", OctPlayerNames(true))
OctSetItems("Stand::Utility::Select Utility Target", OctPlayerNames(true))
OctSetItems("Character Specials::Todo::Todo Bring Target", OctPlayerNames(false))
do
local items = _c84()
if type(items) ~= "table" then items = { items } end
if #items == 0 then items = { "None" } end
OctSetItems("Alt Farm::Alt Role (Victim)::Choose Attacker", items)
end
do
local items = _c82()
if type(items) ~= "table" then items = { items } end
if #items == 0 then items = { "None" } end
OctSetItems("Teleports::Item Grabber::Select Item", items)
end
OctRefreshSavedLocations()
OctRefreshConfigs()
OctRefreshSavedFlags()
end
function OctFinalize()
_c101 = OctLabels["Kill All::Anti Cheat Bypass::Status: anti cheat not bypassed"]
_c103 = OctEl["Misc::Movement::Flight"]
StandToggles.Attach = OctEl["Stand::Main Target::Attach"]
StandToggles.Abuse = OctEl["Stand::Utility::Abuse Target"]
StandToggles.Aura = OctEl["Stand::Utility::Aura (auto M1 nearby)"]
StandToggles.AutoSoda = OctEl["Stand::Utility::Auto Soda On Low Health"]
_c159 = OctSetFFlag
_sp_71 = OctApplyFFlagData
_sp_74 = OctRefreshSavedFlags
if MiscStateFlight.Keybind and MiscStateFlight.Keybind ~= Enum.KeyCode.Unknown then
pcall(function() OctSet("Misc::Movement::Flight Keybind", MiscStateFlight.Keybind) end)
end
pcall(OctRefreshAllLists)
pcall(OctLoadFlagsFile)
pcall(OctRefreshSavedFlags)
pcall(OctLoadAutoLoad)
if OctEl["Config::Auto Load::Auto Load Config"] then
pcall(function() OctSet("Config::Auto Load::Auto Load Config", OctIsNone(AutoLoadState.ConfigName) and "None" or AutoLoadState.ConfigName) end)
end
pcall(function() OctSet("Config::Auto Load::Enable Auto Load", AutoLoadState.Enabled == true) end)
if _c135 and _c135.RefreshMobileList then
pcall(function() _c135:RefreshMobileList() end)
end
task.spawn(function()
task.wait(1.2)
pcall(OctEnsureLockESP)
pcall(OctLockZoomSetup)
pcall(function() OctStartLoops() end)
pcall(OctCreateMobileMenu)
task.wait(1.3)
pcall(OctFetchGlobalFlags)
pcall(OctRunAutoLoad)
end)
end
OctHandlers["Blackflash::Black Flash Chain::Enable blackflash chain"] = function(v)
BlackFlashState.Enabled = v
OctNotify(v and "Black Flash Enabled" or "Black Flash Disabled", 2)
end
OctHandlers["Blackflash::Black Flash Chain::Lock camera during dash"] = function(v)
_c34.CameraLockEnabled = v
BFSettings.CameraLockEnabled = v
end
OctHandlers["Blackflash::Black Flash Chain::Input Mode"] = function(v)
if not OctIsNone(v) then BlackFlashState.InputMode = v end
end
OctHandlers["Blackflash::Black Flash Chain::Manual dash keybind"] = function(v)
_c34.Keybind = v
BFSettings.Keybind = v
end
OctHandlers["Blackflash::config::max distance"] = function(v)
_c34.DashDistance = v
_c34.Range = v
BFSettings.DashDistance = v
end
OctHandlers["Blackflash::config::bf fire delay"] = function(v)
_c34.FireDelay = v
BFSettings.FireDelay = v
end
OctHandlers["Blackflash::config::Dash duration"] = function(v)
_c34.DashDuration = v
_c34.Duration = v
BFSettings.DashDuration = v
end
OctHandlers["Blackflash::config::lock time after dash"] = function(v)
_c34.LockTime = v
BFSettings.LockTime = v
end
OctHandlers["Blackflash::config::Easing style"] = function(v)
if not OctIsNone(v) then _c34.DashEasingStyle = v; BFSettings.DashEasingStyle = v end
end
OctHandlers["Blackflash::config::Easing direction"] = function(v)
if not OctIsNone(v) then _c34.DashEasingDirection = v; BFSettings.DashEasingDirection = v end
end
OctHandlers["Auto Block::Auto Block V2::Enable Auto Block"] = function(v)
AutoBlockState.Enabled = v
_c35.Enabled = v
if not IsLoadingConfig then
_c35.MoveBlockEnabled = v
_c35.ProjectileBlockEnabled = v
end
end
OctHandlers["Auto Block::Auto Block V2::Block Only Locked Target"] = function(v)
AutoBlockState.BlockOnlyLocked = v
end
OctHandlers["Auto Block::Auto Block V2::Block Only Ahead"] = function(v)
AutoBlockState.BlockOnlyAhead = v
end
OctHandlers["Auto Block::Auto Block V2::Block Ahead Angle (Degrees)"] = function(v)
AutoBlockState.AheadAngle = v
_c35.AheadThreshold = math.cos(math.rad(v))
end
OctHandlers["Auto Block::Auto Block V2::Block Selected Player"] = function(v)
AutoBlockState.BlockSelected = v
end
OctHandlers["Auto Block::Auto Block V2::Select Player to Block"] = function(v)
if v == "None" then v = "" end
AutoBlockState.SelectedPlayer = v
end
OctHandlers["Auto Block::Auto Block V2::Refresh Players"] = function()
OctABRefreshPlayers()
OctNotify("Player list updated!", 2)
end
OctHandlers["Auto Block::Auto Block V2::Detection Distance"] = function(v)
AutoBlockState.DetectionDistance = v
_c35.MaxDistance = v
end
OctHandlers["Auto Block::Auto Counter::Enable Auto Counter"] = function(v)
AutoCounterState.Enabled = v
end
OctHandlers["Auto Block::Auto Counter::Counter Only Locked Target"] = function(v)
AutoCounterState.OnlyLocked = v
end
OctHandlers["Auto Block::Auto Counter::Counter Only Selected Player"] = function(v)
AutoCounterState.OnlySelected = v
end
OctHandlers["Auto Block::Auto Counter::Select Player to Counter"] = function(v)
if v == "None" then v = "" end
AutoCounterState.SelectedPlayer = v
end
OctHandlers["Auto Block::Auto Counter::Refresh Players (Counter)"] = function()
OctCounterRefreshPlayers()
OctNotify("Player list updated!", 2)
end
OctHandlers["Auto Block::Auto Counter::Counter Only Ahead"] = function(v)
AutoCounterState.OnlyAhead = v
end
OctHandlers["Auto Block::Auto Counter::Ahead Angle (Degrees)"] = function(v)
AutoCounterState.AheadAngle = v
end
OctHandlers["Auto Block::Auto Counter::Counter Distance"] = function(v)
AutoCounterState.Distance = v
end
OctHandlers["Lock::Target Lock::Enable Lock"] = function(v)
LockState.Enabled = v
OctNotify(v and "Target Lock Enabled" or "Target Lock Disabled", 2)
end
OctHandlers["Lock::Target Lock::Mobile Lock Button"] = function(v)
LockState.MobileButtonEnabled = v
OctLockMobileButton()
end
OctHandlers["Lock::Target Lock::Lock ESP"] = function(v)
_c36.ESPEnabled = v
LockSettings.ESPEnabled = v
OctEnsureLockESP()
OctNotify(v and "Lock ESP Enabled" or "Lock ESP Disabled", 2)
end
OctHandlers["Lock::Target Lock::Sticky Target (Until Dead)"] = function(v)
_c36.Sticky = v
end
OctHandlers["Lock::Target Lock::Method"] = function(v)
if not OctIsNone(v) then _c36.Method = v end
end
OctHandlers["Lock::Target Lock::Target Mode"] = function(v)
if not OctIsNone(v) then _c36.TargetMode = v end
end
OctHandlers["Lock::Target Lock::Target Part"] = function(v)
if not OctIsNone(v) then _c36.TargetPart = v end
end
OctHandlers["Lock::Target Lock::Smoothness"] = function(v)
_c36.Smoothness = v
end
OctHandlers["Lock::Target Lock::Camera Side Offset"] = function(v)
_c36.SideOffset = v
end
OctHandlers["Kill All::Anti Cheat Bypass::Start AC Bypass"] = function(v)
OPKillsState.IsBypassRunning = v
OctACBypass(v)
OctNotify(v and "AC Bypass Sequence Started" or "AC Bypass Stopped", 2)
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Gojo 0.2 Kill All"] = function()
OctGojoKillAll()
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Exclude Domains"] = function(v)
AutoKillState.ExcludeDomains = v
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Exclude Players"] = function(v)
AutoKillState.ExcludePlayersToggle = v
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Exclude Players List"] = function(v)
if type(v) == "table" then
AutoKillState.ExcludedPlayers = v
end
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Refresh Player List"] = function()
OctSetItems("Kill All::Gojo 0.2 Ultimate::Exclude Players List", OctPlayerNames(false))
OctNotify("Player list refreshed!", 2)
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::TP Stay Time"] = function(v)
AutoKillState.GojoStayTime = v
end
OctHandlers["Kill All::Gojo 0.2 Ultimate::Modes"] = function(v)
if not OctIsNone(v) then AutoKillState.GojoMode = v end
end
OctHandlers["Target::Target Controls::Select Target"] = function(v)
if v == "None" then
OctTargetSelect("")
else
OctTargetSelect(v)
end
end
OctHandlers["Target::Target Controls::Target Nearest"] = function()
OctTargetNearest()
end
OctHandlers["Target::Target Controls::Refresh Players"] = function()
OctTargetRefreshList()
OctNotify("Target list updated!", 2)
end
OctHandlers["Target::Target Controls::Attach to Target"] = function(v)
OctTargetSetAttach(v)
end
OctHandlers["Target::Target Controls::Orbit"] = function(v)
OctTargetSetOrbit(v)
end
OctHandlers["Target::Target Controls::Auto Attach When Near"] = function(v)
TargetState.AutoAttach = v
end
OctHandlers["Target::Target Controls::Auto Attach Range"] = function(v)
TargetState.AutoAttachRange = v
end
OctHandlers["Target::Target Controls::Avoid Attacks While Orbiting"] = function(v)
TargetState.AvoidAttacks = v
end
OctHandlers["Target::Target Controls::Avoid Distance (behind target)"] = function(v)
TargetState.AvoidBehind = v
end
OctHandlers["Target::Target Controls::Toggle Attach Keybind"] = function(v)
TargetState.Keybind = v
end
OctHandlers["Target::Target Controls::Detach (emergency?)"] = function()
OctTargetDetach(false)
end
OctHandlers["Target::Orbit::Orbit Speed"] = function(v)
TargetState.OrbitSpeed = v
end
OctHandlers["Target::Orbit::Orbit Radius"] = function(v)
TargetState.OrbitRadius = v
end
OctHandlers["Target::Orbit::Orbit Height"] = function(v)
TargetState.OrbitHeight = v
end
OctHandlers["Target::Attachment Offsets::Offset X (Side)"] = function(v)
TargetState.OffsetX = v
end
OctHandlers["Target::Attachment Offsets::Offset Y (Height)"] = function(v)
TargetState.OffsetY = v
end
OctHandlers["Target::Attachment Offsets::Offset Z (Distance)"] = function(v)
TargetState.OffsetZ = v
end
OctHandlers["Target::Attachment Offsets::Smoothing (0 = snap)"] = function(v)
TargetState.Smoothing = v
end
OctHandlers["Target::Attachment Offsets::Prediction"] = function(v)
TargetState.Predict = v
end
OctHandlers["Target::Attachment Offsets::Prediction Strength"] = function(v)
TargetState.PredictStrength = v
end
OctHandlers["Target::Visuals::Target ESP"] = function(v)
TargetState.ESP = v
OctTargetUpdateESP()
end
OctHandlers["Target::Visuals::Spectate Target"] = function(v)
TargetState.Spectate = v
OctTargetUpdateSpectate()
end
OctHandlers["Target::Visuals::Include Dummies?"] = function(v)
TargetState.IncludeNPCs = v
OctTargetRefreshList()
end
OctHandlers["Stand::Main Target::Select Target"] = function(v)
if not OctIsNone(v) then _c120(v) end
end
OctHandlers["Stand::Main Target::Refresh Targets"] = function()
OctSetItems("Stand::Main Target::Select Target", OctPlayerNames(true))
OctNotify("Target list refreshed!", 2)
end
OctHandlers["Stand::Main Target::Attach"] = function(v)
OctStandAttach(v)
end
OctHandlers["Stand::Main Target::Attach on Sound"] = function(v)
if v then
if StandState.MainTarget then
StandState.IsMonitoringSound = true
StandState.Threads = StandState.Threads or {}
StandState.Threads.SoundMonitor = task.spawn(function()
_c132(StandState.MainTargetName)
end)
OctNotify("Sound Monitoring Started", 2)
else
OctNotify("Select a Main Target first!", 2)
end
else
StandState.IsMonitoringSound = false
end
end
OctHandlers["Stand::Main Target::Main Target ESP"] = function(v)
StandState.MainESPEnabled = v
if StandState.MainESP then StandState.MainESP.Enabled = v end
end
OctHandlers["Stand::Main Target::Spectate Main Target"] = function(v)
StandState.IsSpectatingMain = v
if v then StandState.IsSpectatingUtil = false end
_c118()
end
OctHandlers["Stand::Utility::Select Utility Target"] = function(v)
if not OctIsNone(v) then _c121(v) end
end
OctHandlers["Stand::Utility::Refresh Utility Targets"] = function()
OctSetItems("Stand::Utility::Select Utility Target", OctPlayerNames(true))
OctNotify("Utility list refreshed!", 2)
end
OctHandlers["Stand::Utility::Bring to User's Front"] = function()
if not StandState.MainTarget then
OctNotify("Select Main Target first!", 2)
return
elseif (not StandState.UtilTarget) or (not StandState.UtilTarget:FindFirstChild("HumanoidRootPart")) then
OctNotify("Select Utility Target first!", 2)
return
end
_c115("Bring", nil, function()
task.spawn(function()
local ok, err = pcall(function()
_c127(StandState.UtilTarget, StandState.MainTarget)
end)
if not ok then warn(tostring(err)) end
end)
end)
end
OctHandlers["Stand::Utility::Abuse Target"] = function(v)
if v then
_c115("Abuse", StandToggles.Abuse, function()
if StandToggles.Attach then
if StandState.IsAttaching then pcall(function() StandToggles.Attach:set(false) end) end
end
if StandToggles.Aura then
if StandState.IsAuraActive then pcall(function() StandToggles.Aura:set(false) end) end
end
local e = StandState.UtilTarget
if e and e.Parent then
StandState.IntendedState = "Abusing"
_c123()
StandState.IsAbusing = true
task.spawn(function()
_c129(StandState.UtilTarget)
end)
else
OctNotify("Utility Target Not Selected!", 2)
task.defer(function()
if StandToggles.Abuse then pcall(function() StandToggles.Abuse:set(false) end) end
end)
end
end)
elseif StandState.IntendedState == "Abusing" then
StandState.IntendedState = "Idle"
_c123()
end
end
OctHandlers["Stand::Utility::Aura (auto M1 nearby)"] = function(v)
if v then
_c115("Aura", StandToggles.Aura, function()
if StandState.IntendedState == "Attached" then
StandState.IntendedState = "Aura"
StandState.IsAuraActive = true
_c128()
else
OctNotify("Must be attached to Main Target first!", 2)
task.defer(function()
if StandToggles.Aura then pcall(function() StandToggles.Aura:set(false) end) end
end)
end
end)
else
if StandState.IntendedState == "Aura" then
StandState.IntendedState = "Attached"
end
StandState.IsAuraActive = false
StandState.AuraCurrentEnemy = nil
if StandState.Threads and StandState.Threads.Aura then
task.cancel(StandState.Threads.Aura)
StandState.Threads.Aura = nil
end
end
end
OctHandlers["Stand::Utility::Auto Soda On Low Health"] = function(v)
if v then
_c115("Auto Soda", StandToggles.AutoSoda, function()
StandState.AutoSoda = true
StandState.ScriptDisabledSoda = false
OctNotify("Auto Soda Armed", 2)
end)
else
StandState.AutoSoda = false
if StandState.ScriptDisabledSoda then
OctNotify("Auto Soda (5s)...", 2)
else
OctNotify("Auto Soda Disabled", 2)
end
end
end
OctHandlers["Stand::Utility::Utility Target ESP"] = function(v)
StandState.UtilESPEnabled = v
if StandState.UtilESP then StandState.UtilESP.Enabled = v end
end
OctHandlers["Stand::Utility::Spectate Utility Target"] = function(v)
StandState.IsSpectatingUtil = v
if v then StandState.IsSpectatingMain = false end
_c118()
end
OctHandlers["Dash Assist::Side Dash Assist::Enable Side Dash Assist"] = function(v)
DashAssistState.Enabled = v
end
OctHandlers["Dash Assist::Side Dash Assist::Lock Camera On Enemy"] = function(v)
DashAssistState.CameraLock = v
end
OctHandlers["Dash Assist::Side Dash Assist::Dash Only If Facing Front"] = function(v)
DashAssistState.OnlyIfFacing = v
end
OctHandlers["Dash Assist::Side Dash Assist::Punish After Dash (Auto M1)"] = function(v)
DashAssistState.PunishEnabled = v
end
OctHandlers["Dash Assist::Side Dash Assist::Dash Keybind"] = function(v)
DashAssistState.Keybind = v
end
OctHandlers["Dash Assist::Side Dash Assist::Detection Range"] = function(v)
DashAssistState.DetectionRange = v
end
OctHandlers["Dash Assist::Side Dash Assist::Behind Distance"] = function(v)
DashAssistState.BehindDistance = v
end
OctHandlers["Dash Assist::Side Dash Assist::Flight Duration"] = function(v)
DashAssistState.FlightDuration = v
end
OctHandlers["Dash Assist::Settings::Curve Strength"] = function(v)
DashAssistState.CurveStrength = v
end
OctHandlers["Dash Assist::Settings::Arch Height"] = function(v)
DashAssistState.ArchHeight = v
end
OctHandlers["Dash Assist::Settings::Punish Delay"] = function(v)
DashAssistState.PunishDelay = v
end
OctHandlers["Dash Assist::Settings::Lock Duration"] = function(v)
DashAssistState.LockDuration = v
end
OctHandlers["Character::Modifiers::Silent Animations"] = function(v) CharState.SilentAnim = v end
OctHandlers["Character::Modifiers::Anti-Ragdoll"] = function(v) CharState.AntiRagdoll = v end
OctHandlers["Character::Modifiers::Hitbox Expander"] = function(v) CharState.HitboxExpander = v end
OctHandlers["Character::Modifiers::Hitbox Size"] = function(v) CharState.HitboxSize = v end
OctHandlers["Character::Modifiers::Enable Dash Multiplier"] = function(v) CharState.DashMultiplierEnabled = v end
OctHandlers["Character::Modifiers::Dash Multiplier Value"] = function(v) CharState.DashMultiplierValue = v end
OctHandlers["Character::Modifiers::Knockback Multiplier"] = function(v) CharState.KnockbackMulti = v end
OctHandlers["Character::Modifiers::Knockback Force"] = function(v) CharState.KnockbackForce = tonumber(v) or 40 end
OctHandlers["Character::Modifiers::Anti-Stun Target"] = function(v)
if not OctIsNone(v) then CharState.AntiStunTarget = v end
end
OctHandlers["Character::Modifiers::Anti-Stun Mode"] = function(v)
if not OctIsNone(v) then CharState.AntiStunMode = v end
end
OctHandlers["Character::Modifiers::Anti-Stun / Knockback"] = function(v) CharState.AntiStun = v end
OctHandlers["Teleports::Teleport (use bypass before using)::Location"] = function(v)
if not OctIsNone(v) then OctSelectedLocation = v end
end
OctHandlers["Teleports::Teleport (use bypass before using)::Teleport"] = function()
OctTeleportSelected()
end
OctHandlers["Teleports::Save Location::Location Name"] = function(v)
OctText.locName = v
end
OctHandlers["Teleports::Save Location::Saved Locations"] = function(v)
if v ~= "None" then TeleportState.SelectedUserLocation = v end
end
OctHandlers["Teleports::Save Location::Save Current Position"] = function()
OctSaveLocation()
end
OctHandlers["Teleports::Save Location::Go to Saved Location"] = function()
OctGoSavedLocation()
end
OctHandlers["Teleports::Item Grabber::Select Item"] = function(v)
if v ~= "None" then GrabberState.SelectedGrabItem = v end
end
OctHandlers["Teleports::Item Grabber::Refresh Items"] = function()
local items = _c82()
if type(items) ~= "table" then items = { items } end
if #items == 0 then items = { "None" } end
OctSetItems("Teleports::Item Grabber::Select Item", items)
OctNotify("Item list updated!", 2)
end
OctHandlers["Teleports::Item Grabber::Grab Item"] = function()
_c83()
end
OctHandlers["Block Break::Block Break::Enable Block Break"] = function(v) BlockBreakState.Enabled = v end
OctHandlers["Block Break::Block Break::Lock Behind Enemy"] = function(v) BlockBreakState.LockBehind = v end
OctHandlers["Block Break::Block Break::Block Break Cooldown"] = function(v) BlockBreakState.CooldownEnabled = v end
OctHandlers["Block Break::Block Break::Block Break Only Locked Target"] = function(v) BlockBreakState.BlockOnlyLocked = v end
OctHandlers["Block Break::Block Break::do 2 m1"] = function(v) BlockBreakState.AutoM1 = v end
OctHandlers["Block Break::Config::Cooldown Time (s)"] = function(v) BlockBreakState.CooldownTime = v end
OctHandlers["Block Break::Config::BB Detection Distance"] = function(v) BlockBreakState.Distance = v end
OctHandlers["Block Break::Config::Behind Radius"] = function(v) BlockBreakState.Radius = v end
OctHandlers["Block Break::Config::Dash Duration (s)"] = function(v) BlockBreakState.Duration = v end
OctHandlers["Block Break::Config::BB Curve Strength"] = function(v) BlockBreakState.CurveStrength = v end
OctHandlers["Block Break::Auto Punish::Enable Auto Punish"] = function(v) BlockBreakState.AutoPunishEnabled = v end
OctHandlers["Block Break::Auto Punish::Punish Distance"] = function(v) BlockBreakState.AutoPunishDistance = v end
OctHandlers["Block Break::Auto Punish::Punish Angle (Degrees)"] = function(v) BlockBreakState.AutoPunishAngle = v end
OctHandlers["Alt Farm::Alt Role (Victim)::Choose Attacker"] = function(v)
if v == "None" then v = "" end
AltFarmState.farmtargetname = v
end
OctHandlers["Alt Farm::Alt Role (Victim)::Update Player List"] = function()
local items = _c84()
if type(items) ~= "table" then items = { items } end
if #items == 0 then items = { "None" } end
OctSetItems("Alt Farm::Alt Role (Victim)::Choose Attacker", items)
OctNotify("Player list updated!", 2)
end
OctHandlers["Alt Farm::Alt Role (Victim)::Start Alt Farm (Victim)"] = function(v)
pcall(_c93, v)
OctNotify(v and "Alt Farm Started" or "Alt Farm Stopped", 2)
end
OctHandlers["Alt Farm::Attacker Role (Main)::Start Auto Attack"] = function(v)
pcall(_c92, v)
OctNotify(v and "Auto Attack Started" or "Auto Attack Stopped", 2)
end
OctHandlers["Character Specials::Nanami::Auto Ratio"] = function(v)
SpecialsState.NanamiRatio = v
pcall(_c94, v)
end
OctHandlers["Character Specials::Todo::Auto Perfect Clap"] = function(v)
SpecialsState.TodoAutoPerfectClap = v
end
OctHandlers["Character Specials::Todo::Todo Bring Target"] = function(v)
if v == "None" then v = "" end
SpecialsState.TodoBringTarget = v
end
OctHandlers["Character Specials::Todo::Refresh Targets"] = function()
OctTodoRefreshTargets()
OctNotify("Todo targets refreshed!", 2)
end
OctHandlers["Character Specials::Todo::Todo Bring"] = function()
OctTodoBring()
end
OctHandlers["Character Specials::Yuki::Garuda Rebound"] = function(v) SpecialsState.GarudaRebound = v end
OctHandlers["Character Specials::Yuki::Garuda Delay"] = function(v) SpecialsState.GarudaDelay = v end
OctHandlers["Character Specials::Yuji::Auto WCS"] = function(v) SpecialsState.AutoWCS = v end
OctHandlers["Character Specials::Naoya::Naoya Infinite Front Dash"] = function(v)
SpecialsState.NaoyaDashActive = v
pcall(_c95, v)
end
OctHandlers["Character Specials::Higuruma::Auto QTE (Final Judgement)"] = function(v)
SpecialsState.HiguQTE = v
pcall(_c96, v)
end
OctHandlers["Character Specials::Higuruma::Auto Vote (Domain)"] = function(v)
SpecialsState.AutoDomain = v
pcall(_c98, v)
end
OctHandlers["Character Specials::Hakari::Auto Door - Hakari"] = function(v) SpecialsState.AutoDoorHakari = v end
OctHandlers["Character Specials::Hakari::Fever Crusher"] = function(v) SpecialsState.FeverCrusher = v end
OctHandlers["Character Specials::Mahito::Auto Body Repel"] = function(v) SpecialsState.AutoBodyRepel = v end
OctHandlers["Character Specials::Auto Blackflashes::Heian Sukuna Blackflash"] = function(v) SpecialsState.HeianSukunaBF = v end
OctHandlers["Character Specials::Auto Blackflashes::Heian Cleave Delay"] = function(v) SpecialsState.CleaveDelay = v end
OctHandlers["Character Specials::Auto Blackflashes::Mahito Blackflash"] = function(v) SpecialsState.MahitoBF = v end
OctHandlers["Character Specials::Auto Blackflashes::Todo Blackflash"] = function(v) SpecialsState.TodoBF = v end
OctHandlers["Character Specials::Auto Blackflashes::Yuta Blackflash"] = function(v) SpecialsState.YutaBF = v end
OctHandlers["Misc::Misc::Invisible"] = function(v)
MiscState.IsInvisible = v
pcall(function() _c112.toggle(v) end)
OctNotify(v and "Invisibility Enabled" or "Invisibility Disabled", 2)
end
OctHandlers["Misc::Misc::Force Reset"] = function()
OctForceReset()
end
OctHandlers["Misc::Misc::Infinite Dash"] = function(v)
pcall(_c113, v)
end
OctHandlers["Misc::Misc::Unlock Extra Emote Slot"] = function(v)
pcall(_c114, v)
end
OctHandlers["Misc::Misc::Call Train"] = function()
OctCallTrain()
end
OctHandlers["Misc::Misc::Old Ladder"] = function()
OctOldLadder()
end
OctHandlers["Misc::Misc::Noclip Domain"] = function(v)
OctToggleNoclipDomain(v)
end
OctHandlers["Misc::Misc::Global Noclip"] = function(v)
if OctToggleGlobalNoclip then OctToggleGlobalNoclip(v) end
end
OctHandlers["Misc::Misc::Auto Evade"] = function(v)
if OctSetAutoEvade then OctSetAutoEvade(v) end
end
OctHandlers["Misc::Misc::Auto Evade Distance"] = function(v)
if AutoEvadeState then AutoEvadeState.Distance = tonumber(v) or 18 end
end
OctHandlers["Misc::Misc::Infinite Parkour"] = function(v)
OctToggleInfiniteParkour(v)
end
OctHandlers["Builder::Build::Steal Build"] = function()
if OctBuilderSteal then OctBuilderSteal() end
end
OctHandlers["Builder::Build::Build"] = function()
if OctBuilderBuild then OctBuilderBuild() end
end
OctHandlers["Builder::Build::Destroy Build"] = function()
if OctBuilderDestroy then OctBuilderDestroy() end
end
OctHandlers["Builder::Build::Preview"] = function(v)
if OctBuilderSetPreview then OctBuilderSetPreview(v) end
end
OctHandlers["Builder::Build::Distance"] = function(v)
if BuilderState then BuilderState.Distance = tonumber(v) or 20 end
end
OctHandlers["Builder::Build::Rotation"] = function(v)
if BuilderState then BuilderState.Rotation = tonumber(v) or 0 end
end
OctHandlers["Builder::Build::Model Scale"] = function(v)
if BuilderState then
BuilderState.Scale = tonumber(v) or 1
if OctBuilderSetPreview then OctBuilderSetPreview(BuilderState.PreviewEnabled) end
end
end
OctHandlers["Builder::Build::No Limit"] = function(v)
if BuilderState then
BuilderState.NoLimit = v == true
if BuilderState.NoLimit then
OctNotify("Voxel limit overridden: builds over 500 voxels will proceed (throttled).", 3)
else
OctNotify("Voxel safe limit restored (500).", 2)
end
end
end
OctHandlers["Builder::Assets::Asset or Filename"] = function(v)
if BuilderState then BuilderState.AssetInput = tostring(v or "") end
end
OctHandlers["Builder::Assets::Thumbnail Block"] = function(v)
if BuilderState then BuilderState.ThumbBlock = v == true end
end
OctHandlers["Builder::Assets::Load Asset ID"] = function()
if OctBuilderLoadAssetId then OctBuilderLoadAssetId(BuilderState and BuilderState.AssetInput or "") end
end
OctHandlers["Builder::Assets::Saved Blueprints"] = function(v)
if BuilderState then BuilderState.SelectedBlueprint = tostring(v or "None") end
end
OctHandlers["Builder::Assets::Load Blueprint"] = function()
if BuilderState and BuilderState.SelectedBlueprint and BuilderState.SelectedBlueprint ~= "None" then
if OctBuilderLoadFile then OctBuilderLoadFile(BuilderState.SelectedBlueprint) end
end
end
OctHandlers["Builder::Models::3D Model"] = function(v)
if BuilderState then BuilderState.Selected3D = tostring(v or "None") end
end
OctHandlers["Builder::Models::Refresh 3D Models"] = function()
if OctBuilderRefreshModels then OctBuilderRefreshModels(true) end
end
OctHandlers["Builder::Models::Load 3D Model"] = function()
if BuilderState and BuilderState.Selected3D and BuilderState.Selected3D ~= "None" then
if OctBuilderLoadModel3D then OctBuilderLoadModel3D(BuilderState.Selected3D) end
end
end
OctHandlers["Builder::Images::Image File"] = function(v)
if BuilderState then BuilderState.SelectedImage = tostring(v or "None") end
end
OctHandlers["Builder::Images::Refresh Images"] = function()
if OctBuilderRefreshImages then OctBuilderRefreshImages(true) end
end
OctHandlers["Builder::Images::Load Image"] = function()
if BuilderState and BuilderState.SelectedImage and BuilderState.SelectedImage ~= "None" then
if OctBuilderLoadImage then OctBuilderLoadImage(BuilderState.SelectedImage) end
end
end
OctHandlers["Builder::Images::Image Width"] = function(v)
if BuilderState then BuilderState.ImageWidth = math.clamp(math.floor(tonumber(v) or 20), 2, 100) end
end
OctHandlers["Builder::Images::Image Length"] = function(v)
if BuilderState then BuilderState.ImageLength = math.clamp(math.floor(tonumber(v) or 20), 2, 100) end
end
OctHandlers["Builder::Images::Image Size"] = function(v)
if BuilderState then BuilderState.ImageSize = math.clamp(math.floor(tonumber(v) or 1), 1, 4) end
end
OctHandlers["Builder::Images::Image Background"] = function(v)
if BuilderState then BuilderState.ImageBackground = v == true end
end
OctHandlers["Builder::Images::Image Quality"] = function(v)
if BuilderState then BuilderState.ImageQuality = tostring(v or "Medium") end
end
OctHandlers["Builder::Settings::Block Type"] = function(v)
if BuilderState then BuilderState.BlockType = tostring(v or "Auto") end
end
OctHandlers["Builder::Settings::Voxel Safe Limit"] = function(v)
if BuilderState then
BuilderState.VoxelLimit = math.clamp(math.floor(tonumber(v) or 500), 1, 100000)
end
end
OctHandlers["Builder::Settings::Build Detail"] = function(v)
if BuilderState then BuilderState.Detail = tostring(v or "Medium") end
end
OctHandlers["Misc::Movement::Flight"] = function(v)
_c111(v)
end
OctHandlers["Misc::Movement::Flight Keybind"] = function(v)
MiscStateFlight.Keybind = v
end
OctHandlers["Misc::Movement::Base Speed"] = function(v)
MiscStateFlight.BaseSpeed = v
end
OctHandlers["Misc::Movement::Boost Speed (Shift)"] = function(v)
MiscStateFlight.SprintSpeed = v
end
OctHandlers["Misc::Movement::Max FOV"] = function(v)
MiscStateFlight.MaxFOV = v
end
OctHandlers["Visuals::ESP Controls::Player Chams"] = function(v) ESPState.ChamsEnabled = v end
OctHandlers["Visuals::ESP Controls::Player Name ESP"] = function(v) ESPState.NameEnabled = v end
OctHandlers["Visuals::ESP Controls::Character ESP"] = function(v) ESPState.CharacterEnabled = v end
OctHandlers["Visuals::Items::Item ESP"] = function(v) ESPState.ItemsEnabled = v end
OctHandlers["Spoofer::avatar spoofer::username or user id"] = function(v)
OctText.avatar = v
end
OctHandlers["Spoofer::avatar spoofer::apply avatar"] = function()
OctApplyAvatar()
end
OctHandlers["Spoofer::kills spoofer::desired kills"] = function(v)
KillsSpoofState.DesiredKills = tonumber(v) or 0
end
OctHandlers["Spoofer::kills spoofer::enable kills spoof"] = function(v)
OctToggleKillsSpoof(v)
end
OctHandlers["Spoofer::fps spoofer::minimum fps"] = function(v)
FPSSpoofState.Min = tonumber(v) or 60
end
OctHandlers["Spoofer::fps spoofer::maximum fps"] = function(v)
FPSSpoofState.Max = tonumber(v) or 120
end
OctHandlers["Spoofer::fps spoofer::enable fps spoof"] = function(v)
OctToggleFPSSpoof(v)
end
OctHandlers["Config::Config Manager::Config Name"] = function(v)
OctConfigName = v
end
OctHandlers["Config::Config Manager::Saved Configs"] = function(v)
if v ~= "None" then OctSelectedConfig = v end
end
OctHandlers["Config::Config Manager::Save Config"] = function()
OctSaveConfig()
end
OctHandlers["Config::Config Manager::Load Config"] = function()
OctLoadConfig()
end
OctHandlers["Config::Config Manager::Delete Config"] = function()
OctDeleteConfig()
end
OctHandlers["Config::Config Manager::Refresh Config List"] = function()
OctRefreshConfigs()
OctNotify("Config list refreshed!", 2)
end
OctHandlers["Config::Auto Load::Auto Load Config"] = function(v)
if v ~= "None" then AutoLoadState.ConfigName = v end
OctSyncAutoLoad()
end
OctHandlers["Config::Auto Load::Enable Auto Load"] = function(v)
AutoLoadState.Enabled = v
OctSyncAutoLoad()
end
OctHandlers["FFlags::Manual Execution::Execution Mode"] = function(v)
if not OctIsNone(v) then FFlagState.Mode = v end
end
OctHandlers["FFlags::Manual Execution::Set Flag Name"] = function(v)
FFlagState.FlagName = v
end
OctHandlers["FFlags::Manual Execution::Input FFlag Data"] = function(v)
FFlagState.FlagData = v
end
OctHandlers["FFlags::Manual Execution::Execute Flag"] = function()
OctExecuteFlag()
end
OctHandlers["FFlags::Saved FFlags::Select Saved"] = function(v)
if v ~= "None" then FFlagState.SelectedSaved = v end
end
OctHandlers["FFlags::Saved FFlags::Save Current Flag"] = function()
if FFlagState.FlagName ~= "" and FFlagState.FlagData ~= "" then
FFlagState.SavedFlags[FFlagState.FlagName] = { Type = FFlagState.Mode, Data = FFlagState.FlagData }
OctSaveFlagsFile()
OctRefreshSavedFlags()
OctNotify("Flag Saved to Workspace!", 2)
else
OctNotify("Name and Data are required!", 2)
end
end
OctHandlers["FFlags::Saved FFlags::Execute Saved"] = function()
OctExecuteSavedFlag()
end
OctHandlers["FFlags::Global Repositories::Repository Flags"] = function(v)
if not OctIsNone(v) then FFlagState.SelectedGlobal = v end
end
OctHandlers["FFlags::Global Repositories::Execute Global"] = function()
OctExecuteGlobalFlag()
end
OctUI_Init()
OctUI_Tab("Blackflash", "lucide:sparkles")
OctUI_Section("Blackflash", "Black Flash Chain", "left", "lucide:zap")
OctUI_Toggle("Blackflash", "Black Flash Chain", "Enable blackflash chain", false)
OctUI_Toggle("Blackflash", "Black Flash Chain", "Lock camera during dash", true)
OctUI_Dropdown("Blackflash", "Black Flash Chain", "Input Mode", {"Both", "Auto", "Keybind"}, "Both", false)
OctUI_Keybind("Blackflash", "Black Flash Chain", "Manual dash keybind", Enum.KeyCode.E)
OctUI_Section("Blackflash", "config", "right", "lucide:settings")
OctUI_Slider("Blackflash", "config", "max distance", 5, 50, 15, 0)
OctUI_Slider("Blackflash", "config", "bf fire delay", 0.1, 1, 0.2, 2)
OctUI_Slider("Blackflash", "config", "Dash duration", 0.1, 1, 0.35, 2)
OctUI_Slider("Blackflash", "config", "lock time after dash", 0, 0.5, 0.1, 2)
OctUI_Dropdown("Blackflash", "config", "Easing style", {"Linear", "Sine", "Quad", "Cubic", "Quart", "Quint", "Expo", "Circ", "Elastic", "Back", "Bounce"}, "Cubic", false)
OctUI_Dropdown("Blackflash", "config", "Easing direction", {"In", "Out", "InOut"}, "Out", false)
OctUI_Tab("Auto Block", "lucide:shield")
OctUI_Section("Auto Block", "Auto Block V2", "left", "lucide:shield")
OctUI_Toggle("Auto Block", "Auto Block V2", "Enable Auto Block", false)
OctUI_Toggle("Auto Block", "Auto Block V2", "Block Only Locked Target", false)
OctUI_Toggle("Auto Block", "Auto Block V2", "Block Only Ahead", false)
OctUI_Slider("Auto Block", "Auto Block V2", "Block Ahead Angle (Degrees)", 10, 180, 75, 0)
OctUI_Toggle("Auto Block", "Auto Block V2", "Block Selected Player", false)
OctUI_Dropdown("Auto Block", "Auto Block V2", "Select Player to Block", {}, "", false)
OctUI_Button("Auto Block", "Auto Block V2", "Refresh Players")
OctUI_Slider("Auto Block", "Auto Block V2", "Detection Distance", 5, 150, 50, 0)
OctUI_Section("Auto Block", "Auto Counter", "right", "lucide:swords")
OctUI_Toggle("Auto Block", "Auto Counter", "Enable Auto Counter", false)
OctUI_Toggle("Auto Block", "Auto Counter", "Counter Only Locked Target", false)
OctUI_Toggle("Auto Block", "Auto Counter", "Counter Only Selected Player", false)
OctUI_Dropdown("Auto Block", "Auto Counter", "Select Player to Counter", {}, "", false)
OctUI_Button("Auto Block", "Auto Counter", "Refresh Players (Counter)")
OctUI_Toggle("Auto Block", "Auto Counter", "Counter Only Ahead", false)
OctUI_Slider("Auto Block", "Auto Counter", "Ahead Angle (Degrees)", 10, 180, 75, 0)
OctUI_Slider("Auto Block", "Auto Counter", "Counter Distance", 1, 150, 20, 0)
OctUI_Tab("Lock", "lucide:crosshair")
OctUI_Section("Lock", "Target Lock", "left", "lucide:target")
OctUI_Toggle("Lock", "Target Lock", "Enable Lock", false)
OctUI_Toggle("Lock", "Target Lock", "Mobile Lock Button", false)
OctUI_Toggle("Lock", "Target Lock", "Lock ESP", false)
OctUI_Toggle("Lock", "Target Lock", "Sticky Target (Until Dead)", false)
OctUI_Dropdown("Lock", "Target Lock", "Method", {"Camera", "Body"}, "Camera", false)
OctUI_Dropdown("Lock", "Target Lock", "Target Mode", {"Closest", "Closest to Mouse"}, "Closest", false)
OctUI_Dropdown("Lock", "Target Lock", "Target Part", {"Head", "HumanoidRootPart"}, "HumanoidRootPart", false)
OctUI_Slider("Lock", "Target Lock", "Smoothness", 0, 20, 0, 1)
OctUI_Slider("Lock", "Target Lock", "Camera Side Offset", -8, 8, 1.75, 0)
OctUI_Tab("Kill All", "lucide:skull")
OctUI_Section("Kill All", "Anti Cheat Bypass", "left", "lucide:shield-alert")
OctUI_Label("Kill All", "Anti Cheat Bypass", "Status: anti cheat not bypassed")
OctUI_Toggle("Kill All", "Anti Cheat Bypass", "Start AC Bypass", false)
OctUI_Section("Kill All", "Gojo 0.2 Ultimate", "right", "lucide:eye")
OctUI_Button("Kill All", "Gojo 0.2 Ultimate", "Gojo 0.2 Kill All")
OctUI_Toggle("Kill All", "Gojo 0.2 Ultimate", "Exclude Domains", false)
OctUI_Toggle("Kill All", "Gojo 0.2 Ultimate", "Exclude Players", false)
OctUI_Dropdown("Kill All", "Gojo 0.2 Ultimate", "Exclude Players List", {}, {}, true)
OctUI_Button("Kill All", "Gojo 0.2 Ultimate", "Refresh Player List")
OctUI_Slider("Kill All", "Gojo 0.2 Ultimate", "TP Stay Time", 0.01, 0.5, 0.05, 2)
OctUI_Dropdown("Kill All", "Gojo 0.2 Ultimate", "Modes", {"Teleport to low hp player first", "invis + teleport", "tp + die at end", "tp + invis + die at end"}, "Teleport to low hp player first", false)
OctUI_Tab("Target", "lucide:crosshair")
OctUI_Section("Target", "Target Controls", "left", "")
OctUI_Viewport("Target", "Attach Preview", "right", 250, 16, true, 0)
OctUI_Dropdown("Target", "Target Controls", "Select Target", {}, "", false)
OctUI_Label("Target", "Target Controls", "Target: none")
OctUI_Button("Target", "Target Controls", "Target Nearest")
OctUI_Button("Target", "Target Controls", "Refresh Players")
OctUI_Toggle("Target", "Target Controls", "Attach to Target", false)
OctUI_Toggle("Target", "Target Controls", "Orbit", false)
OctUI_Toggle("Target", "Target Controls", "Auto Attach When Near", false)
OctUI_Slider("Target", "Target Controls", "Auto Attach Range", 5, 150, 30, 0)
OctUI_Toggle("Target", "Target Controls", "Avoid Attacks While Orbiting", false)
OctUI_Slider("Target", "Target Controls", "Avoid Distance (behind target)", 2, 20, 5.5, 1)
OctUI_Keybind("Target", "Target Controls", "Toggle Attach Keybind", Enum.KeyCode.Unknown)
OctUI_Button("Target", "Target Controls", "Detach (emergency?)")
OctUI_Section("Target", "Orbit", "left", "")
OctUI_Slider("Target", "Orbit", "Orbit Speed", 1, 15, 2, 1)
OctUI_Slider("Target", "Orbit", "Orbit Radius", 1, 20, 6, 1)
OctUI_Slider("Target", "Orbit", "Orbit Height", -10, 15, 0, 1)
OctUI_Section("Target", "Attachment Offsets", "right", "")
OctUI_Slider("Target", "Attachment Offsets", "Offset X (Side)", -15, 15, 0, 1)
OctUI_Slider("Target", "Attachment Offsets", "Offset Y (Height)", -15, 15, 0, 1)
OctUI_Slider("Target", "Attachment Offsets", "Offset Z (Distance)", -15, 15, 5, 1)
OctUI_Slider("Target", "Attachment Offsets", "Smoothing (0 = snap)", 0, 0.5, 0, 2)
OctUI_Toggle("Target", "Attachment Offsets", "Prediction", false)
OctUI_Slider("Target", "Attachment Offsets", "Prediction Strength", 0, 0.5, 0.12, 2)
OctUI_Section("Target", "Visuals", "left", "")
OctUI_Toggle("Target", "Visuals", "Target ESP", false)
OctUI_Toggle("Target", "Visuals", "Spectate Target", false)
OctUI_Toggle("Target", "Visuals", "Include Dummies?", false)
OctUI_Tab("Stand", "lucide:user-plus")
OctUI_Section("Stand", "Main Target", "left", "")
OctUI_Section("Stand", "Utility", "right", "")
OctUI_Dropdown("Stand", "Main Target", "Select Target", {}, "", false)
OctUI_Button("Stand", "Main Target", "Refresh Targets")
OctUI_Toggle("Stand", "Main Target", "Attach", false)
OctUI_Toggle("Stand", "Main Target", "Attach on Sound", false)
OctUI_Toggle("Stand", "Main Target", "Main Target ESP", false)
OctUI_Toggle("Stand", "Main Target", "Spectate Main Target", false)
OctUI_Dropdown("Stand", "Utility", "Select Utility Target", {}, "", false)
OctUI_Button("Stand", "Utility", "Refresh Utility Targets")
OctUI_Button("Stand", "Utility", "Bring to User's Front")
OctUI_Toggle("Stand", "Utility", "Abuse Target", false)
OctUI_Toggle("Stand", "Utility", "Aura (auto M1 nearby)", false)
OctUI_Toggle("Stand", "Utility", "Auto Soda On Low Health", false)
OctUI_Toggle("Stand", "Utility", "Utility Target ESP", false)
OctUI_Toggle("Stand", "Utility", "Spectate Utility Target", false)
OctUI_Tab("Dash Assist", "lucide:move-horizontal")
OctUI_Section("Dash Assist", "Side Dash Assist", "left", "")
OctUI_Toggle("Dash Assist", "Side Dash Assist", "Enable Side Dash Assist", false)
OctUI_Toggle("Dash Assist", "Side Dash Assist", "Lock Camera On Enemy", false)
OctUI_Toggle("Dash Assist", "Side Dash Assist", "Dash Only If Facing Front", false)
OctUI_Toggle("Dash Assist", "Side Dash Assist", "Punish After Dash (Auto M1)", false)
OctUI_Keybind("Dash Assist", "Side Dash Assist", "Dash Keybind", Enum.KeyCode.J)
OctUI_Slider("Dash Assist", "Side Dash Assist", "Detection Range", 10, 150, 60, 0)
OctUI_Slider("Dash Assist", "Side Dash Assist", "Behind Distance", 1, 15, 5, 1)
OctUI_Slider("Dash Assist", "Side Dash Assist", "Flight Duration", 0.1, 1, 0.42, 2)
OctUI_Section("Dash Assist", "Settings", "right", "lucide:settings")
OctUI_Slider("Dash Assist", "Settings", "Curve Strength", 0, 25, 10, 1)
OctUI_Slider("Dash Assist", "Settings", "Arch Height", 0, 10, 3, 1)
OctUI_Slider("Dash Assist", "Settings", "Punish Delay", 0.05, 1, 0.15, 2)
OctUI_Slider("Dash Assist", "Settings", "Lock Duration", 0.1, 1.5, 0.35, 2)
OctUI_Tab("Character", "lucide:user")
OctUI_Section("Character", "Modifiers", "left", "lucide:face-slightly-smiling-plus")
OctUI_Toggle("Character", "Modifiers", "Silent Animations", false)
OctUI_Toggle("Character", "Modifiers", "Anti-Ragdoll", false)
OctUI_Toggle("Character", "Modifiers", "Hitbox Expander", false)
OctUI_Slider("Character", "Modifiers", "Hitbox Size", 1, 100, 15, 0)
OctUI_Toggle("Character", "Modifiers", "Enable Dash Multiplier", false)
OctUI_Slider("Character", "Modifiers", "Dash Multiplier Value", 1, 20, 5, 1)
OctUI_Toggle("Character", "Modifiers", "Knockback Multiplier", false)
OctUI_Textbox("Character", "Modifiers", "Knockback Force", "e.g. 40")
OctUI_Dropdown("Character", "Modifiers", "Anti-Stun Target", {"All", "Stun Only", "Knockback Only"}, "All", false)
OctUI_Dropdown("Character", "Modifiers", "Anti-Stun Mode", {"Legit", "Blatant"}, "Legit", false)
OctUI_Toggle("Character", "Modifiers", "Anti-Stun / Knockback", false)
OctUI_Tab("Teleports", "lucide:map-pin")
OctUI_Section("Teleports", "Teleport (use bypass before using)", "left", "")
OctUI_Dropdown("Teleports", "Teleport (use bypass before using)", "Location", {"Bowling", "Convenience Store", "Court", "Graveyard", "Jail", "Piano", "Restaurant", "Rhythm Game", "Sewers 1", "Sewers 2", "Shenanigans Mall", "Storage House", "Towers", "Train Button", "Train Station", "Train Station Exit", "Tze's", "Under the Map", "Unlicensed Studios"}, "Bowling", false)
OctUI_Button("Teleports", "Teleport (use bypass before using)", "Teleport")
OctUI_Section("Teleports", "Save Location", "right", "")
OctUI_Textbox("Teleports", "Save Location", "Location Name", "Enter name...")
OctUI_Dropdown("Teleports", "Save Location", "Saved Locations", {}, "", false)
OctSetItems("Teleports::Save Location::Saved Locations", {})
OctUI_Button("Teleports", "Save Location", "Save Current Position")
OctUI_Button("Teleports", "Save Location", "Go to Saved Location")
OctUI_Section("Teleports", "Item Grabber", "left", "lucide:axe")
OctUI_Dropdown("Teleports", "Item Grabber", "Select Item", {}, "", false)
OctUI_Button("Teleports", "Item Grabber", "Refresh Items")
OctUI_Button("Teleports", "Item Grabber", "Grab Item")
OctUI_Tab("Block Break", "lucide:swords")
OctUI_Section("Block Break", "Block Break", "left", "lucide:shield-x")
OctUI_Toggle("Block Break", "Block Break", "Enable Block Break", false)
OctUI_Toggle("Block Break", "Block Break", "Lock Behind Enemy", false)
OctUI_Toggle("Block Break", "Block Break", "Block Break Cooldown", false)
OctUI_Toggle("Block Break", "Block Break", "Block Break Only Locked Target", false)
OctUI_Toggle("Block Break", "Block Break", "do 2 m1", false)
OctUI_Section("Block Break", "Config", "right", "lucide:settings")
OctUI_Slider("Block Break", "Config", "Cooldown Time (s)", 1, 10, 3, 1)
OctUI_Slider("Block Break", "Config", "BB Detection Distance", 5, 40, 15, 0)
OctUI_Slider("Block Break", "Config", "Behind Radius", 2, 10, 4.5, 1)
OctUI_Slider("Block Break", "Config", "Dash Duration (s)", 0.05, 1, 0.35, 2)
OctUI_Slider("Block Break", "Config", "BB Curve Strength", 0, 30, 8, 1)
OctUI_Section("Block Break", "Auto Punish", "left", "lucide:cpu")
OctUI_Toggle("Block Break", "Auto Punish", "Enable Auto Punish", false)
OctUI_Slider("Block Break", "Auto Punish", "Punish Distance", 5, 50, 15, 0)
OctUI_Slider("Block Break", "Auto Punish", "Punish Angle (Degrees)", 10, 180, 45, 0)
OctUI_Tab("Alt Farm", "lucide:users")
OctUI_Section("Alt Farm", "Alt Role (Victim)", "left", "")
OctUI_Dropdown("Alt Farm", "Alt Role (Victim)", "Choose Attacker", {}, "", false)
OctUI_Button("Alt Farm", "Alt Role (Victim)", "Update Player List")
OctUI_Toggle("Alt Farm", "Alt Role (Victim)", "Start Alt Farm (Victim)", false)
OctUI_Section("Alt Farm", "Attacker Role (Main)", "right", "")
OctUI_Toggle("Alt Farm", "Attacker Role (Main)", "Start Auto Attack", false)
OctUI_Tab("Character Specials", "lucide:star")
OctUI_Section("Character Specials", "Nanami", "left", "")
OctUI_Section("Character Specials", "Todo", "right", "")
OctUI_Section("Character Specials", "Yuki", "left", "")
OctUI_Section("Character Specials", "Yuji", "left", "")
OctUI_Section("Character Specials", "Naoya", "right", "")
OctUI_Section("Character Specials", "Higuruma", "right", "")
OctUI_Section("Character Specials", "Hakari", "right", "")
OctUI_Section("Character Specials", "Mahito", "right", "")
OctUI_Toggle("Character Specials", "Nanami", "Auto Ratio", false)
OctUI_Toggle("Character Specials", "Todo", "Auto Perfect Clap", false)
OctUI_Dropdown("Character Specials", "Todo", "Todo Bring Target", {}, "", false)
OctUI_Button("Character Specials", "Todo", "Refresh Targets")
OctUI_Button("Character Specials", "Todo", "Todo Bring")
OctUI_Toggle("Character Specials", "Yuki", "Garuda Rebound", false)
OctUI_Slider("Character Specials", "Yuki", "Garuda Delay", 0, 3, 1, 2)
OctUI_Toggle("Character Specials", "Yuji", "Auto WCS", false)
OctUI_Toggle("Character Specials", "Naoya", "Naoya Infinite Front Dash", false)
OctUI_Toggle("Character Specials", "Higuruma", "Auto QTE (Final Judgement)", false)
OctUI_Toggle("Character Specials", "Higuruma", "Auto Vote (Domain)", false)
OctUI_Toggle("Character Specials", "Hakari", "Auto Door - Hakari", false)
OctUI_Toggle("Character Specials", "Hakari", "Fever Crusher", false)
OctUI_Toggle("Character Specials", "Mahito", "Auto Body Repel", false)
OctUI_Section("Character Specials", "Auto Blackflashes", "left", "")
OctUI_Toggle("Character Specials", "Auto Blackflashes", "Heian Sukuna Blackflash", false)
OctUI_Slider("Character Specials", "Auto Blackflashes", "Heian Cleave Delay", 0, 1, 0.2, 2)
OctUI_Toggle("Character Specials", "Auto Blackflashes", "Mahito Blackflash", false)
OctUI_Toggle("Character Specials", "Auto Blackflashes", "Todo Blackflash", false)
OctUI_Toggle("Character Specials", "Auto Blackflashes", "Yuta Blackflash", false)
OctUI_Tab("Misc", "lucide:pyramid")
OctUI_Section("Misc", "Misc", "left", "")
OctUI_Toggle("Misc", "Misc", "Invisible", false)
OctUI_Button("Misc", "Misc", "Force Reset")
OctUI_Toggle("Misc", "Misc", "Infinite Dash", false)
OctUI_Toggle("Misc", "Misc", "Unlock Extra Emote Slot", false)
OctUI_Button("Misc", "Misc", "Call Train")
OctUI_Button("Misc", "Misc", "Old Ladder")
OctUI_Toggle("Misc", "Misc", "Noclip Domain", false)
OctUI_Toggle("Misc", "Misc", "Infinite Parkour", false)
OctUI_Section("Misc", "Movement", "right", "")
OctUI_Toggle("Misc", "Movement", "Flight", false)
OctUI_Keybind("Misc", "Movement", "Flight Keybind", Enum.KeyCode.Unknown)
OctUI_Slider("Misc", "Movement", "Base Speed", 50, 500, 150, 0)
OctUI_Slider("Misc", "Movement", "Boost Speed (Shift)", 100, 1000, 300, 0)
OctUI_Slider("Misc", "Movement", "Max FOV", 70, 120, 120, 0)
OctUI_Tab("Visuals", "lucide:eye")
OctUI_Section("Visuals", "ESP Controls", "left", "")
OctUI_Toggle("Visuals", "ESP Controls", "Player Chams", false)
OctUI_Toggle("Visuals", "ESP Controls", "Player Name ESP", false)
OctUI_Toggle("Visuals", "ESP Controls", "Character ESP", false)
OctUI_Section("Visuals", "Items", "right", "")
OctUI_Toggle("Visuals", "Items", "Item ESP", false)
OctUI_Tab("Spoofer", "lucide:boxes")
OctUI_Section("Spoofer", "avatar spoofer", "left", "")
OctUI_Section("Spoofer", "kills spoofer", "left", "")
OctUI_Section("Spoofer", "fps spoofer", "right", "")
OctUI_Textbox("Spoofer", "avatar spoofer", "username or user id", "enter name or id...")
OctUI_Button("Spoofer", "avatar spoofer", "apply avatar")
OctUI_Textbox("Spoofer", "kills spoofer", "desired kills", "enter kills...")
OctUI_Toggle("Spoofer", "kills spoofer", "enable kills spoof", false)
OctUI_Textbox("Spoofer", "fps spoofer", "minimum fps", "enter minimum value...")
OctUI_Textbox("Spoofer", "fps spoofer", "maximum fps", "enter maximum value...")
OctUI_Toggle("Spoofer", "fps spoofer", "enable fps spoof", false)
OctUI_Tab("Config", "lucide:settings")
OctUI_Section("Config", "Config Manager", "left", "")
OctUI_Textbox("Config", "Config Manager", "Config Name", "Enter name to save...")
OctUI_Dropdown("Config", "Config Manager", "Saved Configs", {}, "", false)
OctUI_Section("Config", "Auto Load", "right", "")
OctUI_Dropdown("Config", "Auto Load", "Auto Load Config", {}, "", false)
OctUI_Toggle("Config", "Auto Load", "Enable Auto Load", false)
OctUI_Button("Config", "Config Manager", "Save Config")
OctUI_Button("Config", "Config Manager", "Load Config")
OctUI_Button("Config", "Config Manager", "Delete Config")
OctUI_Button("Config", "Config Manager", "Refresh Config List")
OctUI_Tab("FFlags", "lucide:code")
OctUI_Section("FFlags", "Manual Execution", "left", "")
OctUI_Dropdown("FFlags", "Manual Execution", "Execution Mode", {"Json", "RAW/URL"}, "Json", false)
OctUI_Textbox("FFlags", "Manual Execution", "Set Flag Name", "Name to save as...")
OctUI_Textbox("FFlags", "Manual Execution", "Input FFlag Data", "Paste JSON string or URL...")
OctUI_Button("FFlags", "Manual Execution", "Execute Flag")
OctUI_Section("FFlags", "Saved FFlags", "right", "")
OctUI_Dropdown("FFlags", "Saved FFlags", "Select Saved", {"None"}, "None", false)
OctSetItems("FFlags::Saved FFlags::Select Saved", {"None"})
OctUI_Button("FFlags", "Saved FFlags", "Save Current Flag")
OctUI_Button("FFlags", "Saved FFlags", "Execute Saved")
OctUI_Section("FFlags", "Global Repositories", "right", "")
OctUI_Dropdown("FFlags", "Global Repositories", "Repository Flags", {"None"}, "None", false)
OctUI_Button("FFlags", "Global Repositories", "Execute Global")
OctUI_Toggle("Misc", "Misc", "Global Noclip", false)
OctUI_Toggle("Misc", "Misc", "Auto Evade", false)
OctUI_Slider("Misc", "Misc", "Auto Evade Distance", 5, 40, 18, 0)
OctUI_Tab("Builder", "lucide:hammer")
OctUI_Section("Builder", "Build", "left", "")
OctUI_Button("Builder", "Build", "Steal Build")
OctUI_Button("Builder", "Build", "Build")
OctUI_Button("Builder", "Build", "Destroy Build")
OctUI_Toggle("Builder", "Build", "Preview", false)
OctUI_Slider("Builder", "Build", "Distance", 5, 80, 20, 0)
OctUI_Slider("Builder", "Build", "Rotation", -180, 180, 0, 0)
OctUI_Slider("Builder", "Build", "Model Scale", 0.1, 10, 1, 2)
OctUI_Toggle("Builder", "Build", "No Limit", false)
OctUI_Section("Builder", "Assets", "right", "")
OctUI_Textbox("Builder", "Assets", "Asset or Filename", "Asset ID or Filename...")
OctUI_Toggle("Builder", "Assets", "Thumbnail Block", true)
OctUI_Button("Builder", "Assets", "Load Asset ID")
OctUI_Dropdown("Builder", "Assets", "Saved Blueprints", {"None"}, "None", false)
OctUI_Button("Builder", "Assets", "Load Blueprint")
OctUI_Section("Builder", "Models", "right", "")
OctUI_Dropdown("Builder", "Models", "3D Model", {"None"}, "None", false)
OctUI_Button("Builder", "Models", "Refresh 3D Models")
OctUI_Button("Builder", "Models", "Load 3D Model")
OctUI_Section("Builder", "Images", "right", "")
OctUI_Dropdown("Builder", "Images", "Image File", {"None"}, "None", false)
OctUI_Button("Builder", "Images", "Refresh Images")
OctUI_Button("Builder", "Images", "Load Image")
OctUI_Slider("Builder", "Images", "Image Width", 4, 100, 20, 0)
OctUI_Slider("Builder", "Images", "Image Length", 4, 100, 20, 0)
OctUI_Slider("Builder", "Images", "Image Size", 1, 4, 1, 0)
OctUI_Toggle("Builder", "Images", "Image Background", true)
OctUI_Dropdown("Builder", "Images", "Image Quality", {"Low", "Medium", "High", "Max"}, "Medium", false)
OctUI_Section("Builder", "Settings", "right", "")
OctUI_Dropdown("Builder", "Settings", "Block Type", {"Auto", "Part", "Mesh", "Texture", "Image", "Cylinder", "Sphere", "CornerWedge", "Wedge", "Truss", "Capsule"}, "Auto", false)
OctUI_Slider("Builder", "Settings", "Voxel Safe Limit", 50, 100000, 500, 0)
OctUI_Dropdown("Builder", "Settings", "Build Detail", {"Low", "Medium", "High", "Max"}, "Medium", false)
OctUI_Label("Builder", "Settings", "Status: Builder idle")
OctFinalize()
if OctBuilderInit then OctBuilderInit() end
