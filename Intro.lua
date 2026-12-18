-- the gui was made with a gui creator, i just did some modifications after generation.

local function create()
    local Intro = {}

    Intro.Colors = {
        Background = Color3.fromRGB(0, 0, 0),
        Text = Color3.fromRGB(255, 255, 255),
    }

    --// Text
    Intro.Text = {
        First = "Wild",
        Second = "Hub",
        Brackets = "[                  ]",
    }

    Intro.Gui = Instance.new("ScreenGui")
    Intro.Gui.Name = "ScreenGui2"
    Intro.Gui.Parent = nil

    Intro.Background = Instance.new("Frame")
    Intro.Background.Name = "Background"
    Intro.Background.BackgroundColor3 = Intro.Colors.Background
    Intro.Background.BorderSizePixel = 0
    Intro.Background.AnchorPoint = Vector2.new(0.5, 0.5)
    Intro.Background.Position = UDim2.new(0.5, 0, 0.5, 0)
    Intro.Background.Size = UDim2.new(1, 0, 1, 0)
    Intro.Background.Parent = Intro.Gui

    Intro.FirstCharacter = Instance.new("TextLabel")
    Intro.FirstCharacter.Name = "FirstCharcater"
    Intro.FirstCharacter.BackgroundColor3 = Intro.Colors.Text
    Intro.FirstCharacter.BackgroundTransparency = 1
    Intro.FirstCharacter.BorderSizePixel = 0
    Intro.FirstCharacter.AnchorPoint = Vector2.new(0.5, 0.5)
    Intro.FirstCharacter.Position = UDim2.new(0.5, -32, 0.5, 0)
    Intro.FirstCharacter.Size = UDim2.new(0, 36, 0, 30)
    Intro.FirstCharacter.Font = Enum.Font.GothamBlack
    Intro.FirstCharacter.Text = Intro.Text.First
    Intro.FirstCharacter.TextColor3 = Intro.Colors.Text
    Intro.FirstCharacter.TextSize = 32
    Intro.FirstCharacter.Visible = false
    Intro.FirstCharacter.Parent = Intro.Background

    Intro.SecondCharacter = Instance.new("TextLabel")
    Intro.SecondCharacter.Name = "SecondCharacter"
    Intro.SecondCharacter.BackgroundColor3 = Intro.Colors.Text
    Intro.SecondCharacter.BackgroundTransparency = 1
    Intro.SecondCharacter.BorderSizePixel = 0
    Intro.SecondCharacter.AnchorPoint = Vector2.new(0.5, 0.5)
    Intro.SecondCharacter.Position = UDim2.new(0.5, 35, 0.5, 0)
    Intro.SecondCharacter.Size = UDim2.new(0, 36, 0, 30)
    Intro.SecondCharacter.Font = Enum.Font.GothamBlack
    Intro.SecondCharacter.Text = Intro.Text.Second
    Intro.SecondCharacter.TextColor3 = Intro.Colors.Text
    Intro.SecondCharacter.TextSize = 32
    Intro.SecondCharacter.Visible = false
    Intro.SecondCharacter.Parent = Intro.Background
    
    Intro.Brackets = Instance.new("TextLabel")
    Intro.Brackets.Name = "Brackets"
    Intro.Brackets.BackgroundColor3 = Intro.Colors.Text
    Intro.Brackets.BackgroundTransparency = 1
    Intro.Brackets.BorderSizePixel = 0
    Intro.Brackets.AnchorPoint = Vector2.new(0.5, 0.5)
    Intro.Brackets.Position = UDim2.new(0.5, -2, 0.5, 0)
    Intro.Brackets.Size = UDim2.new(0, 48, 0, 32)
    Intro.Brackets.Font = Enum.Font.GothamBlack
    Intro.Brackets.Text = Intro.Text.Brackets
    Intro.Brackets.TextColor3 = Intro.Colors.Text
    Intro.Brackets.TextSize = 32
    Intro.Brackets.Parent = Intro.Background

    Intro.Background.ZIndex = 100
    Intro.FirstCharacter.ZIndex = 101
    Intro.SecondCharacter.ZIndex = 101
    Intro.Brackets.ZIndex = 101 

    return Intro
end

local yield_audio = function(s, t)
    while s.IsPlaying and s.TimePosition < t do
        task.wait()
    end
end

return function(parent, onFinished)
    if getgenv().WILDHUB_DEBUG then
        print("started intro")
    end
    local audio = getcustomasset("WildHubPrime/assets/adult swim.mp3")
    local Intro = create()
    Intro.Background.Parent = parent
    
    local s = Instance.new("Sound")
    s.SoundId = audio
    s.Parent = Intro.Background
    
    s.Ended:Once(function()
        Intro.Background:Destroy()
        s:Destroy()
        
        if onFinished then
            onFinished()
        end
        if getgenv().WILDHUB_DEBUG then print("ended intro") end
    end)
    
    s:Play()
    
    yield_audio(s, 1.1)
    Intro.FirstCharacter.Visible = true
    yield_audio(s, 2.2)
    Intro.SecondCharacter.Visible = true

    return Intro
end 
