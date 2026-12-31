local Autoplay = {}

local BoardDetection = require(script.Parent.Parent.Modules.BoardDetection)
local ChessEngine = require(script.Parent.Parent.Modules.ChessEngine)
local Logger = require(script.Parent.Parent.Utilities.Logger)

function Autoplay.start()
    local board = BoardDetection.detectBoard()
    local bestMove, score = ChessEngine.findBestMove(board, Config.autoplay.depth)
    if bestMove then
        Logger.log("Best move found: "..bestMove.from.."->"..bestMove.to.." with score "..score)
        -- Execute move in the game (placeholder)
    else
        Logger.log("No move found.")
    end
end

return Autoplay