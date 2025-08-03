-- Asset loading functions


local Assets = {}

Assets.img = {}
Assets.sounds = {}
Assets.fonts = {}

function Assets.load()
    -- Do it like this
    -- Assets.images.img_name = love.graphics.newImage("path/to/asset")
    Assets.img.tiles = {}
    Assets.img.tiles.sheet = love.graphics.newImage("assets/tiles/actual.png")

    -- Slicing up the tilesheet
    local tilesheet = Assets.img.tiles.sheet
    local tilesize = 16
    Assets.img.tiles.default = love.graphics.newQuad(0, 0, tilesize, tilesize, tilesheet)
    Assets.img.tiles.wall = love.graphics.newQuad(tilesize, 0, tilesize, tilesize, tilesheet)
    Assets.img.tiles.spikes = love.graphics.newQuad(tilesize*2, 0, tilesize, tilesize, tilesheet)
    Assets.img.tiles.bluePortal = love.graphics.newQuad(tilesize*3, 0, tilesize, tilesize, tilesheet)
    Assets.img.tiles.redPortal = love.graphics.newQuad(tilesize*4, 0, tilesize, tilesize, tilesheet)

    -- Player
    Assets.img.player = love.graphics.newImage("assets/robot/robo.png")

    -- UI
    -- The arrows basically

    -- Sicing up the arrows
    Assets.img.ui = {}
    Assets.img.ui.sheet = love.graphics.newImage("assets/controls.png")
    local uisheet = Assets.img.ui.sheet
    local uisize = 16
    Assets.img.ui.up = love.graphics.newQuad(0, 0, uisize, uisize, uisheet)
    Assets.img.ui.down = love.graphics.newQuad(uisize, 0, uisize, uisize, uisheet)
    Assets.img.ui.left = love.graphics.newQuad(uisize*2, 0, uisize, uisize, uisheet)
    Assets.img.ui.right = love.graphics.newQuad(uisize*3, 0, uisize, uisize, uisheet)
    Assets.img.ui.space = love.graphics.newQuad(uisize*4, 0, uisize, uisize, uisheet)

    -- The flag 
    Assets.img.flag = love.graphics.newImage("assets/flag.png")

    -- The bottom 
    Assets.img.bottom = love.graphics.newImage("assets/bottom.png")

    Assets.img.title = love.graphics.newImage("assets/title.png")
    Assets.img.final = love.graphics.newImage("assets/final.png")



    print("Assets have been loaded")

end

return Assets

