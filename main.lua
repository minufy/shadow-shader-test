local shadow_shader
local ca_shader
local canvas
local image

local rect_data = {
    {x=100, y=100, w=80, h=60},
    {x=300, y=200, w=120, h=40},
    {x=200, y=350, w=60, h=100}
}
local strength = 0.005

local function draw()
    love.graphics.setColor(1, 1, 1)
    for _, r in ipairs(rect_data) do
        love.graphics.rectangle("fill", r.x, r.y, r.w, r.h)
    end
    love.graphics.draw(image, 100, 100)
end

local function draw_canvas()
    love.graphics.setCanvas(canvas)
    love.graphics.clear()
    draw()
    love.graphics.setCanvas()
end

local function draw_shader(shader, x, y)
    x = x or 0
    y = y or 0
    love.graphics.setShader(shader)
    love.graphics.draw(canvas, x, y)
    love.graphics.setShader()
end

function love.load()
    shadow_shader = love.graphics.newShader("shadow.glsl")
    ca_shader = love.graphics.newShader("ca.glsl")
    canvas = love.graphics.newCanvas()
    image = love.graphics.newImage("a.png")
end

function love.update(dt)
    dt = dt*60
    ca_shader:send("strength", strength)
    strength = strength+(0.002-strength)*0.1*dt
end

function love.keypressed(key)
    if key == "space" then
        strength = 0.01
    end
end

function love.draw()
    love.graphics.setBackgroundColor(0.2, 0.6, 0.6)
    draw_canvas()
    draw_shader(shadow_shader, 10, 10)
    draw_shader(ca_shader)
end