-- GMTK Game Jam 2025
-- It's a game about a robot that executes it's instructions in a loop

Tilemap = require("game.tilemap")
Assets = require("assets.assets")

local currentTilemap = Tilemap:new()
local currentState = "menu" -- Could be either game, menu or final


-- Player stuff
local player = {
    -- Tile coords, not screen
    x = 0,
    y = 0,
    moved = false,
    dying = false,
    nextPos = { x = 0, y = 0 },
}

-- Key stuff
local keyregister = {} -- where the key presses are stored
local registerSize = 5
local currentMove = 1

-- Lua is weird with checking membership
local validKeys = { "up", "down", "left", "right", "space" }
for _, v in pairs(validKeys) do
    validKeys[v] = true
end

local keyDirections = {
    up = { x = 0, y = -1 },
    down = { x = 0, y = 1 },
    left = { x = -1, y = 0 },
    right = { x = 1, y = 0 },
    space = { x = 0, y = 0 }
}

local time = 0
local tickTimer = 1

-- state stuff
local win = false
local levels = { "level1", "level2", "level3" }
local currentLevel = 1
local finalLevel = 3

-- This function is called by the default love.run exactly once at the beginning of the game.
-- https://www.love2d.org/wiki/love.load
function love.load()
    -- Do stuff here
    love.graphics.setDefaultFilter("nearest", "nearest")
    Assets.load()
    currentTilemap:load("game/levels/" .. levels[currentLevel] .. ".txt")
    player.x = currentTilemap.playerStart.x
    player.y = currentTilemap.playerStart.y
end

-- Callback function used by the default love.run to update the state of the game every frame.
-- https://www.love2d.org/wiki/love.update
function love.update(dt)
    -- dt is the last update in seconds
    if currentState == "menu" then
    end
    if currentState == "game" then
        -- Check if the player has won
        if (player.x == currentTilemap.playerTarget.x and player.y == currentTilemap.playerTarget.y) then
            if currentLevel < finalLevel then
                currentLevel = currentLevel + 1
                -- Reset the level specific stuff, probably better ways of doing this
                currentTilemap = Tilemap:new()
                currentTilemap:load("game/levels/" .. levels[currentLevel] .. ".txt")
                keyregister = {}
                currentMove = 1
                player.moved = false
                player.x = currentTilemap.playerStart.x
                player.y = currentTilemap.playerStart.y
            else
                currentState = "final"
            end
        end
        -- Moving the player around
        if player.moved then
            local nextTile = currentTilemap:getTile(player.nextPos.x, player.nextPos.y)
            if not nextTile.props.collide then
                player.x = player.nextPos.x
                player.y = player.nextPos.y
            end
            if nextTile.props.kill then
                player.dying = true
            end
            player.moved = false
        end

        if #keyregister == registerSize then
            if tickTimer <= 0 then
                -- Do the move
                local nextMove = keyDirections[keyregister[currentMove]]
                player.nextPos = {
                    x = player.x + nextMove.x,
                    y = player.y + nextMove.y
                }

                player.moved = true
                currentMove = currentMove + 1
                if currentMove > registerSize then
                    currentMove = 1
                end
                tickTimer = 1
            end
        end
    end

    time = time + dt
    tickTimer = tickTimer - dt
end

-- Callback function used by the default love.run to draw on the screen every frame.
-- https://www.love2d.org/wiki/love.draw
function love.draw()
    local scaling = 4
    if currentState == "final" then
        love.graphics.draw(Assets.img.final, 0,0)
    end
    if currentState == "menu" then
        love.graphics.draw(Assets.img.title, 0,0)
    end
    if currentState == "game" then
        currentTilemap:draw(Assets, scaling)

        local tileSize = currentTilemap.tileSize
        -- Draw the player
        love.graphics.draw(Assets.img.player,
            (player.x - 1) * tileSize * scaling, (player.y - 1) * tileSize * scaling,
            0, scaling, scaling
        )
        -- Draw the flag
        love.graphics.draw(Assets.img.flag,
            (currentTilemap.playerTarget.x - 1) * tileSize * scaling,
            (currentTilemap.playerTarget.y - 1) * tileSize * scaling,
            0, scaling, scaling
        )
        -- Draw the bottom bar
        love.graphics.draw(Assets.img.bottom, 0, currentTilemap.height * scaling * tileSize)

        -- Draw the key register
        local uix = 0
        for _, v in ipairs(keyregister) do
            love.graphics.draw(Assets.img.ui.sheet, Assets.img.ui[v],
                (uix) * tileSize * scaling, (currentTilemap.height) * scaling * tileSize,
                0, scaling, scaling
            )
            uix = uix + 1
            if (currentMove - 1) == uix then
                -- Draw the indicator
            end
        end
    end
end

-- 3 is DRRLD

-- Event driven stuff
function love.keypressed(key, scancode, isrepeat)
    if currentState == "menu" then
        currentState = "game"
    end

    if currentState ~= "game" then
        return
    end
    -- Called when a key is pressed
    if validKeys[key] and #keyregister < 5 then
        table.insert(keyregister, key)
        -- move the player
        player.nextPos = { x = player.x, y = player.y }
        player.nextPos.x = player.x + keyDirections[key].x
        player.nextPos.y = player.y + keyDirections[key].y
        player.moved = true
        -- we will handle collisions and everything else in the update loop
        if #keyregister == 5 then
            tickTimer = 1
        end
    end
    if key == "r" then
        -- Reset everything
        keyregister = {}
        player.x = currentTilemap.playerStart.x
        player.y = currentTilemap.playerStart.y
        player.moved = false
    end
end

function love.keyreleased(key)
    -- Called when a key is released
end

function love.mousepressed(x, y, button)
    -- Called when mouse button is pressed
end

function love.mousereleased(x, y, button)
    -- Called when mouse button is released
end
