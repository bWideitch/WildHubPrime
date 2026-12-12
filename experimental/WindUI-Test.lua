local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/bWideitch/WildHubPrime/refs/heads/main/WindUIsetup.lua"))() 

local Window = WindUI:CreateWindow({
    Title = "Wild Hub Prime",
    Author = "Wild Wide",
    HideSearchBar = false,
    Theme = "Indigo",
    Transparent = true,
    Icon = getcustomasset("WildHubPrime/assets/Logo.png"),
    Intro = WindUI.IntroFunc
})
WindUI:Setup(Window) 
