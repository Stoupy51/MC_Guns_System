
#> mgs:v5.9.1/sound/player_begin
#
# @within	mgs:v5.9.1/dialog/close_then
#			mgs:v5.9.1/ammo/reload with storage mgs:gun all.sounds
#
# @args		playerbegin (unknown)
#

$playsound mgs:$(playerbegin) player @a[distance=0.01..16] ~ ~ ~ 0.3

