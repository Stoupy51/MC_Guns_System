
#> mgs:v5.10.0/player/tick
#
# @executed	as @e[type=player,sort=random] & at @s
#
# @within	mgs:v5.10.0/tick [ as @e[type=player,sort=random] & at @s ]
#			mgs:v5.10.0/dialog/close_then
#

execute if entity @s[tag=mgs.practice] run function mgs:v5.10.0/lobby/practice/check
execute unless entity @s[tag=mgs.practice] if items entity @s weapon.mainhand *[custom_data~{mgs_loan:true}] run clear @s *[custom_data~{mgs_loan:true}]

execute if score #public_lobby mgs.config matches 1 unless score @s mgs.lobby.seen = #now mgs.lobby.seen run function mgs:v5.10.0/lobby/login

execute if score @s mgs.class_menu matches 1.. if items entity @s weapon.mainhand *[custom_data~{mgs:{coord_stick:true}}] run function mgs:v5.10.0/utils/coord_stick

execute unless score @s mgs.mp.pid matches 1.. run function mgs:v5.10.0/multiplayer/assign_pid


# Black Ops style, only during a game.
execute if score #any_game_active mgs.data matches 1 run function mgs:v5.10.0/player/regen_tick

# A respawn or a rejoin can leave the effect list and the mirror scores out of step
execute if score @s mgs.fx_deaths matches 1.. run function mgs:v5.10.0/player/fx_after_death
execute if score @s mgs.fx_rejoins matches 1.. run function mgs:v5.10.0/player/fx_after_rejoin

# Shader ids that expire on their own: the muzzle flash burst, the hit arc and the zoom and hurt fade-outs
execute if score @s mgs.flash_off <= #total_tick mgs.data run function mgs:v5.10.0/player/flash_tick
execute if score @s mgs.hit_dir_off <= #total_tick mgs.data run function mgs:v5.10.0/player/hit_dir_expire
execute if score @s mgs.zoom_fx matches ..-1 run function mgs:v5.10.0/zoom/fx_tick
execute if score @s mgs.hurt_out_until <= #total_tick mgs.data run function mgs:v5.10.0/player/hurt_out_clear

# Low-health overlay. Outside a game it resolves to no tier, which is also how it comes back off.
execute if score #any_game_active mgs.data matches 1 run function mgs:v5.10.0/player/hurt_tick
execute unless score #any_game_active mgs.data matches 1 if score @s mgs.hurt_fx matches 1.. run function mgs:v5.10.0/player/hurt_tick

# Removed at the end of the tick.
tag @s add mgs.ticking

# Once a second, and only if the player moved enough.
scoreboard players operation #acoustics_phase mgs.data = #total_tick mgs.data
scoreboard players operation #acoustics_phase mgs.data %= #20 mgs.data
execute if score #acoustics_phase mgs.data matches 0 if predicate mgs:v5.10.0/is_moving run function mgs:v5.10.0/sound/compute_acoustics
execute if score #acoustics_phase mgs.data matches 0 unless predicate mgs:v5.10.0/is_on_ground run function mgs:v5.10.0/sound/compute_acoustics

# The hand-swap key parks the weapon in the offhand to reload.
execute if items entity @s weapon.offhand * run function mgs:v5.10.0/player/offhand_swap_check

# Dropping the weapon switches fire mode.
function mgs:v5.10.0/switch/check_fire_mode_on_drop

function mgs:v5.10.0/utils/copy_gun_data

# Before the zoom: a switch clears the old aim, so the new weapon's aim is decided after it.
function mgs:v5.10.0/switch/main

function mgs:v5.10.0/zoom/main

execute if score @s mgs.cooldown > #total_tick mgs.data if entity @s[tag=mgs.pump_sound] if data storage mgs:gun all.sounds.pump run function mgs:v5.10.0/sound/check/pump
execute unless score @s mgs.cooldown > #total_tick mgs.data if entity @s[tag=mgs.pump_sound] run tag @s remove mgs.pump_sound

execute if score @s mgs.cooldown > #total_tick mgs.data if entity @s[tag=mgs.reloading] if data storage mgs:gun all.sounds.playermid run function mgs:v5.10.0/sound/check/reload_mid
execute if score @s mgs.cooldown > #total_tick mgs.data if entity @s[tag=mgs.reloading] if data storage mgs:gun all.sounds.playerend run function mgs:v5.10.0/sound/check/reload_end
execute unless score @s mgs.cooldown > #total_tick mgs.data if entity @s[tag=mgs.reloading] run function mgs:v5.10.0/ammo/end_reload

execute if score @s mgs.class_menu matches 1.. if data storage mgs:gun all.stats.dual_wield run function mgs:v5.10.0/dual_wield/right_click
execute if score @s mgs.pending_clicks matches -100.. run function mgs:v5.10.0/player/trigger
execute if score @s mgs.left_pending matches 0.. run function mgs:v5.10.0/dual_wield/left_trigger

execute if data storage mgs:gun all.gun unless entity @s[gamemode=spectator] run function mgs:v5.10.0/actionbar/show
execute if score @s smithed.actionbar.freeze matches 1 if score @s smithed.actionbar.priority matches 3 run function mgs:v5.10.0/actionbar/free

# Every 20 ticks mgs.dps is snapshotted into mgs.previous_dps and reset.
scoreboard players add @s mgs.dps_timer 1
execute if score @s mgs.dps_timer matches 20.. run function mgs:v5.10.0/player/dps_snapshot

# instant_kill and infinite_ammo count down in real time.
execute if score @s mgs.special.instant_kill matches 1.. run scoreboard players operation @s mgs.special.instant_kill -= #tick_delta mgs.data
execute if score @s mgs.special.infinite_ammo matches 1.. run scoreboard players operation @s mgs.special.infinite_ammo -= #tick_delta mgs.data

tag @s remove mgs.ticking

# The length of the item id string.
execute store result score @s mgs.previous_selected run data get storage mgs:gun SelectedItem.id

execute if score @s mgs.kick matches 0.. run function mgs:v5.10.0/kicks/tick

execute if data storage mgs:gun all.stats.dual_wield unless entity @s[tag=mgs.reloading] unless items entity @s weapon.offhand * run function mgs:v5.10.0/dual_wield/draw
execute if items entity @s weapon.offhand *[custom_data~{mgs:{twin:true}}] run function mgs:v5.10.0/dual_wield/check

# Bookshelf SUID.
execute unless score @s bs.id matches 0.. run function #bs.id:give_suid

scoreboard players enable @s mgs.player.config
execute if score @s mgs.player.config matches 1.. run function mgs:v5.10.0/player/config/process

# Particles and actionbar.
execute if score @s mgs.mp.map_edit matches 1 run function mgs:v5.10.0/maps/editor/tick

# Drain while sprinting, block sprinting when winded, regen at rest.
execute if score #any_game_active mgs.data matches 1 unless entity @s[gamemode=spectator] if score @s mgs.mp.in_game matches 1 run function mgs:v5.10.0/player/stamina_tick
execute if score #any_game_active mgs.data matches 1 unless entity @s[gamemode=spectator] if score @s mgs.mi.in_game matches 1 run function mgs:v5.10.0/player/stamina_tick
execute if score #any_game_active mgs.data matches 1 unless entity @s[gamemode=spectator] if score @s mgs.zb.in_game matches 1 run function mgs:v5.10.0/player/stamina_tick

execute if score @s mgs.zb.rejoins matches 1.. run function mgs:v5.10.0/zombies/on_rejoin
execute if data storage mgs:zombies game{state:"active"} if score @s mgs.zb.in_game matches 1 if score @s mgs.mp.death_count matches 1.. run function mgs:v5.10.0/zombies/on_respawn

# Dying Wish: escalating cooldown and berserk timer.
execute if data storage mgs:zombies game{state:"active"} unless score #zb_freeze mgs.data matches 1.. if score @s mgs.zb.in_game matches 1 if score @s mgs.zb.dw_cd matches 1.. run scoreboard players remove @s mgs.zb.dw_cd 1
execute if data storage mgs:zombies game{state:"active"} unless score #zb_freeze mgs.data matches 1.. if score @s mgs.zb.in_game matches 1 if score @s mgs.zb.dw_timer matches 1.. run function mgs:v5.10.0/zombies/perks/dying_wish_tick

execute if score @s mgs.class_menu matches 1.. if items entity @s weapon.mainhand *[custom_data~{mgs:{class_menu:true}}] run function mgs:v5.10.0/multiplayer/select_class
execute if score @s mgs.class_menu matches 1.. if items entity @s weapon.mainhand *[custom_data~{mgs:{main_menu:true}}] run function mgs:v5.10.0/player/config/menu
scoreboard players set @s mgs.class_menu 0

# death_count comes from the deathCount criterion.
execute if data storage mgs:multiplayer game{state:"active"} if score @s mgs.mp.in_game matches 1 if score @s mgs.mp.death_count matches 1.. run function mgs:v5.10.0/multiplayer/on_respawn

execute if data storage mgs:missions game{state:"active"} if score @s mgs.mi.in_game matches 1 if score @s mgs.mp.death_count matches 1.. run function mgs:v5.10.0/missions/on_respawn

execute if entity @s[tag=mgs.watching] run function mgs:v5.10.0/lobby/watch/tick

