local ChessEngine = {}

local PieceValues = {
    K=1000, Q=900, R=500, B=300, N=300, P=100
}

local PieceSquares = {
    [1] = { 0, 5, 3, 2, 1, 4, 3, 5, 0 },
    [2] = { 0, 5, 3, 2, 1, 4, 3, 5, 0 },
}

-- Evaluate board state
function ChessEngine.evaluateBoard(board)
    local score = 0
    for _, piece in ipairs(board) do
        local val = PieceValues[piece.type] or 0
        local sq = PieceSquares[piece.type][piece.position] or 0
        score = score + val + sq
    end
    return score
end

-- Generate legal moves for a given piece
function ChessEngine.generateMoves(piece, board)
    local moves = {}
    if piece.type == "P" then
        local forward = piece.position + 8
        if board[forward] == nil then
            table.insert(moves, {from=piece.position, to=forward, value=PieceValues[piece.type]})
        end
    end
    return moves
end

-- Find best move using a simple minimax
function ChessEngine.findBestMove(board, depth)
    local bestScore = -math.huge
    local bestMove = nil
    for _, piece in ipairs(board) do
        local moves = ChessEngine.generateMoves(piece, board)
        for _, move in ipairs(moves) do
            local tempBoard = {table.unpack(board)}
            tempBoard[move.to] = piece
            tempBoard[move.from] = nil
            local score = ChessEngine.evaluateBoard(tempBoard)
            if score > bestScore then
                bestScore = score
                bestMove = move
            end
        end
    end
    return bestMove, bestScore
end

return ChessEngine