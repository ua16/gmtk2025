-- GMTK Game Jam 2025
-- It's a game about a robot that executes it's instructions in a loop

Tilemap = require("game.tilemap")
Assets = require("assets.assets")

local current_tilemap = Tilemap:new()
local current_state = "game" -- Could be either game, menu or pause

local keyregister = {} -- where the key presses are stored


-- This function is called by the default love.run exactly once at the beginning of the game.
-- https://www.love2d.org/wiki/love.load
function love.load()
    -- Do stuff here
    love.graphics.setDefaultFilter("nearest", "nearest")
    Assets.load()
    current_tilemap:load("game/levels/level1.txt")
end

-- Callback function used by the default love.run to update the state of the game every frame.
-- https://www.love2d.org/wiki/love.update
function love.update(dt)
    -- dt is the last update in seconds
    if current_state == "menu" then
    end
    if current_state == "game" then
    end
    if current_state == "pause" then
    end
end

-- Callback function used by the default love.run to draw on the screen every frame.
-- https://www.love2d.org/wiki/love.draw
function love.draw()
    if current_state == "menu" then
    end
    if current_state == "game" then
        current_tilemap:draw(Assets)
    end
    if current_state == "pause" then
    end
end

-- Event driven stuff
function love.keypressed(key)
    -- Called when a key is pressed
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
