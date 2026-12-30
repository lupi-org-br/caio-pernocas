function make_ui(player_ref)
    local current_points = 0
    return {
        before_frame = function(frame, camera, player, map) end,
        on_frame = function(frame, camera, player, map)
            local timer = string.format("%02d:%02d", (frame // 60) // 60, (frame // 60) % 60)
            gfx.text(timer, 1, 1, kColors.black)
            gfx.text(timer, 0, 0, kColors.yellow)
            
            local target_points = player_ref.get_points()
            local total_points = player_ref.get_total_points()
            
            if total_points <= 0 then return end 
            
            current_points = current_points + (target_points - current_points) * 0.1
            if math.abs(target_points - current_points) < 0.01 then
                current_points = target_points
            end
            
            local top = 16 + 40 - (40 * current_points / total_points) // 1
            gfx.rect(3, 15, 9, 45, kColors.black)
            gfx.rect(2, 14, 9, 45, kColors.yellow)
            gfx.rect_fill(3, 15, 7, 43, kColors.purple_dark)
            
            if current_points > 0 and current_points < total_points then
                gfx.circ_fill(6 + math.floor(math.cos(frame / 12) + 0.5), top, 2, kColors.purple_light)
                gfx.circ_fill(6 + math.floor(math.sin(frame / 12) + 0.5), top, 2, kColors.red_light)
            end
            
            gfx.rect_fill(4, top // 1, 5, 57 - top // 1, kColors.red_light)
        end
    }
end