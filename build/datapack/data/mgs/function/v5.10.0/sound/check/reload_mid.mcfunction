
#> mgs:v5.10.0/sound/check/reload_mid
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/player/tick
#			mgs:v5.10.0/dialog/close_then
#

# Half the reload, shortened like it by quick_reload (see ammo/apply_quick_reload).
scoreboard players operation #reduction mgs.data = #100 mgs.data
scoreboard players operation #reduction mgs.data -= @s mgs.special.quick_reload
execute store result score #half mgs.data run data get storage mgs:gun all.stats.reload_time
scoreboard players operation #half mgs.data *= #reduction mgs.data
scoreboard players operation #half mgs.data /= #200 mgs.data
scoreboard players operation #remaining mgs.data = @s mgs.cooldown
scoreboard players operation #remaining mgs.data -= #total_tick mgs.data
execute if score #remaining mgs.data = #half mgs.data run function mgs:v5.10.0/sound/player_mid with storage mgs:gun all.sounds

