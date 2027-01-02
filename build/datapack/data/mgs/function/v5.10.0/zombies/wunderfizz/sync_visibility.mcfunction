
#> mgs:v5.10.0/zombies/wunderfizz/sync_visibility
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/zombies/wunderfizz/setup
#			mgs:v5.10.0/zombies/wunderfizz/do_relocate
#			mgs:v5.10.0/zombies/save/restore_wunderfizz
#

execute as @e[tag=mgs.wunderfizz_machine] at @s run function mgs:v5.10.0/zombies/wunderfizz/sync_visibility_one

