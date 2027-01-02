
#> mgs:v5.10.0/grenade/detonate
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick [ at @s ]
#			mgs:v5.10.0/grenade/move_semtex [ at @s ]
#			mgs:v5.10.0/grenade/on_stick [ at @s ]
#			mgs:v5.10.0/grenade/tick_stuck [ at @s ]
#

execute if data entity @s data.config{grenade_type:"frag"} run return run function mgs:v5.10.0/grenade/detonate_frag
execute if data entity @s data.config{grenade_type:"semtex"} run return run function mgs:v5.10.0/grenade/detonate_frag
execute if data entity @s data.config{grenade_type:"monkey_bomb"} run return run function mgs:v5.10.0/zombies/monkey/burst
execute if data entity @s data.config{grenade_type:"smoke"} run return run function mgs:v5.10.0/grenade/detonate_smoke
execute if data entity @s data.config{grenade_type:"flash"} run return run function mgs:v5.10.0/grenade/detonate_flash
execute if data entity @s data.config{grenade_type:"web"} run return run function mgs:v5.10.0/grenade/detonate_web

