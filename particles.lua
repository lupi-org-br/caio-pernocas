
local function make_snow_particle(x, y)
    local cx, cy = x, y
    local ax = 0
    local ay = 0.32 + math.random() * 0.32
    local life = 100 + math.random() * 40
    local delay = math.random(0, 10)
    local color = Palette.hex(0xFFFFFF) -- 230 + math.random(0,1)

    return {
        update = function(frame)
            if delay > 0 then
                delay = delay - 1
                return
            end

            cx = cx + ax
            cy = cy + ay
            life = life - 1
        end,
        draw = function(frame)
            local size = 1 + (life / 140 * 3)
            gfx.circ_fill(cx, cy, size, color)
        end,
        alive = function() 
            return life > 0
        end
    }
end

local function make_smoke_particle(x, y)
    local cx, cy = x, y
    local life = 6

    return {
        update = function(frame)
            life = life - 0.04
        end,
        draw = function(frame)
            gfx.circ_fill(cx // 1, cy // 1, math.floor(life + 0.5), 60)
        end,
        alive = function() 
            return life > 0
        end
    }
end

kParticles = {
    snow = 1,
    smoke = 2
}

local particles_max = 64
local particles_factories = {
    [kParticles.snow] = make_snow_particle,
    [kParticles.smoke] = make_smoke_particle
}

function make_particles()
    local particles = {}
    
    local function add_particle(x, y, type)
        if #particles < particles_max then
            table.insert(particles, particles_factories[type](x, y))
        end
    end

    local function update(frame)
        for i = #particles, 1, -1 do
            local p = particles[i]
            p.update(frame)
            if not p.alive() then
                table.remove(particles, i)
            end
        end
    end

    local function draw(frame)

        gfx.pattern(
            0b10101010,
            0b01010101,
            0b10101010,
            0b01010101,
            0b10101010,
            0b01010101,
            0b10101010,
            0b01010101
        )

        for _, p in pairs(particles) do
            p.draw(frame)
        end

        gfx.pattern()
    end

    return {
        add_particle = add_particle,
        before_frame = update,
        on_frame = draw
    }
end