local Compkiller = loadstring(game:HttpGet("https://raw.githubusercontent.com/4lpaca-pin/CompKiller/refs/heads/main/src/source.luau"))();

local Notifier = Compkiller.newNotify();

Compkiller:Loader("rbxassetid://120245531583106" , 2.5).yield();

local Window = Compkiller.new({
	Name = "FLAMEKILLER",
	Keybind = "LeftAlt",
	Logo = "rbxassetid://120245531583106",
	Scale = Compkiller.Scale.Window, -- Leave blank if you want automatic scale [PC, Mobile].
	TextSize = 15,
});

Notifier.new({
	Title = "Notification",
	Content = "Game: Tapping Legends X. Good Luck(:",
	Duration = 10,
	Icon = "rbxassetid://120245531583106"
});

local Watermark = Window:Watermark();
Watermark:AddText({
	Icon = "user",
	Text = "FlameSub",
});

Watermark:AddText({
	Icon = "clock",
	Text = Compkiller:GetDate(),
});

local Time = Watermark:AddText({
	Icon = "timer",
	Text = "TIME",
});

task.spawn(function()
	while true do task.wait()
		Time:SetText(Compkiller:GetTimeNow());
	end
end)

  _G.autoTap = true
  _G.autoRebirth = true
  _G.auto500mRebirth = true
  _G.auto200bRebirth = true
  _G.auto100tRebirth = true
  _G.auto500qdRebirth = true
  _G.auto200qnRebirth = true
  _G.auto500sxRebirth = true
  _G.auto20spRebirth = true

  function equipBest()
  game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("UnequipAll"):InvokeServer()
  game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("EquipBest"):InvokeServer()
  end

  function unequipAll()
     game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("UnequipAll"):InvokeServer()
  end

   function autoTap()
  while _G.autoTap == true do
     game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Tap"):FireServer()
     task.wait(0000000000000000000000000000.1)
  end
  end

  function autoRebirth()
  while _G.autoRebirth == true do
    local args = {
	1
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(000000000000.1)
  end
  end

  function auto500mRebirth()
  while _G.auto500mRebirth == true do
   local args = {
	15
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(0000000000000.1)
  end
  end

  function auto200bRebirth()
  while _G.auto200bRebirth == true do
   local args = {
	19
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(0000000000.1)
  end
  end

  function auto100tRebirth()
  while _G.auto100tRebirth == true do
   local args = {
	24
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(000000000000.1)
  end
  end
  function auto500qdRebirth()
  while _G.auto500qdRebirth do
   local args = {
	29
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(00000000000.1)
  end
  end

  function auto200qnRebirth()
  while _G.auto200qnRebirth == true do
   local args = {
	33
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(000000000000.1)
  end
  end

  function auto500sxRebirth()
  while _G.auto500sxRebirth == true do
   local args = {
	38
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(0000000000000.1)
  end
  end

  function auto20spRebirth()
  while _G.auto20spRebirth == true do
   local args = {
	41
}
game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("Rebirth"):FireServer(unpack(args))
task.wait(0000000000000.1)
  end
  end

Window:DrawCategory({
	Name = "Main"
});

local farmTab = Window:DrawTab({
	Name = "Auto Farm",
	Icon = "skull",
	EnableScrolling = true
});

local playTab = Window:DrawTab({
	Name = "Player",
	Icon = "banana",
	EnableScrolling = true
});

local miscTab = Window:DrawTab({
	Name = "Miscellaneous",
	Icon = "settings",
	EnableScrolling = true
});

local farmSection = farmTab:DrawSection({
	Name = "Auto Farm",
	Position = 'left'	
});

local playSection = playTab:DrawSection({
	Name = "Player",
	Position = 'left'	
});

local miscSection = miscTab:DrawSection({
	Name = "Misc",
	Position = 'left'	
});

playSection:AddSlider({
	Name = "Speed",
	Min = 0,
	Max = 300,
	Default = 50,
	Round = 10,
	Flag = "Slider_Example",
	Callback = function(s)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = s
   end,
});

Window:DrawCategory({
	Name = "Other"
});

local SettingTab = Window:DrawTab({
	Icon = "settings-3",
	Name = "Settings",
	Type = "Single",
	EnableScrolling = true
});

local ThemeTab = Window:DrawTab({
	Icon = "paintbrush",
	Name = "Themes",
	Type = "Single"
});

local Settings = SettingTab:DrawSection({
	Name = "UI Settings",
});

Settings:AddToggle({
	Name = "Alway Show Frame",
	Default = false,
	Callback = function(v)
		Window.AlwayShowTab = v;
	end,
});

Settings:AddColorPicker({
	Name = "Highlight",
	Default = Compkiller.Colors.Highlight,
	Callback = function(v)
		Compkiller.Colors.Highlight = v;
		Compkiller:RefreshCurrentColor();
	end,
});

Settings:AddColorPicker({
	Name = "Toggle Color",
	Default = Compkiller.Colors.Toggle,
	Callback = function(v)
		Compkiller.Colors.Toggle = v;
		
		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Drop Color",
	Default = Compkiller.Colors.DropColor,
	Callback = function(v)
		Compkiller.Colors.DropColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Risky",
	Default = Compkiller.Colors.Risky,
	Callback = function(v)
		Compkiller.Colors.Risky = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Mouse Enter",
	Default = Compkiller.Colors.MouseEnter,
	Callback = function(v)
		Compkiller.Colors.MouseEnter = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Block Color",
	Default = Compkiller.Colors.BlockColor,
	Callback = function(v)
		Compkiller.Colors.BlockColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Background Color",
	Default = Compkiller.Colors.BGDBColor,
	Callback = function(v)
		Compkiller.Colors.BGDBColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Block Background Color",
	Default = Compkiller.Colors.BlockBackground,
	Callback = function(v)
		Compkiller.Colors.BlockBackground = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Stroke Color",
	Default = Compkiller.Colors.StrokeColor,
	Callback = function(v)
		Compkiller.Colors.StrokeColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "High Stroke Color",
	Default = Compkiller.Colors.HighStrokeColor,
	Callback = function(v)
		Compkiller.Colors.HighStrokeColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Switch Color",
	Default = Compkiller.Colors.SwitchColor,
	Callback = function(v)
		Compkiller.Colors.SwitchColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddColorPicker({
	Name = "Line Color",
	Default = Compkiller.Colors.LineColor,
	Callback = function(v)
		Compkiller.Colors.LineColor = v;

		Compkiller:RefreshCurrentColor(v);
	end,
});

Settings:AddButton({
	Name = "Get Theme",
	Callback = function()
		print(Compkiller:GetTheme())
		
		Notifier.new({
			Title = "Notification",
			Content = "Copied Them Color to your clipboard",
			Duration = 5,
			Icon = "rbxassetid://120245531583106"
		});
	end,
});

ThemeTab:DrawSection({
	Name = "UI Themes"
}):AddDropdown({
	Name = "Select Theme",
	Default = "Default",
	Values = {
		"Default",
		"Dark Green",
		"NeverLose",
		"Purple Rose",
		"Skeet"
	},
	Callback = function(v)
		Compkiller:SetTheme(v)
	end,
})

local ConfigManager = Compkiller:ConfigManager({
	Directory = "Compkiller-UI",
	Config = "Example-Configs"
});

Window:DrawCategory({
	Name = "Configs"
});

local ConfigUI = Window:DrawConfig({
	Name = "Configs",
	Icon = "folder",
	Config = ConfigManager
});

miscSection:AddButton({
	Name = "Equip Best Pets",
	Callback = function(value)
      equipBest()
	end,
})

miscSection:AddButton({
	Name = "Unequip All Pets",
	Callback = function(value)
      unequipAll()
	end,
})

local Toggle = farmSection:AddToggle({
	Name = "Auto Taps",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.autoTap = value
      autoTap()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.autoRebirth = value
      autoRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 500M Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto500mRebirth = value
      auto500mRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 200B Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto200bRebirth = value
      auto200bRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 100T Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto100tRebirth = value
      auto100tRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 500QD Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto500qdRebirth = value
      auto500qdRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 200QN Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto200qnRebirth = value
      auto200qnRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 500SX Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto500sxRebirth = value
      auto500sxRebirth()
   end,
});

local Toggle = farmSection:AddToggle({
	Name = "Auto 20SP Rebirth",
	Flag = "Toggle_Example", -- Leave it blank will not save to config
	Default = false,
	Callback = function(value)
      _G.auto20spRebirth = value
      auto20spRebirth()
   end,
});

local playSection = playTab:DrawSection({
	Name = "First Location",
	Position = 'left'	
});

playSection:AddButton({
	Name = "TP To First Location",
	Callback = function(value)
      workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Secrets Egg"].EggModel.Egg.CFrame
	end,
})

local playSection = playTab:DrawSection({
	Name = "Forest Location",
	Position = 'left'	
});

playSection:AddButton({
	Name = "TP To Forest Location",
	Callback = function(value)
      workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Forest Egg"].EggModel.Egg.CFrame
	end,
})


local playSection = playTab:DrawSection({
	Name = "Heaven Location",
	Position = 'left'	
});

playSection:AddButton({
	Name = "TP To Heaven Location",
	Callback = function(value)
      workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Heaven Egg"].EggModel.Egg.CFrame
	end,
})

local playSection = playTab:DrawSection({
	Name = "Fantasy Location",
	Position = 'left'	
});

playSection:AddButton({
	Name = "TP To Fantasy Location",
	Callback = function(value)
      workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Fantasy Egg"].EggModel["Meshes/Fantasy Egg_Icosphere"].CFrame
	end,
})

local playSection = playTab:DrawSection({
	Name = "Temple Location",
	Position = 'right'	
});

playSection:AddButton({
	Name = "TP To Temple Location",
	Callback = function(value)
      workspace.lingg123321.HumanoidRootPart.CFrame = workspace.Eggs["Temple Egg"].EggModel:GetChildren()[3].CFrame
	end,
})

ConfigUI:Init();
