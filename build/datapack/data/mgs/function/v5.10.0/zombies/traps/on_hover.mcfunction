
#> mgs:v5.10.0/zombies/traps/on_hover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/traps/setup_iter {run:"function mgs:v5.10.0/zombies/traps/on_hover",executor:"source"} [ as @e[tag=mgs._trap_new_bs] ]
#

scoreboard players operation #trap_id mgs.data = @n[tag=bs.interaction.target] mgs.zb.trap.id
scoreboard players operation #trap_price mgs.data = @n[tag=bs.interaction.target] mgs.zb.trap.price
scoreboard players operation #trap_type mgs.data = @n[tag=bs.interaction.target] mgs.zb.trap.type

data modify storage mgs:temp _trap_name set value ["⚠ ",{"translate":"mgs.trap","fallback":"Trap","color":"red"}]
execute if score #trap_type mgs.data matches 0 run data modify storage mgs:temp _trap_name set value ["🔥 ",{"translate":"mgs.fire_trap","fallback":"Fire Trap","color":"red"}]
execute if score #trap_type mgs.data matches 1 run data modify storage mgs:temp _trap_name set value ["⚡ ",{"translate":"mgs.electric_trap","fallback":"Electric Trap","color":"aqua"}]
execute if score #trap_type mgs.data matches 2 run data modify storage mgs:temp _trap_name set value ["🔫 ",{"translate":"mgs.turret_trap","fallback":"Turret Trap","color":"gold"}]
execute if score @n[tag=bs.interaction.target] mgs.zb.trap.power matches 1 unless score #zb_power mgs.data matches 1 run return run function mgs:v5.10.0/zombies/traps/show_no_power

# Seconds left, rounded up.
execute as @e[type=minecraft:marker,tag=mgs.trap_center] if score @s mgs.zb.trap.id = #trap_id mgs.data run scoreboard players operation #trap_left mgs.data = @s mgs.zb.trap.timer
execute as @e[type=minecraft:marker,tag=mgs.trap_center] if score @s mgs.zb.trap.id = #trap_id mgs.data run scoreboard players operation #trap_wait mgs.data = @s mgs.zb.trap.cd
scoreboard players add #trap_wait mgs.data 19
scoreboard players operation #trap_wait mgs.data /= #20 mgs.data
execute if score #trap_left mgs.data matches 1.. run return run function mgs:v5.10.0/zombies/traps/show_active
execute if score #trap_wait mgs.data matches 1.. run return run function mgs:v5.10.0/zombies/traps/show_cooldown

data modify storage smithed.actionbar:input message set value {json:[["",{"storage":"mgs:temp","nbt":"_trap_name","interpret":true}],"   ",{"score":{"name":"#trap_price","objective":"mgs.data"},"color":"green","bold":true},[{"text":" ","color":"gray"}, {"translate":"mgs.points","fallback":"points"}]],priority:"conditional",freeze:5}
execute if score @s mgs.zb.points < #trap_price mgs.data run data modify storage smithed.actionbar:input message.json[2].color set value "red"
function #smithed.actionbar:message

