-- Tilemap functions
local Tilemap = {}
Tilemap.__index = Tilemap

function Tilemap:new()
    -- Probably just have something super simple
    -- Tile size of 32
    -- Probably pass assets as well, maybe
    local obj = {
        width = 16,
        height = 10,
        tile_size = 32,
        tiles = {}
    }

    for x = 1, obj.width do
        obj.tiles[x] = {}
        for y = 1, obj.height do
            obj.tiles[x][y] = "."
        end
    end

    setmetatable(obj, Tilemap)
    return obj
end

function Tilemap:load(filepath)
    -- Load from a file
    -- Probably just keep the characters as are and then deal with drawing
    if love.filesystem.getInfo(filepath) then

        local row = 1
        for line in love.filesystem.lines(filepath) do
            for column = 1, #line do
                self.tiles[row][column] = line:sub(column,column)
            end
            row = row + 1
        end

    else
        print("File not found")
    end
end

function Tilemap:draw(assets)
    -- Draw the entire tile map
    
end

return Tilemap
