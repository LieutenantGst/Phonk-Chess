local Logger = require(script.Parent.Parent.Utilities.Logger)

local BoardDetection = {}

function BoardDetection.detectBoard()
    local boardModel = workspace:FindFirstChild("Board")
    if not boardModel then
        Logger.log("Board model not found.")
        return {}
    end
    local board = {}
    for _, child in ipairs(boardModel:GetChildren()) do
        if child:IsA("BasePart") then
            local piece = {
                type = child.Name:sub(1,1), -- first letter as type
                position = math.floor(child.Position.Z + 1), -- simplified
            }
            table.insert(board, piece)
        end
    end
    Logger.log("Board detected with "..#board.." pieces.")
    return board
end

return BoardDetection