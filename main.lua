local shader
local canvas

local shift = {
    x = 10,
    y = 10
}
local rect_data = {
    {x=100, y=100, w=80, h=60},
    {x=300, y=200, w=120, h=40},
    {x=200, y=350, w=60, h=100}
}

local function draw()
    love.graphics.setColor(1, 1, 1)
    for _, r in ipairs(rect_data) do
        love.graphics.rectangle("fill", r.x, r.y, r.w, r.h)
    end
end

local function draw_shadow()
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    love.graphics.setShader(shader)
    draw()
    love.graphics.setShader()
    love.graphics.setCanvas()
end

function love.load()
    shader = love.graphics.newShader("shadow.glsl")
    canvas = love.graphics.newCanvas()
end

function love.draw()
    love.graphics.setBackgroundColor(0.2, 0.6, 0.6)
    draw_shadow()
    love.graphics.draw(canvas, shift.x, shift.y)
    love.graphics.setColor(1, 1, 1)
    draw()
end