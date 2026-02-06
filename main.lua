-- Reinforcements Have Arrived
-- LÖVE2D ile geliştirilmiş oyun projesi

function love.load()
    love.window.setTitle("Reinforcements Have Arrived")
    love.window.setMode(1280, 720, { resizable = false })

    player = {
        x = 640,
        y = 360,
        speed = 200,
        radius = 16
    }
end

function love.update(dt)
    -- Oyuncu hareketi
    if love.keyboard.isDown("w") or love.keyboard.isDown("up") then
        player.y = player.y - player.speed * dt
    end
    if love.keyboard.isDown("s") or love.keyboard.isDown("down") then
        player.y = player.y + player.speed * dt
    end
    if love.keyboard.isDown("a") or love.keyboard.isDown("left") then
        player.x = player.x - player.speed * dt
    end
    if love.keyboard.isDown("d") or love.keyboard.isDown("right") then
        player.x = player.x + player.speed * dt
    end

    -- Ekran sınırları
    player.x = math.max(player.radius, math.min(1280 - player.radius, player.x))
    player.y = math.max(player.radius, math.min(720 - player.radius, player.y))
end

function love.draw()
    -- Arka plan
    love.graphics.clear(0.1, 0.1, 0.15)

    -- Oyuncu
    love.graphics.setColor(0.2, 0.7, 1.0)
    love.graphics.circle("fill", player.x, player.y, player.radius)

    -- HUD
    love.graphics.setColor(1, 1, 1)
    love.graphics.print("Reinforcements Have Arrived", 10, 10)
    love.graphics.print("WASD / Ok tuslari ile hareket et | ESC ile cik", 10, 700)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end
