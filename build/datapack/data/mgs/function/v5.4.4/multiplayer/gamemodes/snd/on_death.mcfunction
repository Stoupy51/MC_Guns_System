
#> mgs:v5.4.4/multiplayer/gamemodes/snd/on_death
#
# @within	mgs:v5.4.4/dialog/close_then
#			mgs:v5.4.4/multiplayer/enter_death_spectate
#

# First, while the carrier tag and its label still exist.
execute if entity @s[tag=mgs.snd_carrier] run function mgs:v5.4.4/multiplayer/gamemodes/snd/drop_bomb

# No respawn in S&D: a timer the match cannot run down keeps the respawn countdown from matching this spectator; start_round resets it.
tag @s remove mgs.snd_alive
gamemode spectator @s
scoreboard players set @s mgs.mp.spectate_timer 1000000

