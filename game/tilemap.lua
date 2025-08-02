-- Tilemap functions
local Tilemap = {}
Tilemap.__index = Tilemap

local function splitComma(str)
    local result = {}
    for token in string.gmatch(str, "([^,]+)") do
        table.insert(result, token)
    end
    return result
end

function Tilemap:new()
    -- Probably just have something super simple
    -- Tile size of 32
    -- 16x12 tile map
    local obj = {
        width = 16,
        height = 10,
        tileSize = 16,
        tiles = {},
        playerStart = { x = 0, y = 0 },
        playerTarget = { x = 12, 12 }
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
                if row == 13 then
                    local split = splitComma(line)
                    self.playerStart.x = split[0]
                    self.playerStart.y = split[1]
                elseif row == 14 then
                    local split = splitComma(line)
                    self.playerTarget.x = split[0]
                    self.playerTarget.y = split[1]
                else
                    self.tiles[row][column] = line:sub(column, column)
                end
            end
            row = row + 1
        end
    else
        print("File not found")
    end
end

function Tilemap:draw(assets)
    -- Draw the entire tile map
    local sprites = {}
    sprites["."] = assets.img.tiles.default
    sprites["W"] = assets.img.tiles.wall
    sprites["S"] = assets.img.tiles.spikes
    sprites["B"] = assets.img.tiles.bluePortal
    sprites["R"] = assets.img.tiles.redPortal

    local scaling = 4

    -- So love can't render pixel art
    -- Use push, or similar.
    -- It's a library see https://love2d.org/forums/viewtopic.php?f=5&t=80738
    for y = 1, 10 do
        for x = 1, 16 do
            love.graphics.draw(
                assets.img.tiles.sheet,
                sprites[self.tiles[y][x]],
                (x - 1) * self.tileSize * scaling,
                (y - 1) * self.tileSize * scaling,
                0, -- rotation
                scaling, scaling)
        end
    end
end

return Tilemap
