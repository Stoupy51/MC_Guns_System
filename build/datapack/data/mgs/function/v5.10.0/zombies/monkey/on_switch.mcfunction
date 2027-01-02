
#> mgs:v5.10.0/zombies/monkey/on_switch
#
# @within	#mgs:signals/on_switch
#			mgs:v5.10.0/dialog/close_then
#

execute if data storage mgs:signals on_switch.weapon.stats{grenade_type:"monkey_bomb"} at @s run playsound mgs:zombies/monkey_bomb/raise ambient @a[distance=..16] ~ ~ ~

