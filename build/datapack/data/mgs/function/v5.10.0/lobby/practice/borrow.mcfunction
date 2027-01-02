
#> mgs:v5.10.0/lobby/practice/borrow
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/lobby/practice/select
#

execute if score @s mgs.player.config matches 1800 run return run function mgs:v5.10.0/lobby/practice/menu
execute if items entity @s hotbar.0 * unless items entity @s hotbar.0 *[custom_data~{mgs_loan:true}] run return run tellraw @s {translate:"mgs.free_slot_1_to_try_a_gun",fallback:"Free slot 1 to try a gun",color:"yellow"}
clear @s *[custom_data~{mgs_loan:true}]

execute if score @s mgs.player.config matches 1801 run loot replace entity @s hotbar.0 loot mgs:i/ak47

execute if score @s mgs.player.config matches 1802 run loot replace entity @s hotbar.0 loot mgs:i/m16a4

execute if score @s mgs.player.config matches 1803 run loot replace entity @s hotbar.0 loot mgs:i/famas

execute if score @s mgs.player.config matches 1804 run loot replace entity @s hotbar.0 loot mgs:i/aug

execute if score @s mgs.player.config matches 1805 run loot replace entity @s hotbar.0 loot mgs:i/m4a1

execute if score @s mgs.player.config matches 1806 run loot replace entity @s hotbar.0 loot mgs:i/fnfal

execute if score @s mgs.player.config matches 1807 run loot replace entity @s hotbar.0 loot mgs:i/g3a3

execute if score @s mgs.player.config matches 1808 run loot replace entity @s hotbar.0 loot mgs:i/scar17

execute if score @s mgs.player.config matches 1809 run loot replace entity @s hotbar.0 loot mgs:i/mp5

execute if score @s mgs.player.config matches 1810 run loot replace entity @s hotbar.0 loot mgs:i/mp7

execute if score @s mgs.player.config matches 1811 run loot replace entity @s hotbar.0 loot mgs:i/mac10

execute if score @s mgs.player.config matches 1812 run loot replace entity @s hotbar.0 loot mgs:i/ppsh41

execute if score @s mgs.player.config matches 1813 run loot replace entity @s hotbar.0 loot mgs:i/sten

execute if score @s mgs.player.config matches 1814 run loot replace entity @s hotbar.0 loot mgs:i/m249

execute if score @s mgs.player.config matches 1815 run loot replace entity @s hotbar.0 loot mgs:i/rpk

execute if score @s mgs.player.config matches 1816 run loot replace entity @s hotbar.0 loot mgs:i/svd

execute if score @s mgs.player.config matches 1817 run loot replace entity @s hotbar.0 loot mgs:i/m82

execute if score @s mgs.player.config matches 1818 run loot replace entity @s hotbar.0 loot mgs:i/mosin

execute if score @s mgs.player.config matches 1819 run loot replace entity @s hotbar.0 loot mgs:i/m24

execute if score @s mgs.player.config matches 1820 run loot replace entity @s hotbar.0 loot mgs:i/spas12

execute if score @s mgs.player.config matches 1821 run loot replace entity @s hotbar.0 loot mgs:i/m500

execute if score @s mgs.player.config matches 1822 run loot replace entity @s hotbar.0 loot mgs:i/m590

execute if score @s mgs.player.config matches 1823 run loot replace entity @s hotbar.0 loot mgs:i/rpg7

execute if score @s mgs.player.config matches 1824 run loot replace entity @s hotbar.0 loot mgs:i/m1911

execute if score @s mgs.player.config matches 1825 run loot replace entity @s hotbar.0 loot mgs:i/m9

execute if score @s mgs.player.config matches 1826 run loot replace entity @s hotbar.0 loot mgs:i/deagle

execute if score @s mgs.player.config matches 1827 run loot replace entity @s hotbar.0 loot mgs:i/makarov

execute if score @s mgs.player.config matches 1828 run loot replace entity @s hotbar.0 loot mgs:i/glock17

execute if score @s mgs.player.config matches 1829 run loot replace entity @s hotbar.0 loot mgs:i/glock18

execute if score @s mgs.player.config matches 1830 run loot replace entity @s hotbar.0 loot mgs:i/vz61

execute if score @s mgs.player.config matches 1831 run loot replace entity @s hotbar.0 loot mgs:i/ray_gun

execute unless items entity @s hotbar.0 * run return fail
item modify entity @s hotbar.0 {type:"minecraft:set_custom_data",tag:{mgs_loan:true}}
scoreboard players reset @s mgs.range_m
tag @s add mgs.practice

