local map_zoom_out_distance = 800
local map_max_zoom_out_distance = 500
local game_view_zoom_out_distance = 500
local game_view_max_zoom_out_distance = 500

local function set_player_zoom_limit(player)
    local limits = {
        furthest = {
            distance = map_zoom_out_distance,
            max_distance = map_max_zoom_out_distance
        },
        furthest_game_view = {
            distance = game_view_zoom_out_distance,
            max_distance = game_view_max_zoom_out_distance
        }
    }

    player.set_zoom_limits(defines.controllers.character, limits)
end

script.on_init(function()
    for _, player in pairs(game.players) do
        set_player_zoom_limit(player)
    end
end)

script.on_event(defines.events.on_player_created, function(event)
    set_player_zoom_limit(game.get_player(event.player_index))
end)
