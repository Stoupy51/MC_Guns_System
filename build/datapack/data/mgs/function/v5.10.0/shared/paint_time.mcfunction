
#> mgs:v5.10.0/shared/paint_time
#
# @within	mgs:v5.10.0/dialog/close_then
#			mgs:v5.10.0/shared/apply_time with storage mgs:temp _time
#
# @args		x1 (unknown)
#			z1 (unknown)
#			x2 (unknown)
#			z2 (unknown)
#			biome (unknown)
#			limit (unknown)
#

gamerule max_block_modifications 2147483647
$fillbiome $(x1) -64 $(z1) $(x2) 319 $(z2) mgs:$(biome)
$gamerule max_block_modifications $(limit)

