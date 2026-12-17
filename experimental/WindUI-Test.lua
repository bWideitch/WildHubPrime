local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/bWideitch/WildHubPrime/refs/heads/main/WindUIsetup.lua"))() 

local Window = WindUI:CreateWindow({
    Title = "Wild Hub Prime"
})

local tab = Window:Tab({Title = "tab"})
tab:ScrollingParagraph({
    Title = "ScrollingParagraph",

    Desc = string.rep("a\n",20),

    Height = 160,
    RichText = true,

    ScrollingDirection = Enum.ScrollingDirection.XY,

    Buttons = {
        {
            Title = "Clear",
            Icon = "trash",
            Callback = function()
                print("Cleared!")
            end,
        },
    },
}) 

tab:Cards({
    Title = "Recently Played",

    CardWidth = 150,
    CardHeight = 190,
    Spacing = 12,

    Cards = {
        {
            Title = "card 1",
            Desc = "card",
            Callback = function()
                print("selected!")
            end,
        },

        {
            Title = "card 2",
            Desc = "card",
            Callback = function()
                print("selected!")
            end,
        },

        {
            Title = "card 3",
            Desc = "card",
            Callback = function()
                print("selected!")
            end,
        },
    },
}) 

local Multi = tab:MultiSection({
    Title = "MultiSection Example",
    Desc = "A demonstration of multiple content sections.",

    Sections = {"First", "Second"},
    Height = 250,

    DefaultSection = "First"
})

Multi.First:Button({
    Title = "First Button",
    Desc = "This button belongs to the First tab.",
    Callback = function()
        print("First tab button clicked!")
    end
})

Multi.Second:Button({
    Title = "Second Button",
    Desc = "This button belongs to the Second tab.",
    Callback = function()
        print("Second tab button clicked!")
    end
}) 
