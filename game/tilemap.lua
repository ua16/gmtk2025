-- Tilemap functions
local Tilemap = {}
Tilemap.__index = Tilemap

local tile_props = {}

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
        height = 12,
        tileSize = 16,
        tiles = {},
        playerStart = { x = 0, y = 0 },
        playerTarget = { x = 12, y = 12 }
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
                    self.playerStart.x = split[1]
                    self.playerStart.y = split[2]
                elseif row == 14 then
                    local split = splitComma(line)
                    self.playerTarget.x = split[1]
                    self.playerTarget.y = split[2]
                else
                    print(line .. " " .. tostring(row))
                    self.tiles[row][column] = line:sub(column, column)
                end
            end
            row = row + 1
        end
    else
        print("File not found")
    end
end

function Tilemap:draw(assets, scaling)
    -- Draw the entire tile map
    local sprites = {}
    sprites["."] = assets.img.tiles.default
    sprites["W"] = assets.img.tiles.wall
    sprites["S"] = assets.img.tiles.spikes
    sprites["B"] = assets.img.tiles.bluePortal
    sprites["R"] = assets.img.tiles.redPortal

    -- So love can't render pixel art
    -- Use push, or similar.
    -- It's a library see https://love2d.org/forums/viewtopic.php?f=5&t=80738
    for y = 1, self.height do
        for x = 1, self.width do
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

function Tilemap:getTile(x, y)
    -- Return the tile at position
    local tile_props = {}
    tile_props["."] = { collide = false, kill = false, teleport = false }
    tile_props["W"] = { collide = true , kill = false, teleport = false }
    tile_props["S"] = { collide = false, kill = true , teleport = false }
    tile_props["B"] = { collide = false, kill = false, teleport = true  }
    tile_props["R"] = { collide = false, kill = false, teleport = true  }
    return {tile = self.tiles[y][x], props = tile_props[self.tiles[y][x]]}
end

return Tilemap
