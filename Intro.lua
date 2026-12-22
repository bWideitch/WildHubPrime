-- the gui was made with a gui creator, i just did some modifications after generation.

local function create()
    local Intro = {}

    Intro.Colors = {
        Background = Color3.fromRGB(0, 0, 0),
    }

    Intro.SpriteSheet = {
        Image = getcustomasset("WildHubPrime/assets/LogoSpritesheets.png"),
        Width = 637,
        Height = 139,
        Gap = 27,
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
    Intro.Background.ZIndex = 100
    Intro.Background.Parent = Intro.Gui

    Intro.Sprite = Instance.new("ImageLabel")
    Intro.Sprite.Name = "Sprite"
    Intro.Sprite.BackgroundTransparency = 1
    Intro.Sprite.BorderSizePixel = 0
    Intro.Sprite.AnchorPoint = Vector2.new(0.5, 0.5)
    Intro.Sprite.Position = UDim2.new(0.5, 0, 0.5, 0)
    Intro.Sprite.Size = UDim2.fromOffset(637, 139)
    Intro.Sprite.Image = Intro.SpriteSheet.Image
    Intro.Sprite.ImageRectSize = Vector2.new(
        Intro.SpriteSheet.Width,
        Intro.SpriteSheet.Height
    )
    Intro.Sprite.ImageRectOffset = Vector2.zero
    Intro.Sprite.ScaleType = Enum.ScaleType.Stretch
    Intro.Sprite.Visible = false
    Intro.Sprite.ZIndex = 101
    Intro.Sprite.Parent = Intro.Background

    Intro.SetSprite = function(index)
        Intro.Sprite.ImageRectOffset = Vector2.new(
            (index - 1) * (Intro.SpriteSheet.Width + Intro.SpriteSheet.Gap),
            0
        )

        Intro.Sprite.Visible = true
    end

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

        if getgenv().WILDHUB_DEBUG then
            print("ended intro")
        end
    end)

    s:Play()

    yield_audio(s, 1.1)
    Intro.SetSprite(1)

    yield_audio(s, 2.2)
    Intro.SetSprite(2)

    return Intro
end 
