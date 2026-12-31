local Mobile = {}

local Logger = require(script.Parent.Parent.Utilities.Logger)

function Mobile.optimizeScaling(scale)
    local GuiService = game:GetService("GuiService")
    GuiService:SetGuiScale(scale)
    Logger.log("Scaling set to "..scale)
end

return Mobile