
#> mgs:v5.8.1/zombies/wunderfizz/sync_visibility
#
# @within	mgs:v5.8.1/dialog/close_then
#			mgs:v5.8.1/zombies/wunderfizz/setup
#			mgs:v5.8.1/zombies/wunderfizz/do_relocate
#			mgs:v5.8.1/zombies/save/restore_wunderfizz
#

execute as @e[tag=mgs.wunderfizz_machine] at @s run function mgs:v5.8.1/zombies/wunderfizz/sync_visibility_one

