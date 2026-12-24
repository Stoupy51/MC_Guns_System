
#> mgs:v5.4.5/shared/probe_pos
#
# @within	mgs:v5.4.5/dialog/close_then
#			mgs:v5.4.5/raycast/headshot_and_damage [ at @s ]
#			mgs:v5.4.5/raycast/headshot_and_damage [ at @s & anchored eyes & positioned ^ ^ ^ ]
#			mgs:v5.4.5/grenade/stick_to_entity [ at @s ]
#			mgs:v5.4.5/grenade/pair_with_grenade [ at @s ]
#			mgs:v5.4.5/shared/check_bounds [ at @s ]
#			mgs:v5.4.5/zombies/stuck_player_bucket [ at @s ]
#			mgs:v5.4.5/zombies/check_bounds_player [ at @s ]
#			mgs:v5.4.5/zombies/max_ammo_at_self [ at @s ]
#			mgs:v5.4.5/zombies/escort/retarget [ at @p[scores={mgs.zb.in_game=1,mgs.zb.downed=0},gamemode=!spectator] ]
#			mgs:v5.4.5/zombies/powerups/spawn_random_at_self [ at @s ]
#			mgs:v5.4.5/zombies/revive/body_missing [ at @s ]
#			mgs:v5.4.5/zombies/revive/void_revive_whos_who [ at @s ]
#			mgs:v5.4.5/multiplayer/check_bounds [ at @s ]
#			mgs:v5.4.5/multiplayer/spawn_calc_dist [ at @p[tag=mgs.spawn_enemy] ]
#			mgs:v5.4.5/missions/update_compass [ at @n[tag=mgs.mission_enemy] ]
#

data modify storage mgs:temp _probe_pos set from entity @s Pos
tp @s ~ -1000000 ~
kill @s

