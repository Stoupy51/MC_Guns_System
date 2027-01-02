
#> mgs:v5.10.0/zombies/pap/annotate_lore
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/pap/on_right_click
#			mgs:v5.10.0/zombies/pap/upgrade_core
#

scoreboard players set #pap_li mgs.data 0

# Line 0: damage
execute store result score #pap_old mgs.data run data get storage mgs:temp _pap_old_stats.damage
execute store result score #pap_new mgs.data run data get storage mgs:temp _pap_extract.stats.damage
scoreboard players operation #pap_delta mgs.data = #pap_new mgs.data
scoreboard players operation #pap_delta mgs.data -= #pap_old mgs.data
execute unless score #pap_delta mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/annotate_int_delta
scoreboard players add #pap_li mgs.data 1

# Line 1: ammo capacity
execute store result score #pap_old mgs.data run data get storage mgs:temp _pap_old_stats.capacity
execute store result score #pap_new mgs.data run data get storage mgs:temp _pap_extract.stats.capacity
scoreboard players operation #pap_delta mgs.data = #pap_new mgs.data
scoreboard players operation #pap_delta mgs.data -= #pap_old mgs.data
execute unless score #pap_delta mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/annotate_int_delta
scoreboard players add #pap_li mgs.data 1

# Line 2: reload time (ticks to seconds)
execute store result score #pap_old mgs.data run data get storage mgs:temp _pap_old_stats.reload_time
execute store result score #pap_new mgs.data run data get storage mgs:temp _pap_extract.stats.reload_time
scoreboard players operation #pap_delta mgs.data = #pap_new mgs.data
scoreboard players operation #pap_delta mgs.data -= #pap_old mgs.data
execute unless score #pap_delta mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/annotate_time_delta
scoreboard players add #pap_li mgs.data 1

# Optional fire rate line, gated on the old stats: the lore only has it if the weapon had a cooldown before.
# pap_stats can add one (m1911), which would annotate a missing line and shift the ones below.
execute if data storage mgs:temp _pap_old_stats.cooldown run function mgs:v5.10.0/zombies/pap/annotate_fire_rate_line

# Optional pellets line, gated the same way.
execute if data storage mgs:temp _pap_old_stats.pellet_count run function mgs:v5.10.0/zombies/pap/annotate_pellets_line

# Damage decay (percentage, x100)
execute store result score #pap_old mgs.data run data get storage mgs:temp _pap_old_stats.decay 100
execute store result score #pap_new mgs.data run data get storage mgs:temp _pap_extract.stats.decay 100
scoreboard players operation #pap_delta mgs.data = #pap_new mgs.data
scoreboard players operation #pap_delta mgs.data -= #pap_old mgs.data
execute unless score #pap_delta mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/annotate_pct_delta
scoreboard players add #pap_li mgs.data 1

# Switch time (ticks to seconds)
execute store result score #pap_old mgs.data run data get storage mgs:temp _pap_old_stats.switch
execute store result score #pap_new mgs.data run data get storage mgs:temp _pap_extract.stats.switch
scoreboard players operation #pap_delta mgs.data = #pap_new mgs.data
scoreboard players operation #pap_delta mgs.data -= #pap_old mgs.data
execute unless score #pap_delta mgs.data matches 0 run function mgs:v5.10.0/zombies/pap/annotate_time_delta

