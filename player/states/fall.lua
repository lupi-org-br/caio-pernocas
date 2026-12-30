StateFall = {}

function StateFall.update(ctx, frame)
    ctx.roll_direction = 0

    if input.held(input.LEFT, pad_1) then
        ctx.velocity.x = -kPlayerSpeed
        ctx.looking_back = true
    elseif input.held(input.RIGHT, pad_1) then
        ctx.velocity.x = kPlayerSpeed
        ctx.looking_back = false
    else
        ctx.velocity.x = 0
    end

    if ctx.on_ground then
        if ctx.velocity.x == 0 then
            return kPlayerStates.idle
        else
            return kPlayerStates.run
        end
    end

    return nil
end
