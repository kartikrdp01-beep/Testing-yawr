local tweenService = game:GetService("TweenService")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local virtualInputManager = game:GetService("VirtualInputManager")
local v1 = game:GetService("Workspace")
local httpService = game:GetService("HttpService")
local soundService = game:GetService("SoundService")
local teleportService = game:GetService("TeleportService")
local textChatService = game:GetService("TextChatService")

local localPlayer = players.LocalPlayer
localPlayer:WaitForChild("PlayerGui")

workspace.FallenPartsDestroyHeight = -math.huge
local dist = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/dist/main.lua"))()

local window = dist:CreateWindow({
  Title = "Ares Hub | Brookhaven RP",
  Icon = "solar:shield-bold-duotone",
  Folder = "AresHub_Brookhaven",
  NewElements = true,
  AccentColor = Color3.fromRGB(200, 0, 0),
  OpenButton = { Title = "Ares Hub", Enabled = true, Draggable = true },
})

window:SetToggleKey(Enum.KeyCode.RightControl)

dist:Notify({
  Title = "Ares Hub | Brookhaven RP",
  Content = "Loaded! Press RightCtrl to toggle.",
  Icon = "solar:shield-bold-duotone",
  Duration = 5,
})

local function f1()
  local v2 = {}

  for index, value in ipairs(players:GetPlayers()) do
    if value ~= localPlayer then
      table.insert(v2, value.Name)
    end
  end

  return v2
end

local function f2()
  local v3 = {}

  for index2, value2 in ipairs(players:GetPlayers()) do
    table.insert(v3, value2.Name)
  end

  return v3
end

local v4 = true

task.spawn(function()
  task.wait(2)

  pcall(function()
    local waitForChild = replicatedStorage:WaitForChild("RE"):WaitForChild("1RPNam1eTex1t")
    waitForChild:FireServer("RolePlayName", "✨Ares Hub User✨")
    waitForChild:FireServer("RolePlayBio", localPlayer.DisplayName)
  end)
end)

task.spawn(function()
  task.wait(3)
  local waitForChild2 = replicatedStorage:WaitForChild("RE"):WaitForChild("1RPNam1eColo1r")

  while true do
    if v4 then
      local v5 = tick()
      local color = Color3.fromHSV(v5 % 60 / 60, 1, 1)

      pcall(function()
        waitForChild2:FireServer("PickingRPNameColor", color)
        waitForChild2:FireServer("PickingRPBioColor", color)
      end)
    end

    task.wait(1)
  end
end)

local infoTab = window:Tab({ Title = "Info", Icon = "solar:info-circle-bold" })
infoTab:Section({ Title = "Script Information" })
infoTab:Paragraph({ Title = "Owner / Developer:", Desc = "Ares" })
infoTab:Paragraph({ Title = "Collaborations:", Desc = "Unnati" })

infoTab:Paragraph({
  Title = "You are using:",
  Desc = "Ares Hub Brookhaven (Full Edition — Unified)",
})

infoTab:Section({ Title = "Rejoin" })

infoTab:Button({
  Title = "Rejoin Server",
  Desc = "Reconnects you to the same server.",
  Callback = function()
    teleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, localPlayer)
  end,
})

local trollScriptsTab = window:Tab({ Title = "Troll Scripts", Icon = "solar:ghost-bold" })
local doorFlinger = false
local v6 = false
local instance = nil
local aresVortexAnchor

local function f3()
  if aresVortexAnchor then
    pcall(function() aresVortexAnchor:Destroy() end)
  end

  aresVortexAnchor = Instance.new("Part")
  aresVortexAnchor.Size = Vector3.new(1, 1, 1)
  aresVortexAnchor.Transparency = 1
  aresVortexAnchor.Anchored = true
  aresVortexAnchor.CanCollide = false
  aresVortexAnchor.Name = "AresVortexAnchor"
  aresVortexAnchor.Parent = v1

  instance = Instance.new("Attachment", aresVortexAnchor)
end

f3()

local function f4(p1, attachment1)
  if p1:IsA("BasePart") and not p1.Anchored and not p1.Parent:FindFirstChildOfClass("Humanoid") then
    if localPlayer.Character and p1:IsDescendantOf(localPlayer.Character) then
      return
    end

    for index3, value3 in ipairs(p1:GetChildren()) do
      local v7 = value3

      if v7:IsA("BodyMover") or v7:IsA("AlignPosition") or v7:IsA("Torque")
        or v7:IsA("Attachment") then
        pcall(function() v7:Destroy() end)
      end
    end

    p1.CanCollide = false
    local instance2 = Instance.new("Attachment", p1)

    local instance3 = Instance.new("AlignPosition", p1)
    instance3.Attachment0 = instance2
    instance3.Attachment1 = attachment1
    instance3.MaxForce = 100000000000000000000
    instance3.MaxVelocity = math.huge
    instance3.Responsiveness = 200

    local instance4 = Instance.new("Torque", p1)
    instance4.Attachment0 = instance2
    instance4.Torque = Vector3.new(500000, 500000, 500000)

    return
  end
end

runService.Heartbeat:Connect(function()
  local character = localPlayer.Character
  local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart then
    return
  end

  pcall(function() sethiddenproperty(localPlayer, "SimulationRadius", math.huge) end)

  if doorFlinger and aresVortexAnchor then
    aresVortexAnchor.CFrame = humanoidRootPart.CFrame * CFrame.new(0, 2, -2)
  end
end)

trollScriptsTab:Section({ Title = "Door Flinger" })

trollScriptsTab:Toggle({
  Title = "Door Flinger",
  Desc = "make a powerfull flinger around character(near of any house)",
  Value = false,
  Callback = function(value4)
    doorFlinger = value4

    if value4 then
      if not aresVortexAnchor or not aresVortexAnchor.Parent then
        f3()
      end

      for index4, value5 in ipairs(v1:GetDescendants()) do
        pcall(f4, value5, instance)
      end
    end
  end,
})

local function f5(p2)
  local character2 = p2.Character
  local humanoidRootPart2 = character2 and character2:FindFirstChild("HumanoidRootPart")

  if not humanoidRootPart2 then
    return
  end

  local instance5 = Instance.new("Attachment", humanoidRootPart2)

  for index5, value6 in ipairs(v1:GetDescendants()) do
    if value6:IsA("BasePart") and string.find(value6.Name, "Door") then
      pcall(f4, value6, instance5)
    end
  end

  task.wait(3)
  pcall(function() instance5:Destroy() end)

  for index6, value7 in ipairs(v1:GetDescendants()) do
    if value7:IsA("BasePart") and string.find(value7.Name, "Door") then
      pcall(f4, value7, instance)
    end
  end
end

userInputService.InputBegan:Connect(function(input, p3)
  if p3 then
    return
  end

  if not v6 then
    return
  end

  local getPlayerFromCharacter

  if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
    local screenPointToRay = v1.CurrentCamera:ScreenPointToRay(
      input.Position.X, input.Position.Y
    )

    local raycast = v1:Raycast(screenPointToRay.Origin, screenPointToRay.Direction * 1000)

    if raycast and raycast.Instance then
      local model = raycast.Instance:FindFirstAncestorOfClass("Model")

      if model then
        getPlayerFromCharacter = players:GetPlayerFromCharacter(model)

        if getPlayerFromCharacter and getPlayerFromCharacter ~= localPlayer then
          task.spawn(function() f5(getPlayerFromCharacter) end)
        end
      end
    end
  end
end)

trollScriptsTab:Section({ Title = "Click to Fling" })

trollScriptsTab:Toggle({
  Title = "Enable Click to Fling",
  Desc = "Click/tap a player to fling them using nearby doors.",
  Value = false,
  Callback = function(value8)
    v6 = value8

    dist:Notify({
      Title = value8 and "Click Fling Active" or "Click Fling Off",
      Content = value8 and "Tap/click a player to fling!" or "Click fling disabled.",
      Duration = 2,
    })
  end,
})

trollScriptsTab:Section({ Title = "Pull Parts" })

trollScriptsTab:Button({
  Title = "Pull Parts (Opens GUI)",
  Desc = "Opens a window to pull all parts toward a selected player.",
  Callback = function()
    local pullPartsGui = Instance.new("ScreenGui")
    local main = Instance.new("Frame")
    local box = Instance.new("TextBox")
    local label = Instance.new("TextLabel")
    local toggle = Instance.new("TextButton")
    local uiCorner = Instance.new("UICorner")
    local uiCorner2 = Instance.new("UICorner")
    local uiCorner3 = Instance.new("UICorner")

    pullPartsGui.Name = "PullPartsGui"
    pullPartsGui.Parent = gethui()
    pullPartsGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    main.Name = "Main"
    main.Parent = pullPartsGui
    main.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    main.BorderSizePixel = 0
    main.Position = UDim2.new(0.33, 0, 0.54, 0)
    main.Size = UDim2.new(0.24, 0, 0.17, 0)
    main.Active = true
    main.Draggable = true

    uiCorner.CornerRadius = UDim.new(0, 8)
    uiCorner.Parent = main

    label.Name = "Label"
    label.Parent = main
    label.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    label.BorderSizePixel = 0
    label.Size = UDim2.new(1, 0, 0.18, 0)
    label.Font = Enum.Font.GothamBold
    label.Text = "Pull Parts | Ares Hub"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextScaled = true

    uiCorner2.CornerRadius = UDim.new(0, 8)
    uiCorner2.Parent = label

    box.Name = "Box"
    box.Parent = main
    box.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    box.BorderSizePixel = 0
    box.Position = UDim2.new(0.1, 0, 0.22, 0)
    box.Size = UDim2.new(0.8, 0, 0.36, 0)
    box.Font = Enum.Font.GothamBold
    box.PlaceholderText = "Player name here"
    box.Text = ""
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.TextScaled = true

    toggle.Name = "Toggle"
    toggle.Parent = main
    toggle.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    toggle.BorderSizePixel = 0
    toggle.Position = UDim2.new(0.18, 0, 0.65, 0)
    toggle.Size = UDim2.new(0.63, 0, 0.28, 0)
    toggle.Font = Enum.Font.GothamBold
    toggle.Text = "Bring | Off"
    toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggle.TextScaled = true

    uiCorner3.CornerRadius = UDim.new(0, 6)
    uiCorner3.Parent = toggle

    local localPlayer2 = players.LocalPlayer
    local instance6 = Instance.new("Folder", v1)
    local instance7 = Instance.new("Part", instance6)
    local instance8 = Instance.new("Attachment", instance7)

    instance7.Anchored = true
    instance7.CanCollide = false
    instance7.Transparency = 1

    if not getgenv().Network then
      getgenv().Network = {
        BaseParts = {},
        Velocity = Vector3.new(14.46262424, 14.46262424, 14.46262424),
      }

      getgenv().Network.RetainPart = function(p4)
        if p4:IsA("BasePart") and p4:IsDescendantOf(v1) then
          table.insert(getgenv().Network.BaseParts, p4)
          p4.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
          p4.CanCollide = false
        end
      end

      localPlayer2.ReplicationFocus = v1

      runService.Heartbeat:Connect(function()
        pcall(function() sethiddenproperty(localPlayer2, "SimulationRadius", math.huge) end)

        for key, value9 in pairs(getgenv().Network.BaseParts) do
          if value9:IsDescendantOf(v1) then
            value9.Velocity = getgenv().Network.Velocity
          end
        end
      end)
    end

    local function f6(p5)
      if p5:IsA("BasePart") and not p5.Anchored
        and not p5.Parent:FindFirstChildOfClass("Humanoid")
        and not p5.Parent:FindFirstChild("Head") and p5.Name ~= "Handle" then
        for index7, value10 in ipairs(p5:GetChildren()) do
          if value10:IsA("BodyMover") or value10:IsA("RocketPropulsion") then
            value10:Destroy()
          end
        end

        pcall(function() p5:FindFirstChild("Attachment"):Destroy() end)
        pcall(function() p5:FindFirstChild("AlignPosition"):Destroy() end)
        pcall(function() p5:FindFirstChild("Torque"):Destroy() end)

        p5.CanCollide = false

        local instance9 = Instance.new("Torque", p5)
        instance9.Torque = Vector3.new(100000, 100000, 100000)

        local instance10 = Instance.new("AlignPosition", p5)
        local instance11 = Instance.new("Attachment", p5)
        instance9.Attachment0 = instance11

        instance10.MaxForce = math.huge
        instance10.MaxVelocity = math.huge
        instance10.Responsiveness = 200
        instance10.Attachment0 = instance11
        instance10.Attachment1 = instance8
      end
    end

    local v8 = false
    local connect, humanoidRootPart3

    local function f7()
      v8 = not v8

      if v8 then
        toggle.Text = "Bring | On"

        for index8, value11 in ipairs(v1:GetDescendants()) do
          f6(value11)
        end

        connect = v1.DescendantAdded:Connect(function(descendant)
          if v8 then
            f6(descendant)
          end
        end)

        spawn(function()
          while v8 and runService.RenderStepped:Wait() do
            if humanoidRootPart3 then
              instance8.WorldCFrame = humanoidRootPart3.CFrame
            end
          end
        end)
      else
        toggle.Text = "Bring | Off"

        if connect then
          connect:Disconnect()
        end
      end
    end

    local function f8(p6)
      local v9 = string.lower(p6)

      for key2, value12 in pairs(players:GetPlayers()) do
        if string.find(string.lower(value12.Name), v9)
          or string.find(string.lower(value12.DisplayName), v9) then
          return value12
        end
      end
    end

    local v10

    box.FocusLost:Connect(function(p7)
      if p7 then
        v10 = f8(box.Text)
        box.Text = v10 and v10.Name or "Not found"
      end
    end)

    toggle.MouseButton1Click:Connect(function()
      if v10 then
        humanoidRootPart3 = (v10.Character or v10.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
        f7()
      end
    end)

    userInputService.InputBegan:Connect(function(input2, p8)
      if input2.KeyCode == Enum.KeyCode.RightControl and not p8 then
        main.Visible = not main.Visible
      end
    end)
  end,
})

trollScriptsTab:Section({ Title = "Invisible" })

trollScriptsTab:Button({
  Title = "Go Invisible (FE)",
  Desc = "Makes your character invisible to other players.",
  Callback = function()
    replicatedStorage:WaitForChild("Remotes"):WaitForChild("ChangeCharacterBody"):InvokeServer(unpack({
      [1] = {
        [1] = 102344834840950,
        [2] = 70400527171038,
        [3] = 0,
        [4] = 0,
        [5] = 0,
        [6] = 0,
      },
    }))

    replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(111858803548721)

    local v11 = {}
    local humanoidDescription = localPlayer.Character.Humanoid.HumanoidDescription

    for index9, value13 in ipairs({
      humanoidDescription.BackAccessory, humanoidDescription.FaceAccessory,
      humanoidDescription.FrontAccessory, humanoidDescription.NeckAccessory,
      humanoidDescription.HatAccessory, humanoidDescription.HairAccessory,
      humanoidDescription.ShouldersAccessory, humanoidDescription.WaistAccessory,
      humanoidDescription.GraphicTShirt,
    }) do
      for match in string.gmatch(value13, "%d+") do
        table.insert(v11, tonumber(match))
      end
    end

    wait()

    for index10, value14 in ipairs(v11) do
      local v12 = value14

      task.spawn(function()
        replicatedStorage:WaitForChild("Remotes"):WaitForChild("Wear"):InvokeServer(v12)
      end)
    end
  end,
})

trollScriptsTab:Section({ Title = "Avatar RGB" })

local v13 = {
  "Bright red", "Lime green", "Bright blue", "Bright yellow", "Bright cyan", "Hot pink",
  "Royal purple",
}

local rgbCharacter = false

trollScriptsTab:Toggle({
  Title = "RGB Character",
  Desc = "Cycles your character through rainbow colors.",
  Value = false,
  Callback = function(value15)
    rgbCharacter = value15

    if rgbCharacter then
      task.spawn(function()
        while rgbCharacter do
          for index11, value16 in ipairs(v13) do
            if not rgbCharacter then
              return
            end

            replicatedStorage:WaitForChild("RE"):WaitForChild("ChangeBodyColor"):FireServer(value16)
            wait(0.5)
          end
        end
      end)
    end
  end,
})

trollScriptsTab:Section({ Title = "Hair RGB" })

local v14 = {
  Color3.new(1, 1, 0), Color3.new(0, 0, 1), Color3.new(1, 0, 1), Color3.new(1, 1, 1),
  Color3.new(0, 1, 0), Color3.new(0.5, 0, 1), Color3.new(1, 0.647, 0), Color3.new(0, 1, 1),
}

local hairRGB = false

trollScriptsTab:Toggle({
  Title = "Hair RGB",
  Desc = "Cycles your hair through rainbow colors.",
  Value = false,
  Callback = function(value17)
    hairRGB = value17

    if hairRGB then
      task.spawn(function()
        local v15 = 1

        while hairRGB do
          replicatedStorage:WaitForChild("RE"):WaitForChild("1Max1y"):FireServer(
            "ChangeHairColor2", v14[v15]
          )

          wait(0.1)
          v15 = v15 % #v14 + 1
        end
      end)
    end
  end,
})

trollScriptsTab:Section({ Title = "Anti Sit" })

local antiSit = {}

trollScriptsTab:Toggle({
  Title = "Anti Sit",
  Desc = "Prevents your character from sitting.",
  Value = false,
  Callback = function(value18)
    local function f9(p9)
      if p9 then
        p9:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        local connect2 = p9.StateChanged:Connect(function(p10, p11)
          if p11 == Enum.HumanoidStateType.Seated then
            p9:ChangeState(Enum.HumanoidStateType.GettingUp)
          end
        end)

        table.insert(antiSit, connect2)
      end
    end

    local function f10()
      for index12, value19 in ipairs(antiSit) do
      end

      antiSit = {}

      local humanoid = localPlayer.Character
        and localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid then
        humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
      end
    end

    if value18 then
      if localPlayer.Character then
        f9(localPlayer.Character:FindFirstChildOfClass("Humanoid"))
      end

      local connect3 = localPlayer.CharacterAdded:Connect(function(character3)
        f9(character3:WaitForChild("Humanoid"))
      end)

      table.insert(antiSit, connect3)

      local connect4 = runService.Heartbeat:Connect(function()
        local humanoid2 = localPlayer.Character
          and localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid2 then
          humanoid2:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        end
      end)

      table.insert(antiSit, connect4)
    else
      f10()
    end
  end,
})

local trollPlayersTab = window:Tab({ Title = "Troll Players", Icon = "solar:users-group-bold" })
getgenv().TrollTarget = nil

local function f11()
  local character4 = localPlayer.Character

  if character4 then
    local aresCouch = character4:FindFirstChild("Ares.Couch")
      or localPlayer.Backpack:FindFirstChild("Ares.Couch")

    if aresCouch then
      aresCouch:Destroy()
    end
  end

  pcall(function()
    replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
  end)
end

localPlayer.CharacterAdded:Connect(function() f11() end)
local v16

local function f12()
  if not v16 then
    return
  end

  local findFirstChild = players:FindFirstChild(v16)

  if not findFirstChild or not findFirstChild.Character then
    return
  end

  local character5 = localPlayer.Character
  local humanoid3, humanoidRootPart4, position, vector, currentCamera, bodyPosition

  if not character5 then
    return
  else
    humanoid3 = character5:FindFirstChildOfClass("Humanoid")
    humanoidRootPart4 = character5:FindFirstChild("HumanoidRootPart")
    local humanoidRootPart5 = findFirstChild.Character:FindFirstChild("HumanoidRootPart")

    if not humanoid3 or not humanoidRootPart4 or not humanoidRootPart5 then
      return
    else
      position = humanoidRootPart4.Position
      vector = Vector3.new(145.51, -350.09, 21.58)
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
      task.wait(0.2)
      replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
      task.wait(0.3)
      local couch = localPlayer.Backpack:FindFirstChild("Couch")

      if couch then
        couch.Parent = character5
      end

      task.wait(0.1)
      virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
      task.wait(0.1)

      humanoid3:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      humanoid3.PlatformStand = false

      currentCamera = v1.CurrentCamera

      currentCamera.CameraSubject = findFirstChild.Character:FindFirstChild("Head")
        or humanoidRootPart5 or humanoid3

      bodyPosition = Instance.new("BodyPosition")
      bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      bodyPosition.D = 10
      bodyPosition.P = 30000
      bodyPosition.Position = humanoidRootPart4.Position
      bodyPosition.Parent = humanoidRootPart5

      task.spawn(function()
        local total = 0
        local v17 = tick()

        while tick() - v17 < 5 and findFirstChild and findFirstChild.Character
          and findFirstChild.Character:FindFirstChildOfClass("Humanoid") do
          local humanoid4 = findFirstChild.Character:FindFirstChildOfClass("Humanoid")

          if not humanoid4 or humanoid4.Sit then
            break
          else
            local humanoidRootPart6 = findFirstChild.Character.HumanoidRootPart
            total = total + 50

            humanoidRootPart4.CFrame = CFrame.new(humanoidRootPart6.Position
                + humanoidRootPart6.Velocity / 1.5 + Vector3.new(0, 2, 0))
              * CFrame.Angles(math.rad(total), 0, 0)

            bodyPosition.Position = humanoidRootPart4.Position + Vector3.new(2, 0, 0)
            task.wait()
          end
        end

        bodyPosition:Destroy()

        humanoid3:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        humanoid3.PlatformStand = false

        currentCamera.CameraSubject = humanoid3

        for key3, value20 in pairs(character5:GetDescendants()) do
          if value20:IsA("BasePart") then
            value20.Velocity = Vector3.zero
            value20.RotVelocity = Vector3.zero
          end
        end

        task.wait(0.1)
        humanoidRootPart4.CFrame = CFrame.new(vector)
        task.wait(0.3)
        local couch2 = character5:FindFirstChild("Couch")

        if couch2 then
          couch2.Parent = localPlayer.Backpack
        end

        task.wait(0.01)
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
        task.wait(0.2)
        humanoidRootPart4.CFrame = CFrame.new(position)
      end)

      return
    end
  end
end

local function f13()
  if not v16 then
    return
  end

  local findFirstChild2 = players:FindFirstChild(v16)

  if not findFirstChild2 or not findFirstChild2.Character then
    return
  end

  local character6 = localPlayer.Character
  local humanoid5, humanoidRootPart7, position2, bodyPosition2

  if not character6 then
    return
  else
    humanoid5 = character6:FindFirstChildOfClass("Humanoid")
    humanoidRootPart7 = character6:FindFirstChild("HumanoidRootPart")
    local humanoidRootPart8 = findFirstChild2.Character:FindFirstChild("HumanoidRootPart")

    if not humanoid5 or not humanoidRootPart7 or not humanoidRootPart8 then
      return
    else
      position2 = humanoidRootPart7.Position
      replicatedStorage:WaitForChild("RE"):WaitForChild("1Clea1rTool1s"):FireServer("ClearAllTools")
      task.wait(0.2)
      replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
      task.wait(0.3)
      local couch3 = localPlayer.Backpack:FindFirstChild("Couch")

      if couch3 then
        couch3.Parent = character6
      end

      task.wait(0.1)
      virtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
      task.wait(0.1)

      humanoid5:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
      humanoid5.PlatformStand = false

      bodyPosition2 = Instance.new("BodyPosition")
      bodyPosition2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
      bodyPosition2.D = 10
      bodyPosition2.P = 30000
      bodyPosition2.Position = humanoidRootPart7.Position
      bodyPosition2.Parent = humanoidRootPart8

      task.spawn(function()
        local total2 = 0
        local v18 = tick()

        while tick() - v18 < 5 and findFirstChild2 and findFirstChild2.Character
          and findFirstChild2.Character:FindFirstChildOfClass("Humanoid") do
          local humanoid6 = findFirstChild2.Character:FindFirstChildOfClass("Humanoid")

          if not humanoid6 or humanoid6.Sit then
            break
          else
            local humanoidRootPart9 = findFirstChild2.Character.HumanoidRootPart
            total2 = total2 + 50

            humanoidRootPart7.CFrame = CFrame.new(humanoidRootPart9.Position
                + humanoidRootPart9.Velocity / 1.5 + Vector3.new(0, 2, 0))
              * CFrame.Angles(math.rad(total2), 0, 0)

            bodyPosition2.Position = humanoidRootPart7.Position + Vector3.new(2, 0, 0)
            task.wait()
          end
        end

        bodyPosition2:Destroy()

        humanoid5:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
        humanoid5.PlatformStand = false

        v1.CurrentCamera.CameraSubject = humanoid5

        for key4, value21 in pairs(character6:GetDescendants()) do
          if value21:IsA("BasePart") then
            value21.Velocity = Vector3.zero
            value21.RotVelocity = Vector3.zero
          end
        end

        task.wait(0.1)

        humanoidRootPart7.Anchored = true
        humanoidRootPart7.CFrame = CFrame.new(position2)

        task.wait(0.001)
        humanoidRootPart7.Anchored = false
        task.wait(0.7)
        local couch4 = character6:FindFirstChild("Couch")

        if couch4 then
          couch4.Parent = localPlayer.Backpack
        end

        task.wait(0.001)
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
      end)

      return
    end
  end
end

trollPlayersTab:Section({ Title = "Select Player" })

local dropdown = trollPlayersTab:Dropdown({
  Title = "Select Target Player",
  Values = f1(),
  Default = 1,
  Multi = false,
  Callback = function(value22)
    v16 = value22
    getgenv().TrollTarget = value22
  end,
})

trollPlayersTab:Button({
  Title = "Refresh Player List",
  Callback = function()
    local v19 = f1()
    pcall(function() dropdown:Refresh(v19, true) end)
    dist:Notify({ Title = "Refreshed", Content = "Player list updated!", Duration = 2 })
  end,
})

trollPlayersTab:Button({
  Title = "Teleport to Player",
  Callback = function()
    if not v16 then
      return
    else
      local findFirstChild3 = players:FindFirstChild(v16)

      if findFirstChild3 and findFirstChild3.Character
        and findFirstChild3.Character:FindFirstChild("HumanoidRootPart") then
        local character7 = localPlayer.Character
        local humanoidRootPart10 = character7 and character7:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart10 then
          humanoidRootPart10.CFrame = findFirstChild3.Character.HumanoidRootPart.CFrame
        end
      end

      return
    end
  end,
})

trollPlayersTab:Toggle({
  Title = "Spectate Player",
  Value = false,
  Callback = function(value23)
    local currentCamera2 = v1.CurrentCamera

    if value23 then
      if not getgenv().TrollCameraConn then
        local v20 = getgenv()

        v20.TrollCameraConn = runService.Heartbeat:Connect(function()
          local findFirstChild4 = players:FindFirstChild(v16)

          if findFirstChild4 and findFirstChild4.Character
            and findFirstChild4.Character:FindFirstChild("Humanoid") then
            currentCamera2.CameraSubject = findFirstChild4.Character.Humanoid
          end
        end)
      end
    else
      if getgenv().TrollCameraConn then
        getgenv().TrollCameraConn:Disconnect()
        getgenv().TrollCameraConn = nil
      end

      local humanoid7 = localPlayer.Character
        and localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid7 then
        currentCamera2.CameraSubject = humanoid7
      end
    end
  end,
})

trollPlayersTab:Section({ Title = "Kill Methods" })

local v21

trollPlayersTab:Dropdown({
  Title = "Select Kill Method",
  Values = { "Bus", "Couch", "Couch (No TP)" },
  Default = 1,
  Multi = false,
  Callback = function(value24) v21 = value24 end,
})

trollPlayersTab:Button({
  Title = "Kill Player",
  Desc = "Uses the selected method to kill the targeted player.",
  Callback = function()
    local v22 = not v16 or not players:FindFirstChild(v16)
    local sit, sit2, character8, cframe, f14, v23

    if v22 then
      return
    elseif v21 == "Couch" then
      f12()
      return
    elseif v21 == "Couch (No TP)" then
      local findFirstChild5 = players:FindFirstChild(getgenv().TrollTarget)

      if not findFirstChild5 then
        return
      else
        replicatedStorage.RE["1Clea1rTool1s"]:FireServer(unpack({ [1] = "ClearAllTools" }))

        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack({
          [1] = "PickingTools",
          [2] = "Couch",
        }))

        local aresCouch2 = localPlayer.Backpack:WaitForChild("Couch", 2)

        if not aresCouch2 then
          return
        else
          aresCouch2.Name = "Ares.Couch"
          local seat1 = aresCouch2:FindFirstChild("Seat1")
          local seat2 = aresCouch2:FindFirstChild("Seat2")
          local handle = aresCouch2:FindFirstChild("Handle")

          if seat1 and seat2 and handle then
            seat1.Disabled = true
            seat2.Disabled = true
            handle.Name = "Handle "
            aresCouch2.Parent = localPlayer.Character

            local instance12 = Instance.new("BodyVelocity", seat1)
            instance12.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            instance12.P = 1250
            instance12.Velocity = Vector3.new(0, 0, 0)

            repeat
              local count = 0

              while true do
                count = 1 + count

                if not (count <= 35) then
                  break
                end

                local humanoidRootPart11 = findFirstChild5.Character
                  and findFirstChild5.Character.HumanoidRootPart

                if not humanoidRootPart11 then
                  break
                end

                seat1.CFrame = CFrame.new(humanoidRootPart11.Position
                    + humanoidRootPart11.Velocity / 2)
                  * CFrame.new(-2, 2, 0)

                task.wait()
              end

              instance12:Destroy()
              aresCouch2.Parent = localPlayer.Backpack
              task.wait()
              aresCouch2:FindFirstChild("Handle ").Name = "Handle"
              task.wait(0.2)
              aresCouch2.Parent = localPlayer.Character
              task.wait()

              aresCouch2.Parent = localPlayer.Backpack
              aresCouch2.Handle.Name = "Handle "

              task.wait(0.2)
              aresCouch2.Parent = localPlayer.Character

              instance12 = Instance.new("BodyVelocity", seat1)
              instance12.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
              instance12.P = 1250
              instance12.Velocity = Vector3.new(0, 0, 0)

              local character9 = findFirstChild5.Character

              sit2 = character9

              sit2 = character9 and findFirstChild5.Character.Humanoid
                and findFirstChild5.Character.Humanoid.Sit
            until sit2

            task.wait()
            instance12:Destroy()
            aresCouch2.Parent = localPlayer.Backpack
            task.wait()
            aresCouch2:FindFirstChild("Handle ").Name = "Handle"
            task.wait(0.3)
            aresCouch2.Parent = localPlayer.Character
            task.wait(0.3)
            aresCouch2.Grip = CFrame.new(Vector3.new(0, 0, 0))
            task.wait(0.3)
            replicatedStorage.RE["1Clea1rTool1s"]:FireServer("ClearAllTools")
            return
          end

          return
        end
      end
    else
      character8 = localPlayer.Character
      local humanoidRootPart12 = character8 and character8:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart12 then
        return
      end

      cframe = humanoidRootPart12.CFrame

      function f14()
        local vehicles = v1:FindFirstChild("Vehicles")

        if vehicles then
          return vehicles:FindFirstChild(localPlayer.Name .. "Car")
        end

        return nil
      end

      v23 = f14()

      if not v23 then
        humanoidRootPart12.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
        task.wait(0.5)
        local re = replicatedStorage:FindFirstChild("RE")

        if re and re:FindFirstChild("1Ca1r") then
          re["1Ca1r"]:FireServer("PickingCar", "SchoolBus")
        end

        task.wait(1)
        v23 = f14()
      end

      if v23 then
        local body = v23:FindFirstChild("Body")

        local vehicleSeat = body
        vehicleSeat = body and v23.Body:FindFirstChild("VehicleSeat")

        if vehicleSeat and character8:FindFirstChildOfClass("Humanoid")
          and not character8.Humanoid.Sit then
          repeat
            humanoidRootPart12.CFrame = vehicleSeat.CFrame * CFrame.new(0, 2, 0)
            task.wait()
            sit = character8.Humanoid.Sit or not v23.Parent
          until sit

          if character8.Humanoid.Sit or not v23.Parent then
            for key5, value25 in pairs(v23.Body:GetChildren()) do
              if value25:IsA("Seat") then
                value25.CanTouch = false
              end
            end
          end
        end
      end

      spawn(function()
        while true do
          if v16 then
            local findFirstChild6 = players:FindFirstChild(v16)

            if findFirstChild6 and findFirstChild6.Character
              and findFirstChild6.Character:FindFirstChild("HumanoidRootPart") then
              local humanoid8 = findFirstChild6.Character:FindFirstChildOfClass("Humanoid")

              if humanoid8 and humanoid8.Sit then
                v23 = f14()

                if v23 then
                  v23:SetPrimaryPartCFrame(CFrame.new(Vector3.new(145.51, -374.09, 21.58)))
                end

                task.wait(0.2)
                local humanoid9 = character8:FindFirstChildWhichIsA("Humanoid")

                if humanoid9 then
                  humanoid9:ChangeState(Enum.HumanoidStateType.Jumping)
                end

                task.wait(0.5)
                humanoidRootPart12.CFrame = cframe
                break
              end

              local humanoidRootPart13 = findFirstChild6.Character.HumanoidRootPart
              local v24 = tick()
              local v25 = math.cos(v24 * 35) * 20
              v23 = f14()

              if v23 then
                v23:SetPrimaryPartCFrame(humanoidRootPart13.CFrame * CFrame.new(0, 0, v25))
              end
            end
          end

          runService.RenderStepped:Wait()
        end
      end)

      return
    end
  end,
})

trollPlayersTab:Button({ Title = "Bring Player (Couch)", Callback = function() f13() end })
trollPlayersTab:Section({ Title = "Fling" })

trollPlayersTab:Button({
  Title = "Fling with Ball",
  Callback = function()
    local v26, character10, backpack, waitForChild3

    if not v16 then
      return
    else
      local v27 = players[v16]
      character10 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
      local humanoid10 = character10:WaitForChild("Humanoid")
      character10:WaitForChild("HumanoidRootPart")
      backpack = localPlayer:WaitForChild("Backpack")
      waitForChild3 = v1.WorkspaceCom:WaitForChild("001_SoccerBalls")

      local function f15()
        if not backpack:FindFirstChild("SoccerBall") then
          replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer(
            "PickingTools", "SoccerBall"
          )
        end

        while true do
          task.wait()

          if backpack:FindFirstChild("SoccerBall") then
            break
          end
        end

        backpack.SoccerBall.Parent = character10

        while true do
          task.wait()

          if waitForChild3:FindFirstChild("Soccer" .. localPlayer.Name) then
            break
          end
        end

        character10.SoccerBall.Parent = backpack
        return waitForChild3:FindFirstChild("Soccer" .. localPlayer.Name)
      end

      local findFirstChild7 = waitForChild3:FindFirstChild("Soccer" .. localPlayer.Name)
        or f15()

      findFirstChild7.CanCollide = false
      findFirstChild7.Massless = true
      findFirstChild7.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0, 0)

      if v27 ~= localPlayer then
        local character11 = v27.Character

        if character11 and character11:FindFirstChild("HumanoidRootPart")
          and character11:FindFirstChild("Humanoid") then
          local humanoidRootPart14 = character11.HumanoidRootPart
          local humanoid11 = character11.Humanoid

          local flingPower = Instance.new("BodyVelocity")
          flingPower.Name = "FlingPower"
          flingPower.Velocity = Vector3.new(900000000, 900000000, 900000000)
          flingPower.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
          flingPower.P = math.huge
          flingPower.Parent = findFirstChild7

          v1.CurrentCamera.CameraSubject = humanoid11

          repeat
            if humanoidRootPart14.Velocity.Magnitude > 0 then
              findFirstChild7.CFrame = CFrame.new(humanoidRootPart14.Position.X
                + humanoidRootPart14.Velocity.X / 1.5, humanoidRootPart14.Position.Y
                + humanoidRootPart14.Velocity.Y / 1.5, humanoidRootPart14.Position.Z
                + humanoidRootPart14.Velocity.Z / 1.5)

              findFirstChild7.Orientation = findFirstChild7.Orientation
                + Vector3.new(45, 60, 30)
            else
              for key6, value26 in pairs(character11:GetChildren()) do
                if value26:IsA("BasePart") and value26.CanCollide and not value26.Anchored then
                  findFirstChild7.CFrame = value26.CFrame
                  task.wait(0.00016666666666667)
                end
              end
            end

            task.wait(0.00016666666666667)
            local v28 = humanoidRootPart14.Velocity.Magnitude > 1000

            v26 = v28

            v26 = v28 or humanoid11.Health <= 0 or not character11:IsDescendantOf(v1)
              or v27.Parent ~= players
          until v26

          v1.CurrentCamera.CameraSubject = humanoid10
        end
      end

      return
    end
  end,
})

trollPlayersTab:Button({
  Title = "Auto Fling (Couch)",
  Callback = function()
    if not v16 then
      return
    end

    local v29 = players[v16]

    if not v29 then
      return
    end

    if not localPlayer.Backpack:FindFirstChild("Couch") then
      replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "Couch")
    end

    localPlayer.Character.Humanoid:EquipTool(localPlayer.Backpack:FindFirstChild("Couch"))
    getgenv().flingloop = true

    while getgenv().flingloop do
      local v30, v31 = pcall(function()
        local character12 = localPlayer.Character
        local humanoid12 = character12 and character12:FindFirstChildOfClass("Humanoid")
        local rootPart = humanoid12 and humanoid12.RootPart
        local character13 = v29.Character
        local f16, humanoid13, f17

        if not character13 then
          return
        else
          humanoid13 = character13:FindFirstChildOfClass("Humanoid")
          local rootPart2 = humanoid13 and humanoid13.RootPart
          local head = character13:FindFirstChild("Head")

          if character12 and humanoid12 and rootPart then
            if rootPart.Velocity.Magnitude < 50 then
              getgenv().OldPos = rootPart.CFrame
            end

            if humanoid13 and humanoid13.Sit then
              localPlayer.Character.Humanoid:UnequipTools()
              getgenv().flingloop = false
              return
            else
              if head then
                v1.CurrentCamera.CameraSubject = head
              end

              if not character13:FindFirstChildWhichIsA("BasePart") then
                return
              end

              function f17(p12, p13, p14)
                rootPart.CFrame = CFrame.new(p12.Position) * p13 * p14
                character12:SetPrimaryPartCFrame(CFrame.new(p12.Position) * p13 * p14)

                rootPart.Velocity = Vector3.new(90000000, 900000000, 90000000)
                rootPart.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
              end

              function f16(p15)
                local total3 = 0
                local v32 = tick()
                local sit3

                repeat
                  if rootPart and humanoid13 then
                    if p15.Velocity.Magnitude < 50 then
                      total3 = total3 + 100

                      f17(p15, CFrame.new(0, 1.5, 0)
                        + humanoid13.MoveDirection * p15.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(total3), 0, 0))

                      task.wait()

                      f17(p15, CFrame.new(0, -1.5, 0)
                        + humanoid13.MoveDirection * p15.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(total3), 0, 0))

                      task.wait()
                    else
                      f17(
                        p15, CFrame.new(0, 1.5, humanoid13.WalkSpeed),
                        CFrame.Angles(math.rad(90), 0, 0)
                      )

                      task.wait()

                      f17(
                        p15, CFrame.new(0, -1.5, -humanoid13.WalkSpeed), CFrame.Angles(0, 0, 0)
                      )

                      task.wait()
                    end

                    local v33 = p15.Velocity.Magnitude > 500

                    sit3 = v33

                    sit3 = v33 or p15.Parent ~= character13 or v29.Parent ~= players
                      or humanoid13.Sit or humanoid12.Health <= 0 or tick() > v32 + 2
                      or getgenv().flingloop == false
                  else
                    break
                  end
                until sit3
              end

              v1.FallenPartsDestroyHeight = (0 / 0)

              local speedDoPai = Instance.new("BodyVelocity")
              speedDoPai.Name = "SpeedDoPai"
              speedDoPai.Parent = rootPart
              speedDoPai.Velocity = Vector3.new(900000000, 900000000, 900000000)
              speedDoPai.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

              humanoid12:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

              if rootPart2 and head then
                if (rootPart2.CFrame.p - head.CFrame.p).Magnitude > 5 then
                  f16(head)
                else
                  f16(rootPart2)
                end
              elseif rootPart2 then
                f16(rootPart2)
              elseif head then
                f16(head)
              end

              speedDoPai:Destroy()
              humanoid12:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
              v1.CurrentCamera.CameraSubject = humanoid12

              repeat
                rootPart.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)
                character12:SetPrimaryPartCFrame(getgenv().OldPos * CFrame.new(0, 0.5, 0))
                humanoid12:ChangeState("GettingUp")

                for key7, value27 in pairs(character12:GetChildren()) do
                  if value27:IsA("BasePart") then
                    value27.Velocity = Vector3.new()
                    value27.RotVelocity = Vector3.new()
                  end
                end

                task.wait()
              until (rootPart.Position - getgenv().OldPos.p).Magnitude < 25

              v1.FallenPartsDestroyHeight = -math.huge
              return
            end
          else
            return
          end
        end
      end)

      if not v30 then
        warn(v31)
      end

      task.wait()
    end
  end,
})

trollPlayersTab:Section({ Title = "Fling Boat" })

trollPlayersTab:Button({
  Title = "Fling Boat",
  Callback = function()
    local findFirstChild8, humanoidRootPart15, vehicles2, humanoidRootPart16,
      bodyAngularVelocity

    if not v16 then
      return
    else
      local character14 = localPlayer.Character
      local humanoid14 = character14 and character14:FindFirstChildOfClass("Humanoid")
      humanoidRootPart15 = character14 and character14:FindFirstChild("HumanoidRootPart")
      local v34 = not humanoid14
      vehicles2 = v1:FindFirstChild("Vehicles")

      if v34 or not humanoidRootPart15 then
        return
      else
        local function f18()
          humanoidRootPart15.CFrame = CFrame.new(1754, -2, 58)
          task.wait(0.5)

          replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer(
            "PickingBoat", "MilitaryBoatFree"
          )

          task.wait(1)
          return vehicles2:FindFirstChild(localPlayer.Name .. "Car")
        end

        findFirstChild8 = vehicles2:FindFirstChild(localPlayer.Name .. "Car") or f18()

        if not findFirstChild8 then
          return
        else
          local vehicleSeat2 = findFirstChild8:FindFirstChild("Body")
            and findFirstChild8.Body:FindFirstChild("VehicleSeat")

          if not vehicleSeat2 then
            return
          else
            while true do
              task.wait(0.1)
              humanoidRootPart15.CFrame = vehicleSeat2.CFrame * CFrame.new(0, 1, 0)

              if humanoid14.SeatPart == vehicleSeat2 then
                break
              end
            end

            local findFirstChild9 = players:FindFirstChild(v16)

            if not findFirstChild9 or not findFirstChild9.Character then
              return
            end

            humanoidRootPart16 = findFirstChild9.Character:FindFirstChild("HumanoidRootPart")

            if not humanoidRootPart16 then
              return
            end

            bodyAngularVelocity = Instance.new("BodyAngularVelocity")
            bodyAngularVelocity.Parent = findFirstChild8.PrimaryPart
            bodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
            bodyAngularVelocity.AngularVelocity = Vector3.new(0, 369, 0)

            task.spawn(function()
              while findFirstChild8 and findFirstChild8.Parent and humanoidRootPart16
                and humanoidRootPart16.Parent do
                task.wait(0.01)

                findFirstChild8:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart16.Position
                  + Vector3.new(0, 1, 0)))

                findFirstChild8:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart16.Position
                  + Vector3.new(0, -2.25, 5)))

                findFirstChild8:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart16.Position
                  + Vector3.new(0, 2.25, 0.25)))

                local v35 = math.rad(math.random(-369, 369))
                local v36 = math.rad(math.random(-369, 369))
                local cframe2 = CFrame.Angles(v35, v36, math.rad(math.random(-369, 369)))

                findFirstChild8:SetPrimaryPartCFrame(CFrame.new(humanoidRootPart16.Position
                    + Vector3.new(0, 1.5, 0))
                  * cframe2)
              end

              if bodyAngularVelocity and bodyAngularVelocity.Parent then
                bodyAngularVelocity:Destroy()
              end
            end)

            return
          end
        end
      end
    end
  end,
})

trollPlayersTab:Button({
  Title = "Stop Fling Boat",
  Callback = function()
    local character15 = localPlayer.Character
    local humanoidRootPart17 = character15 and character15:FindFirstChild("HumanoidRootPart")

    local humanoid15 = character15
    humanoid15 = character15 and character15:FindFirstChildOfClass("Humanoid")

    local v37 = not humanoidRootPart17
    local v38 = humanoid15

    if v37 or not v38 then
      return
    else
      v38.PlatformStand = true

      for key8, value28 in pairs(humanoidRootPart17:GetChildren()) do
        if value28:IsA("BodyAngularVelocity") or value28:IsA("BodyVelocity") then
          value28:Destroy()
        end
      end

      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
      task.wait(1)

      local instance13 = Instance.new("BodyPosition", humanoidRootPart17)
      instance13.Position = Vector3.new(0, 1000, 0)
      instance13.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

      local instance14 = Instance.new("BodyGyro", humanoidRootPart17)
      instance14.CFrame = humanoidRootPart17.CFrame
      instance14.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)

      task.wait(3)
      instance13:Destroy()
      instance14:Destroy()
      v38.PlatformStand = false
      return
    end
  end,
})

trollPlayersTab:Section({ Title = "Kill All" })

trollPlayersTab:Button({
  Title = "Kill All (Bus)",
  Callback = function()
    local character16 = localPlayer.Character
    local humanoidRootPart18 = character16 and character16:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart18 then
      return
    end

    local cframe3 = humanoidRootPart18.CFrame
    local vector2 = Vector3.new(145.51, -374.09, 21.58)

    local f19

    function f19()
      local vehicles3 = v1:FindFirstChild("Vehicles")

      if vehicles3 then
        return vehicles3:FindFirstChild(localPlayer.Name .. "Car")
      end

      return nil
    end

    local f20

    function f20(p16, p17)
      local v39 = f19()

      if not v39 then
        humanoidRootPart18.CFrame = CFrame.new(1118.81, 75.998, -1138.61)
        task.wait(0.5)
        replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingCar", "SchoolBus")
        task.wait(1)
        v39 = f19()
      end

      local sit4

      if not v39 then
        return
      else
        local body2 = v39:FindFirstChild("Body")

        local vehicleSeat3 = body2
        vehicleSeat3 = body2 and v39.Body:FindFirstChild("VehicleSeat")

        if vehicleSeat3 and character16:FindFirstChildOfClass("Humanoid")
          and not character16.Humanoid.Sit then
          repeat
            humanoidRootPart18.CFrame = vehicleSeat3.CFrame * CFrame.new(0, 2, 0)
            task.wait()
            sit4 = character16.Humanoid.Sit or not v39.Parent
          until sit4
        end

        spawn(function()
          while true do
            if p16 then
              local findFirstChild10 = players:FindFirstChild(p16)

              if findFirstChild10 and findFirstChild10.Character
                and findFirstChild10.Character:FindFirstChild("HumanoidRootPart") then
                local humanoid16 = findFirstChild10.Character:FindFirstChildOfClass("Humanoid")

                if humanoid16 and humanoid16.Sit then
                  v39 = f19()

                  if v39 then
                    v39:SetPrimaryPartCFrame(CFrame.new(vector2))
                  end

                  task.wait(0.2)
                  local character17 = localPlayer.Character

                  local humanoid17 = character17

                  humanoid17 = character17
                    and localPlayer.Character:FindFirstChildWhichIsA("Humanoid")

                  if humanoid17 then
                    humanoid17:ChangeState(Enum.HumanoidStateType.Jumping)
                  end

                  task.wait(0.5)
                  humanoidRootPart18.CFrame = cframe3

                  if p17 then
                    task.wait(0.5)
                    p17()
                  end

                  break
                end

                local humanoidRootPart19 = findFirstChild10.Character.HumanoidRootPart
                local v40 = tick()
                local v41 = math.cos(v40 * 35) * 20
                v39 = f19()

                if v39 then
                  v39:SetPrimaryPartCFrame(humanoidRootPart19.CFrame * CFrame.new(0, 0, v41))
                end
              end
            end

            runService.RenderStepped:Wait()
          end
        end)

        return
      end
    end

    local getPlayers = players:GetPlayers()

    local f21

    function f21()
      if #getPlayers == 0 then
        return
      else
        local v42 = table.remove(getPlayers, 1)

        if v42 ~= localPlayer then
          f20(v42.Name, function()
            task.wait(0.5)
            f21()
          end)
        else
          f21()
        end

        return
      end
    end

    f21()
  end,
})

trollPlayersTab:Button({
  Title = "Fling Boat (All Players)",
  Callback = function()
    local character18 = localPlayer.Character
    local humanoid18 = character18 and character18:FindFirstChildOfClass("Humanoid")
    local humanoidRootPart20 = character18 and character18:FindFirstChild("HumanoidRootPart")
    local vehicles4 = v1:FindFirstChild("Vehicles")
    local findFirstChild11 = vehicles4:FindFirstChild(localPlayer.Name .. "Car")

    if not findFirstChild11 then
      humanoidRootPart20.CFrame = CFrame.new(1754, -2, 58)
      task.wait(0.5)
      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingBoat", "MilitaryBoatFree")
      task.wait(0.5)
      findFirstChild11 = vehicles4:FindFirstChild(localPlayer.Name .. "Car")
      task.wait(0.5)

      if findFirstChild11 then
        local vehicleSeat4 = findFirstChild11:FindFirstChild("Body")
          and findFirstChild11.Body:FindFirstChild("VehicleSeat")

        if vehicleSeat4 then
          while true do
            task.wait()

            humanoidRootPart20.CFrame = vehicleSeat4.CFrame
              * CFrame.new(0, math.random(-1, 1), 0)

            if humanoid18.Sit then
              break
            end
          end
        end
      end
    end

    if not findFirstChild11 then
      return
    else
      local bodyGyro = Instance.new("BodyGyro")
      bodyGyro.Parent = findFirstChild11.PrimaryPart
      bodyGyro.MaxTorque = Vector3.new(10000000, 10000000, 10000000)
      bodyGyro.P = 10000000

      local function f22(p18)
        local total4 = 0
        local v43 = tick() + 1

        while tick() < v43 do
          total4 = total4 + 100
          task.wait()

          local function f23(p19, p20, p21)
            findFirstChild11:SetPrimaryPartCFrame(CFrame.new(p19.Position) * p20 * p21)
          end

          f23(p18, CFrame.new(0, 3, 0), CFrame.Angles(math.rad(total4), 0, 0))
          f23(p18, CFrame.new(0, -1.5, 2), CFrame.Angles(math.rad(total4), 0, 0))
          f23(p18, CFrame.new(0, 1.5, 0), CFrame.Angles(math.rad(total4), 0, 0))
          f23(p18, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(total4), 0, 0))
        end
      end

      for key9, value29 in pairs(players:GetPlayers()) do
        if value29 ~= localPlayer then
          local character19 = value29.Character
          local humanoid19 = character19 and character19:FindFirstChildOfClass("Humanoid")

          local humanoidRootPart21 = character19
            and character19:FindFirstChild("HumanoidRootPart")

          if character19 and humanoid19 and humanoidRootPart21 then
            f22(humanoidRootPart21)
          end
        end
      end

      task.wait(0.5)
      humanoidRootPart20.CFrame = CFrame.new(humanoidRootPart20.Position + Vector3.new(0, 100, 0))
      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
      bodyGyro:Destroy()
      return
    end
  end,
})

trollPlayersTab:Button({
  Title = "Fling Ball (All Players)",
  Callback = function()
    local v44 = v1.WorkspaceCom["001_SoccerBalls"]
    local findFirstChild12 = v44:FindFirstChild("Soccer" .. localPlayer.Name)

    if not findFirstChild12 then
      if not localPlayer.Backpack:FindFirstChild("SoccerBall") then
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "SoccerBall")
        task.wait()
        localPlayer.Backpack.SoccerBall.Parent = localPlayer.Character

        while true do
          findFirstChild12 = v44:FindFirstChild("Soccer" .. localPlayer.Name)
          task.wait()

          if findFirstChild12 then
            break
          end
        end

        localPlayer.Character.SoccerBall.Parent = localPlayer.Backpack
        task.wait()
      end
    end

    local v45

    for key10, value30 in pairs(players:GetPlayers()) do
      if value30 ~= localPlayer then
        local character20 = value30.Character or value30.CharacterAdded:Wait()
        local humanoidRootPart22 = character20:WaitForChild("HumanoidRootPart")

        if not findFirstChild12 or not humanoidRootPart22 then
          return
        end

        for key11, value31 in pairs(findFirstChild12:GetChildren()) do
          if value31:IsA("BodyMover") then
            value31:Destroy()
          end
        end

        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
        bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVelocity.P = 10000000000
        bodyVelocity.Parent = findFirstChild12

        v1.CurrentCamera.CameraSubject = humanoidRootPart22

        repeat
          local v46 = {}

          for key12, value32 in pairs(character20:GetDescendants()) do
            if value32:IsA("BasePart") and value32.CanCollide and not value32.Anchored then
              table.insert(v46, value32)
            end
          end

          for index13, value33 in ipairs(v46) do
            findFirstChild12.CFrame = CFrame.new(value30.Character.HumanoidRootPart.Position.X
              + value30.Character.HumanoidRootPart.Velocity.X / 1.5, value30.Character.HumanoidRootPart.Position.Y
              + value30.Character.HumanoidRootPart.Velocity.Y / 1.5, value30.Character.HumanoidRootPart.Position.Z
              + value30.Character.HumanoidRootPart.Velocity.Z / 1.5)

            task.wait(0.00016666666666667)
          end

          task.wait(0.00016666666666667)
          local v47 = humanoidRootPart22.Velocity.Magnitude > 5000

          v45 = v47

          v45 = v47 or character20.Humanoid.Health == 0 or value30.Parent ~= players
            or humanoidRootPart22.Parent ~= character20
        until v45
      end
    end

    local character21 = localPlayer.Character
    v1.CurrentCamera.CameraSubject = character21:WaitForChild("HumanoidRootPart")
  end,
})

local avatarTab = window:Tab({ Title = "Avatar", Icon = "solar:user-bold" })
local remotes = replicatedStorage:WaitForChild("Remotes")
avatarTab:Section({ Title = "Copy Skin" })
local selectPlayer

local selectPlayerDropdown = avatarTab:Dropdown({
  Title = "Select Player",
  Values = f2(),
  Default = 1,
  Multi = false,
  Callback = function(value34) selectPlayer = value34 end,
})

avatarTab:Button({
  Title = "Refresh Player List",
  Desc = "Updates the player list in the dropdown above.",
  Callback = function()
    local v48 = f2()
    pcall(function() selectPlayerDropdown:Refresh(v48, true) end)
    dist:Notify({ Title = "Refreshed", Content = "Player list updated!", Duration = 2 })
  end,
})

avatarTab:Button({
  Title = "Copy Avatar",
  Desc = "Copies the selected player's entire avatar onto your character.",
  Callback = function()
    if not selectPlayer then
      return
    else
      local character22 = localPlayer.Character
      local findFirstChild13 = players:FindFirstChild(selectPlayer)

      if not (findFirstChild13 and findFirstChild13.Character) then
        return
      else
        local humanoid20 = character22 and character22:FindFirstChildOfClass("Humanoid")
        local humanoid21 = findFirstChild13.Character:FindFirstChildOfClass("Humanoid")

        if not (humanoid20 and humanoid21) then
          return
        else
          local getAppliedDescription = humanoid20:GetAppliedDescription()

          for index14, value35 in ipairs(getAppliedDescription:GetAccessories(true)) do
            if value35.AssetId and tonumber(value35.AssetId) then
              remotes.Wear:InvokeServer(tonumber(value35.AssetId))
              task.wait(0.2)
            end
          end

          if tonumber(getAppliedDescription.Shirt) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Shirt))
            task.wait(0.2)
          end

          if tonumber(getAppliedDescription.Pants) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Pants))
            task.wait(0.2)
          end

          if tonumber(getAppliedDescription.Face) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription.Face))
            task.wait(0.2)
          end

          local getAppliedDescription2 = humanoid21:GetAppliedDescription()

          remotes.ChangeCharacterBody:InvokeServer(unpack({
            [1] = {
              [1] = getAppliedDescription2.Torso,
              [2] = getAppliedDescription2.RightArm,
              [3] = getAppliedDescription2.LeftArm,
              [4] = getAppliedDescription2.RightLeg,
              [5] = getAppliedDescription2.LeftLeg,
              [6] = getAppliedDescription2.Head,
            },
          }))

          task.wait(0.5)

          if tonumber(getAppliedDescription2.Shirt) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription2.Shirt))
            task.wait(0.3)
          end

          if tonumber(getAppliedDescription2.Pants) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription2.Pants))
            task.wait(0.3)
          end

          if tonumber(getAppliedDescription2.Face) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription2.Face))
            task.wait(0.3)
          end

          for index15, value36 in ipairs(getAppliedDescription2:GetAccessories(true)) do
            if value36.AssetId and tonumber(value36.AssetId) then
              remotes.Wear:InvokeServer(tonumber(value36.AssetId))
              task.wait(0.3)
            end
          end

          local bodyColors = findFirstChild13.Character:FindFirstChild("Body Colors")

          if bodyColors then
            remotes.ChangeBodyColor:FireServer(tostring(bodyColors.HeadColor))
            task.wait(0.3)
          end

          if tonumber(getAppliedDescription2.IdleAnimation) then
            remotes.Wear:InvokeServer(tonumber(getAppliedDescription2.IdleAnimation))
            task.wait(0.3)
          end

          local playersBag = findFirstChild13:FindFirstChild("PlayersBag")

          if playersBag then
            if playersBag:FindFirstChild("RPName") and playersBag.RPName.Value ~= "" then
              remotes.RPNameText:FireServer("RolePlayName", playersBag.RPName.Value)
              task.wait(0.3)
            end

            if playersBag:FindFirstChild("RPBio") and playersBag.RPBio.Value ~= "" then
              remotes.RPNameText:FireServer("RolePlayBio", playersBag.RPBio.Value)
              task.wait(0.3)
            end

            if playersBag:FindFirstChild("RPNameColor") then
              remotes.RPNameColor:FireServer("PickingRPNameColor", playersBag.RPNameColor.Value)
              task.wait(0.3)
            end

            if playersBag:FindFirstChild("RPBioColor") then
              remotes.RPNameColor:FireServer("PickingRPBioColor", playersBag.RPBioColor.Value)
              task.wait(0.3)
            end
          end

          dist:Notify({
            Title = "Avatar Copied!",
            Content = "Successfully copied " .. selectPlayer .. "'s avatar.",
            Duration = 3,
          })

          return
        end
      end
    end
  end,
})

local housesTab = window:Tab({ Title = "Houses", Icon = "solar:home-bold" })

local function f24()
  local v49 = {}
  local findFirstChild14 = v1:FindFirstChild("001_Lots")

  if findFirstChild14 then
    for index16, value37 in ipairs(findFirstChild14:GetChildren()) do
      if value37.Name ~= "For Sale" and value37:IsA("Model") then
        table.insert(v49, value37.Name)
      end
    end
  end

  return v49
end

local autoUnban = false
local houseRGB = false
housesTab:Section({ Title = "House Selection" })
local selectHouse

local selectHouseDropdown = housesTab:Dropdown({
  Title = "Select House",
  Values = f24(),
  Default = 1,
  Multi = false,
  Callback = function(value38) selectHouse = value38 end,
})

housesTab:Button({
  Title = "Refresh House List",
  Callback = function()
    local v50 = f24()
    pcall(function() selectHouseDropdown:Refresh(v50, true) end)
    dist:Notify({ Title = "Refreshed", Content = "House list updated!", Duration = 2 })
  end,
})

housesTab:Button({
  Title = "Teleport to House",
  Callback = function()
    if not selectHouse then
      return
    else
      local findFirstChild15 = v1["001_Lots"]:FindFirstChild(selectHouse)

      if findFirstChild15 and localPlayer.Character then
        localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(findFirstChild15.WorldPivot.Position)
      end

      return
    end
  end,
})

housesTab:Button({
  Title = "Teleport to Safe",
  Callback = function()
    if not selectHouse then
      return
    else
      local findFirstChild16 = v1["001_Lots"]:FindFirstChild(selectHouse)

      if findFirstChild16 and findFirstChild16:FindFirstChild("HousePickedByPlayer")
        and localPlayer.Character then
        local findFirstChild17 = findFirstChild16.HousePickedByPlayer.HouseModel:FindFirstChild("001_Safe")

        if findFirstChild17 then
          localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(findFirstChild17.WorldPivot.Position)
        end
      end

      return
    end
  end,
})

housesTab:Toggle({
  Title = "Noclip Front Door",
  Value = false,
  Callback = function(value39)
    pcall(function()
      local findFirstChild18 = v1["001_Lots"]:FindFirstChild(selectHouse)

      if findFirstChild18 and findFirstChild18:FindFirstChild("HousePickedByPlayer") then
        local findFirstChild19 = findFirstChild18.HousePickedByPlayer.HouseModel:FindFirstChild("001_HouseDoors")

        if findFirstChild19 and findFirstChild19:FindFirstChild("HouseDoorFront") then
          for index17, value40 in ipairs(findFirstChild19.HouseDoorFront:GetChildren()) do
            if value40:IsA("BasePart") then
              value40.CanCollide = not value39
            end
          end
        end
      end
    end)
  end,
})

housesTab:Toggle({
  Title = "Ring Doorbell",
  Value = false,
  Callback = function(value41)
    getgenv().AresDoorbellLoop = value41

    spawn(function()
      while getgenv().AresDoorbellLoop do
        local findFirstChild20 = selectHouse and v1["001_Lots"]:FindFirstChild(selectHouse)

        if findFirstChild20 and findFirstChild20:FindFirstChild("HousePickedByPlayer") then
          local findFirstChild21 = findFirstChild20.HousePickedByPlayer.HouseModel:FindFirstChild("001_DoorBell")

          if findFirstChild21 and findFirstChild21:FindFirstChild("TouchBell") then
            pcall(function() fireclickdetector(findFirstChild21.TouchBell.ClickDetector) end)
          end
        end

        task.wait(0.5)
      end
    end)
  end,
})

housesTab:Toggle({
  Title = "Knock on Door",
  Value = false,
  Callback = function(value42)
    getgenv().AresKnockLoop = value42

    spawn(function()
      while getgenv().AresKnockLoop do
        local findFirstChild22 = selectHouse and v1["001_Lots"]:FindFirstChild(selectHouse)

        if findFirstChild22 and findFirstChild22:FindFirstChild("HousePickedByPlayer") then
          local findFirstChild23 = findFirstChild22.HousePickedByPlayer.HouseModel:FindFirstChild("001_HouseDoors")

          if findFirstChild23 and findFirstChild23:FindFirstChild("HouseDoorFront")
            and findFirstChild23.HouseDoorFront:FindFirstChild("Knock") then
            pcall(function()
              fireclickdetector(findFirstChild23.HouseDoorFront.Knock.TouchBell.ClickDetector)
            end)
          end
        end

        task.wait(0.5)
      end
    end)
  end,
})

housesTab:Section({ Title = "Teleport to Houses" })

local v51 = {
  { "House 1", Vector3.new(260.29, 4.37, 209.32) },
  { "House 2", Vector3.new(234.49, 4.37, 228) },
  { "House 3", Vector3.new(262.79, 21.37, 210.84) },
  { "House 4", Vector3.new(229.6, 21.37, 225.4) },
  { "House 5", Vector3.new(173.44, 21.37, 228.11) }, { "House 6", Vector3.new(-43, 21, -137) },
  { "House 7", Vector3.new(-40, 36, -137) }, { "House 11", Vector3.new(-21, 40, 436) },
  { "House 12", Vector3.new(155, 37, 433) }, { "House 13", Vector3.new(255, 35, 431) },
  { "House 14", Vector3.new(254, 38, 394) }, { "House 15", Vector3.new(148, 39, 387) },
  { "House 16", Vector3.new(-17, 42, 395) }, { "House 17", Vector3.new(-189, 37, -247) },
  { "House 18", Vector3.new(-354, 37, -244) }, { "House 19", Vector3.new(-456, 36, -245) },
  { "House 20", Vector3.new(-453, 38, -295) }, { "House 21", Vector3.new(-356, 38, -294) },
  { "House 22", Vector3.new(-187, 37, -295) }, { "House 23", Vector3.new(-410, 68, -447) },
  { "House 24", Vector3.new(-348, 69, -496) }, { "House 28", Vector3.new(-103, 12, 1087) },
  { "House 29", Vector3.new(-730, 6, 808) }, { "House 30", Vector3.new(-245, 7, 822) },
  { "House 31", Vector3.new(639, 76, -361) }, { "House 32", Vector3.new(-908, 6, -361) },
  { "House 33", Vector3.new(-111, 70, -417) }, { "House 34", Vector3.new(230, 38, 569) },
  { "House 35", Vector3.new(-30, 13, 2209) },
}

local v52 = {}

for index18, value43 in ipairs(v51) do
  table.insert(v52, value43[1])
end

housesTab:Dropdown({
  Title = "Select House (Teleport)",
  Values = v52,
  Default = 1,
  Multi = false,
  Callback = function(value44)
    if localPlayer and localPlayer.Character then
      for index19, value45 in ipairs(v51) do
        if value45[1] == value44 then
          localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(value45[2])
          break
        end
      end
    end
  end,
})

housesTab:Section({ Title = "Auto Unban" })

local function f25()
  while autoUnban do
    pcall(function()
      for key13, value46 in pairs(v1:WaitForChild("001_Lots"):GetDescendants()) do
        if value46.Name:match("^BannedBlock%d+$") then
          value46:Destroy()
        end
      end
    end)

    task.wait(1)
  end
end

housesTab:Toggle({
  Title = "Auto Unban",
  Desc = "Automatically unbans you from houses.",
  Value = false,
  Callback = function(value47)
    autoUnban = value47

    if autoUnban then
      spawn(f25)
    end
  end,
})

housesTab:Section({ Title = "House RGB" })

local v53 = {
  Color3.new(1, 0, 0), Color3.new(0, 1, 0), Color3.new(0, 0, 1), Color3.new(1, 1, 0),
  Color3.new(0, 1, 1), Color3.new(1, 0, 1),
}

housesTab:Toggle({
  Title = "House RGB",
  Desc = "Cycles your house color through the rainbow.",
  Value = false,
  Callback = function(value48)
    houseRGB = value48

    if houseRGB then
      spawn(function()
        while houseRGB do
          for index20, value49 in ipairs(v53) do
            local v54 = value49

            if not houseRGB then
              return
            end

            pcall(function()
              replicatedStorage:FindFirstChild("RE"):FindFirstChild("1Player1sHous1e"):FireServer(
                "ColorPickHouse", v54
              )
            end)

            task.wait(0.8)
          end
        end
      end)
    end
  end,
})

local audioAllTab = window:Tab({ Title = "Audio All", Icon = "solar:music-note-bold" })

local v55 = {
  { Name = "Yamete Kudasai", ID = 108494476595030 }, { Name = "Scream", ID = 5710016194 },
  { Name = "Horror Jumpscare", ID = 85435253347146 }, { Name = "Loud Audio", ID = 6855150757 },
  { Name = "Noise", ID = 120034877160790 }, { Name = "Jumpscare 2", ID = 110637995610530 },
  { Name = "Witch Laugh Minecraft", ID = 116214940486087 },
  { Name = "The Boiled One", ID = 137177653817621 },
  { Name = "Ave Maria Crazy", ID = 128669424001770 },
  { Name = "Mandrake Detected", ID = 9068077052 }, { Name = "Aaaaaaaaa", ID = 80156405968805 },
  { Name = "AAAHHHH", ID = 9084006093 }, { Name = "Among Us", ID = 6651571134 },
  { Name = "Sus", ID = 6701126635 }, { Name = "Big Scream AAAAAAAAA", ID = 5853668794 },
  { Name = "UHHHHH COUGHCOUGH", ID = 7056720271 }, { Name = "SUS", ID = 7153419575 },
  { Name = "Sonic.exe", ID = 2496367477 }, { Name = "Tubers93 1", ID = 270145703 },
  { Name = "Tubers93 2", ID = 18131809532 }, { Name = "John Laugh", ID = 130759239 },
  { Name = "Don't Know LMAO", ID = 6549021381 }, { Name = "Scream 2", ID = 80156405968805 },
  { Name = "Sus Audio", ID = 7705506391 }, { Name = "AAAH", ID = 7772283448 },
  { Name = "Gay Gay", ID = 18786647417 }, { Name = "Bat Hit", ID = 7129073354 },
  { Name = "Nuclear Siren", ID = 675587093 }, { Name = "Random KK", ID = 7520729342 },
  { Name = "Scream 3", ID = 91412024101709 }, { Name = "Ear Destroyer", ID = 268116333 },
  { Name = "Gemidao", ID = 106835463235570 }, { Name = "Toma Jack", ID = 132603645477541 },
  { Name = "Pede Ifood", ID = 133843750864060 },
  { Name = "I Ghost The Down", ID = 84663543883498 },
  { Name = "Buy Online Shoppe", ID = 8747441609 },
  { Name = "Uh How Gross", ID = 103440368630270 },
  { Name = "Wash The Dishes", ID = 101232400175830 },
  { Name = "Seloko Not Worth It", ID = 78442476709262 },
}

local v56 = false
local v57 = {}

for index21, value50 in ipairs(v55) do
  table.insert(v57, value50.Name)
end

audioAllTab:Section({ Title = "All Players Audio" })
local id

audioAllTab:Input({
  Title = "Enter Audio ID",
  Desc = "Type a sound ID to play for all players.",
  Placeholder = "Audio ID...",
  Callback = function(value51) id = tonumber(value51) end,
})

audioAllTab:Dropdown({
  Title = "Select Audio",
  Values = v57,
  Default = 1,
  Multi = false,
  Callback = function(value52)
    for index22, value53 in ipairs(v55) do
      if value53.Name == value52 then
        id = value53.ID
        break
      end
    end
  end,
})

local function f26()
  local v58

  if not id then
    return
  else
    v58 = { [1] = v1, [2] = id, [3] = 1 }

    pcall(function()
      replicatedStorage.RE:FindFirstChild("1Gu1nSound1s"):FireServer(unpack(v58))
    end)

    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://" .. id
    sound.Parent = localPlayer.Character and localPlayer.Character.HumanoidRootPart or v1
    sound:Play()

    return
  end
end

audioAllTab:Section({ Title = "Loop Audio" })

audioAllTab:Toggle({
  Title = "Loop Audio (All Players Hear)",
  Desc = "Loops the selected audio for everyone on the server.",
  Value = false,
  Callback = function(value54)
    v56 = value54

    if v56 then
      task.spawn(function()
        while v56 do
          f26()
          task.wait(0.5)
        end
      end)
    end
  end,
})

audioAllTab:Section({ Title = "Play Once" })

audioAllTab:Button({
  Title = "Play Audio",
  Desc = "Plays the selected audio once for all players.",
  Callback = function() f26() end,
})

audioAllTab:Section({ Title = "Ear Destroyer" })

local v59 = false

audioAllTab:Toggle({
  Title = "Ear Destroyer (Blast All)",
  Desc = "Spam plays a loud audio for all players on the server.",
  Value = false,
  Callback = function(value55)
    v59 = value55

    while v59 do
      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Gu1nSound1s"):FireServer(v1, 6314880174, 1)

        local sound2 = Instance.new("Sound")
        sound2.SoundId = "rbxassetid://6314880174"

        local audioAllClient = v1:FindFirstChild("Audio all client")

        if not audioAllClient then
          audioAllClient = Instance.new("Folder")
          audioAllClient.Name = "Audio all client"
          audioAllClient.Parent = v1
        end

        sound2.Volume = 1
        sound2.Parent = audioAllClient
        sound2:Play()

        task.wait(1)
        sound2:Destroy()
      end)

      task.wait(0.03)
    end
  end,
})

audioAllTab:Section({ Title = "Music Hub" })

audioAllTab:Button({
  Title = "♪ Open Ares Music Hub ♪",
  Desc = "Opens the premium music hub with playlists, search, favorites & more.",
  Callback = function()
    task.spawn(function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Goku55050/Ares-roblox/refs/heads/main/aresmusic.lua"))()
    end)

    dist:Notify({ Title = "Music Hub", Content = "Opening Ares Music Hub...", Duration = 3 })
  end,
})

local lagServerTab = window:Tab({ Title = "Lag Server", Icon = "solar:bomb-bold" })
lagServerTab:Section({ Title = "Server Shutdown" })

lagServerTab:Button({
  Title = "Shutdown Server",
  Desc = "Uses FireHose dupe to shutdown the server.",
  Callback = function()
    for i = 1, 495 do
      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "FireHose")
        localPlayer.Backpack.FireHose.ToolSound:FireServer("FireHose", "DestroyFireHose")
      end)
    end

    local cframe4 = localPlayer.Character.HumanoidRootPart.CFrame

    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(
      999999999.414, -475, 999999999.414
    )

    local humanoidRootPart23 = localPlayer.Character.HumanoidRootPart

    while true do
      wait()

      if humanoidRootPart23.Parent == nil then
        break
      end
    end

    while true do
      wait()

      if localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        break
      end
    end

    localPlayer.Character.HumanoidRootPart.CFrame = cframe4
  end,
})

lagServerTab:Button({
  Title = "Shutdown Server (Internet Error)",
  Callback = function()
    for j = 1, 535 do
      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "FireHose")
        localPlayer.Backpack.FireHose.ToolSound:FireServer("FireHose", "DestroyFireHose")
      end)
    end

    local cframe5 = localPlayer.Character.HumanoidRootPart.CFrame

    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(
      999999999.414, -475, 999999999.414
    )

    local humanoidRootPart24 = localPlayer.Character.HumanoidRootPart

    while true do
      wait()

      if humanoidRootPart24.Parent == nil then
        break
      end
    end

    while true do
      wait()

      if localPlayer.Character:FindFirstChild("HumanoidRootPart") then
        break
      end
    end

    localPlayer.Character.HumanoidRootPart.CFrame = cframe5
  end,
})

lagServerTab:Button({
  Title = "Shutdown Server (Connection Timeout)",
  Callback = function()
    local count2 = 0

    while true do
      count2 = 1 + count2

      if not (635 >= count2) then
        break
      end

      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", "FireHose")
        localPlayer.Backpack.FireHose.ToolSound:FireServer("FireHose", "DestroyFireHose")
      end)
    end
  end,
})

lagServerTab:Section({ Title = "Lag with Objects" })

local v60 = { Laptop = false, Phone = false, Bomb = false }

lagServerTab:Toggle({
  Title = "Lag with Laptop",
  Desc = "Lag starts after ~35 seconds.",
  Value = false,
  Callback = function(value56)
    v60.Laptop = value56

    if value56 then
      local laptop = v1:FindFirstChild("WorkspaceCom")
        and v1.WorkspaceCom:FindFirstChild("001_GiveTools")
        and v1.WorkspaceCom["001_GiveTools"]:FindFirstChild("Laptop")

      if laptop then
        spawn(function()
          local count3 = 0

          while count3 < 999999999 and v60.Laptop do
            localPlayer.Character.HumanoidRootPart.CFrame = laptop.CFrame
            local clickDetector = laptop:FindFirstChildWhichIsA("ClickDetector")

            if clickDetector then
              fireclickdetector(clickDetector)
            end

            count3 = count3 + 1
            wait(0.0001)
          end
        end)
      end
    end
  end,
})

lagServerTab:Toggle({
  Title = "Lag with Phone",
  Desc = "Lag starts after ~35 seconds.",
  Value = false,
  Callback = function(value57)
    v60.Phone = value57

    if value57 then
      spawn(function()
        local iphone = v1.WorkspaceCom["001_CommercialStores"].CommercialStorage1.Store.Tools:FindFirstChild("Iphone")

        if iphone then
          local count4 = 0

          while count4 < 999999 and v60.Phone do
            localPlayer.Character.HumanoidRootPart.CFrame = iphone.CFrame
            local clickDetector2 = iphone:FindFirstChildWhichIsA("ClickDetector")

            if clickDetector2 then
              fireclickdetector(clickDetector2)
            end

            count4 = count4 + 1
            wait(0.01)
          end
        end
      end)
    end
  end,
})

lagServerTab:Toggle({
  Title = "Lag with Bomb",
  Desc = "Spam-explodes bomb to cause lag.",
  Value = false,
  Callback = function(value58)
    v60.Bomb = value58
    local humanoidRootPart25, bomb

    if value58 then
      humanoidRootPart25 = (localPlayer.Character or localPlayer.CharacterAdded:Wait()):WaitForChild("HumanoidRootPart")
      bomb = v1:WaitForChild("WorkspaceCom"):WaitForChild("001_CriminalWeapons"):WaitForChild("GiveTools"):WaitForChild("Bomb")

      task.spawn(function()
        while v60.Bomb do
          if bomb and humanoidRootPart25 then
            humanoidRootPart25.CFrame = bomb.CFrame
            fireclickdetector(bomb.ClickDetector)
            task.wait(0.00001)
          else
            task.wait(0.0001)
          end
        end
      end)

      task.spawn(function()
        while v60.Bomb do
          if bomb and humanoidRootPart25 then
            virtualInputManager:SendMouseButtonEvent(500, 500, 0, true, game, 0)
            task.wait(1.5)
            virtualInputManager:SendMouseButtonEvent(500, 500, 0, false, game, 0)

            replicatedStorage:WaitForChild("RE"):WaitForChild("1Blo1wBomb1sServe1r"):FireServer("Bomb"
              .. localPlayer.Name)
          end

          task.wait(1.5)
        end
      end)
    end
  end,
})

local namesTab = window:Tab({ Title = "Names", Icon = "solar:text-bold" })
local v61 = false
local v62 = false

namesTab:Section({ Title = "RGB Name" })

namesTab:Toggle({
  Title = "RGB Name (Fast)",
  Desc = "Cycles your RP name color quickly (overrides slow RGB).",
  Value = false,
  Callback = function(value59)
    v61 = value59

    if value59 then
      v4 = false
    end

    if not value59 and not v62 then
      v4 = true
    end
  end,
})

namesTab:Section({ Title = "RGB Bio" })

namesTab:Toggle({
  Title = "RGB Bio (Fast)",
  Desc = "Cycles your RP bio color quickly (overrides slow RGB).",
  Value = false,
  Callback = function(value60)
    v62 = value60

    if value60 then
      v4 = false
    end

    if not value60 and not v61 then
      v4 = true
    end
  end,
})

local v63 = {
  Color3.fromRGB(255, 0, 0), Color3.fromRGB(0, 255, 0), Color3.fromRGB(0, 0, 255),
  Color3.fromRGB(255, 255, 0), Color3.fromRGB(255, 0, 255), Color3.fromRGB(0, 255, 255),
  Color3.fromRGB(255, 165, 0), Color3.fromRGB(128, 0, 128), Color3.fromRGB(255, 20, 147),
}

spawn(function()
  while true do
    if v61 then
      local v64 = v63[math.random(#v63)]

      pcall(function()
        replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r"):FireServer(
          "PickingRPNameColor", v64
        )
      end)
    end

    wait(0.7)
  end
end)

spawn(function()
  while true do
    if v62 then
      local v65 = v63[math.random(#v63)]

      pcall(function()
        replicatedStorage.RE:FindFirstChild("1RPNam1eColo1r"):FireServer(
          "PickingRPBioColor", v65
        )
      end)
    end

    wait(0.7)
  end
end)

namesTab:Section({ Title = "Add RP Names" })

for index23, value61 in ipairs({
  { "Anonymus", " Anonymus " }, { "PRO", " PRO " }, { "ERR0R_666", " ERR0R_666 " },
  { "DARKNESS", " DARKNE1SSS " }, { "GHOST", " GHOST " }, { "JOKER", " JOKER " },
  { "ADMIN", " ADMIN " }, { "TUBERS93", " TUBERS 93 " }, { "COOL KID", " CO0 LKID " },
  { "GAME ATTACKED BY ARES", " GAME ATTACKED BY ARES " }, { "INC0MUN", " INC0MUN" },
  { "BAD BOY", " BAD BOY " },
}) do
  local v66 = value61

  namesTab:Button({
    Title = "Name: " .. v66[1],
    Callback = function()
      pcall(function()
        replicatedStorage.RE["1RPNam1eTex1t"]:FireServer("RolePlayName", v66[2])
      end)
    end,
  })
end

namesTab:Section({ Title = "Stylish RP Name Changer" })

local function f27(p22)
  pcall(function()
    replicatedStorage:WaitForChild("RE", 5):WaitForChild("1RPNam1eTex1t", 5):FireServer(
      "RolePlayName", p22
    )
  end)
end

local function f28(p23, p24)
  if not p24 then
    return p23
  elseif p24.special then
    return p24.special(p23)
  else
    local lower = p23:lower()
    local text = ""
    local v67 = #lower
    local count5 = 0

    while true do
      count5 = 1 + count5

      if not (count5 <= v67) then
        break
      end

      local v68 = count5
      local sub = lower:sub(v68, v68)
      text = text .. (p24.map[sub] or p23:sub(v68, v68))
    end

    return text
  end
end

local v69 = {
  {
    name = "Small Caps",
    emoji = "💢",
    map = {
      a = "ᴀ",
      b = "ʙ",
      c = "ᴄ",
      d = "ᴅ",
      e = "ᴇ",
      f = "ꜰ",
      g = "ɢ",
      h = "ʜ",
      i = "ɪ",
      j = "ᴊ",
      k = "ᴋ",
      l = "ʟ",
      m = "ᴍ",
      n = "ɴ",
      o = "ᴏ",
      p = "ᴘ",
      q = "ǫ",
      r = "ʀ",
      s = "ꜱ",
      t = "ᴛ",
      u = "ᴜ",
      v = "ᴠ",
      w = "ᴡ",
      x = "x",
      y = "ʏ",
      z = "ᴢ",
    },
  },
  {
    name = "Corrupted",
    emoji = "🔥",
    special = function(p25)
      local text2 = ""
      local v70 = #p25
      local count6 = 0

      while true do
        count6 = 1 + count6

        if not (v70 >= count6) then
          break
        end

        local v71 = count6
        text2 = text2 .. p25:sub(v71, v71) .. "҉"
      end

      return text2
    end,
  },
  {
    name = "Cyrillic Mix",
    emoji = "👾",
    map = {
      a = "A",
      b = "б",
      c = "c",
      d = "d",
      e = "є",
      f = "f",
      g = "g",
      h = "h",
      i = "i",
      j = "j",
      k = "к",
      l = "l",
      m = "м",
      n = "п",
      o = "o",
      p = "р",
      q = "q",
      r = "я",
      s = "ѕ",
      t = "т",
      u = "u",
      v = "v",
      w = "w",
      x = "x",
      y = "у",
      z = "z",
    },
  },
  {
    name = "Crossed",
    emoji = "💎",
    map = {
      a = "Ⱥ",
      b = "ƀ",
      c = "ȼ",
      d = "đ",
      e = "ɇ",
      f = "f",
      g = "ǥ",
      h = "ħ",
      i = "ɨ",
      j = "ɉ",
      k = "ꝁ",
      l = "ł",
      m = "m",
      n = "n",
      o = "ø",
      p = "ᵽ",
      q = "q",
      r = "ɍ",
      s = "s",
      t = "ŧ",
      u = "ʉ",
      v = "v",
      w = "w",
      x = "x",
      y = "ɏ",
      z = "ƶ",
    },
  },
  {
    name = "Japanese Mix",
    emoji = "💫",
    map = {
      a = "Λ",
      b = "乃",
      c = "匚",
      d = "刀",
      e = "乇",
      f = "下",
      g = "G",
      h = "卄",
      i = "工",
      j = "л",
      k = "长",
      l = "ㄥ",
      m = "爪",
      n = "刀",
      o = "ㄖ",
      p = "卩",
      q = "q",
      r = "尺",
      s = "丂",
      t = "下",
      u = "凸",
      v = "ᐯ",
      w = "W",
      x = "乂",
      y = "ㄚ",
      z = "乙",
    },
  },
  {
    name = "Symbol Mix",
    emoji = "🎭",
    map = {
      a = "Д",
      b = "B",
      c = "C",
      d = "D",
      e = "Ξ",
      f = "F",
      g = "G",
      h = "H",
      i = "I",
      j = "J",
      k = "K",
      l = "L",
      m = "M",
      n = "N",
      o = "O",
      p = "P",
      q = "Q",
      r = "Я",
      s = "S",
      t = "T",
      u = "U",
      v = "V",
      w = "W",
      x = "X",
      y = "Y",
      z = "Z",
    },
  },
  {
    name = "Kanji",
    emoji = "🔱",
    map = {
      a = "卂",
      b = "乃",
      c = "匚",
      d = "刀",
      e = "乇",
      f = "千",
      g = "ム",
      h = "卄",
      i = "工",
      j = "丿",
      k = "长",
      l = "ㄥ",
      m = "从",
      n = "几",
      o = "口",
      p = "卩",
      q = "q",
      r = "尺",
      s = "丂",
      t = "ㄒ",
      u = "凸",
      v = "√",
      w = "山",
      x = "乂",
      y = "ㄚ",
      z = "乙",
    },
  },
  {
    name = "Soft Cyrillic",
    emoji = "⚜️",
    map = {
      a = "α",
      b = "в",
      c = "¢",
      d = "∂",
      e = "є",
      f = "ƒ",
      g = "g",
      h = "н",
      i = "ι",
      j = "נ",
      k = "к",
      l = "ℓ",
      m = "м",
      n = "и",
      o = "σ",
      p = "ρ",
      q = "q",
      r = "я",
      s = "ѕ",
      t = "т",
      u = "υ",
      v = "ν",
      w = "ω",
      x = "x",
      y = "у",
      z = "z",
    },
  },
  {
    name = "Thai Mix",
    emoji = "🎃",
    map = {
      a = "ค",
      b = "ც",
      c = "ƈ",
      d = "ɖ",
      e = "ɛ",
      f = "ʄ",
      g = "ɠ",
      h = "ɦ",
      i = "ı",
      j = "ʝ",
      k = "ƙ",
      l = "ʟ",
      m = "ɱ",
      n = "ŋ",
      o = "σ",
      p = "ρ",
      q = "զ",
      r = "г",
      s = "ร",
      t = "ƭ",
      u = "υ",
      v = "ʋ",
      w = "ω",
      x = "x",
      y = "ყ",
      z = "ʑ",
    },
  },
  {
    name = "Squared",
    emoji = "✨",
    map = {
      a = "🄰",
      b = "🄱",
      c = "🄲",
      d = "🄳",
      e = "🄴",
      f = "🄵",
      g = "🄶",
      h = "🄷",
      i = "🄸",
      j = "🄹",
      k = "🄺",
      l = "🄻",
      m = "🄼",
      n = "🄽",
      o = "🄾",
      p = "🄿",
      q = "🅀",
      r = "🅁",
      s = "🅂",
      t = "🅃",
      u = "🅄",
      v = "🅅",
      w = "🅆",
      x = "🅇",
      y = "🅈",
      z = "🅉",
    },
  },
  {
    name = "Bold Box",
    emoji = "💠",
    map = {
      a = "🅐",
      b = "🅑",
      c = "🅒",
      d = "🅓",
      e = "🅔",
      f = "🅕",
      g = "🅖",
      h = "🅗",
      i = "🅘",
      j = "🅙",
      k = "🅚",
      l = "🅛",
      m = "🅜",
      n = "🅝",
      o = "🅞",
      p = "🅟",
      q = "🅠",
      r = "🅡",
      s = "🅢",
      t = "🅣",
      u = "🅤",
      v = "🅥",
      w = "🅦",
      x = "🅧",
      y = "🅨",
      z = "🅩",
    },
  },
  {
    name = "Circled",
    emoji = "🍀",
    map = {
      a = "Ⓐ",
      b = "Ⓑ",
      c = "Ⓒ",
      d = "Ⓓ",
      e = "Ⓔ",
      f = "Ⓕ",
      g = "Ⓖ",
      h = "Ⓗ",
      i = "Ⓘ",
      j = "Ⓙ",
      k = "Ⓚ",
      l = "Ⓛ",
      m = "Ⓜ",
      n = "Ⓝ",
      o = "Ⓞ",
      p = "Ⓟ",
      q = "Ⓠ",
      r = "Ⓡ",
      s = "Ⓢ",
      t = "Ⓣ",
      u = "Ⓤ",
      v = "Ⓥ",
      w = "Ⓦ",
      x = "Ⓧ",
      y = "Ⓨ",
      z = "Ⓩ",
    },
  },
  {
    name = "Brackets",
    emoji = "🎀",
    special = function(p26) return "『" .. p26 .. "』" end,
  },
  {
    name = "Reversed",
    emoji = "🕸️",
    map = {
      a = "A",
      b = "B",
      c = "C",
      d = "D",
      e = "Ǝ",
      f = "F",
      g = "G",
      h = "H",
      i = "I",
      j = "J",
      k = "K",
      l = "J",
      m = "M",
      n = "И",
      o = "O",
      p = "q",
      q = "Q",
      r = "Я",
      s = "Ƨ",
      t = "T",
      u = "U",
      v = "V",
      w = "W",
      x = "X",
      y = "Y",
      z = "Z",
    },
  },
}

local v72 = 1
local v73 = ""
local v74 = {}

for index24, value62 in ipairs(v69) do
  table.insert(v74, value62.emoji .. " " .. value62.name)
end

namesTab:Input({
  Title = "Name to Style",
  Placeholder = "Type your name here...",
  Callback = function(value63) v73 = value63 end,
})

namesTab:Dropdown({
  Title = "Select Font Style",
  Values = v74,
  Default = 1,
  Multi = false,
  Callback = function(value64)
    for index25, value65 in ipairs(v69) do
      if value65.emoji .. " " .. value65.name == value64 then
        v72 = index25
        break
      end
    end
  end,
})

namesTab:Button({
  Title = "Apply Styled Name",
  Desc = "Sets your RP name in the selected font style with emojis.",
  Callback = function()
    if v73 == "" then
      dist:Notify({ Title = "Error", Content = "Enter a name first!", Duration = 2 })
      return
    else
      local v75 = v69[v72]
      local emoji = v75.emoji or "✨"
      local v76 = emoji .. f28(v73, v75) .. emoji
      f27(v76)
      dist:Notify({ Title = "Name Set!", Content = v76, Duration = 3 })
      return
    end
  end,
})

namesTab:Button({
  Title = "Clear RP Name",
  Callback = function()
    f27(" ")
    dist:Notify({ Title = "Cleared", Content = "RP name cleared.", Duration = 2 })
  end,
})

local v77 = false

namesTab:Toggle({
  Title = "Loop Font Styles",
  Desc = "Cycles through all font styles every seconds.",
  Value = false,
  Callback = function(value66)
    v77 = value66

    if v77 and v73 ~= "" then
      task.spawn(function()
        local v78 = 1

        while v77 do
          local v79 = v69[v78]
          local emoji2 = v79.emoji or "✨"
          f27(emoji2 .. f28(v73, v79) .. emoji2)
          v78 = v78 % #v69 + 1
          task.wait(1)
        end
      end)
    end
  end,
})

local carTab = window:Tab({ Title = "Car", Icon = "solar:car-bold" })

local v80 = {
  Color3.new(1, 0, 0), Color3.new(0, 1, 0), Color3.new(0, 0, 1), Color3.new(1, 1, 0),
  Color3.new(1, 0, 1), Color3.new(0, 1, 1), Color3.new(0.5, 0, 0.5), Color3.new(1, 0.5, 0),
}

local carRGB = false
local spamHorn = false
local spamCars = false
local waitForChild4 = replicatedStorage:WaitForChild("RE"):WaitForChild("1Player1sCa1r")

local function f29()
  while carRGB do
    for index26, value67 in ipairs(v80) do
      if not carRGB then
        return
      end

      waitForChild4:FireServer("PickingCarColor", value67)
      wait(1)
    end
  end
end

carTab:Section({ Title = "Car Controls" })

carTab:Button({
  Title = "Remove All Cars",
  Callback = function()
    local cframe6 = localPlayer.Character.HumanoidRootPart.CFrame
    localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1754, -2, 58)
    wait(0.3)
    replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("PickingBoat", "MilitaryBoatFree")
    wait(1)
    local v81 = v1.Vehicles[localPlayer.Name .. "Car"]

    if v81 then
      local findFirstChildWhichIsA = v81:FindFirstChildWhichIsA("VehicleSeat", true)

      if findFirstChildWhichIsA then
        while not (localPlayer.Character.Humanoid.Health == 0) do
          localPlayer.Character.HumanoidRootPart.CFrame = findFirstChildWhichIsA.CFrame
            * CFrame.new(0, 2, 0)

          task.wait()

          if localPlayer.Character.Humanoid.Sit then
            wait(0.5)
            replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
            wait(0.5)
            localPlayer.Character.HumanoidRootPart.CFrame = cframe6
            return
          end
        end

        return
      end

      wait(0.5)
      replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
      wait(0.5)
      localPlayer.Character.HumanoidRootPart.CFrame = cframe6
      return
    end

    wait(0.5)
    replicatedStorage.RE:FindFirstChild("1Ca1r"):FireServer("DeleteAllVehicles")
    wait(0.5)
    localPlayer.Character.HumanoidRootPart.CFrame = cframe6
  end,
})

carTab:Toggle({
  Title = "Car RGB",
  Desc = "Cycles your car color through the rainbow.",
  Value = false,
  Callback = function(value68)
    carRGB = value68

    if carRGB then
      coroutine.resume(coroutine.create(f29))
    end
  end,
})

carTab:Toggle({
  Title = "Spam Horn",
  Desc = "Continuously honks your car horn.",
  Value = false,
  Callback = function(value69)
    spamHorn = value69

    if spamHorn then
      spawn(function()
        while spamHorn do
          waitForChild4:FireServer("Horn")
          wait(0.1)
        end
      end)
    end
  end,
})

local v82 = {
  "SchoolBus", "SmartCar", "FarmTruck", "Cadillac", "Excavator", "Jeep", "NascarTruck",
  "TowTruck", "Snowplow", "MilitaryTruck", "Tank", "Limo", "FireTruck",
}

carTab:Toggle({
  Title = "Spam Cars",
  Desc = "Spawns multiple cars in a loop.",
  Value = false,
  Callback = function(value70)
    spamCars = value70

    if spamCars then
      task.spawn(function()
        while spamCars do
          for index27, value71 in ipairs(v82) do
            if not spamCars then
              break
            end

            replicatedStorage:WaitForChild("RE"):WaitForChild("1Ca1r"):FireServer(
              "PickingCar", value71
            )

            wait(0.4)
          end
        end
      end)
    end
  end,
})

carTab:Section({ Title = "Car / House Music" })

local function f30(p27)
  if p27 and p27 ~= "" then
    waitForChild4:FireServer("PickingCarMusicText", p27)

    replicatedStorage:WaitForChild("RE"):WaitForChild("1NoMoto1rVehicle1s"):FireServer(
      "PickingScooterMusicText", p27
    )

    replicatedStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1e"):FireServer(
      "PickHouseMusicText", p27
    )
  end
end

carTab:Input({
  Title = "Music ID (Requires Gamepass)",
  Placeholder = "Enter Music ID...",
  Callback = function(value72) f30(value72) end,
})

carTab:Dropdown({
  Title = "Select Music",
  Values = {
    "71373562243752", "138129019858244", "138480372357526", "122199933878670", "74187181906707",
    "82793916573031", "107421761958790", "91394092603440", "113198957973421", "81452315991527",
    "93786060174790", "74752089069476", "131592235762789", "132081774507495", "124394293950763",
    "83381647646350", "16190782181", "1841682637", "3148329638", "124928367733395",
    "106317184644394", "100247055114504", "107035638005233", "109351649716900",
  },
  Default = 1,
  Multi = false,
  Callback = function(value73) f30(value73) end,
})

carTab:Button({
  Title = "Fly Car (Opens GUI)",
  Desc = "Opens a floating GUI to control car flight.",
  Callback = function()
    local carFlyGui = Instance.new("ScreenGui")
    carFlyGui.Name = "CarFlyGui"
    carFlyGui.Parent = game.CoreGui

    local instance15 = Instance.new("Frame", carFlyGui)
    instance15.Active = true
    instance15.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    instance15.BorderSizePixel = 0
    instance15.Draggable = true
    instance15.Position = UDim2.new(0.48, 0, 0.45, 0)
    instance15.Size = UDim2.new(0, 237, 0, 27)

    local instance16 = Instance.new("TextLabel", instance15)
    instance16.Text = "Car Fly | Ares Hub"
    instance16.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance16.BackgroundTransparency = 1
    instance16.Size = UDim2.new(0.7, 0, 1, 0)
    instance16.TextScaled = true

    local instance17 = Instance.new("TextButton", instance15)
    instance17.Position = UDim2.new(0.875, 0, 0, 0)
    instance17.Size = UDim2.new(0, 27, 0, 27)
    instance17.BackgroundColor3 = Color3.fromRGB(80, 0, 0)
    instance17.Text = "X"
    instance17.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance17.TextScaled = true
    instance17.MouseButton1Click:Connect(function() carFlyGui:Destroy() end)

    local instance18 = Instance.new("Frame", instance15)
    instance18.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    instance18.BorderSizePixel = 0
    instance18.Position = UDim2.new(0, 0, 1, 0)
    instance18.Size = UDim2.new(0, 237, 0, 130)

    local instance19 = Instance.new("TextBox", instance18)
    instance19.Position = UDim2.new(0.44, 0, 0.4, 0)
    instance19.Size = UDim2.new(0, 111, 0, 33)
    instance19.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    instance19.Text = "50"
    instance19.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance19.TextScaled = true

    local instance20 = Instance.new("TextLabel", instance18)
    instance20.BackgroundTransparency = 1
    instance20.Position = UDim2.new(0.07, 0, 0.4, 0)
    instance20.Size = UDim2.new(0, 87, 0, 32)
    instance20.Text = "Speed:"
    instance20.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance20.TextScaled = true

    local instance21 = Instance.new("TextButton", instance18)
    instance21.Position = UDim2.new(0.07, 0, 0.7, 0)
    instance21.Size = UDim2.new(0, 199, 0, 32)
    instance21.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    instance21.Text = "Enable Fly"
    instance21.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance21.TextScaled = true

    local instance22 = Instance.new("TextButton", instance18)
    instance22.Position = UDim2.new(0.07, 0, 0.7, 0)
    instance22.Size = UDim2.new(0, 199, 0, 32)
    instance22.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
    instance22.Text = "Disable Fly"
    instance22.Visible = false
    instance22.TextColor3 = Color3.fromRGB(255, 255, 255)
    instance22.TextScaled = true

    instance21.MouseButton1Click:Connect(function()
      local humanoidRootPart26 = localPlayer.Character.HumanoidRootPart
      instance21.Visible = false
      instance22.Visible = true
      local instance23 = Instance.new("BodyVelocity", humanoidRootPart26)
      local instance24 = Instance.new("BodyGyro", humanoidRootPart26)
      instance23.MaxForce = Vector3.new(math.huge, math.huge, math.huge)

      runService.RenderStepped:Connect(function()
        instance24.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        instance24.D = 5000
        instance24.P = 100000
        instance24.CFrame = v1.CurrentCamera.CFrame
      end)
    end)

    instance22.MouseButton1Click:Connect(function()
      local humanoidRootPart27 = localPlayer.Character.HumanoidRootPart
      instance21.Visible = true
      instance22.Visible = false
      wait()
      local bodyVelocity2 = humanoidRootPart27:FindFirstChildOfClass("BodyVelocity")
      local bodyGyro2 = humanoidRootPart27:FindFirstChildOfClass("BodyGyro")

      if bodyVelocity2 then
        bodyVelocity2:Destroy()
      end

      if bodyGyro2 then
        bodyGyro2:Destroy()
      end
    end)
  end,
})

local childTab = window:Tab({ Title = "Child", Icon = "solar:baby-bold" })
local values = f2()
childTab:Section({ Title = "Child Controls" })
local v83

local dropdown2 = childTab:Dropdown({
  Title = "Select Player to Follow",
  Values = values,
  Default = 1,
  Multi = false,
  Callback = function(value74)
    if players:FindFirstChild(value74) then
      v83 = value74
    else
      v83 = nil
    end
  end,
})

childTab:Button({
  Title = "Refresh Player List",
  Callback = function()
    local v84 = f2()
    pcall(function() dropdown2:Refresh(v84, true) end)
    dist:Notify({ Title = "Refreshed", Content = "Player list updated!", Duration = 2 })
  end,
})

childTab:Button({
  Title = "Send Child",
  Desc = "Sends your child character to follow the selected player.",
  Callback = function()
    if not v83 then
      dist:Notify({ Title = "Error", Content = "No player selected!", Duration = 2 })
      return
    end

    if not v1:FindFirstChild(localPlayer.Name)
      or not v1[localPlayer.Name]:FindFirstChild("FollowCharacter") then
      local v85, v86 = pcall(function()
        replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(
          "CharacterFollowSpawnPlayer", "BabyBoy"
        )
      end)

      if not v85 then
        warn("Error sending child: " .. v86)
      end
    end

    task.wait(0.2)

    if v1:FindFirstChild(localPlayer.Name) then
      for key14, value75 in pairs(v1[localPlayer.Name]:GetChildren()) do
        if value75:IsA("BasePart") then
          value75.CanCollide = true
        end
      end
    end

    local v87 = v83

    if v1:FindFirstChild(v87) and v1:FindFirstChild(localPlayer.Name)
      and v1[localPlayer.Name]:FindFirstChild("FollowCharacter") then
      v1[localPlayer.Name].FollowCharacter.Parent = v1[v87]

      if rawget(getgenv(), "ChildRunService") then
        return
      end

      local v88 = getgenv()

      v88.ChildRunService = runService.Heartbeat:Connect(function()
        local followCharacter = v1[v87]:FindFirstChild("FollowCharacter")

        if followCharacter and followCharacter:FindFirstChild("Torso")
          and followCharacter.Torso:FindFirstChild("BodyPosition") then
          local humanoidRootPart28 = v1[v87]:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart28 then
            followCharacter.Torso.BodyPosition.Position = humanoidRootPart28.Position
              - humanoidRootPart28.CFrame.LookVector * 3

            followCharacter.Torso.BodyGyro.CFrame = humanoidRootPart28.CFrame
          end
        end
      end)

      return
    end
  end,
})

childTab:Button({
  Title = "Return Child",
  Desc = "Recalls your child character back to you.",
  Callback = function()
    if rawget(getgenv(), "ChildRunService") then
      getgenv().ChildRunService:Disconnect()
      getgenv().ChildRunService = nil
    end

    pcall(function()
      replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer("DeleteFollowCharacter")
    end)

    pcall(function()
      replicatedStorage.RE:FindFirstChild("1Bab1yFollo1w"):FireServer(
        "CharacterFollowSpawnPlayer", "BabyBoy"
      )
    end)
  end,
})

childTab:Toggle({
  Title = "Spectate Player",
  Value = false,
  Callback = function(value76)
    local currentCamera3 = v1.CurrentCamera

    if value76 then
      if not v83 then
        dist:Notify({ Title = "Error", Content = "No player selected!", Duration = 2 })
        return
      end

      if not rawget(getgenv(), "ChildCamConn") then
        local v89 = getgenv()

        v89.ChildCamConn = runService.Heartbeat:Connect(function()
          local findFirstChild24 = players:FindFirstChild(v83)

          if findFirstChild24 and findFirstChild24.Character
            and findFirstChild24.Character:FindFirstChild("Humanoid") then
            currentCamera3.CameraSubject = findFirstChild24.Character.Humanoid
          end
        end)
      end

      return
    else
      if rawget(getgenv(), "ChildCamConn") then
        getgenv().ChildCamConn:Disconnect()
        getgenv().ChildCamConn = nil
      end

      local humanoid22 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("Humanoid")

      if humanoid22 then
        currentCamera3.CameraSubject = humanoid22
      end

      return
    end
  end,
})

childTab:Paragraph({ Title = "FE", Desc = "All child features work via FE (FilteringEnabled)." })

local localPlayerTab = window:Tab({ Title = "Local Player", Icon = "solar:user-circle-bold" })
localPlayerTab:Section({ Title = "Speed, Gravity & Jump" })

localPlayerTab:Input({
  Title = "Walk Speed",
  Placeholder = "Enter walk speed...",
  Callback = function(value77)
    local v90 = tonumber(value77)

    if v90 and localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.WalkSpeed = v90
    end
  end,
})

localPlayerTab:Button({
  Title = "Reset Speed",
  Callback = function()
    if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.WalkSpeed = 16
    end
  end,
})

localPlayerTab:Input({
  Title = "Jump Height",
  Placeholder = "Enter jump power...",
  Callback = function(value78)
    local v91 = tonumber(value78)

    if v91 and localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.JumpPower = v91
    end
  end,
})

localPlayerTab:Button({
  Title = "Reset Jump",
  Callback = function()
    if localPlayer.Character and localPlayer.Character:FindFirstChild("Humanoid") then
      localPlayer.Character.Humanoid.JumpPower = 50
    end
  end,
})

localPlayerTab:Input({
  Title = "Gravity",
  Placeholder = "Enter gravity (default 196.2)...",
  Callback = function(value79)
    local v92 = tonumber(value79)

    if v92 then
      v1.Gravity = v92
    end
  end,
})

localPlayerTab:Button({ Title = "Reset Gravity", Callback = function() v1.Gravity = 196.2 end })
localPlayerTab:Section({ Title = "Chat Spam" })

local chatMessage = ""

local targetTextChannel = textChatService.ChatInputBarConfiguration
  and textChatService.ChatInputBarConfiguration.TargetTextChannel

local function f31(p28)
  if not p28 or p28 == "" then
    return
  end

  if textChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
    pcall(function()
      replicatedStorage:FindFirstChild("DefaultChatSystemChatEvents").SayMessageRequest:FireServer(
        p28, "All"
      )
    end)
  elseif targetTextChannel then
    pcall(function() targetTextChannel:SendAsync(p28) end)
  end
end

localPlayerTab:Input({
  Title = "Chat Message",
  Placeholder = "Type message here...",
  Callback = function(value80) chatMessage = value80 end,
})

localPlayerTab:Button({ Title = "Send Chat", Callback = function() f31(chatMessage) end })

localPlayerTab:Slider({
  Title = "Spam Delay (seconds)",
  Desc = "Time between each spam message.",
  Min = 0.4,
  Max = 10,
  Default = 1,
  Callback = function(value81) getgenv().AresSpamDelay = value81 end,
})

getgenv().AresSpamDelay = 1

localPlayerTab:Toggle({
  Title = "Spam Chat",
  Value = false,
  Callback = function(value82)
    getgenv().AresSpamChat = value82

    while getgenv().AresSpamChat do
      f31(chatMessage)
      task.wait(getgenv().AresSpamDelay)
    end
  end,
})

localPlayerTab:Button({
  Title = "Spam Chat (Ares Style)",
  Callback = function()
    if textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
      pcall(function()
        textChatService.TextChannels.RBXGeneral:SendAsync("hi\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\rServer: Ares Hub")
      end)
    end
  end,
})

localPlayerTab:Button({
  Title = "Clear Chat",
  Callback = function()
    if textChatService.ChatVersion == Enum.ChatVersion.TextChatService then
      pcall(function()
        textChatService.TextChannels.RBXGeneral:SendAsync("hi\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\r\rServer: Chat Cleared")
      end)
    end
  end,
})

localPlayerTab:Section({ Title = "Head Sit" })

local v93

local dropdown3 = localPlayerTab:Dropdown({
  Title = "Select Player (Head Sit)",
  Values = f2(),
  Default = 1,
  Multi = false,
  Callback = function(value83) v93 = value83 end,
})

localPlayerTab:Button({
  Title = "Refresh Player List (Head Sit)",
  Callback = function()
    local v94 = f2()
    pcall(function() dropdown3:Refresh(v94, true) end)
    dist:Notify({ Title = "Refreshed", Content = "Player list updated!", Duration = 2 })
  end,
})

local connect5

localPlayerTab:Toggle({
  Title = "Head Sit (Ride Player's Head)",
  Value = false,
  Callback = function(value84)
    local character23 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local humanoidRootPart29 = character23:WaitForChild("HumanoidRootPart")
    local humanoid23 = character23:WaitForChild("Humanoid")

    if not v93 or v93 == "" then
      return
    end

    local findFirstChild25 = players:FindFirstChild(v93)

    if value84 then
      if findFirstChild25 and findFirstChild25.Character then
        humanoid23.Sit = true

        if connect5 then
          connect5:Disconnect()
        end

        connect5 = runService.Heartbeat:Connect(function()
          if findFirstChild25.Character and findFirstChild25.Character:FindFirstChild("Head")
            and humanoid23.Sit then
            humanoidRootPart29.CFrame = findFirstChild25.Character.Head.CFrame
              * CFrame.new(0, 1.6, 0.4)
          elseif connect5 then
            connect5:Disconnect()
            connect5 = nil
            humanoid23.Sit = false
          end
        end)
      end
    else
      if connect5 then
        connect5:Disconnect()
        connect5 = nil
      end

      humanoid23.Sit = false
    end
  end,
})

local teleportsTab = window:Tab({ Title = "Teleports", Icon = "solar:map-point-bold" })
teleportsTab:Section({ Title = "Locations" })

for index28, value85 in ipairs({
  { "Backstage", CFrame.new(192, 4, 272) }, { "Urban Center", CFrame.new(136, 4, 117) },
  { "Crime Area", CFrame.new(-119, -28, 235) }, { "Deserted House", CFrame.new(986, 4, 63) },
  { "Agency Portal", CFrame.new(672, 4, -296) }, { "Hideout", CFrame.new(505, -75, 143) },
  { "School", CFrame.new(-312, 4, 211) }, { "Brook Cafe", CFrame.new(161, 8, 52) },
  { "Starting Point", CFrame.new(-26, 4, -23) }, { "Main Arch", CFrame.new(-589, 141, -59) },
  { "Hospital", CFrame.new(-309, 4, 71) }, { "Agency Base", CFrame.new(179, 4, -464) },
  { "Workshop Secret Room", CFrame.new(0, 4, -495) },
  { "Secret Room 2", CFrame.new(-343, 4, -613) },
  { "Isolated Island", CFrame.new(-1925, 23, 127) },
  { "Hotels Square", CFrame.new(182, 4, 150) },
  { "Climb Mountain 1", CFrame.new(-670, 251, 765) },
  { "Main Bank", CFrame.new(2.28, 4.65, 254.58) },
  { "Clothing Store", CFrame.new(-46.15, 4.65, 253.2) },
  { "Refuge", CFrame.new(-88.48, 22.05, 262.34) },
  { "Dental Clinic", CFrame.new(-53.58, 22.15, 265.61) },
  { "Cafeteria", CFrame.new(-97.12, 4.65, 254.99) },
}) do
  local v95 = value85

  teleportsTab:Button({
    Title = v95[1],
    Callback = function()
      local character24 = localPlayer.Character
      local humanoidRootPart30 = character24 and character24:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart30 then
        humanoidRootPart30.CFrame = v95[2]
      end
    end,
  })
end

local itemsTab = window:Tab({ Title = "Items", Icon = "solar:bag-bold" })
itemsTab:Section({ Title = "Map Painting" })

itemsTab:Button({
  Title = "Color Map Floor [Very OP]",
  Desc = "Dupes PaintRoller to paint the entire map.",
  Callback = function()
    local findFirstChild26 = replicatedStorage.RE:FindFirstChild("1Too1l")
    local findFirstChild27 = replicatedStorage.RE:FindFirstChild("1Clea1rTool1s")
    local cframe7 = localPlayer.Character.HumanoidRootPart.CFrame
    local v96 = {}

    for k = 1, 100 do
      table.insert(v96, k == 1 and Vector3.new(0, 5, 0) or Vector3.new((k - 1) * 1.2, 5, 0))
    end

    local count7 = 0

    for key15, value86 in pairs(localPlayer.Backpack:GetChildren()) do
      if value86:IsA("Tool") and value86.Name == "PaintRoller" then
        count7 = count7 + 1
      end
    end

    for key16, value87 in pairs(localPlayer.Character:GetChildren()) do
      if value87:IsA("Tool") and value87.Name == "PaintRoller" then
        count7 = count7 + 1
      end
    end

    local character25

    if count7 >= 100 then
      for key17, value88 in pairs(localPlayer.Character:GetChildren()) do
        if value88:IsA("Tool") and value88.Name == "PaintRoller" then
          value88.Parent = localPlayer.Backpack
        end
      end

      for key18, value89 in pairs(localPlayer.Backpack:GetChildren()) do
        if value89:IsA("Tool") and value89.Name == "PaintRoller" then
          value89.Parent = localPlayer.Character
          value89.GripPos = v96[math.min(key18, #v96)]
        end
      end

      return
    else
      findFirstChild27:FireServer("ClearAllTools")
      wait(0.2)

      if localPlayer.Character.Humanoid.Sit then
        task.wait()
        localPlayer.Character.Humanoid.Sit = false
      end

      wait(0.1)

      if v1:FindFirstChild("Camera") then
        v1:FindFirstChild("Camera"):Destroy()
      end

      local count8 = 0

      while true do
        count8 = 1 + count8

        if not (count8 <= 2) then
          break
        end

        task.wait()

        localPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(
          999999999.414, -490, 999999999.414, 0.974360406, -0.175734088, 0.14049761,
          -0.133441404, 0.0514053069, 0.989722729, -0.181150302, -0.983094692, 0.0266370922
        )
      end

      task.wait(0.2)
      localPlayer.Character.HumanoidRootPart.Anchored = true

      wait(0.5)
      wait(0.1)

      local count9 = 0

      while true do
        count9 = 1 + count9

        if not (count9 <= 100) then
          break
        end

        if v1:FindFirstChild("Camera") then
          v1:FindFirstChild("Camera"):Destroy()
        end

        findFirstChild26:InvokeServer("PickingTools", "PaintRoller")

        local backpack2 = localPlayer.Backpack
        backpack2:WaitForChild("PaintRoller").Parent = localPlayer.Character

        wait()

        pcall(function()
          local paintRoller = localPlayer.Character.PaintRoller
          paintRoller:FindFirstChild("Handle").Name = "H♥a♥n♥d♥l♥e"

          local character26 = localPlayer.Character
          character26:FindFirstChild("PaintRoller").Parent = localPlayer.Backpack

          local backpack3 = localPlayer.Backpack
          backpack3:FindFirstChild("PaintRoller").Parent = localPlayer.Character
        end)

        repeat
          if v1:FindFirstChild("Camera") then
            v1:FindFirstChild("Camera"):Destroy()
          end

          task.wait()
          character25 = localPlayer.Character
        until character25:FindFirstChild("PaintRoller") == nil
      end

      localPlayer.Character.HumanoidRootPart.Anchored = false

      while true do
        wait()

        if localPlayer.Character:FindFirstChild("HumanoidRootPart") == nil then
          break
        end
      end

      while true do
        wait()

        if localPlayer.Character:FindFirstChild("HumanoidRootPart") then
          break
        end
      end

      localPlayer.Character.HumanoidRootPart.CFrame = cframe7
      return
    end
  end,
})

itemsTab:Section({ Title = "Tools Pickup" })

for index29, value90 in ipairs({
  "Couch", "SoccerBall", "Sword", "PaintRoller", "FireHose", "Sniper", "Guitar", "Skateboard",
  "Umbrella", "Bat", "Shovel", "WaterGun", "BikeHelmet",
}) do
  local v97 = value90

  itemsTab:Button({
    Title = "Get " .. v97,
    Callback = function()
      pcall(function()
        replicatedStorage.RE:FindFirstChild("1Too1l"):InvokeServer("PickingTools", v97)
      end)
    end,
  })
end

local propTab = window:Tab({ Title = "Prop", Icon = "solar:planet-bold" })
local v98 = false
local v99 = false
local v100 = false
local v101 = false
local motionPreset = "Classic Orbit"
local v102 = 5
local v103 = 10
local v104 = 1
local v105 = 0
local total5 = 0
local total6 = 0
local v106 = false
local v107 = false
local v108 = false
local name = localPlayer.Name
local v109 = false
local v110 = false
local v111 = false
local v112 = false

propTab:Section({ Title = "Core Controls" })

propTab:Toggle({
  Title = "Enable Orbital System",
  Value = false,
  Callback = function(value91) v98 = value91 end,
})

propTab:Button({
  Title = "STOP ALL SYSTEMS",
  Desc = "Halts all orbit and RGB systems.",
  Callback = function()
    v98 = false
    v100 = false
    v101 = false
    v111 = false
    v112 = false
    dist:Notify({ Title = "System", Content = "All Orbit & RGB Systems Halted", Duration = 3 })
  end,
})

propTab:Toggle({
  Title = "Chaos Mode (All Props)",
  Value = false,
  Callback = function(value92) v99 = value92 end,
})

propTab:Input({
  Title = "Target Username",
  Placeholder = "Username or Display...",
  Callback = function(value93)
    if value93 == "" then
      return
    end

    for key19, value94 in pairs(players:GetPlayers()) do
      if value94.Name:lower():find(value93:lower())
        or value94.DisplayName:lower():find(value93:lower()) then
        if value94.UserId == 5258579647 or value94.Name == "Saiyan_Goku57" then
          dist:Notify({ Title = "Error", Content = "BETA BAAP KO TROLL NHI", Duration = 5 })
          return
        end

        name = value94.Name

        dist:Notify({
          Title = "Target Locked",
          Content = "Locked onto: " .. value94.Name,
          Duration = 3,
        })

        break
      end
    end
  end,
})

propTab:Section({ Title = "Advanced Kinematics" })

propTab:Dropdown({
  Title = "Motion Preset",
  Values = {
    "Classic Orbit", "Vertical Wave", "Spiral", "Figure-8", "DNA Helix", "Atom", "Heartbeat",
    "Black Hole", "Galaxy Swirl", "Meteor Shower", "Tornado", "Pendulum Swing",
    "Quantum Jitter", "Infinity Loop 3D", "Pulsar Burst", "Lotus Flower", "ZigZag Ring",
    "Saturn Rings",
  },
  Default = 1,
  Multi = false,
  Callback = function(value95) motionPreset = value95 end,
})

propTab:Toggle({
  Title = "Reverse Orbit Direction",
  Value = false,
  Callback = function(value96) v109 = value96 end,
})

propTab:Toggle({
  Title = "Global Bounce Effect",
  Value = false,
  Callback = function(value97) v110 = value97 end,
})

propTab:Input({
  Title = "Orbit Speed",
  Placeholder = "Default: 5 (0-50)",
  Callback = function(value98)
    local v113 = tonumber(value98)

    if v113 then
      v102 = math.clamp(v113, 0, 50)
    end
  end,
})

propTab:Input({
  Title = "Orbit Radius",
  Placeholder = "Default: 10 (2-100)",
  Callback = function(value99)
    local v114 = tonumber(value99)

    if v114 then
      v103 = math.clamp(v114, 2, 100)
    end
  end,
})

propTab:Input({
  Title = "Gap Between Props",
  Placeholder = "Default: 1 (1-10)",
  Callback = function(value100)
    local v115 = tonumber(value100)

    if v115 then
      v104 = math.clamp(v115, 1, 10)
    end
  end,
})

propTab:Input({
  Title = "Tilt Angle",
  Placeholder = "Default: 0 (0-180)",
  Callback = function(value101)
    local v116 = tonumber(value101)

    if v116 then
      v105 = math.clamp(v116, 0, 180)
    end
  end,
})

propTab:Section({ Title = "Visual Enhancements" })

propTab:Toggle({
  Title = "RGB Name & Bio (Prop Mode)",
  Value = false,
  Callback = function(value102) v101 = value102 end,
})

propTab:Toggle({
  Title = "Sync Rainbow Props",
  Value = false,
  Callback = function(value103) v100 = value103 end,
})

propTab:Toggle({
  Title = "Individual Multi-Color Props",
  Value = false,
  Callback = function(value104) v111 = value104 end,
})

propTab:Toggle({
  Title = "Hyper Strobe Flasher",
  Value = false,
  Callback = function(value105) v112 = value105 end,
})

propTab:Section({ Title = "Prop Axis Spinning" })

propTab:Toggle({
  Title = "Spin X-Axis",
  Value = false,
  Callback = function(value106) v106 = value106 end,
})

propTab:Toggle({
  Title = "Spin Y-Axis",
  Value = false,
  Callback = function(value107) v107 = value107 end,
})

propTab:Toggle({
  Title = "Spin Z-Axis",
  Value = false,
  Callback = function(value108) v108 = value108 end,
})

local function f32()
  local v117 = {}

  local findFirstChild28 = workspace:FindFirstChild("WorkspaceCom")
    and workspace.WorkspaceCom:FindFirstChild("001_TrafficCones")

  if findFirstChild28 then
    if v99 then
      for key20, value109 in pairs(findFirstChild28:GetChildren()) do
        if value109.Name:sub(1, 4) == "Prop" then
          table.insert(v117, value109)
        end
      end
    else
      local findFirstChild29 = findFirstChild28:FindFirstChild("Prop" .. localPlayer.Name)

      if findFirstChild29 then
        table.insert(v117, findFirstChild29)
      end
    end
  end

  return v117
end

local v118 = 0

runService.Heartbeat:Connect(function(delta)
  if not v98 then
    return
  else
    total5 = total5 + delta * v102 * (v109 and -1 or 1)
    total6 = total6 + delta * 10
    local v119 = tick()

    if v119 - v118 < 0.1 then
      return
    else
      v118 = v119
      local findFirstChild30 = players:FindFirstChild(name)

      if findFirstChild30 and findFirstChild30.Character
        and findFirstChild30.Character:FindFirstChild("HumanoidRootPart") then
        local v120 = f32()
        local v121 = #v120

        if v121 == 0 then
          return
        end

        local position3 = findFirstChild30.Character.HumanoidRootPart.Position
        local v122 = math.pi * 2 / v121 * v104
        local cframe8 = CFrame.Angles(math.rad(v105), 0, 0)
        local v123 = v110 and math.sin(tick() * 3) * 3 or 0

        for index30, value110 in ipairs(v120) do
          local v124 = value110
          local v125 = total5 + index30 * v122
          local v126 = 0
          local v127 = 2 + v123
          local v128 = 0

          if motionPreset == "Classic Orbit" then
            v126 = math.cos(v125) * v103
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Vertical Wave" then
            v126 = math.cos(v125) * v103
            v127 = v127 + math.sin(v125 + total5) * 5
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Spiral" then
            local v129 = v103 + math.sin(total5) * 5
            v126 = math.cos(v125) * v129
            v127 = v127 + math.cos(total5) * 5
            v128 = math.sin(v125) * v129
          elseif motionPreset == "Heartbeat" then
            local v130 = v103 + math.sin(total5 * 2) * 2
            v126 = math.cos(v125) * v130
            v128 = math.sin(v125) * v130
          elseif motionPreset == "Black Hole" then
            v126 = math.cos(v125) * (v103 * math.sin(total5 * 0.1))
            v128 = math.sin(v125) * (v103 * math.cos(total5 * 0.1))
          elseif motionPreset == "Figure-8" then
            v126 = math.cos(v125) * v103
            v128 = math.sin(v125 * 2) * (v103 / 2)
          elseif motionPreset == "DNA Helix" then
            v126 = math.cos(v125) * v103
            v127 = v127 + math.sin(v125) * 5
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Atom" then
            v126 = math.cos(v125) * v103
            v127 = v127 + math.sin(v125 * 1.5) * v103
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Galaxy Swirl" then
            local v131 = v103 + math.sin(total5 * 0.5) * (v103 / 2)
            v126 = math.cos(v125) * v131
            v128 = math.sin(v125) * v131
          elseif motionPreset == "Meteor Shower" then
            v127 = v127 + (10 - (total5 + index30) % 10 * 3)
            v126 = math.cos(v125) * v103
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Tornado" then
            local v132 = (v125 + total5) % 15
            local v133 = v103 * (v132 / 10)
            v127 = v127 + v132
            v126 = math.cos(v125 * 3) * v133
            v128 = math.sin(v125 * 3) * v133
          elseif motionPreset == "Pendulum Swing" then
            local v134 = math.sin(total5) * (math.pi / 2)
            v126 = math.cos(v125) * v103 * math.sin(v134)
            v127 = v127 + math.cos(v134) * v103 - v103
            v128 = math.sin(v125) * v103 * math.sin(v134)
          elseif motionPreset == "Quantum Jitter" then
            v126 = math.cos(v125) * v103 + math.random(-10, 10) / 10 * 5
            v128 = math.sin(v125) * v103 + math.random(-10, 10) / 10 * 5
          elseif motionPreset == "Infinity Loop 3D" then
            v126 = math.cos(v125) * v103
            v127 = v127 + math.sin(v125 * 2) * 5
            v128 = math.sin(v125) * math.cos(v125) * v103
          elseif motionPreset == "Pulsar Burst" then
            local v135 = v103 + (math.sin(total5 * 6) > 0 and 5 or -2.5)
            v126 = math.cos(v125) * v135
            v128 = math.sin(v125) * v135
          elseif motionPreset == "Lotus Flower" then
            local v136 = v103 + math.abs(math.sin(v125 * 3)) * 5
            v126 = math.cos(v125) * v136
            v128 = math.sin(v125) * v136
            v127 = v127 + math.sin(total5) * 2
          elseif motionPreset == "ZigZag Ring" then
            v127 = v127 + (index30 % 2 == 0 and 5 or -5)
            v126 = math.cos(v125) * v103
            v128 = math.sin(v125) * v103
          elseif motionPreset == "Saturn Rings" then
            local v137 = index30 % 3 * 4
            v126 = math.cos(v125) * (v103 + v137)
            v128 = math.sin(v125) * (v103 + v137)
            v127 = v127 + math.sin(v125) * 2
          end

          local v138 = position3 + cframe8 * Vector3.new(v126, v127, v128)
          local cframe9 = CFrame.new(v138, position3) or CFrame.new(v138)
          local v139 = cframe9
          local angles = CFrame.Angles
          local v140 = v106 and total6
          local v141 = v107
          local v142 = v140 or 0
          local v143 = v141 and total6
          local v144 = v108
          cframe9 = v139 * angles(v142, v143 or 0, v144 and total6 or 0)
          pcall(function() v124.SetCurrentCFrame:InvokeServer(cframe9) end)
        end

        return
      end

      return
    end
  end
end)

task.spawn(function()
  local waitForChild5 = replicatedStorage:WaitForChild("RE"):WaitForChild("1RPNam1eColo1r")

  while task.wait(0.3) do
    if v101 or v100 or v111 or v112 then
      local v145 = tick()
      local color2 = Color3.fromHSV(v145 % 8 / 8, 1, 1)

      if v101 then
        pcall(function()
          waitForChild5:FireServer("PickingRPNameColor", color2)
          waitForChild5:FireServer("PickingRPBioColor", color2)
        end)
      end

      local v146 = f32()

      if #v146 > 0 then
        for key21, value111 in pairs(v146) do
          local v147 = value111
          local color3 = color2
          local v148 = true

          if v112 then
            color3 = Color3.fromHSV(math.random(), 1, 1)
          elseif v111 then
            local v149 = tick()
            color3 = Color3.fromHSV((v149 + key21 * 0.15) % 8 / 8, 1, 1)
          elseif v100 then
            color3 = color2
          else
            v148 = false
          end

          if v148 then
            pcall(function() v147.ChangePropColor:InvokeServer(color3) end)
          end
        end
      end
    else
      task.wait(0.5)
    end
  end
end)

local skyboxTab = window:Tab({ Title = "Skybox", Icon = "solar:sun-bold" })
local v150 = false
local v151 = false
local kineticSpin = false
local v152 = {}
local v153 = {}
local targetName = ""
local spinSpeed = 50

local function f33(p29)
  pcall(function()
    replicatedStorage:WaitForChild("Remotes"):WaitForChild("ChangeBodyColor"):FireServer(p29)
  end)
end

local v154 = {
  "Really black", "Institutional white", "Magenta", "Really blue", "Toothpaste", "Forest green",
  "New Yeller", "Really red",
}

local function f34()
  local character27 = localPlayer.Character
  local v155

  if not character27 then
    return false
  else
    local humanoid24 = character27:FindFirstChildOfClass("Humanoid")

    if not humanoid24 then
      return false
    else
      local getAppliedDescription3 = humanoid24:GetAppliedDescription()

      v152 = {
        Torso = getAppliedDescription3.Torso,
        RightArm = getAppliedDescription3.RightArm,
        LeftArm = getAppliedDescription3.LeftArm,
        RightLeg = getAppliedDescription3.RightLeg,
        LeftLeg = getAppliedDescription3.LeftLeg,
        Head = getAppliedDescription3.Head,
      }

      task.wait(0.2)

      v155 = {
        [1] = 96655874457685,
        [2] = 123402086843880,
        [3] = 78300682916056,
        [4] = 86276701020724,
        [5] = 78409653958165,
        [6] = 120668655481073,
      }

      if not pcall(function() replicatedStorage.Remotes.ChangeCharacterBody:InvokeServer(v155) end) then
        return false
      else
        task.wait(0.3)

        local animation = Instance.new("Animation")
        animation.AnimationId = "rbxassetid://70883871260184"

        local loadAnimation = humanoid24:LoadAnimation(animation)
        loadAnimation.Priority = Enum.AnimationPriority.Action4
        loadAnimation:Play(0.1, 1, 0.01)

        table.insert(v153, loadAnimation)

        local animation2 = Instance.new("Animation")
        animation2.AnimationId = "rbxassetid://3695333486"

        local loadAnimation2 = humanoid24:LoadAnimation(animation2)
        loadAnimation2.Priority = Enum.AnimationPriority.Movement
        loadAnimation2:Play(0.1, 1, 0)

        table.insert(v153, loadAnimation2)
        return true
      end
    end
  end
end

local function f35()
  while v151 and v150 do
    for index31, value112 in ipairs(v154) do
      if not v151 or not v150 then
        break
      end

      f33(value112)
      task.wait(0.3)
    end
  end
end

local v156

local function f36()
  v150 = false
  v151 = false

  for key22, value113 in pairs(v153) do
  end

  v153 = {}

  if v156 then
    pcall(function() coroutine.close(v156) end)
    v156 = nil
  end

  local v157

  if next(v152) then
    local character28 = localPlayer.Character

    if character28 and character28:FindFirstChildOfClass("Humanoid") then
      v157 = { v152.Torso, v152.RightArm, v152.LeftArm, v152.RightLeg, v152.LeftLeg, v152.Head }
      pcall(function() replicatedStorage.Remotes.ChangeCharacterBody:InvokeServer(v157) end)
      v152 = {}
    end
  end
end

skyboxTab:Section({ Title = "Skybox Body System" })

skyboxTab:Toggle({
  Title = "Skybox Protocol",
  Desc = "Changes your body to the skybox model with animations.",
  Value = false,
  Callback = function(value114)
    v150 = value114

    if value114 then
      if not localPlayer.Character then
        localPlayer.CharacterAdded:Wait()
      end

      if not f34() then
        f36()
      elseif v151 then
        if v156 then
          pcall(function() coroutine.close(v156) end)
        end

        v156 = coroutine.create(f35)
        coroutine.resume(v156)
      end
    else
      f36()
    end
  end,
})

skyboxTab:Toggle({
  Title = "RGB Mode",
  Desc = "Cycles body colors (requires Skybox active).",
  Value = false,
  Callback = function(value115)
    if not v150 then
      dist:Notify({ Title = "Error", Content = "Enable Skybox Protocol first!", Duration = 3 })
      return
    end

    v151 = value115

    if value115 then
      if v156 then
        pcall(function() coroutine.close(v156) end)
      end

      v156 = coroutine.create(f35)
      coroutine.resume(v156)
    else
      if v156 then
        pcall(function() coroutine.close(v156) end)
        v156 = nil
      end

      f33("Institutional white")
    end
  end,
})

skyboxTab:Section({ Title = "Kinetic Spin" })

skyboxTab:Input({
  Title = "Spin Speed",
  Placeholder = "Default: 50",
  Callback = function(value116) spinSpeed = tonumber(value116) or 50 end,
})

skyboxTab:Toggle({
  Title = "Kinetic Spin",
  Desc = "Spins your character around the Y axis.",
  Value = false,
  Callback = function(value117)
    kineticSpin = value117
    local character29 = localPlayer.Character
    local humanoidRootPart31 = character29 and character29:FindFirstChild("HumanoidRootPart")

    if value117 then
      if humanoidRootPart31 then
        local aresSpin = humanoidRootPart31:FindFirstChild("ARES_Spin")
          or Instance.new("BodyAngularVelocity")

        aresSpin.Name = "ARES_Spin"
        aresSpin.MaxTorque = Vector3.new(0, math.huge, 0)
        aresSpin.AngularVelocity = Vector3.new(0, spinSpeed, 0)
        aresSpin.Parent = humanoidRootPart31
      end
    elseif humanoidRootPart31 and humanoidRootPart31:FindFirstChild("ARES_Spin") then
      humanoidRootPart31.ARES_Spin:Destroy()
    end
  end,
})

skyboxTab:Section({ Title = "Target Blind" })

skyboxTab:Input({
  Title = "Target Name",
  Placeholder = "Enter player name...",
  Callback = function(value118) targetName = value118 end,
})

local connect6

skyboxTab:Toggle({
  Title = "Target Blind",
  Desc = "Teleports you in front of target's face continuously.",
  Value = false,
  Callback = function(value119)
    local v158

    if value119 then
      local lower2 = targetName:lower()
      v158 = nil

      for key23, value120 in pairs(players:GetPlayers()) do
        if value120 ~= localPlayer
          and (value120.Name:lower():sub(1, #lower2) == lower2
            or value120.DisplayName:lower():sub(1, #lower2) == lower2) then
          v158 = value120
          break
        end
      end

      if not v158 then
        dist:Notify({ Title = "Error", Content = "Target not found!", Duration = 3 })
        return
      end

      if connect6 then
        connect6:Disconnect()
      end

      connect6 = runService.Heartbeat:Connect(function()
        if v158 and v158.Character and v158.Character:FindFirstChild("Head")
          and localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart") then
          localPlayer.Character.HumanoidRootPart.CFrame = v158.Character.Head.CFrame
            * CFrame.new(0, 0, -1.2) * CFrame.Angles(0, math.pi, 0)
        end
      end)

      return
    end

    if connect6 then
      connect6:Disconnect()
      connect6 = nil
    end
  end,
})

localPlayer.CharacterAdded:Connect(function(character30)
  task.wait(1)

  if v150 then
    f34()

    if v151 then
      if v156 then
        pcall(function() coroutine.close(v156) end)
      end

      v156 = coroutine.create(f35)
      coroutine.resume(v156)
    end
  end

  if kineticSpin then
    local waitForChild6 = character30:WaitForChild("HumanoidRootPart", 5)

    if waitForChild6 then
      local aresSpin2 = Instance.new("BodyAngularVelocity")
      aresSpin2.Name = "ARES_Spin"
      aresSpin2.MaxTorque = Vector3.new(0, math.huge, 0)
      aresSpin2.AngularVelocity = Vector3.new(0, spinSpeed, 0)
      aresSpin2.Parent = waitForChild6
    end
  end
end)

local easter2026Tab = window:Tab({ Title = "Easter(2026)", Icon = "solar:egg-bold" })

_G.EasyModeLoop = false
_G.MediumModeLoop = false
_G.HardModeLoop = false
_G.ExtremeModeLoop = false

easter2026Tab:Section({ Title = "Auto Egg Collector" })

easter2026Tab:Paragraph({
  Title = "Info",
  Desc = "Toggle a difficulty mode to auto-collect eggs. Teleports you to each egg location.",
})

easter2026Tab:Toggle({
  Title = "Easy Mode",
  Desc = "Auto-collects Easy eggs (1-100).",
  Value = false,
  Callback = function(value121)
    _G.EasyModeLoop = value121

    if value121 then
      dist:Notify({ Title = "Easy Mode", Content = "Loop Started (1-100)", Duration = 3 })

      task.spawn(function()
        while _G.EasyModeLoop do
          replicatedStorage.Remotes.ChangeDifficulty:FireServer("Easy")
          task.wait(1)
          local character31 = localPlayer.Character or localPlayer.CharacterAdded:Wait()

          for m = 1, 100 do
            if not _G.EasyModeLoop then
              break
            else
              local findFirstChild31 = workspace:FindFirstChild("BABY_CandyCorn_" .. m, true)

              if findFirstChild31 and findFirstChild31:IsA("BasePart") then
                character31.HumanoidRootPart.CFrame = findFirstChild31.CFrame
                  + Vector3.new(0, 3, 0)

                task.wait(1)
                replicatedStorage.Remotes.EggCollected:InvokeServer("BABY_CandyCorn_" .. m)
              end

              task.wait(0.5)
            end
          end

          task.wait(1)
        end
      end)
    end
  end,
})

easter2026Tab:Toggle({
  Title = "Medium Mode",
  Desc = "Auto-collects Medium eggs (1-100).",
  Value = false,
  Callback = function(value122)
    _G.MediumModeLoop = value122

    if value122 then
      dist:Notify({ Title = "Medium Mode", Content = "Loop Started (1-100)", Duration = 3 })

      task.spawn(function()
        while _G.MediumModeLoop do
          replicatedStorage.Remotes.ChangeDifficulty:FireServer("Medium")
          task.wait(1)
          local character32 = localPlayer.Character or localPlayer.CharacterAdded:Wait()

          for n = 1, 100 do
            if not _G.MediumModeLoop then
              break
            else
              local findFirstChild32 = workspace:FindFirstChild("EASY_CandyCorn_" .. n, true)

              if findFirstChild32 and findFirstChild32:IsA("BasePart") then
                character32.HumanoidRootPart.CFrame = findFirstChild32.CFrame
                  + Vector3.new(0, 3, 0)

                task.wait(1)
                replicatedStorage.Remotes.EggCollected:InvokeServer("EASY_CandyCorn_" .. n)
              end

              task.wait(0.5)
            end
          end

          task.wait(1)
        end
      end)
    end
  end,
})

easter2026Tab:Toggle({
  Title = "Hard Mode",
  Desc = "Auto-collects Hard eggs (1-100).",
  Value = false,
  Callback = function(value123)
    _G.HardModeLoop = value123

    if value123 then
      dist:Notify({ Title = "Hard Mode", Content = "Loop Started (1-100)", Duration = 3 })

      task.spawn(function()
        while _G.HardModeLoop do
          replicatedStorage.Remotes.ChangeDifficulty:FireServer("Hard")
          task.wait(1)
          local character33 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
          local count10 = 0

          while true do
            count10 = 1 + count10

            if not (count10 <= 100) then
              break
            end

            local v159 = count10

            if not _G.HardModeLoop then
              break
            else
              local findFirstChild33 = workspace:FindFirstChild("HARD_CandyCorn_" .. v159, true)

              if findFirstChild33 and findFirstChild33:IsA("BasePart") then
                character33.HumanoidRootPart.CFrame = findFirstChild33.CFrame
                  + Vector3.new(0, 3, 0)

                task.wait(1)
                replicatedStorage.Remotes.EggCollected:InvokeServer("HARD_CandyCorn_" .. v159)
              end

              task.wait(0.5)
            end
          end

          task.wait(1)
        end
      end)
    end
  end,
})

easter2026Tab:Toggle({
  Title = "Extreme Mode",
  Desc = "Auto-collects Extreme eggs.",
  Value = false,
  Callback = function(value124)
    _G.ExtremeModeLoop = value124

    if value124 then
      dist:Notify({ Title = "Extreme Mode", Content = "Loop Started", Duration = 3 })

      task.spawn(function()
        while _G.ExtremeModeLoop do
          replicatedStorage.Remotes.ChangeDifficulty:FireServer("Eggstreme")
          task.wait(1)
          local character34 = localPlayer.Character or localPlayer.CharacterAdded:Wait()

          for key24, value125 in pairs(workspace:GetDescendants()) do
            if not _G.ExtremeModeLoop then
              break
            end

            if value125.Name:match("EXTREME_CandyCorn") and value125:IsA("BasePart") then
              character34.HumanoidRootPart.CFrame = value125.CFrame + Vector3.new(0, 3, 0)
              task.wait(1)
              replicatedStorage.Remotes.EggCollected:InvokeServer("_4")
              task.wait(0.5)
            end
          end

          task.wait(2)
        end
      end)
    end
  end,
})

easter2026Tab:Button({
  Title = "Manual Run (Easy 1-100)",
  Desc = "One-time run through Easy eggs.",
  Callback = function()
    dist:Notify({ Title = "Manual", Content = "Starting Run...", Duration = 3 })

    task.spawn(function()
      local character35 = localPlayer.Character or localPlayer.CharacterAdded:Wait()

      for i6 = 1, 100 do
        local findFirstChild34 = workspace:FindFirstChild("BABY_CandyCorn_" .. i6, true)

        if findFirstChild34 and findFirstChild34:IsA("BasePart") then
          character35.HumanoidRootPart.CFrame = findFirstChild34.CFrame + Vector3.new(0, 3, 0)
          task.wait(1)
          replicatedStorage.Remotes.EggCollected:InvokeServer("BABY_CandyCorn_" .. i6)
        end

        task.wait(0.5)
      end

      dist:Notify({ Title = "Finished", Content = "Sequence Complete", Duration = 3 })
    end)
  end,
})

local otherScriptsTab = window:Tab({ Title = "Other Scripts", Icon = "solar:code-bold" })
otherScriptsTab:Section({ Title = "Universal Scripts" })

otherScriptsTab:Button({
  Title = "Ares Rechat",
  Callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Goku55050/Ares-roblox/refs/heads/main/areschat.lua"))()
  end,
})

otherScriptsTab:Button({
  Title = "Ares Emote Hub",
  Callback = function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/Goku55050/Ares-roblox/refs/heads/main/aresemote.lua"))()
  end,
})

otherScriptsTab:Button({
  Title = "Ares Spam V3",
  Callback = function()
    loadstring(game:HttpGet(
      "https://raw.githubusercontent.com/Goku55050/Ares-roblox/refs/heads/main/aresxspamv3.lua",
      true
    ))()
  end,
})

dist:Notify({
  Title = "Ares Hub Ready!",
  Content = "All 17 tabs loaded. Press RightCtrl to open/close.",
  Icon = "solar:shield-bold-duotone",
  Duration = 4,
})
