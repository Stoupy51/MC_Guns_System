
#> mgs:v5.10.0/maps/editor/menu
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/player/config/process
#

execute if score @s mgs.player.config matches 1710 run return run function mgs:v5.10.0/maps/editor/list/multiplayer
execute if score @s mgs.player.config matches 1720 run return run function mgs:v5.10.0/maps/editor/create/multiplayer

execute if score @s mgs.player.config matches 1711 run return run function mgs:v5.10.0/maps/editor/list/zombies
execute if score @s mgs.player.config matches 1721 run return run function mgs:v5.10.0/maps/editor/create/zombies

execute if score @s mgs.player.config matches 1712 run return run function mgs:v5.10.0/maps/editor/list/missions
execute if score @s mgs.player.config matches 1722 run return run function mgs:v5.10.0/maps/editor/create/missions

execute if score @s mgs.player.config matches 1731 run return run function mgs:v5.10.0/maps/editor/on_selected {run:"settings"}
execute if score @s mgs.player.config matches 1732 run return run function mgs:v5.10.0/maps/editor/on_selected {run:"export"}
execute if score @s mgs.player.config matches 1733 run return run function mgs:v5.10.0/maps/editor/on_selected {run:"delete_confirm"}

execute if score @s mgs.player.config matches 4000.. run scoreboard players operation @s mgs.ed.map = @s mgs.player.config
function mgs:v5.10.0/maps/editor/on_selected {run:"page"}

