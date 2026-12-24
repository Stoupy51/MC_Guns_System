
#> mgs:v5.5.0/multiplayer/gamemodes/snd/show_watched
#
# @within	mgs:v5.5.0/dialog/close_then
#			mgs:v5.5.0/multiplayer/gamemodes/snd/watch [ at @s ]
#			mgs:v5.5.0/multiplayer/gamemodes/snd/watch_next [ at @s ]
#

execute if score #snd_mates mgs.data matches 1 run title @s actionbar [{"translate":"mgs.watching","fallback":"Watching ","color":"gray"},{"selector":"@p[tag=mgs.snd_mate]"}]
execute if score #snd_mates mgs.data matches 2.. run title @s actionbar [{"translate":"mgs.watching","fallback":"Watching ","color":"gray"},{"selector":"@p[tag=mgs.snd_mate]"},"     ",{"keybind":"key.sneak","color":"yellow"},[{"text":"  ","color":"gray"}, {"translate":"mgs.next_teammate","fallback":"next teammate"}]]

