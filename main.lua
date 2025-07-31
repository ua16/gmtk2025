-- GMTK Game Jam 2025
-- It's a game about a robot that executes it's instructions in a loop

-- This function is called by the default love.run exactly once at the beginning of the game.
-- https://www.love2d.org/wiki/love.load
function love.load()
    -- Do stuff here
end

-- Callback function used by the default love.run to update the state of the game every frame.
-- https://www.love2d.org/wiki/love.update
function love.update(dt)
    -- dt is the last update in seconds
    print("hi" .. " hello world")
end

-- Callback function used by the default love.run to draw on the screen every frame.
-- https://www.love2d.org/wiki/love.draw
function love.draw()
    love.graphics.print("Hello World", 400, 300)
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
