
#> mgs:v5.10.0/grenade/smoke_particles
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/grenade/tick_effect with storage mgs:temp _smoke
#
# @args		spread (unknown)
#

$particle campfire_signal_smoke ~ ~0.5 ~ $(spread) 1.5 $(spread) 0.01 50 force @a[distance=..128]
$particle campfire_cosy_smoke ~ ~1 ~ $(spread) 1 $(spread) 0.02 20 force @a[distance=..128]
$particle campfire_cosy_smoke ~ ~0.3 ~ $(spread) 0.5 $(spread) 0.005 10 force @a[distance=..128]

