StateEdge = {}

function StateEdge.update(ctx, frame)
    ctx.velocity.x = 0
    
    if ctx.on_ground and action_button_is(kState.pressed) then
        ctx.velocity.y = -kJumpForce * 0.6
        ctx.on_ground = false
        call_event_listeners(ctx, kPlayerEvents.jumped)
        return kPlayerStates.jump
    elseif input.held(input.LEFT, pad_1) then
        ctx.velocity.x = -kPlayerSpeed
        ctx.looking_back = true
        return kPlayerStates.run
    elseif input.held(input.RIGHT, pad_1) then
        ctx.velocity.x = kPlayerSpeed
        ctx.looking_back = false
        return kPlayerStates.run
    end

    if ctx.velocity.y > 0.6 then
        if ctx.velocity.y > 2.0 then
            ctx.on_ground = false
            call_event_listeners(ctx, kPlayerEvents.falling)
        end 
        return kPlayerStates.fall
    elseif ctx.velocity.y < -0.6 then
        return kPlayerStates.jump
    end

    local is_edge, looking_left = check_edge_colisions(ctx)
    if not is_edge then
        return kPlayerStates.idle
    else
        ctx.looking_back = not looking_left
    end

    return nil
end
