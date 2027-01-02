
#> mgs:v5.10.0/multiplayer/read_gamemode_name
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/multiplayer/countdown
#			mgs:v5.10.0/multiplayer/setup
#

data modify storage mgs:temp gamemode_name set value "No gamemode"
execute if data storage mgs:multiplayer game{gamemode:"ffa"} run data modify storage mgs:temp gamemode_name set value "Free For All"
execute if data storage mgs:multiplayer game{gamemode:"tdm"} run data modify storage mgs:temp gamemode_name set value "Team Deathmatch"
execute if data storage mgs:multiplayer game{gamemode:"dom"} run data modify storage mgs:temp gamemode_name set value "Domination"
execute if data storage mgs:multiplayer game{gamemode:"hp"} run data modify storage mgs:temp gamemode_name set value "Hardpoint"
execute if data storage mgs:multiplayer game{gamemode:"snd"} run data modify storage mgs:temp gamemode_name set value "Search and Destroy"
execute if data storage mgs:multiplayer game{gamemode:"demo"} run data modify storage mgs:temp gamemode_name set value "Demolition"

