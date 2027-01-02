
#> mgs:v5.10.0/multiplayer/gamemodes/snd/show_watched
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/gamemodes/snd/watch
#

execute store result score #snd_mates mgs.data if entity @a[tag=mgs.watch_seen]
execute if score #snd_mates mgs.data matches 1 run title @s actionbar [{"translate":"mgs.watching","fallback":"Watching ","color":"gray"},{"selector":"@a[tag=mgs.watched,limit=1]"}]
execute if score #snd_mates mgs.data matches 2.. run title @s actionbar [{"translate":"mgs.watching","fallback":"Watching ","color":"gray"},{"selector":"@a[tag=mgs.watched,limit=1]"},"     ",{"keybind":"key.sneak","color":"yellow"},[{"text":"  ","color":"gray"}, {"translate":"mgs.next_teammate","fallback":"next teammate"}]]

