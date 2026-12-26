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
BFSettings.FireDelay = tonumber(BFSettings.FireDelay) or 0.33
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
BlackFlashState.AutoBFConn = nil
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
_c52 = function(_pa1)
if OctBFStartDash then return OctBFStartDash(_pa1) end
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
local _kb = _c34.Keybind
if type(_kb) == "string" then _kb = Enum.KeyCode[_kb] end
local p = e.KeyCode == _kb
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
_c80 = {["Under the Map"] = Vector3.new(-20.23, 129.9, -146.34), ["Unlicensed Studios"] = Vector3.new(196.86, 131.4, -37.27), ["Towers"] = Vector3.new(25.35, 131.4, 110.77), ["Train Button"] = Vector3.new(257.3, 130.4, 258.3), ["Bowling"] = Vector3.new(267.6, 133.0, -255.06), ["Restaurant"] = Vector3.new(-43.24, 133.4, -83.07), ["Storage House"] = Vector3.new(195.69, 132.4, 151.44), ["Sewers 1"] = Vector3.new(-148.14, 131.4, -127.22), ["Train Station"] = Vector3.new(185.27, 130.9, -97.17), ["Sewers 2"] = Vector3.new(60.84, 131.4, 167.47), ["Shenanigans Mall"] = Vector3.new(155.66, 132.4, -254.85), ["Rhythm Game"] = Vector3.new(12.23, 131.4, -315.03), ["Piano"] = Vector3.new(-86.38, 131.4, -252.48), ["Convenience Store"] = Vector3.new(-247.51, 131.4, -116.64), ["Court"] = Vector3.new(124.48, 131.4, -247.06), ["Graveyard"] = Vector3.new(228.55, 132.4, -130.48), ["Train Station Exit"] = Vector3.new(1.52, 130.9, 396.06), ["Tze's"] = Vector3.new(-55.3, 131.4, 245.42), ["Jail"] = Vector3.new(-243.84, 131.4, 126.97)}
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
local _bfd = tonumber(b.FireDelay)
if _bfd and _bfd >= 0.27 and _bfd <= 0.45 then BFSettings.FireDelay = _bfd else BFSettings.FireDelay = 0.33 end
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
if type(v) == "string" then v = Enum.KeyCode[v] or BFSettings.Keybind end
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
OctHandlers["Builder::Settings::Image Asset ID"] = function(v)
if BuilderState then BuilderState.ImageAssetId = tostring(v or "") end
end
OctHandlers["Builder::Settings::Mesh Asset ID"] = function(v)
if BuilderState then BuilderState.MeshAssetId = tostring(v or "") end
end
OctHandlers["Builder::Settings::Mesh Texture ID"] = function(v)
if BuilderState then BuilderState.MeshTextureId = tostring(v or "") end
end
OctHandlers["Builder::Settings::Mesh Scale"] = function(v)
if BuilderState then BuilderState.MeshScale = tonumber(v) or 1 end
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
OctUI_Toggle("Builder", "Assets", "Thumbnail Block", false)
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
OctUI_Textbox("Builder", "Settings", "Image Asset ID", "Public Decal/Image asset ID for Image/Texture blocks")
OctUI_Textbox("Builder", "Settings", "Mesh Asset ID", "Public Mesh asset ID for Mesh blocks")
OctUI_Textbox("Builder", "Settings", "Mesh Texture ID", "Public texture asset ID for Mesh blocks")
OctUI_Slider("Builder", "Settings", "Mesh Scale", 0.1, 20, 1, 2)
OctUI_Slider("Builder", "Settings", "Voxel Safe Limit", 50, 100000, 500, 0)
OctUI_Dropdown("Builder", "Settings", "Build Detail", {"Low", "Medium", "High", "Max"}, "Medium", false)
OctUI_Label("Builder", "Settings", "Status: Builder idle")
OctFinalize()
if OctBuilderInit then OctBuilderInit() end
