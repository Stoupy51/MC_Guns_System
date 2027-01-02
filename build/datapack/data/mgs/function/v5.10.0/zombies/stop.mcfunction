
#> mgs:v5.10.0/zombies/stop
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/game_over 300t [ scheduled ]
#			mgs:v5.10.0/zombies/restart
#			mgs:v5.10.0/zombies/save/save
#			mgs:v5.10.0/lobby/zombies/leave
#			mgs:v5.10.0/lobby/zombies/second
#

execute unless score #in_zombies_map mgs.data matches 1 run return run function mgs:v5.10.0/shared/enter_map {mode:"zombies",fn:"mgs:v5.10.0/zombies/stop"}

execute if data storage mgs:zombies game{state:"lobby"} run return run tellraw @s [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.no_game_to_stop","fallback":"No game to stop!","color":"red"}]
execute unless data storage mgs:zombies game{state:"ended"} run tellraw @a[scores={mgs.zb.in_game=1..}] [[{"text":"","color":"gold"},"[",{"translate":"mgs","fallback":"MGS"},"] "],{"translate":"mgs.zombies_game_ended","fallback":"Zombies game ended.","color":"red"}]
data modify storage mgs:zombies game.state set value "lobby"
schedule clear mgs:v5.10.0/zombies/end_prep
schedule clear mgs:v5.10.0/zombies/stop
scoreboard players set #zb_next_round mgs.data 0
scoreboard players set #zb_to_spawn mgs.data 0

# The attribute and NoAI restore of reset_player is part of the normal cleanup.
scoreboard players set #zb_freeze mgs.data 0
scoreboard players set #zb_resume_timer mgs.data 0
tag @e[tag=mgs.zb_frozen_ai] remove mgs.zb_frozen_ai
# Gone at their next tick: killed, they would be saved with the chunks released below in the middle of their death, a pose the game cannot write.
execute as @e[type=minecraft:mannequin,tag=mgs.downed_mannequin] run data merge entity @s {Health:0f,DeathTime:19s}
kill @e[tag=mgs.zombie_round]
kill @e[tag=mgs.zombies_entity]

function mgs:v5.10.0/shared/release_chunks {mode:"zombies"}

scoreboard objectives setdisplay sidebar.team.yellow
scoreboard objectives remove mgs.zb_sidebar
function mgs:v5.10.0/zombies/restore_time with storage mgs:zombies game
time resume

scoreboard players set #any_game_active mgs.data 0
execute if data storage mgs:multiplayer game.state unless data storage mgs:multiplayer game{state:"lobby"} unless data storage mgs:multiplayer game{state:"ended"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:missions game.state unless data storage mgs:missions game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if data storage mgs:zombies game.state unless data storage mgs:zombies game{state:"lobby"} run scoreboard players set #any_game_active mgs.data 1
execute if score #any_game_active mgs.data matches 0 run function mgs:v5.10.0/shared/world_rules/restore

# Stop any hunger drain and refill the bar, so nobody is left winded.
effect clear @a[scores={mgs.zb.in_game=1}] minecraft:hunger
effect give @a[scores={mgs.zb.in_game=1}] minecraft:saturation 5 20 true
scoreboard players set @a[scores={mgs.zb.in_game=1}] mgs.stam_out 0
scoreboard players set @a[scores={mgs.zb.in_game=1}] mgs.stam_seen 0

# Every shader id off, so nothing survives into the lobby.
execute as @a[scores={mgs.zb.in_game=1}] run function mgs:v5.10.0/player/fx_reset

execute as @a[scores={mgs.zb.in_game=1}] run function mgs:v5.10.0/zombies/reset_player

kill @e[type=minecraft:marker,tag=mgs.death_watch]

# zombies_entity cleanup removes the portals, but the counter must be zeroed or the next game's round would never complete.
kill @e[type=minecraft:marker,tag=mgs.zb_portal]
scoreboard players set #zb_portal_pending mgs.data 0

scoreboard players set #zb_escort_count mgs.data 0

kill @e[tag=mgs.mb_display]
kill @e[tag=mgs.mb_presence]
kill @e[tag=mgs.mb_disabled]
kill @e[tag=mgs.mb_temp]
scoreboard players set #mb_pulls mgs.data 0
scoreboard players set #mb_dry_ray_gun mgs.data 0
scoreboard players set #mb_move_timer mgs.data 0
scoreboard players set #mb_pid_counter mgs.data 0
tag @e remove mgs.mb_fs_active

tag @e[tag=mgs.barricade_removing] remove mgs.barricade_removing

kill @e[type=minecraft:item,tag=mgs.pu_item]
kill @e[type=minecraft:text_display,tag=mgs.pu_text]
scoreboard players set #pu_active mgs.data 0
scoreboard players set #zb_drops_this_round mgs.data 0
scoreboard players set #zb_cycle_done mgs.data 0
scoreboard players set #zb_cycle_len mgs.data 0
scoreboard players set @a mgs.special.instant_kill 0
scoreboard players set @a mgs.special.double_points 0
scoreboard players set @a mgs.special.infinite_ammo 0
data modify storage mgs:data _pu_queue set value []

# Also stops the song.
scoreboard players set #zb_fire_sale_timer mgs.data 0
bossbar remove mgs:pu_fire_sale
stopsound @a ambient mgs:zombies/powerups/fire_sale_song

scoreboard players set #zb_bonfire_sale_timer mgs.data 0
bossbar remove mgs:pu_bonfire_sale

bossbar remove mgs:pu_insta_kill
bossbar remove mgs:pu_double_points
bossbar remove mgs:pu_unlimited_ammo

# Every known score holder, offline players included.
scoreboard players reset * mgs.zb.perk.juggernog
scoreboard players reset * mgs.zb.perk.speed_cola
scoreboard players reset * mgs.zb.perk.double_tap
scoreboard players reset * mgs.zb.perk.quick_revive
scoreboard players reset * mgs.zb.perk.mule_kick
scoreboard players reset * mgs.zb.perk.stamin_up
scoreboard players reset * mgs.zb.perk.phd_flopper
scoreboard players reset * mgs.zb.perk.deadshot
scoreboard players reset * mgs.zb.perk.timeslip
scoreboard players reset * mgs.zb.perk.electric_cherry
scoreboard players reset * mgs.zb.perk.tombstone
scoreboard players reset * mgs.zb.perk.whos_who
scoreboard players reset * mgs.zb.perk.dying_wish
scoreboard players reset * mgs.zb.perk.widows_wine
scoreboard players reset * mgs.zb.perkpaid.juggernog
scoreboard players reset * mgs.zb.perkpaid.speed_cola
scoreboard players reset * mgs.zb.perkpaid.double_tap
scoreboard players reset * mgs.zb.perkpaid.quick_revive
scoreboard players reset * mgs.zb.perkpaid.mule_kick
scoreboard players reset * mgs.zb.perkpaid.stamin_up
scoreboard players reset * mgs.zb.perkpaid.phd_flopper
scoreboard players reset * mgs.zb.perkpaid.deadshot
scoreboard players reset * mgs.zb.perkpaid.timeslip
scoreboard players reset * mgs.zb.perkpaid.electric_cherry
scoreboard players reset * mgs.zb.perkpaid.tombstone
scoreboard players reset * mgs.zb.perkpaid.whos_who
scoreboard players reset * mgs.zb.perkpaid.dying_wish
scoreboard players reset * mgs.zb.perkpaid.widows_wine

kill @e[type=item_display,tag=mgs.wunderfizz_orb]
kill @e[tag=mgs.wf_display]
kill @e[tag=mgs.wf_bear]
scoreboard players set #wf_uses mgs.data 0
scoreboard players set #wf_move_timer mgs.data 0

data modify storage mgs:zombies ww_inv set value {}

scoreboard players set #downed_id_next mgs.data 0
kill @e[tag=mgs.downed_mannequin]
kill @e[tag=mgs.downed_hud]
kill @e[tag=mgs.downed_cam]
kill @e[tag=mgs.tombstone]
data modify storage mgs:zombies tombstone_inv set value {}

