local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Core = game:GetService("CoreGui")
local gethui = protectgui or gethui or get_hidden_gui or Core

local SGUI = Instance.new("ScreenGui")
SGUI.Name = "uwublock"
SGUI.Enabled = true
SGUI.IgnoreGuiInset = true
SGUI.Parent = gethui == Core and gethui or gethui()

local Library = {["Category"] = {}}
function Library:CreateWindow()
	local Window = {}

	local function UI(Instance_Name, Properties)
		local newObj = Instance.new(Instance_Name)

		for i,v in pairs(Properties) do
			pcall(function()
				newObj[i] = v
			end)
		end

		return newObj
	end

	local Background_Frame = UI("Frame", {Parent = SGUI, Size = UDim2.new(0, 500, 0, 600), Visible = true, BackgroundTransparency = 0, Position = UDim2.new(0.5, -250, 0.5, -300), Active = true, BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(25,25,25)})
	UI("UICorner", {Parent = Background_Frame})

	local LeftBar
	local First
	local Dropdowns = {}
	
	SGUI:GetPropertyChangedSignal("Enabled"):Connect(function() task.wait() if SGUI.Enabled == false then for i,v in pairs(Dropdowns) do pcall(function() v.Visible = false end) end end end)
	
	function Window:Category(Category_Text)
		local Category = {}
		
		if not LeftBar then
			LeftBar = UI("Frame", {Parent = Background_Frame, Size = UDim2.new(0.2, 0, 0.95, 0), BackgroundTransparency = 0.75, Position = UDim2.new(0.01, 0, 0.025, 0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0)})
			UI("UICorner", {Parent = LeftBar})
			UI("UIGridLayout", {Parent = LeftBar, FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, FillDirectionMaxCells = 8, CellSize = UDim2.new(0.96, 0, 0.05, 0), CellPadding = UDim2.new(0, 0, 0, 10), SortOrder = Enum.SortOrder.LayoutOrder})
		end

		local Category_Button = UI("TextButton", {Parent = LeftBar, BorderSizePixel = 0, AutoButtonColor = false, BackgroundColor3 = Color3.new(0, 0, 0), TextSize = 14, Text = Category_Text, TextColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.75})
		UI("UICorner", {Parent = Category_Button})
		UI("UIStroke", {Parent = Category_Button, Enabled = true, Color = Color3.fromRGB(157, 90, 15), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1})

		local Category_Frame = UI("Frame", {Parent = Background_Frame, Size = UDim2.new(0.77, 0, 0.95, 0), Visible = First == nil and true or false, BackgroundTransparency = 1, Position = UDim2.new(0.22, 0, 0.025, 0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0)})
		local Layout = UI("UIListLayout", {Parent = Category_Frame, FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2.5)})

        Library.Category[#Library.Category + 1] = Category_Frame
		First = Category_Frame

		function Category:Toggle(Text)
			local Toggle = {}

			local back_Frame = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.fromRGB(0,0,0), BorderSizePixel = 0})
			local Label = UI("TextLabel", {Parent = back_Frame, Size = UDim2.new(0.90, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), Text = Text})
			local Button = UI("TextButton", {Parent = back_Frame, Size = UDim2.new(0.10, 0, 1, 0), Position = UDim2.new(0.90, 0, 0, 0), BackgroundColor3 = Color3.new(1, 0, 0), BorderSizePixel = 0, Text = ""})
			local _line = UI("Frame", {Parent = back_Frame, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})
			
			Toggle.Value = false
			function Toggle:ChangeValue(Bool)
				Toggle.Value = Bool
				Button.BackgroundColor3 = Toggle.Value == true and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
			end
			
			function Toggle:GetValue()
				return Toggle.Value
			end
			
			Button.MouseButton1Click:Connect(function()
				local Value = Toggle:GetValue()
				
				Toggle:ChangeValue(not Value)
			end)
			
			return Toggle, back_Frame
		end
		
		function Category:Button(Text, Function)
			local Button = {}

			local back_Frame = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.fromRGB(0,0,0), BorderSizePixel = 0})
			local TextButton = UI("TextButton", {Parent = back_Frame, Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, TextColor3 = Color3.new(1,1,1), TextSize = 14, BorderSizePixel = 0, Text = Text})
			local _line = UI("Frame", {Parent = back_Frame, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})
			
			Button.Button = TextButton

			TextButton.MouseButton1Click:Connect(function()
				Function(TextButton)
			end)

			return Button, back_Frame
		end
		
		function Category:Label(Text)
			local Label = {}

			local TextLabel = UI("TextLabel", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 25), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.new(0,0,0), BorderSizePixel = 0, TextSize = 10, TextColor3 = Color3.new(1,1,1), Text = Text})
			local _line = UI("Frame", {Parent = TextLabel, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})

			function Label:Text(Text)
				Text = Text or nil
				
				if Text then
					TextLabel.Text = Text
				end

				return TextLabel.Text
			end
			
			return Label, TextLabel
		end
		
		function Category:Textbox(Text)
			local Textbox = {}

			local back_Frame = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.fromRGB(0,0,0), BorderSizePixel = 0})
			local Label = UI("TextLabel", {Parent = back_Frame, Size = UDim2.new(0.85, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), Text = Text})
			local Box = UI("TextBox", {Parent = back_Frame, Size = UDim2.new(0.15, 0, 1, 0), Position = UDim2.new(0.85, 0, 0, 0), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, BackgroundTransparency = .75, Text = "...", PlaceholderText = "", TextColor3 = Color3.new(1,1,1)})
			local _line = UI("Frame", {Parent = back_Frame, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})

			function Textbox:GetText()
				return Box.Text == "" and Box.PlaceholderText or Box.Text
			end
			
			function Textbox:ChangeText(Text)
				local Text = Text or nil
				
				if Text then
					Box.PlaceholderText = Text
				end		
			end

			Box.FocusLost:Connect(function() task.wait()
				Box.PlaceholderText = Box.Text
			
				Box.Text = ""
			end)

			return Textbox, back_Frame
		end
		
		function Category:Slider(Text, Min, Max)
			local Slider = {}

			local back_Frame = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.fromRGB(0,0,0), BorderSizePixel = 0})
			local Label = UI("TextLabel", {Parent = back_Frame, Size = UDim2.new(0.75, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), Text = Text})
			local slider_BackFrame = UI("Frame", {Parent = back_Frame, Size = UDim2.new(.25, 0, 1, 0), Position = UDim2.new(0.75, 0, 0, 0), BackgroundTransparency = 1})
			local _slider = UI("Frame", {Parent = slider_BackFrame, Size = UDim2.new(1, 0, 0.15, 0), Position = UDim2.new(0, 0, .4, 0), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})
			UI("UICorner", {Parent = _slider})
			local TextButton = UI("TextButton", {Parent = slider_BackFrame, Size = UDim2.new(.035, 0, 1, 0), Position = UDim2.new(0.465, 0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, Text = "", AutoButtonColor = false})
			local _line = UI("Frame", {Parent = back_Frame, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})
			
			local static = Vector2.new(0, 0)
			
			local Entered = false
			slider_BackFrame.MouseEnter:Connect(function()
				Entered = true
			end)
			slider_BackFrame.MouseLeave:Connect(function()
				Entered = false
			end)
			
			local m1Down = false
			UIS.InputBegan:Connect(function(Inp, Proc)
				if Inp.UserInputType == Enum.UserInputType.MouseButton1 then
					if Entered then
						m1Down = true
						static = Vector2.new(Mouse.X, Mouse.Y)
					end
				end
			end)
			UIS.InputEnded:Connect(function(Inp, Proc)
				if Inp.UserInputType == Enum.UserInputType.MouseButton1 then
					m1Down = false
				end
			end)
			
			RunService.Stepped:Connect(function()
				if m1Down then
					local Minimum = _slider.AbsolutePosition.X
					local Maximum = _slider.AbsolutePosition.X+_slider.AbsoluteSize.X
					
					if TextButton.AbsolutePosition.X + (Mouse.X-static.X) > Minimum and TextButton.AbsolutePosition.X + (Mouse.X-static.X) < Maximum then
						TextButton.Position = TextButton.Position + UDim2.new(0, Mouse.X-static.X, 0, 0)
						static = Vector2.new(Mouse.X, Mouse.Y)
					end
				end
			end)
			
			function Slider:GetValue()
				local minimum = _slider.AbsolutePosition.X
				local maximum = minimum + _slider.AbsoluteSize.X
				local position = TextButton.AbsolutePosition.X

				local alpha = (position - minimum) / (maximum - minimum)
				local value = Min + alpha * (Max - Min)

				return value
			end
			
			function Slider:SetValue(Number)
				Number = math.clamp(Number, Min, Max)

				local alpha = (Number - Min) / (Max - Min)

				TextButton.Position = UDim2.new(alpha - (TextButton.Size.X.Scale / 2), 0, 0, 0)
			end
			
			return Slider, back_Frame
		end
		
		function Category:Dropdown(Text, Toggle, List)
			local List = List or {}
			local Dropdown = {}

			local back_Frame = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 0.75, BackgroundColor3 = Color3.fromRGB(0,0,0), BorderSizePixel = 0})
			local Label = UI("TextLabel", {Parent = back_Frame, Size = UDim2.new(0.90, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 1, TextSize = 14, TextColor3 = Color3.new(1, 1, 1), Text = Text})
			local Button = UI("TextButton", {Parent = back_Frame, Size = UDim2.new(0.10, 0, 1, 0), Position = UDim2.new(0.90, 0, 0, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.25, BorderSizePixel = 0, Text = ""})
			local _line = UI("Frame", {Parent = back_Frame, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})

			local ScrollFrame = UI("ScrollingFrame", {Parent = SGUI, ZIndex = 2, BorderSizePixel = 0, Size = UDim2.new(.15, 0, .4, 0), BackgroundColor3 = Color3.new(0, 0, 0), Visible = false, AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, CanvasSize = UDim2.new(0, 0, 0, 0)})
			UI("UIListLayout", {Parent = ScrollFrame, FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, SortOrder = Enum.SortOrder.LayoutOrder})
			UI("UICorner", {Parent = ScrollFrame})
			UI("UIStroke", {Parent = ScrollFrame, Enabled = true, Color = Color3.fromRGB(157, 90, 15), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1})
			table.insert(Dropdowns, ScrollFrame)
			
			function Dropdown:GetValues()
				local Values = {}
				
				for i,v in pairs(ScrollFrame:GetChildren()) do
					if v:IsA("TextButton") then
						if v.Select.Visible then
							Values[#Values + 1] = v.Text
						end
					end
				end
				
				return Values
			end
			
			function Dropdown:Add(Texts)
				local TextButton = UI("TextButton", {Parent = ScrollFrame, ZIndex = 3, Size = UDim2.new(1, 0, 0.1, 0), BackgroundTransparency = 1, TextColor3 = Color3.new(1,1,1), TextSize = 10, BorderSizePixel = 0, Text = Texts})
				local _line = UI("Frame", {Parent = TextButton, ZIndex = 3, Size = UDim2.new(1, 0, 0, 1), Position = UDim2.new(0, 0, 1, -1), BackgroundColor3 = Color3.fromRGB(157, 90, 15), BorderSizePixel = 0})
			
				local Selected_Part = UI("Frame", {Parent = TextButton, Name = "Select", Visible = false, Size = UDim2.new(0.85, 0, 0.25, 0), Position = UDim2.new(0.075, 0, 0.4, 0), BackgroundTransparency = .95, BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 1, 0), ZIndex = 3})
				UI("UICorner", {Parent = Selected_Part})
				
				TextButton.MouseButton1Click:Connect(function()
					if Toggle then
						Selected_Part.Visible = not Selected_Part.Visible
					else
						for i,v in pairs(ScrollFrame:GetChildren()) do
							if v:IsA("TextButton") then
								v.Select.Visible = false
							end
						end
						Selected_Part.Visible = true
					end
				end)
			end
			
			function Dropdown:Remove(...)
				local Texts = {...}
				
				for i,v in pairs(ScrollFrame:GetChildren()) do
					if v:IsA("TextButton") and table.find(Texts, v.Text) then
						v:Destroy()
					end
				end
			end
			
			pcall(function()
				for i,v in pairs(List) do
					Dropdown:Add(tostring(v))
				end
			end)
			
			Button.MouseButton1Click:Connect(function()
				ScrollFrame.Position = UDim2.new(0, Background_Frame.AbsolutePosition.X + (Background_Frame.AbsoluteSize.X/1.7) - (ScrollFrame.AbsoluteSize.X/2), 0, Background_Frame.AbsolutePosition.Y + (Background_Frame.AbsoluteSize.Y/1.7) - (ScrollFrame.AbsoluteSize.Y/2))
				ScrollFrame.Visible = not ScrollFrame.Visible	
			end)

			return Dropdown, back_Frame
		end
		
		local TopBar
		local Main_Frame
		function Category:Category(Category_Text)
			local SubCategory = {}
			if not TopBar then
                Layout:Destroy()

				TopBar = UI("Frame", {Parent = Category_Frame, Size = UDim2.new(1, 0, 0.05, 0), BackgroundTransparency = 0.75, Position = UDim2.new(0, 0, 0, 0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0)})
				UI("UICorner", {Parent = TopBar})
				UI("UIListLayout", {Parent = TopBar, FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder})
			end
			
			local Selected_Frame = UI("Frame", {Parent = Category_Frame, Name = "Select_Frames", Size = UDim2.new(1, 0, 0.94, 0), Visible = Main_Frame == nil and true or false, BackgroundTransparency = 0.75, Position = UDim2.new(0, 0, 0.06, 0), BorderSizePixel = 0, BackgroundColor3 = Color3.new(0, 0, 0)})
			UI("UICorner", {Parent = Selected_Frame})
			UI("UIListLayout", {Parent = Selected_Frame, FillDirection = Enum.FillDirection.Vertical, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Top, SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2.5)})
			Main_Frame = Selected_Frame
			
			local TopBar_Button = UI("TextButton", {Parent = TopBar, BorderSizePixel = 0, AutoButtonColor = false, TextSize = 14, Text = Category_Text, TextColor3 = Color3.new(1,1,1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.75})
			UI("UICorner", {Parent = TopBar_Button})
			UI("UIStroke", {Parent = TopBar_Button, Enabled = true, Color = Color3.fromRGB(157, 90, 15), ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Thickness = 1})
			
			local Sum = {}
			for i,v in pairs(TopBar:GetChildren()) do
				if v:IsA("TextButton") then
					table.insert(Sum, v)
				end
			end
			
			for i,v in pairs(Sum) do
				v.Size = UDim2.new(1/#Sum, 0, 1, 0)
			end
			
			TopBar_Button.MouseButton1Click:Connect(function()
				for i,v in pairs(Category_Frame:GetChildren()) do
					if v.Name == "Select_Frames" then
						v.Visible = false
					end
				end
				
				for i,v in pairs(Dropdowns) do
					pcall(function() v.Visible = false end)
				end
				
				Selected_Frame.Visible = true
			end)
			
			function SubCategory:Toggle(Text)
				local Toggle, Back = Category:Toggle(Text)
				
				Back.Parent = Selected_Frame
				
				return Toggle
			end
			
			function SubCategory:Button(Text, Function)
				local Button, Back = Category:Button(Text, Function)
				
				Back.Parent = Selected_Frame
				
				return Button
			end
			
			function SubCategory:Label(Text)
				local Label, Back = Category:Label(Text)
				
				Back.Parent = Selected_Frame
				
				return Label	
			end
			
			function SubCategory:Textbox(Text)
				local Textbox, Back = Category:Textbox(Text)
				
				Back.Parent = Selected_Frame
				
				return Textbox
			end
			
			function SubCategory:Slider(Text, Min, Max) 
				local Slider, Back = Category:Slider(Text, Min, Max)
				
				Back.Parent = Selected_Frame
				
				return Slider
			end
			
			function SubCategory:Dropdown(Text, Toggle, List)
				local Dropdown, Back = Category:Dropdown(Text, Toggle, List)
				
				Back.Parent = Selected_Frame
				
				return Dropdown
			end
			
			return SubCategory
		end

		Category_Button.MouseButton1Click:Connect(function()
			local Selected = nil

			for _, Category in pairs(Library.Category) do
				Category.Visible = false
				if Category == Category_Frame then
					Selected = Category
				end
			end
			
			for i,v in pairs(Dropdowns) do
				pcall(function() v.Visible = false end)
			end

			Selected.Visible = true
		end)
		
		return Category	
	end

	return Window
end

UIS.InputBegan:Connect(function(Input, Proc)
	if Proc then return end 
	
	if Input.KeyCode == Enum.KeyCode.RightShift then
		SGUI.Enabled = not SGUI.Enabled	
	end
end)

--[[UIS.InputEnded:Connect(function(Input, Proc)
	if Proc then return end 

	
end)]]

return Library

--[[
local Window = Library:CreateWindow()

local First = Window:Category("First")
local First_1 = First:Category("Test1")
local First_2 = First:Category("Test2")

local First_1_TestToggle = First_1:Toggle("Test Toggle")
local First_1_TestButton = First_1:Button("Test Button", function() print("Test") end)
local First_1_TestLabel = First_1:Label("Test Label")
local First_1_TestBox = First_1:Textbox("Test Textbox")
local First_1_TestSlider = First_1:Slider("Test Slider", -10, 10)
local First_1_TestDropdown = First_1:Dropdown("Test Dropdown", false, {"Test 1", "Test 2", "Test 3"})

First_1_TestToggle:ChangeValue(true)
First_1_TestToggle:ChangeValue(false)
First_1_TestToggle:GetValue()

First_1_TestLabel:Text() -- Get Text
First_1_TestLabel:Text("Changing Text") -- Change Text

First_1_TestBox:GetText()
First_1_TestBox:ChangeText("Changing Text")

First_1_TestSlider:GetValue()
First_1_TestSlider:SetValue(0)

First_1_TestDropdown:GetValues() -- Array / Always an Array {}
First_1_TestDropdown:Add("Another 1")
First_1_TestDropdown:Remove("Another 1") -- Case Sensitive

local Second = Window:Category("Second")

local Second_1_TestToggle = Second:Toggle("Test Toggle")
local Second_1_TestButton = Second:Button("Test Button", function() print("Test") end)
local Second_1_TestLabel = Second:Label("Test Label")
local Second_1_TestBox = Second:Textbox("Test Textbox")
local Second_1_TestSlider = Second:Slider("Test Slider", -10, 10)
local Second_1_TestDropdown = Second:Dropdown("Test Dropdown", false, {"Test 1", "Test 2", "Test 3"})
]]
