
#> mgs:v5.10.0/zombies/whos_who/recover
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/whos_who/revive_complete
#			mgs:v5.10.0/zombies/revive/revive_complete [ at @s ]
#

execute if score @s mgs.zb.wwp.juggernog matches 1 run scoreboard players set @s mgs.zb.perk.juggernog 1
execute if score @s mgs.zb.wwp.juggernog matches 1 run function mgs:v5.10.0/zombies/perks/reapply/juggernog

execute if score @s mgs.zb.wwp.speed_cola matches 1 run scoreboard players set @s mgs.zb.perk.speed_cola 1
execute if score @s mgs.zb.wwp.speed_cola matches 1 run function mgs:v5.10.0/zombies/perks/reapply/speed_cola

execute if score @s mgs.zb.wwp.double_tap matches 1 run scoreboard players set @s mgs.zb.perk.double_tap 1
execute if score @s mgs.zb.wwp.double_tap matches 1 run function mgs:v5.10.0/zombies/perks/reapply/double_tap

execute if score @s mgs.zb.wwp.quick_revive matches 1 run scoreboard players set @s mgs.zb.perk.quick_revive 1
execute if score @s mgs.zb.wwp.quick_revive matches 1 run function mgs:v5.10.0/zombies/perks/reapply/quick_revive

execute if score @s mgs.zb.wwp.mule_kick matches 1 run scoreboard players set @s mgs.zb.perk.mule_kick 1

execute if score @s mgs.zb.wwp.stamin_up matches 1 run scoreboard players set @s mgs.zb.perk.stamin_up 1
execute if score @s mgs.zb.wwp.stamin_up matches 1 run function mgs:v5.10.0/zombies/perks/reapply/stamin_up

execute if score @s mgs.zb.wwp.phd_flopper matches 1 run scoreboard players set @s mgs.zb.perk.phd_flopper 1
execute if score @s mgs.zb.wwp.phd_flopper matches 1 run function mgs:v5.10.0/zombies/perks/reapply/phd_flopper

execute if score @s mgs.zb.wwp.deadshot matches 1 run scoreboard players set @s mgs.zb.perk.deadshot 1
execute if score @s mgs.zb.wwp.deadshot matches 1 run function mgs:v5.10.0/zombies/perks/reapply/deadshot

execute if score @s mgs.zb.wwp.timeslip matches 1 run scoreboard players set @s mgs.zb.perk.timeslip 1
execute if score @s mgs.zb.wwp.timeslip matches 1 run function mgs:v5.10.0/zombies/perks/reapply/timeslip

execute if score @s mgs.zb.wwp.electric_cherry matches 1 run scoreboard players set @s mgs.zb.perk.electric_cherry 1
execute if score @s mgs.zb.wwp.electric_cherry matches 1 run function mgs:v5.10.0/zombies/perks/reapply/electric_cherry

execute if score @s mgs.zb.wwp.tombstone matches 1 run scoreboard players set @s mgs.zb.perk.tombstone 1

execute if score @s mgs.zb.wwp.dying_wish matches 1 run scoreboard players set @s mgs.zb.perk.dying_wish 1

execute if score @s mgs.zb.wwp.widows_wine matches 1 run scoreboard players set @s mgs.zb.perk.widows_wine 1
execute if score @s mgs.zb.wwp.widows_wine matches 1 run function mgs:v5.10.0/zombies/perks/reapply/widows_wine

scoreboard players set @s mgs.zb.wwp.juggernog 0
scoreboard players set @s mgs.zb.wwp.speed_cola 0
scoreboard players set @s mgs.zb.wwp.double_tap 0
scoreboard players set @s mgs.zb.wwp.quick_revive 0
scoreboard players set @s mgs.zb.wwp.mule_kick 0
scoreboard players set @s mgs.zb.wwp.stamin_up 0
scoreboard players set @s mgs.zb.wwp.phd_flopper 0
scoreboard players set @s mgs.zb.wwp.deadshot 0
scoreboard players set @s mgs.zb.wwp.timeslip 0
scoreboard players set @s mgs.zb.wwp.electric_cherry 0
scoreboard players set @s mgs.zb.wwp.tombstone 0
scoreboard players set @s mgs.zb.wwp.dying_wish 0
scoreboard players set @s mgs.zb.wwp.widows_wine 0
tag @s remove mgs.ww_active

# Players cannot be data-modified, so the inventory goes back through inventory/restore_inventory.
execute store result storage mgs:temp _ww_id.id int 1 run scoreboard players get @s mgs.zb.downed_id
function mgs:v5.10.0/zombies/whos_who/load_snapshot with storage mgs:temp _ww_id
function mgs:v5.10.0/zombies/inventory/restore_inventory
function mgs:v5.10.0/zombies/inventory/refresh_perk_items

