

-- This function is called by the default love.run exactly once at the beginning of the game.
-- https://www.love2d.org/wiki/love.load
function love.load()
    -- Settings
    love.mouse.setVisible(false)

    --Window https://love2d.org/wiki/love.window
    WIN_WIDTH = 720
    WIN_HEIGHT = 480
    love.window.setMode(win_with, win_hight, { resizable = true, minwidth = 500, minheight = 150 }) --https://love2d.org/wiki/love.window.setMode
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


