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
