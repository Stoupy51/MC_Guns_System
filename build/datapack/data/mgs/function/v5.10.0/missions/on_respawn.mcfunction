
#> mgs:v5.10.0/missions/on_respawn
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

scoreboard players set @s mgs.mp.death_count 0

# Already handled as a simulated death in the same tick.
execute if score @s mgs.mp.spectate_timer matches 1.. run return run scoreboard players reset @s mgs.mp.killed_by
execute if entity @s[gamemode=spectator] run return run scoreboard players reset @s mgs.mp.killed_by

# An enemy's melee is a vanilla death, credited from multiplayer/note_killer.
scoreboard players operation #temp mgs.mp.killed_by = @s mgs.mp.killed_by
tag @e[predicate=mgs:v5.10.0/multiplayer/is_noted_killer] add mgs.temp_killer
scoreboard players reset @s mgs.mp.killed_by
scoreboard players set #mp_kill_headshot mgs.data 0
data modify storage mgs:temp kill_icon set value ""

scoreboard players add @s mgs.mi.deaths 1
scoreboard players add @s mgs.st.mi.deaths 1
scoreboard players set @s mgs.mi.died_here 0

function mgs:v5.10.0/missions/enter_death_spectate

