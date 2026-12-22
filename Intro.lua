-- the gui was made with a gui creator, i just did some modifications after generation.

local function create()
    local Intro = {}

    Intro.Colors = {
        Background = Color3.fromRGB(0, 0, 0),
    }

    --// Spritesheet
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

    --// Sprite creation
    local function create_sprite(name, index, position, size)
        local sprite = Instance.new("ImageLabel")
        sprite.Name = name
        sprite.BackgroundTransparency = 1
        sprite.AnchorPoint = Vector2.new(0.5, 0.5)
        sprite.Position = position
        sprite.Size = size

        sprite.Image = Intro.SpriteSheet.Image
        sprite.ImageRectSize = Vector2.new(
            Intro.SpriteSheet.Width,
            Intro.SpriteSheet.Height
        )

        sprite.ImageRectOffset = Vector2.new(
            (index - 1) * (Intro.SpriteSheet.Width + Intro.SpriteSheet.Gap),
            0
        )

        sprite.ScaleType = Enum.ScaleType.Stretch
        sprite.ZIndex = 101
        sprite.Parent = Intro.Background

        return sprite
    end

    --// Sprites
    Intro.FirstCharacter = create_sprite(
        "FirstCharacter",
        1,
        UDim2.new(0.5, -85, 0.5, 0),
        UDim2.fromOffset(160, 35)
    )

    Intro.SecondCharacter = create_sprite(
        "SecondCharacter",
        2,
        UDim2.new(0.5, 85, 0.5, 0),
        UDim2.fromOffset(160, 35)
    )

    Intro.Brackets = create_sprite(
        "Brackets",
        3,
        UDim2.new(0.5, 0, 0.5, 0),
        UDim2.fromOffset(300, 65)
    )

    Intro.Brackets.ZIndex = 100
    Intro.FirstCharacter.Visible = false
    Intro.SecondCharacter.Visible = false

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
    Intro.FirstCharacter.Visible = true

    yield_audio(s, 2.2)
    Intro.SecondCharacter.Visible = true

    return Intro
end 
